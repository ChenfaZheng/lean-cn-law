/* lean-cn-law Editorial Interactions
   - Reading progress hairline
   - Silky brand balance-scale settle animation on initial view
   - Pneuma (芒) / Ousia (荒) light/dark reading theme toggle
   - Active section highlight in sticky TOC
   - Quiet Fontaine jurisprudence epigraph cycle in footer */

(function () {
  var root = document.documentElement;
  var THEME_KEY = "lean-cn-law-arkhe";

  function applyTheme(mode) {
    if (mode === "ousia") {
      root.setAttribute("data-theme", "ousia");
    } else {
      root.removeAttribute("data-theme");
    }
    var btn = document.getElementById("themeToggle");
    if (btn) {
      var label = btn.querySelector(".arkhe-label");
      if (label) {
        label.textContent = mode === "ousia" ? "荒" : "芒";
      }
      btn.setAttribute(
        "aria-label",
        mode === "ousia" ? "切换为日间浅色阅读（芒）" : "切换为夜间深蓝阅读（荒）"
      );
    }
  }

  var saved = null;
  try {
    saved = localStorage.getItem(THEME_KEY);
  } catch (e) {}
  if (saved === "ousia" || saved === "pneuma") {
    applyTheme(saved);
  }

  document.addEventListener("DOMContentLoaded", function () {
    applyTheme(root.getAttribute("data-theme") === "ousia" ? "ousia" : "pneuma");

    var toggle = document.getElementById("themeToggle");
    if (toggle) {
      toggle.addEventListener("click", function () {
        var next = root.getAttribute("data-theme") === "ousia" ? "pneuma" : "ousia";
        applyTheme(next);
        try {
          localStorage.setItem(THEME_KEY, next);
        } catch (e) {}
      });
    }

    // Gentle initial equilibrium settle for the scale emblem
    var brand = document.querySelector(".brand-link");
    if (brand) {
      brand.classList.add("is-settling");
      window.setTimeout(function () {
        brand.classList.remove("is-settling");
      }, 950);
    }

    // Reading progress bar
    var bar = document.getElementById("progressBar");
    function updateProgress() {
      if (!bar) return;
      var max = document.documentElement.scrollHeight - window.innerHeight;
      var pct = max > 0 ? Math.min(100, Math.max(0, (window.scrollY / max) * 100)) : 0;
      bar.style.width = pct.toFixed(1) + "%";
    }
    window.addEventListener("scroll", updateProgress, { passive: true });
    window.addEventListener("resize", updateProgress, { passive: true });
    updateProgress();

    // Sticky TOC scrollspy
    var tocLinks = Array.prototype.slice.call(document.querySelectorAll(".toc-list a[href^='#']"));
    if (tocLinks.length > 0 && "IntersectionObserver" in window) {
      var sections = tocLinks
        .map(function (a) {
          var id = a.getAttribute("href").slice(1);
          return { link: a, el: document.getElementById(id) };
        })
        .filter(function (item) {
          return item.el !== null;
        });

      var observer = new IntersectionObserver(
        function (entries) {
          entries.forEach(function (entry) {
            if (entry.isIntersecting) {
              tocLinks.forEach(function (l) {
                l.classList.remove("is-active");
              });
              var match = sections.find(function (s) {
                return s.el === entry.target;
              });
              if (match) match.link.classList.add("is-active");
            }
          });
        },
        { rootMargin: "-18% 0px -70% 0px", threshold: 0 }
      );

      sections.forEach(function (item) {
        observer.observe(item.el);
      });
    }

    // Quiet Fontaine jurisprudence epigraph easter egg (Neuvillette & Furina nod)
    var epigraphBtn = document.getElementById("epigraphTrigger");
    if (epigraphBtn) {
      var epigraphText = epigraphBtn.querySelector(".epigraph-text");
      var lines = [
        "水之流转，法之衡平。",
        "裁量归于人心，尺规归于明证。",
        "公正如清泉，必经澄滤而后见底。",
        "漫长幕帷之下，唯有确凿之理不移。"
      ];
      var idx = 0;
      epigraphBtn.addEventListener("click", function () {
        idx = (idx + 1) % lines.length;
        epigraphBtn.classList.add("is-rippling");
        if (epigraphText) epigraphText.classList.add("is-fading");
        window.setTimeout(function () {
          if (epigraphText) {
            epigraphText.textContent = lines[idx];
            epigraphText.classList.remove("is-fading");
          }
        }, 220);
        window.setTimeout(function () {
          epigraphBtn.classList.remove("is-rippling");
        }, 620);
      });
    }
  });
})();
