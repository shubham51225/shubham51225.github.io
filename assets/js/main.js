import "./scramble.js";

document.getElementById('year').textContent = new Date().getFullYear();

// Copy email address

{
  const copyButton = document.getElementById("copy-email");

  if (copyButton) {
    const label = copyButton.querySelector("span");
    let resetTimer;

    copyButton.addEventListener("click", async () => {
      clearTimeout(resetTimer);

      try {
        await navigator.clipboard.writeText(
          "ssingh2598@outlook.com"
        );

        label.textContent = "[copied]";
      } catch {
        label.textContent = "[failed]";
      }

      resetTimer = setTimeout(() => {
        label.textContent = "[copy]";
      }, 2000);
    });
  }
}