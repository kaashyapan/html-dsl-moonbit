///|
test "minify_html basic" {
  let input =
    #|<!doctype html>
    #|<!-- top-level comment, kept as-is -->
    #|<html>
    #|
    #|  <head>
    #|    <title>  Hello   World  </title>
    #|  </head>
    #|
    #|  <body>
    #|    <p>Some   text   here.</p>
    #|    <script>  let x = 1;   let y   =  2;  </script>
    #|  </body>
    #|</html>
    #|
  let out = minify_html(input)
  assert_eq(
    out, "<!doctype html><!-- top-level comment, kept as-is --><html><head><title> Hello World </title></head><body><p>Some text here.</p><script>  let x = 1;   let y   =  2;  </script></body></html>",
  )
}
