(() => {
  "use strict";

  const players = [];

  const fmt = (s) => {
    s = Math.max(0, Math.floor(s || 0));
    return `${Math.floor(s / 60)}:${String(s % 60).padStart(2, "0")}`;
  };

  function init(root) {
    const audio = root.querySelector("audio");
    const btn = root.querySelector(".ma-play");
    const wave = root.querySelector(".ma-wave");
    const cur = root.querySelector(".ma-cur");
    const dur = root.querySelector(".ma-dur");
    const err = root.querySelector(".ma-error");
    if (!audio || !btn || !wave) return;

    const title = btn.getAttribute("aria-label").replace(/^Reproducir: /, "");
    let pending = null;

    const total = () =>
      Number.isFinite(audio.duration) && audio.duration > 0
        ? audio.duration
        : parseFloat(root.dataset.duration) || 0;

    const paint = (t) => {
      const d = total();
      const ratio = d > 0 ? Math.min(1, t / d) : 0;
      root.style.setProperty("--ma-p", `${(ratio * 100).toFixed(2)}%`);
      cur.textContent = fmt(t);
      wave.setAttribute("aria-valuenow", String(Math.floor(t)));
      wave.setAttribute("aria-valuetext", `${fmt(t)} de ${fmt(d)}`);
    };

    const seek = (t) => {
      const d = total();
      if (d <= 0) return;
      t = Math.min(Math.max(0, t), d);
      if (audio.readyState >= 1) audio.currentTime = t;
      else pending = t;
      paint(t);
    };

    const toggle = () => {
      if (audio.paused) {
        players.forEach((p) => p !== audio && p.pause());
        if (audio.readyState === 0) audio.load();
        audio.play().catch(() => {});
      } else {
        audio.pause();
      }
    };

    audio.removeAttribute("controls");
    root.classList.add("ma-ready");
    players.push(audio);

    btn.addEventListener("click", toggle);

    audio.addEventListener("loadedmetadata", () => {
      if (dur) dur.textContent = fmt(total());
      wave.setAttribute("aria-valuemax", String(Math.floor(total())));
      if (pending !== null) {
        audio.currentTime = pending;
        pending = null;
      }
    });
    audio.addEventListener("play", () => {
      root.classList.add("is-playing");
      btn.setAttribute("aria-label", `Pausar: ${title}`);
    });
    audio.addEventListener("pause", () => {
      root.classList.remove("is-playing");
      btn.setAttribute("aria-label", `Reproducir: ${title}`);
    });
    audio.addEventListener("timeupdate", () => paint(audio.currentTime));
    audio.addEventListener("ended", () => paint(0));
    audio.addEventListener("error", () => {
      root.classList.add("ma-failed");
      if (err) err.hidden = false;
    });

    wave.addEventListener("click", (e) => {
      const r = wave.getBoundingClientRect();
      seek(((e.clientX - r.left) / r.width) * total());
    });
    wave.addEventListener("keydown", (e) => {
      const t = pending ?? audio.currentTime;
      const steps = {
        ArrowLeft: -5, ArrowDown: -5, ArrowRight: 5, ArrowUp: 5,
        PageDown: -30, PageUp: 30,
      };
      if (e.key in steps) seek(t + steps[e.key]);
      else if (e.key === "Home") seek(0);
      else if (e.key === "End") seek(total());
      else if (e.key === " " || e.key === "Enter") toggle();
      else return;
      e.preventDefault();
    });
  }

  const start = () => document.querySelectorAll(".ma-player").forEach(init);
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", start);
  else start();
})();
