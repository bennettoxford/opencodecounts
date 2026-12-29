<!-- The home page of the website shows the Shiny app, which is hosted on Posit Connect Cloud. -->

<div class="shiny-app-frame">
<iframe id="shiny-app" title="OpenCodeCounts app"></iframe>
</div>

<script>
  const appOrigin = "https://milanwiedemann-opencodecounts.share.connect.posit.cloud";

  // Pass URL parameters on to the app, e.g. ?dataset=icd10&codes=F411
  document.getElementById("shiny-app").src =
    appOrigin + "/" + window.location.search;

  // Show the app's selection in the address bar, so the link can be shared.
  // The local preview (`just docs-serve`) and the navbar links on the live
  // site open index.html. It is dropped so shared links start with "/?".
  window.addEventListener("message", function (event) {
    if (event.origin !== appOrigin) return;
    if (!event.data || event.data.type !== "opencodecounts-url-query") return;
    const path = window.location.pathname.replace(/index\.html$/, "");
    history.replaceState(null, "", path + event.data.query);
  });

  // The navbar is taller on narrow screens. An open mobile menu is skipped so
  // that it covers the app instead of pushing it down.
  function placeAppBelowNavbar() {
    if (document.getElementById("navbar").classList.contains("show")) return;
    document.querySelector(".shiny-app-frame").style.top =
      document.querySelector("nav.navbar").offsetHeight + "px";
  }
  placeAppBelowNavbar();
  window.addEventListener("load", placeAppBelowNavbar);
  window.addEventListener("resize", placeAppBelowNavbar);
</script>
