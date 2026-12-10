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
  description: 'Browse Outside the Cockpit’s favorite flying clubs, flight instructors, aviation museums, and airport restaurants.',
};

export default async function FavoritesPage() {
  const { favorites, failed } = await getFavorites();

  return (
    <div className='min-h-screen bg-slate-50 text-slate-950'>
      <Header currentPage='/favorites' />

      <main>
        <section aria-labelledby='favorites-title' className='relative isolate flex min-h-80 items-center overflow-hidden bg-slate-950 px-6 py-12 text-white md:min-h-96 md:px-12'>
          <Image
            src={heroImage}
            alt=''
            fill
            preload
            sizes='100vw'
            className='-z-20 object-cover object-[64%_55%]'
          />
          <div aria-hidden='true' className='absolute inset-0 -z-10 bg-linear-to-r from-slate-950/95 via-slate-950/80 to-slate-950/55 md:via-slate-950/60 md:to-slate-950/10' />
          <div className='mx-auto w-full max-w-6xl'>
            <h1 id='favorites-title' className='text-5xl font-bold tracking-tight md:text-7xl'>Our Favorites</h1>
            <p className='mt-4 max-w-sm text-base leading-relaxed text-blue-50 md:text-lg'>
              Flying clubs, flight instructors, aviation museums, and airport restaurants we’d send a friend to.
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
