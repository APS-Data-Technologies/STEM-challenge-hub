import type { GradeBand, Subject } from './types'

const subjects: Subject[] = ['Science', 'Technology', 'Engineering', 'Math']

function stripSection(className: string) {
  return className.replace(/\s*(?:[-–]\s*)?Section\s+[A-C]$/i, '').trim()
}

export function getClassSubject(className: string | undefined): Subject {
  const found = subjects.find((subject) =>
    new RegExp(`\\b${subject}$`, 'i').test(stripSection(className ?? '')),
  )
  return found ?? 'Science'
}

export function getClassGradeLabel(className: string | undefined): string {
  if (!className) return 'Grade'
  const base = stripSection(className)
  return base.replace(new RegExp(`\\s+(${subjects.join('|')})$`, 'i'), '') || 'Grade'
}

export function getGradeBandForClass(
  className: string | undefined,
  classGradeBand: string | null | undefined,
): GradeBand {
  const label = getClassGradeLabel(className)
  const gradeNumber = /kindergarten/i.test(label)
    ? 0
    : Number(label.match(/\d+/)?.[0])
  if (!Number.isNaN(gradeNumber)) {
    if (gradeNumber <= 2) return 'K-2'
    if (gradeNumber <= 5) return '3-5'
    if (gradeNumber <= 8) return '6-8'
    return '9-12'
  }
  if (classGradeBand === '6-8' || classGradeBand === '9-12') return classGradeBand
  return 'K-2'
}
