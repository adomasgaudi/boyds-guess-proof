/* @ds-bundle: {"format":4,"namespace":"MathsVideo","components":[]} */
/* Helpers shared by the component previews: read timing tokens, run a step timeline, add a replay button. */
window.MathsVideo = (function () {
  function ms(name, fallback) {
    var v = getComputedStyle(document.documentElement).getPropertyValue('--' + name).trim();
    if (!v) return fallback;
    if (/ms$/.test(v)) return parseFloat(v);
    if (/s$/.test(v)) return parseFloat(v) * 1000;
    return parseFloat(v) || fallback;
  }
  var reduced = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  /* steps: [[waitBeforeMs, fn], ...]. Runs once; reset() is called before a replay. */
  function timeline(stage, steps, reset) {
    var timers = [];
    function run() {
      timers.forEach(clearTimeout); timers = [];
      if (reset) reset();
      if (reduced) { steps.forEach(function (s) { s[1](); }); return; }
      var t = 0;
      steps.forEach(function (s) { t += s[0]; timers.push(setTimeout(s[1], t)); });
    }
    var b = document.createElement('button');
    b.className = 'mv-replay'; b.type = 'button'; b.textContent = 'Replay';
    b.addEventListener('click', run);
    stage.appendChild(b);
    run();
    return run;
  }
  function show(el) { if (typeof el === 'string') el = document.querySelectorAll(el); (el.length !== undefined ? Array.prototype.slice.call(el) : [el]).forEach(function (e) { e.classList.remove('mv-hide', 'mv-dim'); e.classList.add('mv-show'); }); }
  function hide(el) { if (typeof el === 'string') el = document.querySelectorAll(el); (el.length !== undefined ? Array.prototype.slice.call(el) : [el]).forEach(function (e) { e.classList.remove('mv-show', 'mv-dim'); e.classList.add('mv-hide'); }); }
  function dim(el) { if (typeof el === 'string') el = document.querySelectorAll(el); (el.length !== undefined ? Array.prototype.slice.call(el) : [el]).forEach(function (e) { e.classList.remove('mv-hide', 'mv-show'); e.classList.add('mv-dim'); }); }
  return { ms: ms, timeline: timeline, show: show, hide: hide, dim: dim, reduced: reduced };
})();
