import { type MouseEvent, useState } from 'react';
import { CheckCircle2, XCircle } from 'lucide-react';
import { SECTION_ICONS } from '../components/dashboard/sectionIcons';
import { Badge } from '../components/ui/Badge';
import { ButtonLink } from '../components/ui/Button';
import { GlassCard } from '../components/ui/GlassCard';
import { RankBadge } from '../components/ui/RankBadge';
import { SectionHeading } from '../components/ui/SectionHeading';
import { SegmentedControl } from '../components/ui/SegmentedControl';
import {
  GRAMMAR_CURRICULUM,
  SECTION_MODULE_COUNTS,
  SECTION_ORDER,
  SKILL_MODULES,
  TOTAL_MODULES,
  type TrackId,
} from '../lib/curriculumCatalog';
import { localizeCatalogModule } from '../lib/courseTranslations';
import { formatCopy, localizeProfileLabel, useLanguage } from '../lib/i18n';
import type { CourseSection } from '../types/curriculum';

export interface LandingPageProps {
  onStartFree: () => void;
  onLogin: () => void;
}

interface PreviewSample {
  track: TrackId;
  band: string;
  cefr: 'A1' | 'B1' | 'C1';
  toefl: string;
  title: string;
  titleId: string;
  wrong: string;
  wrongNote: string;
  wrongNoteId: string;
  right: string;
  rightNote: string;
  rightNoteId: string;
}

const PREVIEW_SAMPLES: PreviewSample[] = [
  {
    track: 'Beginner',
    band: 'A1–A2',
    cefr: 'A1',
    toefl: '310 – 399',
    title: 'Parts of Speech & Word Order',
    titleId: 'Jenis Kata & Urutan Kata',
    wrong: 'She bought a notebook blue.',
    wrongNote: 'In English, adjectives sit directly before the noun they modify.',
    wrongNoteId: 'Dalam bahasa Inggris, kata sifat diletakkan tepat sebelum kata benda yang diterangkannya.',
    right: 'She bought a blue notebook.',
    rightNote: 'Place “blue” before “notebook” to follow natural noun phrase order.',
    rightNoteId: 'Letakkan “blue” sebelum “notebook” agar mengikuti urutan frasa benda yang alami.',
  },
  {
    track: 'Intermediate',
    band: 'B1–B2',
    cefr: 'B1',
    toefl: '460 – 542',
    title: 'Present Perfect vs. Past Simple',
    titleId: 'Present Perfect vs. Past Simple',
    wrong: 'I have seen that film last night.',
    wrongNote: '“Last night” is finished time, so avoid Present Perfect.',
    wrongNoteId: '“Last night” adalah waktu yang sudah selesai, jadi hindari Present Perfect.',
    right: 'I saw that film last night.',
    rightNote: 'Past Simple matches completed, specific past events.',
    rightNoteId: 'Past Simple cocok untuk peristiwa lampau yang selesai dan spesifik.',
  },
  {
    track: 'Advanced',
    band: 'C1–C2',
    cefr: 'C1',
    toefl: '627 – 660',
    title: 'Parallel Structure & Modifiers',
    titleId: 'Struktur Pararel & Modifier',
    wrong: 'She enjoys reading essays, to solve quizzes, and tracking progress.',
    wrongNote: 'Mixed verb forms break parallelism in a three-item list.',
    wrongNoteId: 'Bentuk kata kerja campuran merusak keseimbangan pararel dalam daftar tiga butir.',
    right: 'She enjoys reading essays, solving quizzes, and tracking progress.',
    rightNote: 'Keep every list item in the same gerund (-ing) form.',
    rightNoteId: 'Jaga setiap butir daftar dalam bentuk gerund (-ing) yang sama.',
  },
];

const SCORING_BANDS = [
  { range: '0 – 19.9', cefr: 'A1', toefl: '310 – 399', label: 'Basic Beginner' },
  { range: '20 – 39.9', cefr: 'A2', toefl: '400 – 459', label: 'Elementary' },
  { range: '40 – 59.9', cefr: 'B1', toefl: '460 – 542', label: 'Intermediate' },
  { range: '60 – 79.9', cefr: 'B2', toefl: '543 – 626', label: 'Upper-Intermediate' },
  { range: '80 – 94.9', cefr: 'C1', toefl: '627 – 660', label: 'Advanced' },
  { range: '95 – 100', cefr: 'C2', toefl: '661 – 677', label: 'Proficient / Mastery' },
];

const TRACK_IDS: TrackId[] = ['Beginner', 'Intermediate', 'Advanced'];

const SECTION_CLASS = 'scroll-mt-24 border-t border-border-subtle pt-8 lg:pt-10';

function isPlainLeftClick(event: MouseEvent<HTMLAnchorElement>) {
  return !(
    event.metaKey ||
    event.ctrlKey ||
    event.shiftKey ||
    event.altKey ||
    event.button !== 0
  );
}

export function LandingPage({ onStartFree, onLogin }: LandingPageProps) {
  const { copy, language } = useLanguage();
  const isIndonesian = language === 'id';
  const [previewTrack, setPreviewTrack] = useState<TrackId>('Intermediate');
  const [activeTrack, setActiveTrack] = useState<TrackId>('Beginner');
  const [activeSection, setActiveSection] = useState<CourseSection>('grammar');

  const preview =
    PREVIEW_SAMPLES.find((sample) => sample.track === previewTrack) ?? PREVIEW_SAMPLES[1];

  const curriculumModules = (
    activeSection === 'grammar'
      ? GRAMMAR_CURRICULUM[activeTrack].modules
      : SKILL_MODULES[activeSection]
  ).map((mod) => localizeCatalogModule(mod, language));

  const everydayTitles = (modules: typeof SKILL_MODULES.reading) =>
    modules
      .filter((mod) => mod.title.startsWith('Everyday'))
      .map((mod) => localizeCatalogModule(mod, language).title);

  const sectionSamples: Record<CourseSection, string[]> = {
    grammar: everydayTitles([
      ...GRAMMAR_CURRICULUM.Beginner.modules,
      ...GRAMMAR_CURRICULUM.Intermediate.modules,
    ]),
    reading: everydayTitles(SKILL_MODULES.reading),
    vocabulary: everydayTitles(SKILL_MODULES.vocabulary),
    writing: everydayTitles(SKILL_MODULES.writing),
  };

  return (
    <div id="top" className="flex flex-col gap-10 pb-6 lg:gap-14">
      <section className="grid grid-cols-1 items-start gap-6 pt-1 lg:grid-cols-12 lg:gap-8 lg:pt-2">
        <div className="flex min-w-0 flex-col gap-5 lg:col-span-7">
          <h1 className="max-w-[620px] text-[34px] font-bold leading-[1.08] tracking-tight text-text-primary sm:text-[42px]">
            {copy.landing.heroTitle}
          </h1>

          <p className="max-w-[560px] text-[15px] leading-[1.65] text-text-secondary">
            {formatCopy(copy.landing.heroBody, { count: TOTAL_MODULES })}
          </p>

          <div className="flex flex-col gap-3 sm:flex-row sm:items-center">
            <ButtonLink
              href="/auth?mode=signup"
              variant="primary"
              className="w-full sm:w-auto"
              onClick={(event) => {
                if (!isPlainLeftClick(event)) return;
                event.preventDefault();
                onStartFree();
              }}
            >
              {copy.landing.startFree}
            </ButtonLink>
            <ButtonLink href="#curriculum" variant="default" className="w-full sm:w-auto">
              {formatCopy(copy.landing.browseModules, { count: TOTAL_MODULES })}
            </ButtonLink>
          </div>

          <div className="flex flex-wrap items-center gap-x-5 gap-y-2 border-t border-border-subtle pt-4 text-xs text-text-secondary">
            <span className="font-medium text-text-primary">
              {formatCopy(copy.landing.statModules, { count: TOTAL_MODULES })}
            </span>
            <span className="font-medium text-text-primary">
              {formatCopy(copy.landing.statSections, { count: SECTION_ORDER.length })}
            </span>
            <span className="font-medium text-text-primary">{copy.landing.statBand}</span>
            <span className="font-medium text-text-primary">
              {formatCopy(copy.landing.statQuiz, { count: 5 })}
            </span>
          </div>
        </div>

        <GlassCard className="flex min-w-0 flex-col gap-4 border-border-strong lg:col-span-5">
          <div className="flex flex-col gap-3">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <SegmentedControl
                options={TRACK_IDS.map((track) => ({ value: track, label: copy.tracks[track] }))}
                value={previewTrack}
                onChange={setPreviewTrack}
                ariaLabel={copy.landing.sampleTrackLabel}
                size="compact"
              />
              <RankBadge cefr={preview.cefr} toeflRange={preview.toefl} compact />
            </div>

            <div className="flex flex-col gap-0.5 border-t border-border-subtle pt-3" aria-live="polite">
              <span className="text-xs font-semibold text-accent-text">
                {copy.landing.sampleLesson} · {preview.band}
              </span>
              <h2 className="text-[17px] font-semibold leading-[1.35] text-text-primary">
                {isIndonesian ? preview.titleId : preview.title}
              </h2>
            </div>
          </div>

          <div className="flex flex-col gap-2.5">
            <div className="flex items-start gap-2.5 rounded-[6px] border border-status-incorrect/30 bg-status-incorrect/10 p-3">
              <XCircle className="mt-0.5 h-4 w-4 shrink-0 text-status-incorrect-text" aria-hidden="true" />
              <div className="flex flex-col gap-0.5">
                <span className="text-[13px] font-medium text-text-primary">{preview.wrong}</span>
                <span className="text-xs leading-[1.45] text-text-secondary">
                  {isIndonesian ? preview.wrongNoteId : preview.wrongNote}
                </span>
              </div>
            </div>

            <div className="flex items-start gap-2.5 rounded-[6px] border border-status-correct/30 bg-status-correct/10 p-3">
              <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-status-correct" aria-hidden="true" />
              <div className="flex flex-col gap-0.5">
                <span className="text-[13px] font-medium text-text-primary">{preview.right}</span>
                <span className="text-xs leading-[1.45] text-text-secondary">
                  {isIndonesian ? preview.rightNoteId : preview.rightNote}
                </span>
              </div>
            </div>
          </div>

          <p className="text-xs leading-[1.45] text-text-secondary">
            {copy.landing.sampleFooter}
          </p>
        </GlassCard>
      </section>

      <section id="why" className={SECTION_CLASS}>
        <div className="flex flex-col gap-5">
          <SectionHeading
            title={copy.landing.whyTitle}
            description={copy.landing.whyDescription}
          />

          <div className="grid grid-cols-1 items-stretch gap-4 lg:grid-cols-12">
            <GlassCard className="flex h-full min-w-0 flex-col gap-2 border-accent-text/30 lg:col-span-7">
              <Badge tone="accent" mono>{copy.landing.gap1Badge}</Badge>
              <h3 className="text-base font-semibold text-text-primary">
                {copy.landing.gap1Title}
              </h3>
              <p className="text-sm leading-[1.6] text-text-secondary">
                {copy.landing.gap1Body}
              </p>
            </GlassCard>

            <GlassCard className="flex h-full min-w-0 flex-col gap-2 lg:col-span-5">
              <Badge tone="neutral" mono>{copy.landing.gap2Badge}</Badge>
              <h3 className="text-base font-semibold text-text-primary">
                {copy.landing.gap2Title}
              </h3>
              <p className="text-sm leading-[1.6] text-text-secondary">
                {copy.landing.gap2Body}
              </p>
            </GlassCard>
          </div>
        </div>
      </section>

      <section id="sections" className={SECTION_CLASS}>
        <div className="flex flex-col gap-5">
          <SectionHeading
            title={copy.landing.sectionsTitle}
            description={copy.landing.sectionsDescription}
          />

          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {SECTION_ORDER.map((section) => {
              const Icon = SECTION_ICONS[section];
              return (
                <GlassCard key={section} className="flex h-full min-w-0 flex-col gap-3">
                  <div className="flex items-center justify-between gap-2">
                    <span className="flex h-9 w-9 items-center justify-center rounded-[8px] border border-border-subtle bg-accent-action/20 text-accent-text">
                      <Icon className="h-[18px] w-[18px]" strokeWidth={1.75} aria-hidden="true" />
                    </span>
                    <Badge tone="neutral" mono>
                      {formatCopy(copy.landing.sectionModuleCount, {
                        count: SECTION_MODULE_COUNTS[section],
                      })}
                    </Badge>
                  </div>
                  <div className="flex flex-col gap-1">
                    <h3 className="text-base font-semibold text-text-primary">
                      {copy.sections[section]}
                    </h3>
                    <p className="text-[13px] leading-[1.5] text-text-secondary">
                      {copy.sectionDescriptions[section]}
                    </p>
                  </div>
                  <div className="mt-auto flex flex-col gap-1 border-t border-border-subtle pt-2.5">
                    <span className="text-xs font-medium text-text-secondary">
                      {copy.landing.sectionSampleLabel}
                    </span>
                    <ul className="flex flex-col gap-1 text-xs text-text-primary">
                      {sectionSamples[section].map((title) => (
                        <li key={title} className="flex items-start gap-1.5">
                          <CheckCircle2
                            className="mt-0.5 h-3 w-3 shrink-0 text-status-correct"
                            aria-hidden="true"
                          />
                          <span>{title}</span>
                        </li>
                      ))}
                    </ul>
                  </div>
                </GlassCard>
              );
            })}
          </div>
        </div>
      </section>

      <section id="curriculum" className={`${SECTION_CLASS} flex flex-col gap-5`}>
        <SectionHeading
          title={formatCopy(copy.landing.curriculumTitle, { count: TOTAL_MODULES })}
          description={
            activeSection === 'grammar'
              ? copy.sectionModuleDescriptions.grammar
              : copy.sectionModuleDescriptions[activeSection]
          }
          action={
            <div className="flex flex-col gap-2 lg:items-end">
              <SegmentedControl
                className="w-full lg:w-auto"
                options={SECTION_ORDER.map((section) => ({
                  value: section,
                  label: `${copy.sections[section]} · ${SECTION_MODULE_COUNTS[section]}`,
                }))}
                value={activeSection}
                onChange={setActiveSection}
                ariaLabel={copy.landing.curriculumFilterLabel}
              />
              {activeSection === 'grammar' ? (
                <SegmentedControl
                  className="w-full lg:w-auto"
                  options={TRACK_IDS.map((track) => ({
                    value: track,
                    label: `${copy.tracks[track]} · ${GRAMMAR_CURRICULUM[track].band}`,
                  }))}
                  value={activeTrack}
                  onChange={setActiveTrack}
                  ariaLabel={copy.landing.trackFilterLabel}
                />
              ) : null}
            </div>
          }
        />

        <div className="flex flex-wrap items-center justify-between gap-2">
          <span className="text-xs text-text-secondary">
            {formatCopy(copy.landing.curriculumDescription, {})}
          </span>
          <Badge tone="neutral" mono>
            {formatCopy(copy.landing.moduleCount, { count: curriculumModules.length })}
          </Badge>
        </div>

        <GlassCard noPadding className="overflow-hidden">
          <ul className="divide-y divide-border-subtle">
            {curriculumModules.map((mod) => (
              <li
                key={mod.num}
                className="grid grid-cols-1 gap-1 px-4 py-3.5 transition-colors duration-150 hover:bg-glass-surface-hover sm:grid-cols-[32px_minmax(0,1fr)] sm:gap-4"
              >
                <span className="font-mono text-xs font-semibold text-text-secondary">
                  {mod.num}
                </span>
                <div className="flex flex-1 flex-col gap-1 sm:flex-row sm:items-baseline sm:justify-between sm:gap-4">
                  <span className="text-sm font-medium text-text-primary">{mod.title}</span>
                  <span className="text-[13px] leading-[1.45] text-text-secondary sm:max-w-[300px] sm:text-right">
                    {mod.summary}
                  </span>
                </div>
              </li>
            ))}
          </ul>
        </GlassCard>
      </section>

      <section id="scoring" className={`${SECTION_CLASS} flex flex-col gap-5`}>
        <SectionHeading
          title={copy.landing.scoringTitle}
          description={copy.landing.scoringDescription}
        />

        <GlassCard className="flex flex-col gap-3">
          <p className="max-w-[720px] text-xs leading-[1.5] text-text-secondary">
            {copy.landing.disclaimer}
          </p>

          <div className="overflow-x-auto rounded-[6px] border border-border-subtle">
            <table className="w-full border-collapse text-left text-[13px]">
              <caption className="sr-only">{copy.landing.tableCaption}</caption>
              <thead>
                <tr className="border-b border-border-subtle bg-glass-surface text-xs font-medium text-text-secondary">
                  <th scope="col" className="whitespace-nowrap px-1.5 py-2.5 text-[11px] md:px-3 md:text-xs">{copy.landing.tableScore}</th>
                  <th scope="col" className="whitespace-nowrap px-1.5 py-2.5 md:px-3">{copy.landing.tableCefr}</th>
                  <th scope="col" className="whitespace-nowrap px-1.5 py-2.5 md:px-3">{copy.landing.tableToefl}</th>
                  <th scope="col" className="whitespace-nowrap px-1.5 py-2.5 md:px-3">{copy.landing.tableProfile}</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-border-subtle">
                {SCORING_BANDS.map((band) => (
                  <tr key={band.cefr} className="transition-colors hover:bg-glass-surface-hover">
                    <td className="whitespace-nowrap px-1.5 py-2.5 font-mono text-xs text-text-secondary md:px-3">
                      {band.range}
                    </td>
                    <td className="whitespace-nowrap px-1.5 py-2.5 font-mono text-[13px] font-semibold text-accent-text md:px-3">
                      {band.cefr}
                    </td>
                    <td className="whitespace-nowrap px-1.5 py-2.5 font-mono text-xs text-text-primary md:px-3">
                      {band.toefl}
                    </td>
                    <td className="px-1.5 py-2.5 text-text-secondary md:px-3">
                      {localizeProfileLabel(copy, band.label)}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </GlassCard>
      </section>

      <section className={SECTION_CLASS}>
        <div className="rounded-[8px] border border-border-strong bg-surface-third px-5 py-6 text-text-inverse sm:px-6 sm:py-7">
          <div className="flex flex-col items-start justify-between gap-4 sm:flex-row sm:items-center">
            <div className="flex flex-col gap-1">
              <h2 className="text-lg font-semibold text-text-inverse">
                {copy.landing.ctaTitle}
              </h2>
              <p className="text-sm leading-[1.55] text-text-inverse/80">
                {copy.landing.ctaBody}
              </p>
            </div>
            <div className="flex w-full flex-col gap-2 sm:w-auto sm:flex-row sm:items-center">
              <ButtonLink
                href="/auth?mode=signup"
                variant="primary"
                className="w-full sm:w-auto"
                onClick={(event) => {
                  if (!isPlainLeftClick(event)) return;
                  event.preventDefault();
                  onStartFree();
                }}
              >
                {copy.landing.ctaStart}
              </ButtonLink>
              <ButtonLink
                href="/auth?mode=login"
                variant="inverse"
                className="w-full sm:w-auto"
                onClick={(event) => {
                  if (!isPlainLeftClick(event)) return;
                  event.preventDefault();
                  onLogin();
                }}
              >
                {copy.landing.ctaLogin}
              </ButtonLink>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
}
