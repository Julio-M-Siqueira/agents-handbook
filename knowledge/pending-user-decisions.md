# Pending user decisions

Treat every question presented to the user as requiring an explicit answer, with no timeout.

- Continue independent work while awaiting answers.
- Never proceed with work that depends on a pending answer.
- Never interpret silence, elapsed time, recommendations, or preselected options as user decisions.
- Partial answers unblock only the work they resolve.
- When no independent work remains, follow the timer below for native questions. For other questions, yield control and wait for the user's response.

## Native question timer

Default display duration: **10 minutes**. Personal instructions may override this duration.

- Start one timer per batch when the native picker opens. Count time spent on independent work toward the duration.
- While questions remain unanswered, keep the turn open. When independent work runs out, use `clock.sleep` for the remaining time in milliseconds.
- On early wake, process new input immediately. Keep the original deadline for unanswered questions. Stop waiting when all questions are answered.
- Only after the deadline, repeat just the unanswered questions in Markdown, preserving their identifiers, options and recommendations. Wait indefinitely for explicit answers.
