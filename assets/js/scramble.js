const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)');
const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@#%*+';
document.querySelectorAll('.links a').forEach(link => {
  const text = link.querySelector('span');
  const original = text.textContent;
  let frame;
  function reset() {
    cancelAnimationFrame(frame);
    text.textContent = original;
  }
  function scramble() {
    reset();
    if (reducedMotion.matches) return;
    const start = performance.now();
    let last = -1;
    function animate(now) {
      const progress = Math.min((now - start) / 420, 1);
      const tick = Math.floor((now - start) / 45);
      if (tick !== last) {
        last = tick;
        text.textContent = [...original].map((c, i) =>
          i < progress * original.length ? c : characters[Math.floor(Math.random() * characters.length)]
        ).join('');
      }
      if (progress < 1) frame = requestAnimationFrame(animate);
      else reset();
    }
    frame = requestAnimationFrame(animate);
  }
  link.addEventListener('pointerenter', scramble);
  link.addEventListener('pointerleave', reset);
  link.addEventListener('focus', scramble);
  link.addEventListener('blur', reset);
});

