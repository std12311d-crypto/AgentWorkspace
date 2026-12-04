# Permission boundaries

- This workspace records coordination rules; it grants no external account permissions.
- Each project keeps its own authorization and safety boundaries.
- Reading shared state does not authorize writing to every registered project.
- Publishing, payment, deletion, credential access, and external messages require the authorization applicable to that task.
- Host bridges may expose Skills, but they do not transfer account sessions, secrets, or tool permissions between hosts.
