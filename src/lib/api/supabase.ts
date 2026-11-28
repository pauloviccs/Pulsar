import { createClient, type SupabaseClient } from '@supabase/supabase-js';

const DEFAULT_SUPABASE_URL = 'https://imhktwwrbmtbokrjmvwz.supabase.co';
const DEFAULT_SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImltaGt0d3dyYm10Ym9rcmptdnd6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODkwNDYwNDAsImV4cCI6MjEwNDYyMjA0MH0.Gh0GF75kmaYkqYh4rgYn1HKNoVgwARhhfLBkubD_nH0';

const DEAD_PROJECT_REFS = ['qbkilavbwtkqtdsmqaxk'];

function isInvalidOrDeadUrl(url: string): boolean {
  if (!url) return true;
  return DEAD_PROJECT_REFS.some(ref => url.includes(ref));
}

// Obter credenciais de variáveis de ambiente, localStorage ou valores padrão do projeto
export function getSupabaseCredentials(): { url: string; anonKey: string } {
  const rawEnvUrl = import.meta.env.VITE_SUPABASE_URL || '';
  const rawEnvKey = import.meta.env.VITE_SUPABASE_ANON_KEY || '';
  const envUrl = isInvalidOrDeadUrl(rawEnvUrl) ? '' : rawEnvUrl;
  const envKey = isInvalidOrDeadUrl(rawEnvUrl) ? '' : rawEnvKey;

  let localUrl = '';
  let localKey = '';

  if (typeof window !== 'undefined') {
    try {
      const storedUrl = localStorage.getItem('pulsar_supabase_url') || '';
      const storedKey = localStorage.getItem('pulsar_supabase_anon_key') || '';
      if (storedUrl && isInvalidOrDeadUrl(storedUrl)) {
        localStorage.removeItem('pulsar_supabase_url');
        localStorage.removeItem('pulsar_supabase_anon_key');
      } else {
        localUrl = storedUrl;
        localKey = storedKey;
      }
    } catch {}
  }

  return {
    url: localUrl || envUrl || DEFAULT_SUPABASE_URL,
    anonKey: localKey || envKey || DEFAULT_SUPABASE_ANON_KEY
  };
}

export function saveSupabaseCredentials(url: string, anonKey: string): void {
  if (typeof window !== 'undefined') {
    try {
      localStorage.setItem('pulsar_supabase_url', url.trim());
      localStorage.setItem('pulsar_supabase_anon_key', anonKey.trim());
    } catch {}
  }
}

let supabaseInstance: SupabaseClient | null = null;

export function getSupabase(): SupabaseClient | null {
  const { url, anonKey } = getSupabaseCredentials();
  if (!url || !anonKey) {
    return null;
  }

  if (!supabaseInstance) {
    try {
      supabaseInstance = createClient(url, anonKey, {
        auth: {
          persistSession: true,
          autoRefreshToken: true,
          detectSessionInUrl: false
        }
      });
    } catch (err) {
      console.warn('[Pulsar Supabase] Erro ao inicializar cliente:', err);
      return null;
    }
  }

  return supabaseInstance;
}

export function isSupabaseReady(): boolean {
  return getSupabase() !== null;
}
