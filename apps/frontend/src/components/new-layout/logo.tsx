'use client';

// Aleida: solen i stället för Postiz logga (varumärket får inte användas).
export const Logo = () => {
  return (
    <svg
      xmlns="http://www.w3.org/2000/svg"
      width="60"
      height="60"
      viewBox="-6 -6 36 36"
      className="mt-[8px] min-w-[60px] min-h-[60px]"
    >
      <circle cx="12" cy="12" r="4.6" fill="currentColor" /><g stroke="currentColor" strokeWidth="1.6" strokeLinecap="round" fill="none"><path d="M12 1.6v3.6M12 18.8v3.6M1.6 12h3.6M18.8 12h3.6M4.65 4.65l2.55 2.55M16.8 16.8l2.55 2.55M4.65 19.35l2.55-2.55M16.8 7.2l2.55-2.55" /></g><g stroke="currentColor" strokeWidth="1" strokeLinecap="round" fill="none"><path d="M8.02 2.4l.95 2.3M15.03 19.3l.95 2.3M2.4 15.98l2.3-.95M19.3 8.97l2.3-.95M2.4 8.02l2.3.95M19.3 15.03l2.3.95M8.02 21.6l.95-2.3M15.03 4.7l.95-2.3" /></g>
    </svg>
  );
};
