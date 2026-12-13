import type { Metadata } from 'next';
import Image from 'next/image';
import Footer from '@/components/Footer';
import Header from '@/components/Header';
import { getFavorites } from '@/lib/favorites';
import FavoriteListings from './FavoriteListings';
import heroImage from './favorites-hero.jpg';

export const dynamic = 'force-dynamic';

export const metadata: Metadata = {
  title: 'Our Favorites | Outside the Cockpit',
  description: 'Browse Outside the Cockpit’s favorite flying clubs, flight instructors, aviation museums, airport restaurants, and websites.',
};

export default async function FavoritesPage() {
  const { favorites, failed } = await getFavorites();

  return (
    <div className='min-h-screen bg-slate-50 text-slate-950'>
      <Header currentPage='/favorites' />

      <main>
        <section aria-labelledby='favorites-title' className='relative isolate flex min-h-100 items-start overflow-hidden bg-slate-950 px-6 py-10 text-white md:min-h-[max(24rem,22vw)] md:items-center md:px-12 md:py-12'>
          <div className='absolute inset-x-0 top-32 bottom-0 -z-20 md:inset-0'>
            <Image
              src={heroImage}
              alt=''
              fill
              preload
              sizes='100vw'
              className='object-cover object-[center_60%]'
            />
          </div>
          <div aria-hidden='true' className='absolute inset-0 -z-10 bg-linear-to-b from-slate-950 from-34% via-slate-950/80 via-54% to-slate-950/5 md:bg-linear-to-r md:from-slate-950/95 md:from-0% md:via-slate-950/60 md:via-50% md:to-slate-950/10' />
          <div className='mx-auto w-full max-w-6xl'>
            <h1 id='favorites-title' className='text-5xl font-bold tracking-tight md:text-7xl'>Our Favorites</h1>
            <p className='mt-4 max-w-sm text-base leading-relaxed text-blue-50 md:text-lg'>
              Flying clubs, flight instructors, aviation museums, airport restaurants, and websites we’d send a friend to.
            </p>
            <a href='#favorites-picks' className='mt-6 inline-flex min-h-11 items-center gap-3 rounded-md bg-blue-600 px-4 py-2 text-sm font-bold hover:bg-blue-700 focus-visible:outline-white'>
              Explore our picks <span aria-hidden='true'>↓</span>
            </a>
          </div>
        </section>

        <FavoriteListings favorites={favorites} failed={failed} />
      </main>

      <Footer />
    </div>
  );
}
