// ==UserScript==
// @name         Global Clear Theme
// @match        *://*/*
// @run-at       document-start
// @grant        none
// ==/UserScript==

(function() {
    'use strict';
    const css = `
        @font-face {
          font-family: "MyIosevkaTerm";
          src: local("Iosevka-Term"), local("Iosevka Term");
        }
        * {
          font-family: "MyIosevkaTerm", monospace !important;
          border-radius: 0px !important;
          font-stretch: normal !important;
          font-synthesis: none !important;
          -webkit-font-smoothing: antialiased !important;
        }
        button, input, textarea, select, img, card, div, a, span {
          border-radius: 0px !important;
        }
        html, body {
          background-color: #191919 !important;
          color: #b8b8b8 !important;
        }
        ::-webkit-scrollbar {
          width: 8px !important;
          height: 8px !important;
          background-color: #191919 !important;
        }
        ::-webkit-scrollbar-thumb {
          background-color: #3d3d3d !important;
          border-radius: 0px !important;
        }
        ::-webkit-scrollbar-thumb:hover {
          background-color: #5e5e5e !important;
        }
    `;
    
    const style = document.createElement('style');
    style.textContent = css;
    document.documentElement.appendChild(style);
})();
