import { BookOpen, FileText, Languages, PenLine, type LucideIcon } from 'lucide-react';
import type { CourseSection } from '../../types/curriculum';

export const SECTION_ICONS: Record<CourseSection, LucideIcon> = {
  grammar: BookOpen,
  reading: FileText,
  vocabulary: Languages,
  writing: PenLine,
};
