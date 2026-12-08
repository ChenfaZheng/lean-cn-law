/* lean-cn-law Editorial Interactions
   - Reading progress hairline
   - Silky brand balance-scale settle animation
   - Pneuma (芒) / Ousia (荒) light/dark reading theme toggle
   - Active section highlight in sticky TOC
   - Quiet Fontaine Easter Egg drawer (Neuvillette & Furina tribute) */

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

    // Scroll-driven header morph: LEAN-CHINA-LAW (top / hover) <-> LEAN-CN-LAW (scrolled)
    var header = document.querySelector(".site-header");
    var bar = document.getElementById("progressBar");
    function onScrollOrResize() {
      var y = window.scrollY || document.documentElement.scrollTop || 0;
      if (header) {
        if (y > 48) {
          header.classList.add("is-compact");
        } else {
          header.classList.remove("is-compact");
        }
      }
      if (bar) {
        var max = document.documentElement.scrollHeight - window.innerHeight;
        var pct = max > 0 ? Math.min(100, Math.max(0, (y / max) * 100)) : 0;
        bar.style.width = pct.toFixed(1) + "%";
      }
    }
    window.addEventListener("scroll", onScrollOrResize, { passive: true });
    window.addEventListener("resize", onScrollOrResize, { passive: true });
    onScrollOrResize();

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

    // Interactive Fontaine Easter Egg (footer star crest reveals Neuvillette & Furina tribute drawer)
    var epigraphBtn = document.getElementById("epigraphTrigger");
    var footer = document.querySelector(".site-footer");
    if (epigraphBtn && footer) {
      var epigraphText = epigraphBtn.querySelector(".epigraph-text");
      var lines = [
        "水之流转，法之衡平。",
        "裁量归于人心，尺规归于明证。",
        "公正如清泉，必经澄滤而后见底。",
        "漫长幕帷之下，唯有确凿之理不移。"
      ];
      var idx = 0;
      var rootPrefix = epigraphBtn.getAttribute("data-root") || "";

      var drawer = document.createElement("div");
      drawer.className = "fontaine-drawer";
      drawer.setAttribute("aria-hidden", "true");
      drawer.innerHTML =
        '<div class="fontaine-panel">' +
        '  <img class="fontaine-art" src="' + rootPrefix + 'figures/easter-egg-reading.jpg" alt="审阅典籍插画" loading="lazy">' +
        '  <div>' +
        '    <div class="fontaine-crest-strip" aria-hidden="true"></div>' +
        '    <p class="fontaine-quote" id="fontaineQuote">“水之流转，法之衡平。”</p>' +
        '    <div class="fontaine-swatches">' +
        '      <span class="swatch-chip"><i class="swatch-dot" style="background:#181830"></i>礼服午夜蓝 #181830</span>' +
        '      <span class="swatch-chip"><i class="swatch-dot" style="background:#1854C0"></i>涌流宝蓝 #1854C0</span>' +
        '      <span class="swatch-chip"><i class="swatch-dot" style="background:#24B4CC"></i>潮音青 #24B4CC</span>' +
        '      <span class="swatch-chip"><i class="swatch-dot" style="background:#B49060"></i>审判庭鎏金 #B49060</span>' +
        '      <span class="swatch-chip"><i class="swatch-dot" style="background:#8A6B9E"></i>紫罗兰眸 #8A6B9E</span>' +
        '    </div>' +
        '    <p class="fontaine-credit">全站配色取样自那维莱特官方立绘与名片「涌流」；页眉「芒 / 荒」昼夜切换与本彩蛋致敬《原神》那维莱特与芙宁娜（非商业致敬展示）。再次点击题记可切换格言。</p>' +
        '  </div>' +
        '</div>';
      footer.appendChild(drawer);

      var quoteEl = drawer.querySelector("#fontaineQuote");
      epigraphBtn.addEventListener("click", function () {
        var wasOpen = drawer.classList.contains("is-open");
        if (!wasOpen) {
          drawer.classList.add("is-open");
          drawer.setAttribute("aria-hidden", "false");
        } else {
          idx = (idx + 1) % lines.length;
        }
        epigraphBtn.classList.add("is-rippling");
        if (epigraphText) epigraphText.classList.add("is-fading");
        window.setTimeout(function () {
          if (epigraphText) {
            epigraphText.textContent = lines[idx];
            epigraphText.classList.remove("is-fading");
          }
          if (quoteEl) {
            quoteEl.textContent = "“" + lines[idx] + "”";
          }
        }, 200);
        window.setTimeout(function () {
          epigraphBtn.classList.remove("is-rippling");
        }, 620);
      });
    }
  });
})();
