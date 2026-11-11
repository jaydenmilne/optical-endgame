// Filing text is collapsed by default. When a link or search result points at
// a heading inside it, open it and scroll to the heading.
(function () {
  function revealTarget() {
    var id = decodeURIComponent(window.location.hash.slice(1));
    var target = id && document.getElementById(id);
    var details = target && target.closest("details.filing-text");
    if (!details || details.open) return;
    details.open = true;
    target.scrollIntoView();
  }

  document.addEventListener("DOMContentLoaded", revealTarget);
  window.addEventListener("hashchange", revealTarget);
})();
