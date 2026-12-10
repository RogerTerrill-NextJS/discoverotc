import Link from 'next/link';

export const siteLinks = [
  { label: 'Home', href: '/#home' },
  { label: 'The Patch Wall', href: '/patch-wall' },
  { label: 'Favorites', href: '/favorites' },
  { label: 'Work With Us', href: '/#work-with-us' },
  { label: 'YouTube', href: 'https://www.youtube.com/@outsidethecockpit' },
  { label: 'Instagram', href: 'https://www.instagram.com/outsidethecockpit/' },
  { label: 'Patreon', href: 'https://www.patreon.com/c/OutsideTheCockpit' },
  { label: 'Store', href: 'https://shop.discoverotc.com/' },
];

export default function SiteNavigation() {
  return (
    <nav aria-label='Main navigation' className='hidden flex-wrap items-center justify-end gap-x-3 gap-y-2 text-xs font-semibold md:flex lg:gap-x-6 lg:text-sm'>
      {siteLinks.map(({ label, href }) => {
        const external = href.startsWith('https://');

        return (
          <Link
            key={href}
            href={href}
            target={external ? '_blank' : undefined}
            rel={external ? 'noopener noreferrer' : undefined}
            className='whitespace-nowrap hover:underline hover:underline-offset-4'
          >
            {label}{external && <span className='sr-only'> (opens in a new tab)</span>}
          </Link>
        );
      })}
    </nav>
  );
}
