///|
fn convert_div(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.div(id~, class~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) => @h.div(id~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.div(class~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.div(attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_p(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.p(id~, class~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) => @h.p(id~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.p(class~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.p(attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_i(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.i(id~, class~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) => @h.i(id~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.i(class~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.i(attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_section(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.section(id~, class~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) =>
      @h.section(id~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.section(class~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.section(attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_span(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.span(id~, class~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) =>
      @h.span(id~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.span(class~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.span(attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_table(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.table(id~, class~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) =>
      @h.table(id~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.table(class~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.table(attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_a(node : Node, children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  let href = attrs.get("href").bind(x => x).unwrap_or("#")
  attrs.remove("href")
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.a(id~, class~, href~, attrs=convert_attrs(attrs), children)
    (Some(id), None, attrs) =>
      @h.a(id~, href~, attrs=convert_attrs(attrs), children)
    (None, Some(class), attrs) =>
      @h.a(class~, href~, attrs=convert_attrs(attrs), children)
    (None, None, attrs) => @h.a(href~, attrs=convert_attrs(attrs), children)
  }
}

///|
fn convert_img(node : Node, _children : Array[@h.Html]) -> @h.Html {
  let (id, class_, attrs) = extract_attr(node)
  let src = attrs.get("src").bind(x => x).unwrap_or("")
  let alt = attrs.get("alt").bind(x => x).unwrap_or("")
  attrs.remove("src")
  attrs.remove("alt")
  match (id, class_, attrs) {
    (Some(id), Some(class), attrs) =>
      @h.img(id~, class~, src~, alt~, attrs=convert_attrs(attrs))
    (Some(id), None, attrs) =>
      @h.img(id~, src~, alt~, attrs=convert_attrs(attrs))
    (None, Some(class), attrs) =>
      @h.img(class~, src~, alt~, attrs=convert_attrs(attrs))
    (None, None, attrs) => @h.img(src~, alt~, attrs=convert_attrs(attrs))
  }
}

///|
fn extract_attr(node : Node) -> (String?, String?, Map[String, String?]) {
  let attrs = node.attrs()
  let id = attrs.get("id")
  attrs.remove("id")
  let class = attrs.get("class")
  attrs.remove("class")
  (id.bind(x => x), class.bind(x => x), attrs)
}
