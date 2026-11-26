const canvas = document.querySelector('#sky');
const still = document.querySelector('.sky-still');
const assets = new URL('../../vendor/ascii-sky/assets/', import.meta.url).href;
const motion = matchMedia('(prefers-reduced-motion: reduce)');
let mounted;
let generation = 0;

async function start() {
  const current = ++generation;
  mounted?.stop();
  mounted = undefined;
  canvas.removeAttribute('data-ready');
  try {
    const { mountSky, stillSky } = await import('../../vendor/ascii-sky/index.js');
    if (current !== generation) return;
    Object.assign(still.style, stillSky('dark', assets));
    // Let CSS hide the still image when the animated canvas is ready.
    still.style.removeProperty('opacity');
    if (motion.matches) return;
    const sky = mountSky(canvas, { theme: 'dark', assets });
    mounted = sky;
    await sky.ready;
    if (current !== generation) return;
    canvas.setAttribute('data-ready', '');
  } catch (error) {
    if (current === generation) console.warn('ASCII Sky unavailable. Run scripts/setup-sky.sh and serve over HTTP.', error);
  }
}

motion.addEventListener('change', start);
start();
