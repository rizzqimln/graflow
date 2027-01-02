export interface LocalizableCopy {
  tasks: {
    titles: Record<string, string>;
    descriptions: Record<string, string>;
  };
  profileLabels: Record<string, string>;
}

export function formatCopy(template: string, values: Record<string, string | number>): string {
  return template.replace(/\{(\w+)\}/g, (match, key: string) =>
    key in values ? String(values[key]) : match
  );
}

export function localizeTaskTitle(copy: LocalizableCopy, title: string): string {
  return copy.tasks.titles[title] ?? title;
}

export function localizeTaskDescription(copy: LocalizableCopy, description: string): string {
  return copy.tasks.descriptions[description] ?? description;
}

export function localizeProfileLabel(copy: LocalizableCopy, label: string): string {
  return copy.profileLabels[label] ?? label;
}
