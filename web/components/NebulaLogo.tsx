import Image from "next/image";

export function NebulaLogo({ size, alt = "", className }: {
  size: number;
  alt?: string;
  className?: string;
}) {
  return (
    <picture className={className}>
      <source media="(prefers-color-scheme: dark)" srcSet="/nebula-black.svg" />
      <Image src="/nebula-white.svg" alt={alt} width={size} height={size} unoptimized />
    </picture>
  );
}
