# Step 2 Data Models - Industry Standard Implementation

## Overview
This document explains the industry-standard data model structure for Step 2 of the Active Decision-Making Workbook.

## Firebase Structure (Option B - Nested Sub-collections)

```
users/
  └── {userId}/
      └── step2_sessions/
          └── {sessionId}/                    # One session document per user's Step 2 journey
              ├── troubling_situation_sessions/
              │   └── {docId}                  # Created when Troubling Situation Map completes
              ├── troubling_situation_discussions/
              │   └── {docId}                  # Created when Troubling Situation Discussion completes
              ├── daily_thinking_modes_sessions/
              │   └── {docId}                  # Created when Daily Thinking Modes completes
              └── decision_mapping_discussions/
                  └── {docId}                  # Created when Decision Mapping Discussion completes
```

## Session Document Structure

The `users/{userId}/step2_sessions/{sessionId}` document contains:
```json
{
  "userId": "user123",
  "startedAt": "2024-01-01T10:00:00Z",
  "completed": false,
  "completedSections": ["troubling_situation_map", "troubling_situation_discussion"],
  "completedAt": null  // Set when all 4 sections are done
}
```

## Data Flow

### When Step 2 Starts:
1. Call `Step2Repository.getOrCreateSessionId()`
2. Creates or retrieves `users/{userId}/step2_sessions/{sessionId}` document
3. Store `sessionId` for use throughout Step 2
4. Repository automatically sets `userId` and `parentSessionId` in all sub-collection documents

### When Each Sub-section Completes (Summary Page Shown):

**Troubling Situation Map Flow:**
- Summary page appears → Call `Step2Repository.submitTroublingSituationSession(sessionId)`
- Data pushed to: `users/{userId}/step2_sessions/{sessionId}/troubling_situation_sessions/{docId}`
- Payload includes: `userId`, `parentSessionId`, and all session data
- Session document updated: `completedSections` array includes `"troubling_situation_map"`

**Troubling Situation Discussion:**
- Conclusion page appears → Call `Step2Repository.submitTroublingSituationDiscussion(sessionId)`
- Data pushed to: `users/{userId}/step2_sessions/{sessionId}/troubling_situation_discussions/{docId}`
- Payload includes: `userId`, `parentSessionId`, and all discussion data
- Session document updated: `completedSections` array includes `"troubling_situation_discussion"`

**Daily Thinking Modes:**
- Summary page appears → Call `Step2Repository.submitDailyThinkingModesSession(sessionId)`
- Data pushed to: `users/{userId}/step2_sessions/{sessionId}/daily_thinking_modes_sessions/{docId}`
- Payload includes: `userId`, `parentSessionId`, and all session data
- Session document updated: `completedSections` array includes `"daily_thinking_modes"`

**Decision Mapping Discussion:**
- Conclusion page appears → Call `Step2Repository.submitDecisionMappingDiscussion(sessionId)`
- Data pushed to: `users/{userId}/step2_sessions/{sessionId}/decision_mapping_discussions/{docId}`
- Payload includes: `userId`, `parentSessionId`, and all discussion data
- Session document updated: `completedSections` array includes `"decision_mapping_discussion"`
- If all 4 sections complete → `completed: true` and `completedAt` timestamp set

## Model Classes

### BaseSession (Abstract)
- Common fields: `sessionKey`, `timestamp`
- Common methods: `toJson()`, `reset()`

### TroublingSituationSession
- Fields: `decisionText`, `thoughts1`, `thoughts2`, `reflections` (6 total)
- Singleton pattern: `TroublingSituationSession.instance`

### TroublingSituationDiscussion
- Fields: `discussionAnswers` (5 questions)
- Singleton pattern: `TroublingSituationDiscussion.instance`

### DailyThinkingModesSession
- Fields: `decisionText`, `thoughts1`, `thoughts2`, `reflections` (7 total)
- Special: `reflections` uses `Map<String, dynamic>` to support slider values
- Singleton pattern: `DailyThinkingModesSession.instance`

### DecisionMappingDiscussion
- Fields: `discussionAnswers` (6 questions)
- Singleton pattern: `DecisionMappingDiscussion.instance`

## Benefits of This Structure

1. **Data Isolation**: Each sub-section's data is stored separately
2. **Progress Tracking**: Session document tracks which sections are complete
3. **Query Efficiency**: Can query all Step 2 data for a user via sessionId
4. **Scalability**: Easy to add new sub-sections or fields
5. **Type Safety**: Each model is strongly typed
6. **Maintainability**: Changes to one model don't affect others

## Usage Example

```dart
// When Step 2 starts
final sessionId = await Step2Repository.instance.getOrCreateSessionId();

// When Troubling Situation Map completes (summary page shown)
await Step2Repository.instance.submitTroublingSituationSession(sessionId);

// When Troubling Situation Discussion completes (conclusion page shown)
await Step2Repository.instance.submitTroublingSituationDiscussion(sessionId);

// When Daily Thinking Modes completes (summary page shown)
await Step2Repository.instance.submitDailyThinkingModesSession(sessionId);

// When Decision Mapping Discussion completes (conclusion page shown)
await Step2Repository.instance.submitDecisionMappingDiscussion(sessionId);
```
