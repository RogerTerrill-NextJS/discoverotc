import 'server-only';
import { createSupabaseReadonlyClient } from '@/lib/supabaseReadOnly';

export type Favorite = {
  id: string;
  favorite_type: 'clubs' | 'cfis' | 'museums' | 'restaurants' | 'websites';
  name: string;
  airport: string | null;
  city: string | null;
  state: string | null;
  url: string | null;
  why_we_love_it: string;
};

export async function getFavorites(): Promise<{ favorites: Favorite[]; failed: boolean }> {
  try {
    const supabase = createSupabaseReadonlyClient();
    const favorites: Favorite[] = [];
    const pageSize = 500;
    const signal = AbortSignal.timeout(10_000);

    for (let offset = 0; ; offset += pageSize) {
      const { data, error } = await supabase
        .from('favorites')
        .select('id, favorite_type, name, airport, city, state, url, why_we_love_it')
        .eq('active', true)
        .order('created_at', { ascending: true })
        .order('id', { ascending: true })
        .range(offset, offset + pageSize - 1)
        .abortSignal(signal)
        .overrideTypes<Favorite[], { merge: false }>();

      if (error) throw error;
      favorites.push(...data);
      if (data.length < pageSize) return { favorites, failed: false };
    }
  } catch (error) {
    console.error('Unable to load favorites:', error);
    return { favorites: [], failed: true };
  }
}
