'use client';

import { useState } from 'react';
import { AcademicCapIcon, BuildingLibraryIcon, PaperAirplaneIcon, CakeIcon, GlobeAltIcon } from '@heroicons/react/24/outline';
import type { Favorite } from '@/lib/favorites';

const categories = {
  clubs: { filterLabel: 'Flying Clubs', cardLabel: 'Flying Club', Icon: PaperAirplaneIcon },
  cfis: { filterLabel: 'CFIs', cardLabel: 'Flight Instructor', Icon: AcademicCapIcon },
  museums: { filterLabel: 'Museums', cardLabel: 'Aviation Museum', Icon: BuildingLibraryIcon },
  restaurants: { filterLabel: 'Airport Restaurants', cardLabel: 'Airport Restaurant', Icon: CakeIcon },
  websites: { filterLabel: 'Websites', cardLabel: 'Website', Icon: GlobeAltIcon },
} satisfies Record<Favorite['favorite_type'], { filterLabel: string; cardLabel: string; Icon: typeof AcademicCapIcon }>;

type Category = keyof typeof categories;

const filters: { category: Category | 'all'; label: string }[] = [{ category: 'all', label: 'All favorites' }];
for (const category of Object.keys(categories) as Category[]) {
  filters.push({ category, label: categories[category].filterLabel });
}

export default function FavoriteListings({ favorites, failed }: { favorites: Favorite[]; failed: boolean }) {
  const [selected, setSelected] = useState<Category | 'all'>('all');
  const visibleFavorites = selected === 'all' ? favorites : favorites.filter(favorite => favorite.favorite_type === selected);

  return (
    <section id='favorites-picks' aria-labelledby='favorites-heading' className='px-6 py-8 md:px-12 md:py-10'>
      <div className='mx-auto max-w-6xl'>
        <h2 id='favorites-heading' className='text-2xl font-bold tracking-tight md:text-3xl'>Browse our favorites</h2>

        {favorites.length > 0 && <div role='group' aria-label='Filter favorites by category' className='my-4 flex flex-wrap gap-2'>
          {filters.map(({ category, label }) => (
            <button
              key={category}
              type='button'
              aria-pressed={selected === category}
              onClick={() => setSelected(category)}
              className='min-h-11 rounded-md border border-slate-200 bg-white px-3 py-1.5 text-sm font-semibold text-slate-700 hover:border-blue-300 hover:text-blue-700 aria-pressed:border-blue-700 aria-pressed:bg-blue-700 aria-pressed:text-white md:min-h-9'
            >
              {label}
            </button>
          ))}
        </div>}

        {visibleFavorites.length > 0 && <p role='status' className='sr-only'>
          {visibleFavorites.length} {visibleFavorites.length === 1 ? 'favorite' : 'favorites'} shown
        </p>}

        {visibleFavorites.length === 0 && (
          <p role='status' className='mt-4 rounded-xl border border-slate-200 bg-white p-4 text-sm text-slate-700'>
            {failed ? 'Favorites are temporarily unavailable.' : favorites.length === 0 ? 'No favorites have been added yet.' : 'No favorites in this category yet.'}
          </p>
        )}

        <div className='grid gap-3 sm:grid-cols-2'>
          {visibleFavorites.map(({ id, favorite_type, name, airport, city, state, url, why_we_love_it }) => {
            const { Icon, cardLabel } = categories[favorite_type];

            return (
              <article key={id} className='rounded-xl border border-slate-200 bg-white p-4 md:px-5'>
                <div className='mb-2 flex items-center gap-2.5 text-blue-800'>
                  <span className='grid size-8 place-items-center rounded-lg bg-blue-50'>
                    <Icon aria-hidden='true' className='size-4' />
                  </span>
                  <span className='text-xs font-bold tracking-wide uppercase'>{cardLabel}</span>
                </div>
                <h3 className='text-xl font-bold tracking-tight'>{name}</h3>
                {favorite_type !== 'websites' && (
                  <p className='mt-2 flex flex-wrap items-center gap-2 text-sm text-slate-600'>
                    {airport && <span className='rounded-sm bg-slate-100 px-1.5 py-0.5 font-mono text-xs font-bold text-slate-800'>{airport}</span>}
                    {`${city}, ${state}`}
                  </p>
                )}
                <p className='mt-3 border-t border-slate-100 pt-2.5 text-sm leading-relaxed text-slate-600'>
                  <strong className='block text-slate-900'>Why we love it</strong>
                  {why_we_love_it}
                </p>
                {url && (
                  <a href={url} target='_blank' rel='noopener noreferrer' className='mt-3 inline-flex gap-1.5 rounded-sm text-sm font-semibold text-blue-700 underline-offset-4 hover:underline'>
                    {favorite_type === 'websites' ? 'Visit website' : 'Visit website or social profile'}<span className='sr-only'> for {name} (opens in a new tab)</span> <span aria-hidden='true'>↗</span>
                  </a>
                )}
              </article>
            );
          })}
        </div>
      </div>
    </section>
  );
}
