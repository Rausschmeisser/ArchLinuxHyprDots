const { contextBridge } = require("electron");
const fs = require("fs");
const path = require("path");

contextBridge.exposeInMainWorld("customStyles", {
  load: () => {
    const cssPath = path.join(__dirname, "style.css");
    const css = fs.readFileSync(cssPath, "utf8");

    const style = document.createElement("style");
    style.textContent = css;
    document.head.appendChild(style);
  }
});

// CSS laden, sobald DOM bereit ist
window.addEventListener("DOMContentLoaded", () => {
  window.customStyles.load(__dirname, "style.css");
  console.log("preload wird geladen")
  alert("preload wird geladen")
});
