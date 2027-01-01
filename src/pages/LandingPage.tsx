import { ArrowRight, CheckCircle2, XCircle } from 'lucide-react';
import { Button } from '../components/ui/Button';
import { GlassCard } from '../components/ui/GlassCard';
import { RankBadge } from '../components/ui/RankBadge';

export interface LandingPageProps {
  onStartFree: () => void;
  onLogin: () => void;
}

const TRACKS = [
  {
    level: 'Beginner',
    band: 'A1–A2',
    weight: '1.0×',
    count: 5,
    summary: 'Word order, To Be, Present vs. Past Simple, articles & prepositions.',
  },
  {
    level: 'Intermediate',
    band: 'B1–B2',
    weight: '1.5×',
    count: 5,
    summary: 'Present Perfect, agreement, modals, conditionals & passive voice.',
  },
  {
    level: 'Advanced',
    band: 'C1–C2',
    weight: '2.0×',
    count: 3,
    summary: 'Relative clauses, mixed conditionals, parallel structure & modifiers.',
  },
];

export function LandingPage({ onStartFree, onLogin }: LandingPageProps) {
  return (
    <div className="flex flex-col gap-[24px]">
      <section className="grid grid-cols-1 items-center gap-[24px] py-[12px] lg:grid-cols-12">
        <div className="flex flex-col gap-[16px] lg:col-span-7">
          <div className="flex flex-wrap items-center gap-[8px]">
            <span className="rounded-[6px] border border-[#CB58DB]/40 bg-[#CB58DB]/15 px-[8px] py-[4px] font-mono text-[12px] font-semibold text-[#CB58DB]">
              100% FREE · 13 GRAMMAR MODULES
            </span>
            <span className="font-mono text-[12px] text-[#71717A]">A1 – C2</span>
          </div>

          <h1 className="text-[28px] font-bold leading-[1.2] tracking-tight text-[#F4F4F6] sm:text-[36px]">
            Stop guessing what “sounds right.” Master English grammar with clarity.
          </h1>

          <p className="max-w-[540px] text-[14px] leading-[1.55] text-[#A1A1AA]">
            Built for college students and self-learners. Read bite-sized lessons, compare correct vs. incorrect sentence placement, take 5-question recall quizzes, and track your estimated CEFR &amp; TOEFL ITP score.
          </p>

          <div className="flex flex-col gap-[8px] sm:flex-row sm:items-center">
            <Button variant="primary" onClick={onStartFree} className="w-full sm:w-auto">
              <span>Start Learning for Free</span>
              <ArrowRight className="h-[14px] w-[14px]" />
            </Button>
            <Button variant="default" onClick={onLogin} className="w-full sm:w-auto">
              Login
            </Button>
          </div>
        </div>

        <GlassCard className="flex flex-col gap-[12px] lg:col-span-5">
          <div className="flex flex-wrap items-center justify-between gap-[8px]">
            <span className="font-mono text-[11px] font-semibold tracking-wide text-[#CB58DB]">
              LESSON PREVIEW · B1–B2
            </span>
            <RankBadge cefr="B1" toeflRange="460 – 542" compact />
          </div>

          <h2 className="text-[16px] font-semibold leading-[1.35] text-[#F4F4F6]">
            Present Perfect vs. Past Simple
          </h2>

          <div className="flex flex-col gap-[8px]">
            <div className="flex items-start gap-[8px] rounded-[6px] border border-[#EF4444]/35 bg-[#EF4444]/10 p-[10px]">
              <XCircle className="mt-[2px] h-[16px] w-[16px] shrink-0 text-[#EF4444]" />
              <div className="flex flex-col gap-[2px]">
                <span className="text-[13px] font-medium text-[#F4F4F6]">
                  I have seen that film last night.
                </span>
                <span className="text-[11px] text-[#A1A1AA]">
                  “Last night” is finished time—avoid Present Perfect.
                </span>
              </div>
            </div>

            <div className="flex items-start gap-[8px] rounded-[6px] border border-[#22C55E]/35 bg-[#22C55E]/10 p-[10px]">
              <CheckCircle2 className="mt-[2px] h-[16px] w-[16px] shrink-0 text-[#22C55E]" />
              <div className="flex flex-col gap-[2px]">
                <span className="text-[13px] font-medium text-[#F4F4F6]">
                  I saw that film last night.
                </span>
                <span className="text-[11px] text-[#A1A1AA]">
                  Past Simple matches completed, specific past events.
                </span>
              </div>
            </div>
          </div>

          <p className="text-[11px] leading-[1.35] text-[#71717A]">
            CEFR &amp; TOEFL ITP scores shown in Graflow are estimated references for self-learning, not official certifications.
          </p>
        </GlassCard>
      </section>

      <section className="flex flex-col gap-[12px]">
        <div className="flex flex-wrap items-baseline justify-between gap-[8px]">
          <h2 className="text-[20px] font-semibold leading-[1.3] text-[#F4F4F6]">
            Structured across 3 clear tracks
          </h2>
          <span className="font-mono text-[12px] text-[#71717A]">
            Weighted scoring · Beginner 1.0 · Intermediate 1.5 · Advanced 2.0
          </span>
        </div>

        <div className="grid grid-cols-1 gap-[18px] md:grid-cols-3">
          {TRACKS.map((track) => (
            <GlassCard key={track.level} interactive className="flex flex-col gap-[8px]">
              <div className="flex flex-wrap items-center justify-between gap-[8px]">
                <span className="font-mono text-[13px] font-semibold text-[#CB58DB]">
                  {track.level} ({track.band})
                </span>
                <span className="rounded-[6px] border border-white/10 bg-[#363636]/50 px-[6px] py-[2px] font-mono text-[11px] text-[#F4F4F6]">
                  {track.count} modules · {track.weight}
                </span>
              </div>
              <p className="text-[13px] leading-[1.45] text-[#A1A1AA]">{track.summary}</p>
            </GlassCard>
          ))}
        </div>
      </section>
    </div>
  );
}
