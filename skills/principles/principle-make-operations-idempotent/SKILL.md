---
name: principle-make-operations-idempotent
description: Make scripts, migrations, jobs and processing loops safe to retry or resume. Use for paid external operations, duplicate delivery, concurrent workers and recovery after interruption.
---

# Make Operations Idempotent

Read the current state, compare it to the goal and apply only the difference. A repeat should find nothing left to do. Count external effects as part of the end state. One database row can still hide two charges.

**Make leftovers recognizable.** A restart needs evidence it can trust wherever the last run stopped.

- Write to a temporary path and rename it into place.
- Compare artifacts by content.
- Record a lock's owner and check liveness before reclaiming it. Prevent a stale worker from committing after ownership changes.

## Paid calls and external effects

1. Identify the logical operation and stage across retries. Include the relevant input version and scope so genuinely new work stays distinct. Claim it atomically before dispatch. Concurrent deliveries must agree on one owner.
2. Persist the intent before sending. If the provider supports idempotency keys, persist and reuse one stable key for the same operation within its guarantees. Record provider references when available. Checkpoint each reusable result durably before advancing or acknowledging the job.
3. On restart, reuse completed work and resume missing stages. If the provider may have accepted the request but the local result is missing, reconcile with its status or replay under a valid deduplication guarantee. A timeout, expired lease or missing row cannot prove that nothing happened.
4. If the outcome stays unknown and a repeat could charge or act twice, stop automatic replay and surface the operation for reconciliation. A local transaction alone cannot guarantee exactly one external effect.

## Test interruption

Run twice and deliver the same work concurrently. With a recording fake provider, interrupt before dispatch, after remote acceptance but before saving the result, and after saving but before acknowledgment. Restart from each persisted state. Assert the final state, actual requests, distinct billable effects and downstream writes. Exercise the unknown-outcome branch without provider deduplication and verify it stays visible without a second charge.
