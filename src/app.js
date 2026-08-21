import './app.css';

document.addEventListener("DOMContentLoaded", () => {
	const html_form = document.getElementById("html-form");
	const moonbit_form = document.getElementById("moonbit-form");
	const text_moon = document.getElementById("text-moonbit")
	const text_html = document.getElementById("text-html")

	html_form.addEventListener("submit", async (e) => {
		e.preventDefault();
		e.stopPropagation();
		if (!text_html) return;

  	const response = await fetch("/convert", {
			    method: 'POST',
			    headers: { 'Content-Type': 'text/plain' },
  		    body: text_html.value
 	  });
		if (!response.ok) {
		   text_moon.value = "Fatal error"
		}

		const responseText = await response.text();
    text_moon.value = responseText
	})


	moonbit_form.addEventListener("submit", (e) => {
		e.preventDefault();
		e.stopPropagation();
		if (!text_moon) return;
		navigator.clipboard.writeText(text_moon.value)
	})

});
