import {convert_html} from "../html_dsl_converter/_build/js/release/build/html_dsl_converter.js"

export default {
	async fetch(request, env, ctx): Promise<Response> {
		const url = new URL(request.url);
		const base_path = env.BASEPATH ?? '';
		const html_plh = `
			Html
		`
		const moonbit_plh = "MoonBit"

		switch (url.pathname) {
			case '/':
				const html1 = `<!DOCTYPE html>
			  	<html lang="en">

					<head>
					    <meta charset="UTF-8" />
					    <meta http-equiv="content-type" content="text/html; charset=utf-8" />
					    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
					    <title>Html &gt; MoonBit</title>
					    <meta name="description" content="Convert HTML to MoonBit DSL" />

					    <meta name="author" content="fastbit.dev" />
					    <meta name="keywords" content="HTML DSl to MoonBit" />
					    <link rel="stylesheet" href="${base_path}/app.css" />
					</head>

					<body class="h-screen bg-background text-foreground flex flex-col overflow-hidden">

					    <div class="flex-1 flex flex-col px-4 py-4 sm:py-6 min-h-0">

					        <!-- Header -->
					        <div class="mb-4 text-center shrink-0">
					            <h1 class="text-3xl sm:text-4xl font-semibold tracking-tight">Convert Html to MoonBit DSL</h1>
								      <a href="https://mooncakes.io/docs/kaashyapan/html_dsl_converter@0.1.0" class="text-muted-foreground mt-1 text-sm">
												html_dsl_converter on Github
								      </a>

					        </div>

					        <!-- Textarea Grid -->
					        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 sm:gap-6 flex-1 min-h-0">

					            <!-- Card 1 -->
					            <form id="html-form" class="flex flex-col min-h-0">
					                <div class="p-4 sm:p-5 flex flex-col flex-1 min-h-0">
					                    <textarea id="text-html" required class="textarea w-full flex-1 min-h-0 resize-none font-mono" placeholder="${html_plh}"></textarea>
					                </div>
					                <div class="flex flex-col sm:flex-row justify-center gap-3 mt-8">
					                    <button class="btn" type="submit">Convert</button>
					                </div>
					            </form>

					            <!-- Card 2 -->
					            <form id="moonbit-form" class="flex flex-col min-h-0">
					                <div class="p-4 sm:p-5 flex flex-col flex-1 min-h-0">
					                    <textarea id="text-moonbit" class="textarea w-full flex-1 min-h-0 resize-none font-mono" placeholder="${moonbit_plh}""></textarea>
					                </div>
					                <div class="flex flex-col sm:flex-row justify-center gap-3 mt-8">
					                    <button class="btn" type="submit">Copy</button>
					                </div>
					            </form>
					        </div>
					    </div>
					    <script type="module" src="${base_path}/app.js"></script>

					</body>

					</html>
							`
				return new Response(html1, {
					headers: {
						'content-type': 'text/html;charset=UTF-8',
					},
				});

			case '/convert':
				let rqst = await request.text()
				const result = convert_html(rqst)
				let rqst1 = result["_0"]
				return new Response(rqst1);

			default:
				return env.ASSETS.fetch(request);
		}
	},
} satisfies ExportedHandler<Env>;
