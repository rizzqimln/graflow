import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import type { Course, DailyTask, DoingCourse } from '../types/curriculum';
import {
  XP_PER_DAILY_TASK,
  XP_PER_LEVEL,
  calculateGamification,
  calculateLessonXp,
  calculateStudyStreaks,
} from './gamification.ts';

function makeCourse(id: string, section: Course['section'], weight: number): Course {
  return {
    id,
    slug: id,
    order: 1,
    title: id,
    description: id,
    section,
    difficulty_level: weight === 1 ? 'Beginner' : weight === 1.5 ? 'Intermediate' : 'Advanced',
    difficulty_weight: weight,
    cefr_band: 'A1',
    estimated_minutes: 8,
    grammar_tags: [],
    content_body: [],
    quiz_data: [],
  };
}

function makeTask(id: string, is_completed: boolean): DailyTask {
  return {
    id,
    title: id,
    description: id,
    is_completed,
    reminder_time: '19:30',
    due_date: '2027-01-02',
  };
}

describe('calculateLessonXp', () => {
  it('scales base completion and quiz accuracy by difficulty weight', () => {
    assert.equal(calculateLessonXp(100, 1), 100);
    assert.equal(calculateLessonXp(80, 1.5), 135);
    assert.equal(calculateLessonXp(100, 2), 200);
    assert.equal(calculateLessonXp(0, 1), 50);
  });

  it('clamps out-of-range scores safely', () => {
    assert.equal(calculateLessonXp(140, 1), 100);
    assert.equal(calculateLessonXp(-20, 1), 50);
  });
});

describe('calculateStudyStreaks', () => {
  it('counts consecutive days ending today or yesterday', () => {
    const now = new Date('2027-01-05T10:00:00');
    const result = calculateStudyStreaks(
      [
        '2027-01-03T08:00:00',
        '2027-01-04T09:00:00',
        '2027-01-05T07:00:00',
      ],
      now
    );
    assert.deepEqual(result, { currentStreak: 3, bestStreak: 3, studiedToday: true });

    const yesterday = calculateStudyStreaks(
      ['2027-01-03T08:00:00', '2027-01-04T09:00:00'],
      now
    );
    assert.deepEqual(yesterday, { currentStreak: 2, bestStreak: 2, studiedToday: false });
  });

  it('resets current streak after a missed day while keeping best streak', () => {
    const now = new Date('2027-01-10T10:00:00');
    const result = calculateStudyStreaks(
      ['2027-01-01T08:00:00', '2027-01-02T08:00:00', '2027-01-03T08:00:00'],
      now
    );
    assert.deepEqual(result, { currentStreak: 0, bestStreak: 3, studiedToday: false });
  });
});

describe('calculateGamification', () => {
  it('starts at Level 1 with 0 XP and 0 earned milestones for a new learner', () => {
    const summary = calculateGamification(
      [makeCourse('c1', 'grammar', 1)],
      {},
      [makeTask('t1', false), makeTask('t2', false)],
      new Date('2027-01-05T10:00:00')
    );
    assert.equal(summary.totalXp, 0);
    assert.equal(summary.level, 1);
    assert.equal(summary.xpToNextLevel, XP_PER_LEVEL);
    assert.equal(summary.earnedMilestonesCount, 0);
    assert.equal(summary.currentStreak, 0);
  });

  it('computes XP, levels, streaks, and all milestones from real progress', () => {
    const courses = [
      makeCourse('g1', 'grammar', 1),
      makeCourse('r1', 'reading', 1),
      makeCourse('v1', 'vocabulary', 1.5),
      makeCourse('w1', 'writing', 2),
    ];
    const progress: Record<string, DoingCourse> = {
      g1: { course_id: 'g1', status: 'completed', best_quiz_score: 100, updated_at: '2027-01-03T10:00:00' },
      r1: { course_id: 'r1', status: 'completed', best_quiz_score: 80, updated_at: '2027-01-04T10:00:00' },
      v1: { course_id: 'v1', status: 'completed', best_quiz_score: 80, updated_at: '2027-01-05T09:00:00' },
      w1: { course_id: 'w1', status: 'completed', best_quiz_score: 90, updated_at: '2027-01-05T10:00:00' },
    };
    const tasks = [makeTask('t1', true), makeTask('t2', true)];
    const summary = calculateGamification(courses, progress, tasks, new Date('2027-01-05T12:00:00'));

    // 100 + 90 + 135 + 190 + (2 * 20) = 555 XP -> Level 3 (155 / 200)
    assert.equal(summary.totalXp, 515 + 2 * XP_PER_DAILY_TASK);
    assert.equal(summary.level, 3);
    assert.equal(summary.xpIntoLevel, 155);
    assert.equal(summary.currentStreak, 3);
    assert.equal(summary.earnedMilestonesCount, 6);
  });
});
