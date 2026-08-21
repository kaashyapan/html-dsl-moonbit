///|
/// Minify an HTML string.
///
/// - Keeps `<!-- ... -->` comments verbatim (untouched, whitespace and all).
/// - Collapses any run of whitespace into a single space.
/// - Drops whitespace entirely when it sits between two tags (e.g.
///   `</div>   <div>` becomes `</div><div>`), while `>  hi` keeps the single
///   space before "hi".
/// - Copies the contents of `<script>`, `<style>`, and `<textarea>`
///   verbatim, since whitespace there is semantically significant.
///
/// This is a conservative, general-purpose minifier: it never touches
/// text inside raw-text elements or inside attribute values, and it
/// only ever *removes* whitespace, never other characters.
fn minify_html(html : String) -> String {
  let n = html.length()
  let buf = StringBuilder::new(size_hint=n)
  let mut i = 0
  // Whether the most recently written character was the '>' of a tag.
  // Used to detect whitespace sitting between two tags.
  let mut last_char_was_gt = true

  fn is_space(c : UInt16) -> Bool {
    c == ' ' || c == '\t' || c == '\n' || c == '\r' || c == 0x0C
  }

  fn lower_char(c : UInt16) -> UInt16 {
    if c >= 'A' && c <= 'Z' {
      Int::to_uint16(c.to_int() + 32)
    } else {
      c
    }
  }

  // Lower-cased tag name for a tag spanning html[start..=end], e.g. for
  // "<Script type=...>" this returns "script".
  fn tag_name(html : String, start : Int, end : Int) -> String {
    let mut j = start + 1
    if j < end && html[j] == '/' {
      j = j + 1
    }
    let name_buf = StringBuilder::new()
    while j < end {
      let c = html[j]
      if (c >= 'a' && c <= 'z') ||
        (c >= 'A' && c <= 'Z') ||
        (c >= '0' && c <= '9') {
        name_buf.write_char(Int::unsafe_to_char(lower_char(c).to_int()))
        j = j + 1
      } else {
        break
      }
    }
    name_buf.to_string()
  }

  // Case-insensitive search for "</name" at or after `from`.
  // Returns the index of the '<' if found, otherwise html.length().
  fn find_closing_tag(html : String, name : String, from : Int) -> Int {
    let n = html.length()
    let closer_len = name.length() + 2 // "</" + name
    let mut i = from
    while i + closer_len <= n {
      if html[i] == '<' && html[i + 1] == '/' {
        let mut matches = true
        let mut k = 0
        while k < name.length() {
          if lower_char(html[i + 2 + k]) != name[k] {
            matches = false
            break
          }
          k = k + 1
        }
        if matches {
          return i
        }
      }
      i = i + 1
    }
    n
  }

  while i < n {
    let c = html[i]
    if c == '<' {
      // HTML comment: <!-- ... --> — copied through untouched.
      if i + 3 < n &&
        html[i + 1] == '!' &&
        html[i + 2] == '-' &&
        html[i + 3] == '-' {
        let mut j = i + 4
        while j + 2 < n &&
              !(html[j] == '-' && html[j + 1] == '-' && html[j + 2] == '>') {
          j = j + 1
        }
        let comment_end = if j + 2 < n { j + 3 } else { n }
        buf.write_stringview(html[i:comment_end])
        i = comment_end
        last_char_was_gt = true
        continue
      }
      // Find the end of this tag, respecting quoted attribute values so
      // a '>' inside an attribute doesn't close the tag early.
      let mut j = i + 1
      let mut quote : UInt16 = 0
      let mut in_quote = false
      while j < n {
        let cj = html[j]
        if in_quote {
          if cj == quote {
            in_quote = false
          }
        } else if cj == '"' || cj == '\'' {
          in_quote = true
          quote = cj
        } else if cj == '>' {
          break
        }
        j = j + 1
      }
      let tag_end = if j < n { j } else { n - 1 }
      // Copy the tag itself verbatim (attributes are left untouched).
      buf.write_stringview(html[i:tag_end + 1])
      let name = tag_name(html, i, tag_end)
      let is_closing = tag_end > i + 1 && html[i + 1] == '/'
      last_char_was_gt = true
      i = tag_end + 1
      // Raw-text elements: copy their body verbatim, whitespace and all.
      if !is_closing &&
        (name == "script" || name == "style" || name == "textarea") {
        let close_at = find_closing_tag(html, name, i)
        buf.write_stringview(html[i:close_at])
        i = close_at
        last_char_was_gt = false
      }
    } else if is_space(c) {
      // Collapse a whole run of whitespace at once.
      let mut j = i
      while j < n && is_space(html[j]) {
        j = j + 1
      }
      // Drop the whitespace entirely when it sits between two tags (the
      // previous output ended with '>' and the next char is '<'), or when
      // it is leading/trailing whitespace at the very start/end of the
      // document. Otherwise collapse the run to a single space.
      let between_tags = last_char_was_gt && j < n && html[j] == '<'
      if !between_tags && i > 0 && j < n {
        buf.write_char(' ')
      }
      last_char_was_gt = false
      i = j
    } else {
      // Copy the whole run of non-whitespace text at once. The run ends at
      // whitespace or '<', which are ASCII code units, so the view boundary
      // is always valid even when the text contains surrogate pairs.
      let mut j = i + 1
      while j < n && !is_space(html[j]) && html[j] != '<' {
        j = j + 1
      }
      buf.write_stringview(html[i:j])
      last_char_was_gt = false
      i = j
    }
  }
  buf.to_string()
}
