// @ts-ignore -- Node.js built-in test runner has no local type declarations.
import { describe, it } from 'node:test';
// @ts-ignore -- Node.js built-in assert has no local type declarations.
import assert from 'node:assert/strict';
import {
  normalizeCourseSection,
  SECTION_MODULE_COUNTS,
  SECTION_ORDER,
  TOTAL_MODULES,
} from './curriculumCatalog.ts';

describe('normalizeCourseSection', () => {
  it('keeps valid sections', () => {
    assert.equal(normalizeCourseSection('grammar'), 'grammar');
    assert.equal(normalizeCourseSection('reading'), 'reading');
    assert.equal(normalizeCourseSection('vocabulary'), 'vocabulary');
    assert.equal(normalizeCourseSection('writing'), 'writing');
  });

  it('falls back to grammar for missing or unknown values', () => {
    assert.equal(normalizeCourseSection(null), 'grammar');
    assert.equal(normalizeCourseSection(undefined), 'grammar');
    assert.equal(normalizeCourseSection(''), 'grammar');
    assert.equal(normalizeCourseSection('listening'), 'grammar');
  });
});

describe('curriculum catalog section counts', () => {
  it('derives module counts from the catalog data', () => {
    assert.deepEqual(SECTION_ORDER, ['grammar', 'reading', 'vocabulary', 'writing']);
    assert.deepEqual(SECTION_MODULE_COUNTS, {
      grammar: 15,
      reading: 5,
      vocabulary: 5,
      writing: 5,
    });
    assert.equal(TOTAL_MODULES, 30);
  });
});
