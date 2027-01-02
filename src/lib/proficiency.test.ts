// @ts-ignore -- Node.js built-in test runner (@types/node is intentionally not installed)
import { describe, it } from 'node:test';
// @ts-ignore -- Node.js built-in assertion module (@types/node is intentionally not installed)
import assert from 'node:assert/strict';
import type { Course, DailyTask, DoingCourse } from '../types/curriculum.ts';
import {
  DIFFICULTY_WEIGHTS,
  calculateProficiency,
  getCompletedTaskIdsForQuiz,
  mapScoreToCefrAndToefl,
  mergeBestQuizScore,
} from './proficiency.ts';

function makeCourse(
  id: string,
  order: number,
  difficulty_level: Course['difficulty_level']
): Course {
  return {
    id,
    slug: id,
    order,
    title: `Module ${order}`,
    description: 'Test grammar module',
    section: 'grammar',
    difficulty_level,
    difficulty_weight: DIFFICULTY_WEIGHTS[difficulty_level],
    cefr_band:
      difficulty_level === 'Beginner'
        ? 'A1–A2'
        : difficulty_level === 'Intermediate'
          ? 'B1–B2'
          : 'C1–C2',
    estimated_minutes: 5,
    grammar_tags: ['Grammar'],
    content_body: [],
    quiz_data: [],
  };
}

/**
 * Mirrors PRD Section 5 MVP curriculum:
 * 5 Beginner (1.0) + 5 Intermediate (1.5) + 3 Advanced (2.0)
 * T_max = 5*100 + 5*150 + 3*200 = 1850
 */
const MVP_COURSES: Course[] = [
  makeCourse('b1', 1, 'Beginner'),
  makeCourse('b2', 2, 'Beginner'),
  makeCourse('b3', 3, 'Beginner'),
  makeCourse('b4', 4, 'Beginner'),
  makeCourse('b5', 5, 'Beginner'),
  makeCourse('i1', 6, 'Intermediate'),
  makeCourse('i2', 7, 'Intermediate'),
  makeCourse('i3', 8, 'Intermediate'),
  makeCourse('i4', 9, 'Intermediate'),
  makeCourse('i5', 10, 'Intermediate'),
  makeCourse('a1', 11, 'Advanced'),
  makeCourse('a2', 12, 'Advanced'),
  makeCourse('a3', 13, 'Advanced'),
];

function makeProgress(
  course_id: string,
  status: DoingCourse['status'],
  best_quiz_score: number
): DoingCourse {
  return {
    course_id,
    status,
    best_quiz_score,
    updated_at: '2027-01-01T10:00:00.000Z',
  };
}

const DEFAULT_TASKS: Pick<DailyTask, 'id' | 'title' | 'is_completed'>[] = [
  { id: 't1', title: 'Complete 1 grammar lesson', is_completed: false },
  { id: 't2', title: 'Score 80%+ on a mini quiz', is_completed: false },
];

describe('DIFFICULTY_WEIGHTS', () => {
  it('matches PRD difficulty weights', () => {
    assert.equal(DIFFICULTY_WEIGHTS.Beginner, 1.0);
    assert.equal(DIFFICULTY_WEIGHTS.Intermediate, 1.5);
    assert.equal(DIFFICULTY_WEIGHTS.Advanced, 2.0);
  });
});

describe('mapScoreToCefrAndToefl', () => {
  it('maps every exact PRD band boundary correctly', () => {
    const cases = [
      { input: 0, cefr: 'A1', toeflRange: '310 – 399', profileLabel: 'Basic Beginner' },
      { input: 19.9, cefr: 'A1', toeflRange: '310 – 399', profileLabel: 'Basic Beginner' },
      { input: 20, cefr: 'A2', toeflRange: '400 – 459', profileLabel: 'Elementary' },
      { input: 39.9, cefr: 'A2', toeflRange: '400 – 459', profileLabel: 'Elementary' },
      { input: 40, cefr: 'B1', toeflRange: '460 – 542', profileLabel: 'Intermediate' },
      { input: 59.9, cefr: 'B1', toeflRange: '460 – 542', profileLabel: 'Intermediate' },
      { input: 60, cefr: 'B2', toeflRange: '543 – 626', profileLabel: 'Upper-Intermediate' },
      { input: 79.9, cefr: 'B2', toeflRange: '543 – 626', profileLabel: 'Upper-Intermediate' },
      { input: 80, cefr: 'C1', toeflRange: '627 – 660', profileLabel: 'Advanced' },
      { input: 94.9, cefr: 'C1', toeflRange: '627 – 660', profileLabel: 'Advanced' },
      { input: 95, cefr: 'C2', toeflRange: '661 – 677', profileLabel: 'Proficient / Mastery' },
      { input: 100, cefr: 'C2', toeflRange: '661 – 677', profileLabel: 'Proficient / Mastery' },
    ];

    for (const c of cases) {
      const result = mapScoreToCefrAndToefl(c.input);
      assert.equal(result.cefr, c.cefr, `score ${c.input} CEFR`);
      assert.equal(result.toeflRange, c.toeflRange, `score ${c.input} TOEFL`);
      assert.equal(result.profileLabel, c.profileLabel, `score ${c.input} profile`);
    }
  });

  it('clamps out-of-range and non-finite inputs safely', () => {
    assert.deepEqual(mapScoreToCefrAndToefl(-25), {
      score: 0,
      cefr: 'A1',
      toeflRange: '310 – 399',
      profileLabel: 'Basic Beginner',
    });
    assert.deepEqual(mapScoreToCefrAndToefl(150), {
      score: 100,
      cefr: 'C2',
      toeflRange: '661 – 677',
      profileLabel: 'Proficient / Mastery',
    });
    assert.deepEqual(mapScoreToCefrAndToefl(Number.NaN), {
      score: 0,
      cefr: 'A1',
      toeflRange: '310 – 399',
      profileLabel: 'Basic Beginner',
    });
  });
});

describe('calculateProficiency: Persona edge cases', () => {
  it('Rahma (Beginner): starts at A1 (0) with no completed lessons', () => {
    const result = calculateProficiency(MVP_COURSES, {});
    assert.equal(result.score, 0);
    assert.equal(result.cefr, 'A1');
    assert.equal(result.toeflRange, '310 – 399');
  });

  it('Rahma (Beginner): ignores in_progress courses even if a score exists', () => {
    const progress: Record<string, DoingCourse> = {
      b1: makeProgress('b1', 'in_progress', 80),
      b2: makeProgress('b2', 'completed', 60),
    };
    // Earned = 60 * 1.0 = 60; T_max = 1850; P = 60 / 1850 * 100 = 3.243... -> 3.2
    const result = calculateProficiency(MVP_COURSES, progress);
    assert.equal(result.score, 3.2);
    assert.equal(result.cefr, 'A1');
  });

  it('Rahma (Beginner): completes all 5 Beginner lessons at 100% -> A2 (27.0)', () => {
    const progress: Record<string, DoingCourse> = {
      b1: makeProgress('b1', 'completed', 100),
      b2: makeProgress('b2', 'completed', 100),
      b3: makeProgress('b3', 'completed', 100),
      b4: makeProgress('b4', 'completed', 100),
      b5: makeProgress('b5', 'completed', 100),
    };
    // Earned = 500; T_max = 1850; P = 27.027... -> 27.0 (A2)
    const result = calculateProficiency(MVP_COURSES, progress);
    assert.equal(result.score, 27);
    assert.equal(result.cefr, 'A2');
    assert.equal(result.toeflRange, '400 – 459');
  });

  it('Fajar (High-familiarity / low-grammar): skips Beginner, scores modestly on Intermediate/Advanced', () => {
    const progress: Record<string, DoingCourse> = {
      i1: makeProgress('i1', 'completed', 40),
      i2: makeProgress('i2', 'completed', 60),
      i3: makeProgress('i3', 'completed', 40),
      a1: makeProgress('a1', 'completed', 20),
    };
    // Earned = (40+60+40)*1.5 + 20*2.0 = 210 + 40 = 250; T_max = 1850; P = 13.513... -> 13.5 (A1)
    const result = calculateProficiency(MVP_COURSES, progress);
    assert.equal(result.score, 13.5);
    assert.equal(result.cefr, 'A1');
  });

  it('Fajar (High-familiarity / low-grammar): reaches B2 only after solid weighted mastery', () => {
    const progress: Record<string, DoingCourse> = {
      i1: makeProgress('i1', 'completed', 80),
      i2: makeProgress('i2', 'completed', 80),
      i3: makeProgress('i3', 'completed', 80),
      i4: makeProgress('i4', 'completed', 80),
      i5: makeProgress('i5', 'completed', 80),
      a1: makeProgress('a1', 'completed', 90),
      a2: makeProgress('a2', 'completed', 90),
      a3: makeProgress('a3', 'completed', 90),
    };
    // Earned = 5*80*1.5 + 3*90*2.0 = 600 + 540 = 1140; T_max = 1850; P = 61.621... -> 61.6 (B2)
    const result = calculateProficiency(MVP_COURSES, progress);
    assert.equal(result.score, 61.6);
    assert.equal(result.cefr, 'B2');
    assert.equal(result.toeflRange, '543 – 626');
  });

  it('handles empty course list and clamps corrupted quiz scores > 100', () => {
    assert.equal(calculateProficiency([], {}).score, 0);

    const overflowProgress: Record<string, DoingCourse> = {
      b1: makeProgress('b1', 'completed', 180),
      b2: makeProgress('b2', 'completed', -50),
    };
    // Clamped: (100*1.0 + 0*1.0) / 1850 * 100 = 5.405... -> 5.4
    const result = calculateProficiency(MVP_COURSES, overflowProgress);
    assert.equal(result.score, 5.4);
    assert.equal(result.cefr, 'A1');
  });
});

describe('mergeBestQuizScore: Best Score Rule', () => {
  it('marks first completion as completed and records score', () => {
    const first = mergeBestQuizScore(undefined, 'i1', 60);
    assert.equal(first.isNewBest, true);
    assert.equal(first.record.status, 'completed');
    assert.equal(first.record.best_quiz_score, 60);
  });

  it('keeps previous best on lower or equal retake score (Fajar retake edge case)', () => {
    const existing = makeProgress('i1', 'completed', 80);

    const lower = mergeBestQuizScore(existing, 'i1', 40);
    assert.equal(lower.isNewBest, false);
    assert.equal(lower.record.best_quiz_score, 80);

    const equal = mergeBestQuizScore(existing, 'i1', 80);
    assert.equal(equal.isNewBest, false);
    assert.equal(equal.record.best_quiz_score, 80);
  });

  it('overwrites previous best only when new score is strictly higher', () => {
    const existing = makeProgress('i1', 'completed', 60);
    const higher = mergeBestQuizScore(existing, 'i1', 100);
    assert.equal(higher.isNewBest, true);
    assert.equal(higher.record.best_quiz_score, 100);
  });
});

describe('getCompletedTaskIdsForQuiz', () => {
  it('completes only the lesson task when score is below 80%', () => {
    assert.deepEqual(getCompletedTaskIdsForQuiz(DEFAULT_TASKS, 60), ['t1']);
  });

  it('completes both tasks when score is 80% or higher', () => {
    assert.deepEqual(getCompletedTaskIdsForQuiz(DEFAULT_TASKS, 80), ['t1', 't2']);
  });

  it('skips tasks that are already completed', () => {
    const alreadyDone: Pick<DailyTask, 'id' | 'title' | 'is_completed'>[] = [
      { id: 't1', title: 'Complete 1 grammar lesson', is_completed: true },
      { id: 't2', title: 'Score 80%+ on a mini quiz', is_completed: false },
    ];
    assert.deepEqual(getCompletedTaskIdsForQuiz(alreadyDone, 100), ['t2']);
  });
});
