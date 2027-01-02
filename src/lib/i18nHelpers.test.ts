// @ts-ignore -- Node.js built-in test runner has no local type declarations.
import { describe, it } from 'node:test';
// @ts-ignore -- Node.js built-in assert has no local type declarations.
import assert from 'node:assert/strict';
import type { LocalizableCopy } from './i18nHelpers.ts';
import {
  formatCopy,
  localizeProfileLabel,
  localizeTaskDescription,
  localizeTaskTitle,
} from './i18nHelpers.ts';

const copy: LocalizableCopy = {
  tasks: {
    titles: { 'Complete 1 lesson in Grammar': 'Selesaikan 1 pelajaran di Grammar' },
    descriptions: {
      'Finish one lesson to build your streak.':
        'Selesaikan satu pelajaran untuk menjaga runtutan belajar.',
    },
  },
  profileLabels: { 'A1 Beginner': 'A1 Pemula' },
};

describe('formatCopy', () => {
  it('replaces known placeholders', () => {
    assert.equal(
      formatCopy('{count} modules in {section}', { count: 22, section: 'Grammar' }),
      '22 modules in Grammar'
    );
  });

  it('keeps unknown placeholders', () => {
    assert.equal(formatCopy('{missing} and {name}', { name: 'Ayu' }), '{missing} and Ayu');
  });
});

describe('localization helpers', () => {
  it('translates known task and profile labels', () => {
    assert.equal(
      localizeTaskTitle(copy, 'Complete 1 lesson in Grammar'),
      'Selesaikan 1 pelajaran di Grammar'
    );
    assert.equal(
      localizeTaskDescription(copy, 'Finish one lesson to build your streak.'),
      'Selesaikan satu pelajaran untuk menjaga runtutan belajar.'
    );
    assert.equal(localizeProfileLabel(copy, 'A1 Beginner'), 'A1 Pemula');
  });

  it('falls back to the original text for unknown labels', () => {
    assert.equal(localizeTaskTitle(copy, 'Unknown task'), 'Unknown task');
    assert.equal(localizeTaskDescription(copy, 'Unknown description'), 'Unknown description');
    assert.equal(localizeProfileLabel(copy, 'Unknown label'), 'Unknown label');
  });
});
