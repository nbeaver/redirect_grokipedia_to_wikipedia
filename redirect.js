const url = new URL(window.location)
if (url.hostname == "grokipedia.com") {
  url.hostname = "en.wikipedia.org";
  url.pathname = url.pathname.replace("/page", "/wiki");
  window.location.href = url.href;
} else {
  console.warning(`not grokipedia.com: '${url.hostname}'`);
}
