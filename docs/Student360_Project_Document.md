# Requirement Documentation

**Project Name:** Student 360  
**Enhancement to:** Existing Student Report Card System

## 1. Project Overview

The existing school report-card system primarily presents students' academic marks and grades. The proposed enhancement introduces a holistic progress report that consolidates academic performance with participation and development in sports, cultural activities, creativity, leadership, communication, behavior and other school activities.

The feature is intended to provide teachers and parents with a broader view of each student's development during quarterly, half-yearly and annual reporting periods. Graphical visualizations, ratings, achievements and teacher observations will be presented alongside the existing academic report.

## 2. Problem Statement

Currently, student progress reports are generated mainly from examination marks. These reports do not provide a comprehensive view of a student's participation, skills, achievements or progress in non-academic areas. Parents may therefore have limited visibility into their child's development beyond academic performance.

The proposed add-on feature will extend the existing report-card system to collect, consolidate and present student progress across academic and co-curricular areas in a clear, visual and period-based report.

## 3. Project Objectives

- Extend the existing report-card system without duplicating its academic data.
- Track participation in sports, cultural, creative and other activities.
- Enable teachers and coaches to assess students using configurable criteria.
- Record achievements and qualitative teacher observations.
- Generate graphical summaries for quarterly, half-yearly and annual PTMs.
- Enable parents to understand strengths, progress and areas for development.
- Support historical reporting and comparisons across reporting periods.

## 4. Scope

### 4.1 In Scope

- Reuse existing student, class, section, academic year, term, subject, marks and attendance data.
- Maintain activity categories and individual activities.
- Manage student enrollment/participation in activities.
- Configure assessment criteria and rating scales.
- Record activity assessment scores, comments and achievements.
- Record teacher observations.
- Consolidate academic, attendance and holistic activity data.
- Generate report summaries, charts and printable PTM reports.
- Support quarterly, half-yearly and annual report periods.
- Control report publication and authorized parent access.

### 4.2 Out of Scope (Initial Release)

- Automated AI-based student grading or predictions.
- Third-party sports or event system integrations.
- Student mobile application, unless already part of the platform.
- Automated recommendations based on predictive analytics.

## 5. Proposed Functional Modules

| Module | Description |
|---|---|
| Master Data Management | Maintain categories, activities, criteria, rating scales and reporting periods. |
| Student Activity Enrollment | Assign students to activities for an academic year and track enrollment status. |
| Assessment Entry | Teachers/coaches record criterion-based ratings, scores and comments. |
| Achievements | Record awards, event participation and achievement levels. |
| Teacher Observations | Capture qualitative observations, strengths and areas for improvement. |
| Report Consolidation | Retrieve and consolidate academic marks, attendance, activity scores, achievements and observations. |
| Report Visualization | Display graphical summaries, category performance and progress trends. |
| Report Publishing | Generate, review, publish and preserve reports for PTM/parent access. |

## 6. Proposed Data Flow

1. **Master Setup:** Administrator creates activity categories, activities, assessment criteria and rating definitions.
2. **Student Enrollment:** Students are assigned to activities for the applicable academic year.
3. **Assessment:** Teachers/coaches enter ratings, assessment scores, participation and comments for the reporting period.
4. **Achievements and Observations:** Achievements and general teacher observations are recorded against the student and term.
5. **Academic Data Retrieval:** Existing marks, grades and attendance data are retrieved from the current system.
6. **Consolidation:** A report service/query layer consolidates data for the student, academic year and term.
7. **Summary Calculation:** Category summaries, normalized percentages and graph datasets are calculated.
8. **Report Generation:** The report is generated with academic and holistic information, visualizations and comments.
9. **Review and Publish:** Authorized school staff review and publish the report for PTM/parent access.

## 7. Data Flow Diagram (Logical)

- Administrator -> Activity Category / Activity / Criteria Setup
- Teacher or Coach -> Student Activity Assessment / Observation / Achievement Entry
- Existing Academic System -> Marks / Grades / Attendance
- All Sources -> Consolidation & Summary Logic
- Consolidation Logic -> Holistic Report Generation
- Holistic Report -> Charts / Printable Report / PTM / Parent View

## 8. Proposed Database Structure

The feature will reuse existing core school tables wherever available. The new tables are designed to hold activity configuration, student participation, assessment records, observations, achievements and report metadata.

### Existing Tables to Reuse

| Table | Suggested Fields | Purpose |
|---|---|---|
| Existing core tables | `students`; `classes`; `sections`; `academic_years`; `terms`; `subjects`; `exams`; `student_marks`; `attendance` | Reuse the current application's source data. Do not duplicate it. |

### New Tables

| Table | Suggested Fields | Purpose |
|---|---|---|
| `activity_categories` | `category_id` (PK); `category_name`; `description`; `is_active` | Examples: Sports, Cultural Activities, Creativity, Leadership. |
| `activities` | `activity_id` (PK); `category_id` (FK); `activity_name`; `description`; `is_active` | Individual activities belonging to a category. |
| `student_activity_enrollment` | `enrollment_id` (PK); `student_id` (FK); `activity_id` (FK); `academic_year_id` (FK); `enrollment_date`; `status`; `coach_teacher_id` (FK) | Tracks student participation and enrollment. |
| `activity_assessment_criteria` | `criteria_id` (PK); `activity_id` (FK, nullable); `category_id` (FK); `criteria_name`; `max_score`; `is_active` | Configurable criteria, such as teamwork, participation or creativity. |
| `student_activity_assessments` | `assessment_id` (PK); `student_id` (FK); `activity_id` (FK); `criteria_id` (FK); `term_id` (FK); `assessed_by` (FK); `score`; `assessment_date`; `comments` | Criterion-level student assessment records. |
| `student_teacher_observations` | `observation_id` (PK); `student_id` (FK); `term_id` (FK); `teacher_id` (FK); `observation_type`; `observation_text`; `created_at` | General observations, strengths and development areas. |
| `student_achievements` | `achievement_id` (PK); `student_id` (FK); `activity_id` (FK, nullable); `term_id` (FK); `achievement_name`; `achievement_level`; `achievement_date`; `description` | Awards, events and achievements. |
| `holistic_report_header` | `report_id` (PK); `student_id` (FK); `term_id` (FK); `academic_year_id` (FK); `generated_at`; `generated_by` (FK); `report_status`; `remarks` | Report instance and lifecycle metadata. |
| `holistic_report_summary` (optional) | `summary_id` (PK); `report_id` (FK); `category_id` (FK); `average_score`; `percentage`; `rating`; `summary_comment` | Published summary snapshot or report aggregation, depending on design. |

## 9. Entity Relationships (Conceptual)

- `activity_categories` (1) -> (many) `activities`
- `activities` (1) -> (many) `student_activity_enrollment`
- `students` (1) -> (many) `student_activity_enrollment`
- `activities` (1) -> (many) `activity_assessment_criteria`
- `activity_assessment_criteria` (1) -> (many) `student_activity_assessments`
- `students` (1) -> (many) `student_activity_assessments`
- `terms` (1) -> (many) `student_activity_assessments`
- `students` (1) -> (many) `student_teacher_observations`
- `students` (1) -> (many) `student_achievements`
- `students` (1) -> (many) `holistic_report_header`
- `holistic_report_header` (1) -> (many) `holistic_report_summary`

The relationships above are conceptual. Foreign keys, uniqueness constraints and delete/update behaviour should be finalized during implementation.

## 10. Report Layout and Visualizations

- Student/class/section and reporting-period details.
- Academic marks and subject-level graph(s).
- Attendance totals and percentage.
- Activity/category performance graph(s).
- Participation and achievement list.
- Teacher observations, strengths and improvement areas.
- Quarterly/annual summaries and progress comparisons, where comparable data exists.
- Report issue date and publishing status.

Suggested visuals include bar charts for subject marks, category performance bars, a radar chart (if categories use a consistent scale), attendance indicators and achievement lists. The visual design should avoid presenting activity ratings as a competitive ranking between students.

## 11. Sample Scoring and Aggregation

A configurable rating scale may use 1-5:

| Rating | Label |
|---:|---|
| 1 | Needs Support |
| 2 | Developing |
| 3 | Meets Expectations |
| 4 | Strong |
| 5 | Excellent |

The school may configure labels and scales. If percentage-based summaries are used, criterion scores should be normalized against their maximum score before aggregation. Aggregation should account for missing assessments and should not treat unassessed activities as zero.

For an initial version, a category score may be the average of the normalized criterion percentages within that category. Weighting, participation-only categories and qualitative criteria may require category-specific rules approved by the school.

## 12. Report Lifecycle and Data Handling

- Reports may begin in Draft status while assessment data is incomplete.
- Authorized staff review and publish the report.
- Published reports should be preserved as a snapshot or versioned artifact so later edits to source data do not silently alter a previously issued report.
- Corrections should follow a controlled reissue process with audit history.
- Annual summaries should use a defined aggregation rule for term data and should not simply duplicate a term report.
- Report queries must filter by student, academic year and reporting period and respect access permissions.

## 13. Security, Audit and Data Quality

- Role-based access for administrators, teachers, coaches and parents.
- Parents must only access reports for students associated with their authorized account.
- Maintain audit information for assessment entry, changes, publication and report reissue.
- Validate score ranges and required criteria before report generation.
- Enforce foreign keys and appropriate uniqueness constraints.
- Restrict access to sensitive student information and use secure transport/storage practices.
- Define retention and deletion policies in accordance with school policy and applicable requirements.

## 14. Implementation Plan

| Phase | Deliverable |
|---|---|
| Phase 1 | Review existing report-card schema and identify reusable tables. |
| Phase 2 | Create category, activity and criteria master tables. |
| Phase 3 | Create student activity enrollment functionality. |
| Phase 4 | Implement teacher assessment, observation and achievement entry. |
| Phase 5 | Develop consolidation queries/views or service logic. |
| Phase 6 | Implement report summaries and visualization datasets. |
| Phase 7 | Integrate with existing report-card generation and PTM workflows. |
| Phase 8 | Test, validate, deploy and train users. |

## 15. Testing Strategy

- Verify enrollment for multiple activities per student.
- Verify assessment scores, scale limits and criterion mapping.
- Verify term-specific retrieval and academic-year boundaries.
- Verify category aggregation and handling of missing assessments.
- Verify achievement and observation retrieval.
- Verify integration with existing marks and attendance data.
- Verify quarterly, half-yearly and annual report generation.
- Verify report snapshot/version behaviour after source data changes.
- Verify role-based permissions and parent access restrictions.
- Verify graph values match the underlying query results.

## 16. Expected Benefits

- Provides parents with a more complete picture of student development.
- Highlights student strengths beyond academic marks.
- Supports constructive PTM discussions using evidence and visual summaries.
- Encourages consistent activity assessment and feedback.
- Supports longitudinal progress tracking across reporting periods.
- Extends the existing report-card system with a modular design.

## 17. Assumptions and Decisions to Confirm

- Existing student, academic, attendance and term data are available and can be reused.
- The school defines categories, rating scales and assessment policies.
- Activity participation and assessments are recorded by authorized staff.
- The annual report aggregation approach is approved by academic stakeholders.
- The reporting front end supports chart rendering and report printing/export.
- The final database schema will be adjusted to match the existing system and its database engine.

## 18. Conclusion

The Holistic Student Progress Report is a modular enhancement to the existing report-card system. It combines academic performance with co-curricular participation, configurable assessments, achievements and teacher observations. A normalized database structure and period-based consolidation process will allow the school to produce informative quarterly and annual reports with graphical summaries, helping parents and teachers discuss the student's overall development.

---

**Holistic Student Progress Report | Project Documentation**
