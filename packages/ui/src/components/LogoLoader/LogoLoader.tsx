import styles from './loading-anim.module.css'

const LogoLoader = () => (
  <div className="w-full h-full flex flex-col items-center justify-center">
    <div>
      <svg
        width="60"
        height="62"
        viewBox="0 0 60 62"
        fill="none"
        xmlns="http://www.w3.org/2000/svg"
        className={styles['loading']}
      >
        <path
          d="M22.83 8.25a7.15 7.15 0 1 0 14.3 0a7.15 7.15 0 1 0 -14.3 0ZM25.03 19.25h9.9a2.2 2.2 0 0 1 2.2 2.2v22.55h-14.3v-22.55a2.2 2.2 0 0 1 2.2 -2.2ZM6.6 47.3h46.75a3.3 3.3 0 0 1 3.3 3.3v5.5a3.3 3.3 0 0 1 -3.3 3.3h-46.75a3.3 3.3 0 0 1 -3.3 -3.3v-5.5a3.3 3.3 0 0 1 3.3 -3.3Z"
          stroke="hsl(var(--brand-default))"
          strokeWidth={2}
          strokeLinecap="round"
        />
      </svg>
    </div>
  </div>
)

export default LogoLoader
