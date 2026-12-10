import Image from 'next/image';
import Link from 'next/link';
import MobileNavigation from '@/components/MobileNavigation';
import { getAssetUrl } from '@/lib/assets';

export default function Header({ currentPage }: { currentPage: string }) {
  return (
    <header className='relative z-20 bg-slate-950 px-6 py-5 text-white'>
      <div className='mx-auto flex max-w-6xl items-center justify-between gap-6'>
        <Link href='/' aria-label='Outside the Cockpit home'>
          <Image src={getAssetUrl('images/OTCLogoWhite.svg')} alt='Outside the Cockpit' width={64} height={64} />
        </Link>
        <Link href='/' className='hidden rounded-md text-sm font-semibold text-white/90 hover:text-white md:flex'>
          ← Back to Home
        </Link>
        <MobileNavigation currentPage={currentPage} />
      </div>
    </header>
  );
}
