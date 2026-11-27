/** @type {import('tailwindcss').Config} */
export default {
  content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
  theme: {
    extend: {
      fontFamily: {
        sans: ["Nunito", "Segoe UI", "Arial", "sans-serif"],
      },
      colors: {
        cream: "#FFFDF7",
        ink: "#24334B",
        muted: "#52627B",
        brand: {
          50: "#EEFBF5",
          100: "#D5F5E6",
          200: "#AFE8CE",
          500: "#248563",
          600: "#176B4E",
          700: "#10533C",
        },
        pastel: {
          pink: "#FCE4EC",
          peach: "#FFE7D3",
          yellow: "#FFF3BF",
          mint: "#DCF6E8",
          sky: "#E0F2FE",
          lavender: "#EDE9FE",
        },
        finger: {
          "left-pinky": "rgb(var(--finger-left-pinky) / <alpha-value>)",
          "left-ring": "rgb(var(--finger-left-ring) / <alpha-value>)",
          "left-middle": "rgb(var(--finger-left-middle) / <alpha-value>)",
          "left-index": "rgb(var(--finger-left-index) / <alpha-value>)",
          thumb: "rgb(var(--finger-thumb) / <alpha-value>)",
          "right-index": "rgb(var(--finger-right-index) / <alpha-value>)",
          "right-middle": "rgb(var(--finger-right-middle) / <alpha-value>)",
          "right-ring": "rgb(var(--finger-right-ring) / <alpha-value>)",
          "right-pinky": "rgb(var(--finger-right-pinky) / <alpha-value>)",
        },
      },
      boxShadow: {
        card: "0 8px 0 0 #E9E8DF",
        soft: "0 12px 32px -18px rgb(36 51 75 / 0.22)",
      },
      keyframes: {
        float: {
          "0%, 100%": { transform: "translateY(0)" },
          "50%": { transform: "translateY(-6px)" },
        },
        "guide-pulse": {
          "0%, 100%": { transform: "scale(1)" },
          "50%": { transform: "scale(1.035)" },
        },
        "pop-in": {
          from: { opacity: "0", transform: "scale(0.96)" },
          to: { opacity: "1", transform: "scale(1)" },
        },
      },
      animation: {
        float: "float 4s ease-in-out infinite",
        "guide-pulse": "guide-pulse 1.8s ease-in-out infinite",
        "pop-in": "pop-in 180ms ease-out both",
      },
    },
  },
  plugins: [],
};
