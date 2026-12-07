# 1% Better app
Flutter + Riverpod + go_router. Repository pattern with mock data.

## Design
- Design system: designs/1_better_design_system.md → build lib/theme from this first
- Each screen folder in /designs has the HTML and a screenshot. Match the screenshot.

## Build order
- [x] 0. App shell: theme, router, bottom nav (Home, Goals, Progress, Settings), placeholder screens
- [ ] 1. designs/welcome
- [ ] 2. designs/onboarding_step_3 (reusable question screen for all 8 questions)
- [ ] 3. designs/onboarding_complete
- [ ] 4. designs/home
- [ ] 5. designs/my_goals + designs/my_goals_empty_state (one screen, two states)
- [ ] 6. designs/create_tasks_learn_spanish (choose AI or manual)
- [ ] 7. designs/ai_plan_review_learn_spanish
- [ ] 8. designs/add_tasks_manually_learn_spanish
- [ ] 9. designs/goal_detail_learn_spanish
- [ ] 10. designs/progress
- [ ] 11. designs/settings

## Rules
- One screen per task. Update this checklist when a screen is done.
- "Learn Spanish" in designs is sample data. Screens must be generic and read from providers.
- Screens never use mock data directly.