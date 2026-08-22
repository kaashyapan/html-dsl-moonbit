import {convert_html} from "../html_dsl_converter/_build/js/release/build/html_dsl_converter.js"

export default {
	async fetch(request, env, ctx): Promise<Response> {
		const url = new URL(request.url);
		const base_path = env.BASEPATH ?? '';
		const html_plh = `Html`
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
					    <meta name="keywords" content="HTML DSL to MoonBit" />
					    <link rel="stylesheet" href="${base_path}/app.css" />
					</head>

					<body class="h-screen bg-background text-foreground flex flex-col overflow-hidden">

					    <div class="flex-1 flex flex-col px-4 py-4 sm:py-6 min-h-0">

					        <!-- Header -->
					        <div class="mb-4 text-center shrink-0">
					            <h1 class="flex gap-2 items-center justify-center text-3xl sm:text-4xl font-semibold tracking-tight">
												<span>Html</span>
												<svg width="24" height="24"  viewBox="0 0 24 24"  fill="none"  xmlns="http://www.w3.org/2000/svg">
												  <path
												    d="M15.0378 6.34317L13.6269 7.76069L16.8972 11.0157L3.29211 11.0293L3.29413 13.0293L16.8619 13.0157L13.6467 16.2459L15.0643 17.6568L20.7079 11.9868L15.0378 6.34317Z"
												    fill="currentColor"
												  />
												</svg>
												<span>MoonBit</span>
											</h1>
											<div class="w-full flex flex-row gap-4 justify-center text-primary">
									      <a href="https://mooncakes.io/docs/kaashyapan/html_dsl_converter" class="text-muted-foreground mt-1 text-sm">
													Mooncakes
									      </a>
									      <a href="https://github.com/kaashyapan/html-dsl-moonbit" class="text-muted-foreground mt-1 text-sm">
													Github
									      </a>
											</div>
					        </div>

					        <!-- Textarea Grid -->
					        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 sm:gap-6 flex-1 min-h-0">

					            <!-- Card 1 -->
					            <form id="html-form" class="relative w-full flex flex-col min-h-0">
					                <div class="p-4 sm:p-5 flex flex-col flex-1 min-h-0">
					                    <textarea id="text-html" required class="textarea w-full flex-1 text-left  min-h-0 resize-none font-mono border-0 focus:outline-none focus:ring-0 focus:border-transparent" placeholder="${html_plh}"></textarea>
					                </div>
					                <button type="submit" class="absolute right-0 top-0 m-4 md:m-8 z-50">
														<i class="gg-arrow-right-o"></i>
					                </button>
					            </form>

					            <!-- Card 2 -->
					            <form id="moonbit-form" class="relative w-full flex flex-col min-h-0">
					                <div class="p-4 sm:p-5 flex flex-col flex-1 min-h-0">
					                    <textarea id="text-moonbit" class="textarea w-full flex-1 min-h-0 resize-none font-mono border-0 focus:outline-none focus:ring-0 focus:border-transparent" placeholder="${moonbit_plh}"></textarea>
					                </div>
					                <button type="submit" class="absolute right-0 top-0 m-4 md:m-8 z-50">
														<i class="gg-copy"></i>
					                </button>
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
