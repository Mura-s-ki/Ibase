export function LogoSupabase({ className, size = 24 }: { className?: string; size?: number }) {
  return (
    <svg
      xmlns="http://www.w3.org/2000/svg"
      fill="currentColor"
      viewBox="0 0 109 113"
      className={className}
      style={{ width: size, height: size }}
    >
      <path
        fill="url(#supabase_svg__a)"
        d="M12 86h85a6 6 0 0 1 6 6v10a6 6 0 0 1 -6 6h-85a6 6 0 0 1 -6 -6v-10a6 6 0 0 1 6 -6Z"
      ></path>
      <path
        fill="url(#supabase_svg__b)"
        fillOpacity="0.2"
        d="M12 86h85a6 6 0 0 1 6 6v10a6 6 0 0 1 -6 6h-85a6 6 0 0 1 -6 -6v-10a6 6 0 0 1 6 -6Z"
      ></path>
      <path
        fill="#B77FF2"
        d="M41.5 15a13 13 0 1 0 26 0a13 13 0 1 0 -26 0ZM45.5 35h18a4 4 0 0 1 4 4v41h-26v-41a4 4 0 0 1 4 -4Z"
      ></path>
      <defs>
        <linearGradient
          id="supabase_svg__a"
          x1="53.974"
          x2="94.163"
          y1="54.974"
          y2="71.829"
          gradientUnits="userSpaceOnUse"
        >
          <stop stopColor="#7A41AF"></stop>
          <stop offset="1" stopColor="#B77FF2"></stop>
        </linearGradient>
        <linearGradient
          id="supabase_svg__b"
          x1="36.156"
          x2="54.484"
          y1="30.578"
          y2="65.081"
          gradientUnits="userSpaceOnUse"
        >
          <stop></stop>
          <stop offset="1" stopOpacity="0"></stop>
        </linearGradient>
      </defs>
    </svg>
  )
}
