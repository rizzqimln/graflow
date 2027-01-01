import { createClient, type SupabaseClient } from '@supabase/supabase-js';
import type { Database } from '../types/database';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL?.trim();
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY?.trim();

function createSafeSupabaseClient(): {
  client: SupabaseClient<Database> | null;
  error: string | null;
} {
  if (!supabaseUrl || !supabaseAnonKey) {
    return {
      client: null,
      error:
        'Supabase environment variables are missing. Copy .env.example to .env, set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY, and restart npm run dev.',
    };
  }

  try {
    const parsed = new URL(supabaseUrl);
    if (parsed.protocol !== 'http:' && parsed.protocol !== 'https:') {
      return {
        client: null,
        error:
          'VITE_SUPABASE_URL must start with http:// or https://. Update your .env file and restart npm run dev.',
      };
    }

    const client = createClient<Database>(supabaseUrl, supabaseAnonKey, {
      auth: {
        persistSession: true,
        autoRefreshToken: true,
        detectSessionInUrl: true,
      },
    });
    return { client, error: null };
  } catch (err) {
    return {
      client: null,
      error:
        err instanceof Error
          ? `Supabase failed to initialize: ${err.message}`
          : 'Supabase failed to initialize. Check VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY in .env.',
    };
  }
}

const initResult = createSafeSupabaseClient();

export const supabase: SupabaseClient<Database> | null = initResult.client;
export const supabaseConfigError: string | null = initResult.error;
export const isSupabaseConfigured = Boolean(supabase);

export function requireSupabaseClient(): SupabaseClient<Database> {
  if (!supabase) {
    throw new Error(
      supabaseConfigError ??
        'Supabase is not configured. Add VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY to your .env file.'
    );
  }
  return supabase;
}
