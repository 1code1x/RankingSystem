# Personalized Feed (Phase 0)

## Architecture
- **MVVM**: `FeedViewModel` and `DetailViewModel` drive UI state and analytics.
- **Models**: `ContentItem`, `AnalyticsEvent`, `RankingMode`.
- **Services**:
  - `SeedContentRepository` provides deterministic local seed data.
  - `RankingService` applies static ranking rules.
  - `DefaultAnalyticsService` logs events to an `EventSink`.
  - `FileEventSink` writes JSON Lines to `events.jsonl` in the app Documents directory.

## Ranking
- `RankingMode.popularity`: sort by `popularityScore` (desc), then `publishedAt` (desc), then `id`.
- `RankingMode.recency`: sort by `publishedAt` (desc), then `popularityScore` (desc), then `id`.
- The secondary keys ensure deterministic ordering for ties.

## Events Tracked
- **Impression**: logged once per item per session when a card first appears on screen.
- **Tap**: logged when a user taps a card to open detail.
- **Dwell**: logged when leaving detail; duration = time between `onAppear` and `onDisappear`.

Event fields:
- `eventId`, `type`, `itemId`, `timestamp`, `sessionId`, `metadata`
- `metadata` includes `rankingMode` for all events and `durationSeconds` for dwell.

## Dwell Time Calculation
- `DetailViewModel` captures a start timestamp on `onAppear` and computes
  `Date().timeIntervalSince(start)` on `onDisappear`.
- The duration is clamped to `>= 0` and logged with 2 decimal precision.

## Phase 1 Extension (Server Ranking)
- Replace `SeedContentRepository` with a network-backed repository.
- Implement a `RankingService` variant that requests ordered items from a server.
- Swap `FileEventSink` for a network sink that batches and uploads events.
- Improve impression accuracy by using geometry-based visibility tracking.
