///|
test "convert_html prints a single element" {
  let expected =
    #|///|
    #|let html_code =fragment([p([text("Hello, MoonBit!")])])
    #|
    #|
  assert_eq(convert_html("<p>Hello, MoonBit!</p>"), expected)
}

///|
test "convert_html prints nested elements" {
  let expected =
    #|///|
    #|let html_code =fragment([div([p([text("one")]), p([text("two")])])])
    #|
    #|

  assert_eq(convert_html("<div><p>one</p><p>two</p></div>"), expected)
}

///|
test "convert_html prints attributes" {
  let expected =
    #|///|
    #|let html_code =fragment([
    #|  a(attrs=[Attr::Prop("href", "https://example.com")], [text("link")]),
    #|])
    #|
    #|
  assert_eq(convert_html("<a href=\"https://example.com\">link</a>"), expected)
}

///|
test "convert_html prints multiple attributes in source order" {
  let expected =
    #|///|
    #|let html_code =fragment([
    #|  input(
    #|    checked=true,
    #|    attrs=[Attr::Prop("type", "checkbox"), Attr::Prop("name", "x")],
    #|  ),
    #|])
    #|
    #|
  assert_eq(
    convert_html("<input type=\"checkbox\" name=\"x\" checked>"),
    expected,
  )
}

///|
test "convert_html prints boolean attributes" {
  let expected =
    #|///|
    #|let html_code =fragment([input(checked=true)])
    #|
    #|
  assert_eq(convert_html("<input checked>"), expected)
}

///|
test "convert_html keeps escaped text unescaped in the DSL" {
  let expected =
    #|///|
    #|let html_code =fragment([p([text("a & b < c")])])
    #|
    #|
  assert_eq(convert_html("<p>a &amp; b &lt; c</p>"), expected)
}

///|
test "convert_html prints void elements" {
  let expected =
    #|///|
    #|let html_code =fragment([div([text("a"), br(), text("b")])])
    #|
    #|
  assert_eq(convert_html("<div>a<br>b</div>"), expected)
}

///|
test "convert_html prints plain script bodies as inline_script" {
  let expected =
    #|///|
    #|let html_code =fragment([inline_script("if (a < b) { go() }")])
    #|
    #|
  assert_eq(convert_html("<script>if (a < b) { go() }</script>"), expected)
}

///|
test "convert_html prints comments" {
  let expected =
    #|///|
    #|let html_code =fragment([p([text("a"), comment(" note "), text("b")])])
    #|
    #|
  assert_eq(convert_html("<p>a<!-- note -->b</p>"), expected)
}

///|
test "convert_html prints top-level comments" {
  let expected =
    #|///|
    #|let html_code =fragment([comment(" top "), p([text("x")])])
    #|
    #|
  assert_eq(convert_html("<!-- top --><p>x</p>"), expected)
}

///|
test "convert_html prints bare text fragments" {
  let expected =
    #|///|
    #|let html_code =fragment([text("hello")])
    #|
    #|
  assert_eq(convert_html("hello"), expected)
}

///|
test "convert_html prints empty input as an empty fragment" {
  let expected =
    #|///|
    #|let html_code =fragment([])
    #|
    #|
  assert_eq(convert_html(""), expected)
}

///|
test "convert_html prints multiple top-level nodes" {
  let expected =
    #|///|
    #|let html_code =fragment([p([text("one")]), p([text("two")])])
    #|
    #|
  assert_eq(convert_html("<p>one</p><p>two</p>"), expected)
}

///|
test "convert_html prints svg elements" {
  let expected =
    #|///|
    #|let html_code =fragment([
    #|  svg(view_box="0 0 100 100", [
    #|    circle(cx="50", cy="50", r="40", attrs=[SvgAttr::Fill("red")]),
    #|  ]),
    #|])
    #|
    #|
  assert_eq(
    convert_html(
      "<svg viewBox=\"0 0 100 100\"><circle cx=\"50\" cy=\"50\" r=\"40\" fill=\"red\"/></svg>",
    ),
    expected,
  )
}

///|
test "convert_html prints svg gradients" {
  let expected =
    #|///|
    #|let html_code =fragment([
    #|  svg([
    #|    linear_gradient(id="g", [
    #|      stop(offset="0%", attrs=[SvgAttr::StopColor("red")]),
    #|    ]),
    #|  ]),
    #|])
    #|
    #|
  assert_eq(
    convert_html(
      "<svg><linearGradient id=\"g\"><stop offset=\"0%\" stop-color=\"red\"/></linearGradient></svg>",
    ),
    expected,
  )
}

///|
test "convert_html prints svg title and text" {
  let expected =
    #|///|
    #|let html_code =fragment([svg([title("T"), text(x="10", [text("hi")])])])
    #|
    #|
  assert_eq(
    convert_html("<svg><title>T</title><text x=\"10\">hi</text></svg>"),
    expected,
  )
}

///|
test "convert_html prints foreignObject as node with html children" {
  let expected =
    #|///|
    #|let html_code =fragment([svg([node("foreignObject", [], [div([text("x")])])])])
    #|
    #|
  assert_eq(
    convert_html("<svg><foreignObject><div>x</div></foreignObject></svg>"),
    expected,
  )
}

///|
test "convert_html html, head, and body tags are converted properly" {
  let input =
    #|<html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Sample Web Page</title></head><body><header><h1>Welcome to My Website</h1></header></body></html>
  let expected =
    #|///|
    #|let html_code =fragment([
    #|  html_el(lang="en", [
    #|    head([
    #|      meta(attrs=[Attr::Prop("charset", "UTF-8")]),
    #|      meta(
    #|        attrs=[
    #|          Attr::Prop("name", "viewport"),
    #|          Attr::Prop("content", "width=device-width,initial-scale=1"),
    #|        ],
    #|      ),
    #|      title("Sample Web Page"),
    #|    ]),
    #|    body([header([h1([text("Welcome to My Website")])])]),
    #|  ]),
    #|])
    #|
    #|
  assert_eq(convert_html(input), expected)
}

///|
test "convert_html preserves body tags" {
  let expected =
    #|///|
    #|let html_code =fragment([node("html", [], [head([]), body([p([text("x")])])])])
    #|
    #|
  assert_eq(convert_html("<body><p>x</p></body>"), expected)
}

///|
test "convert_html ignores structural tags mentioned in comments and scripts" {
  let expected =
    #|///|
    #|let html_code =fragment([inline_script("var s = \"<body>\";"), p([text("x")])])
    #|
    #|
  assert_eq(
    convert_html("<script>var s = \"<body>\";</script><p>x</p>"),
    expected,
  )
}
