export interface IdSectionTranslation {
  heading: string;
  body: string;
  keyPoints?: string[];
  vocabulary?: Record<string, string>;
  notes?: Record<string, string>;
}

export interface IdCourseTranslation {
  title: string;
  description: string;
  sections: Record<string, IdSectionTranslation>;
  quiz: Record<string, { prompt: string; explanation: string }>;
}

export interface IdCatalogEntry {
  title: string;
  summary: string;
}
