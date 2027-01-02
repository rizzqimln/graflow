// @ts-ignore -- Node.js built-in test runner has no local type declarations.
import { describe, it } from 'node:test';
// @ts-ignore -- Node.js built-in assert has no local type declarations.
import assert from 'node:assert/strict';
import {
  CEFR_MODULE_COUNTS,
  CEFR_LEVELS,
  CURRICULUM_MODULES,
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
      grammar: 30,
      reading: 30,
      vocabulary: 30,
      writing: 30,
    });
    assert.deepEqual(CEFR_MODULE_COUNTS, {
      A1: 20,
      A2: 20,
      B1: 20,
      B2: 20,
      C1: 20,
      C2: 20,
    });
    assert.equal(TOTAL_MODULES, 120);
    for (const section of SECTION_ORDER) {
      for (const level of CEFR_LEVELS) {
        assert.equal(
          CURRICULUM_MODULES.filter(
            (module) => module.section === section && module.cefrLevel === level
          ).length,
          5,
          `${section}/${level} should contain five materials`
        );
      }
    }
  });
});
