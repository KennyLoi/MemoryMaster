Version 1.0.10+17: Update Detail

1. Adding Language detection and save function

1.1 Device locale detection
Uses PlatformDispatcher.instance.locale to read the system locale
Read-only system information, no permission required
Similar to reading the device's time zone or screen size

1.2 Language preference storage
Uses SharedPreferences for local storage
No network access or external services
No permission required
No sensitive data access
Does not access location, contacts, camera, microphone, files, etc.
Only reads system locale and stores a preference locally

(What happens:
1. On first launch: reads the device locale (e.g., zh_CN) and saves it locally
2. On subsequent launches: loads the saved preference
3. When the user changes language: saves the new preference locally)

2. Fix the music still play when the game is running at background

How it works:
App goes to background → Music pauses automatically
App returns to foreground → Music resumes (if it was playing and BGM is enabled)
User disabled BGM → Music won't resume even if it was playing
Error handling → All operations wrapped in try-catch to prevent crashes

The background music will now pause when the app goes to the background and resume when the app returns to the foreground (if BGM is enabled).

3. Fix black screen problem for specific phone type(pixel 10)

3.1 MobileAds initialization — wrapped in try-catch
3.2 Audio initialization — wrapped in try-catch
3.3 Settings loading — wrapped in try-catch with fallback defaults
3.4 Lottie animations — add errorBuilder handlers
3.5 Scaffold backgrounds — add fallback colors

4. Add overall accuracy on success dialog

How it works:
Fail dialog: Shows level-wise accuracy (e.g., "75%")
Success dialog: Shows overall accuracy across all gameplay attempts (e.g., "85.5%")
Example:
If you've played 10 times and won 8 times, overall accuracy = 80%
If you've played 20 times and won 15 times, overall accuracy = 75%
The overall accuracy persists across app sessions and updates after each gameplay attempt.

Version 1.0.11+18: Update Detail

1. Fix the bug on screen landscape, allow the screen portrait only

2. Add auto-update feature, handle immediate updates and flexible updates 

2.1 Immediate Updates
Full-screen update flow that blocks the app
User must accept (Android policy)
Shows Google Play's system dialog
Best for: Critical security fixes, breaking changes, major bugs
User experience: App is blocked → User taps "Update" → Downloads → Installs → Restarts

2.2 Flexible Updates
Background download that doesn't block the app
User can continue using the app
Downloads silently, then auto-completes
Best for: New features, performance improvements, minor fixes
User experience: App detects update → Downloads in background → User keeps using app → Auto-restarts when ready

Version 1.0.11+19: Update Detail

1. Fix the splash screen hang

If the In-App Update check times out (5 seconds), the app continues normally
If Remote Config times out (already has a 10-second timeout), it uses default values
The UI renders immediately, and update checks run in the background without blocking

2. Fix gain of free coin error without network connection

Users can no longer get coins for free when offline. Purchase buttons are disabled and show an error message if tapped when products aren't available. Coins are only granted after successful real purchases through the Google Play Store.

Version 1.0.12+20: Update Detail

1. Fix bug on in-app update

When you open the app with 1.0.11+18:
The app checks Google Play In-App Update API directly
Google Play detects 1.0.11+19 is available (higher versionCode)
The update prompt appears automatically
Firebase Remote Config is also checked as a backup

Version 1.0.12+21: Update Detail

Add New Features:
1. Add reveal pattern feature for hints

2. Add vibration effect for winning

3. Implemented dynamic gameplay enhancements (add anormalies)

3.1 Animated Grid Cells
Replaced static containers with AnimatedContainer for smooth color transitions
Added scale animations on tap (cells briefly grow when painted)
Implemented fade-in animations when the grid appears
Added paint fill animations with visual feedback

3.2 Smooth Phase Transitions
Added fade and scale animations when transitioning between memorizing and coloring phases
Implemented opacity and scale transitions for smoother state changes

3.3 Visual Feedback for Painting
Added paint splash/ripple effects when painting squares
Implemented color fill animations that spread from center
Added glow/shadow effects during paint animations
Created scale feedback on tap

3.4 Answer Checking Animation
Added animated reveal of correct/incorrect squares
Implemented staggered animations (cells reveal one by one)
Added visual indicators (green checkmarks for correct, red X for incorrect)
Enhanced border colors to show correctness

3.5 Dynamic Color Palette
Added pulse and scale animations on color selection
Implemented glow effects around selected colors
Added smooth transitions when switching color selections

3.6 Pattern Reveal Enhancement
Enhanced pattern reveal with fade-in/fade-out animations
Integrated pattern reveal opacity with grid animations
Smooth transitions when pattern appears and disappears

3.7 Success/Error Feedback
Added entrance animations for result dialog (fade + scale)
Enhanced visual feedback for level completion
Added celebration timing for perfect scores

3.1 Animated Grid Cells
Replaced static containers with AnimatedContainer for smooth color transitions
Added scale animations on tap (cells briefly grow when painted)
Implemented fade-in animations when the grid appears
Added paint fill animations with visual feedback

3.2 Smooth Phase Transitions
Added fade and scale animations when transitioning between memorizing and coloring phases
Implemented opacity and scale transitions for smoother state changes

3.3 Visual Feedback for Painting
Added paint splash/ripple effects when painting squares
Implemented color fill animations that spread from center
Added glow/shadow effects during paint animations
Created scale feedback on tap

3.4 Answer Checking Animation
Added animated reveal of correct/incorrect squares
Implemented staggered animations (cells reveal one by one)
Added visual indicators (green checkmarks for correct, red X for incorrect)
Enhanced border colors to show correctness

3.5 Dynamic Color Palette
Added pulse and scale animations on color selection
Implemented glow effects around selected colors
Added smooth transitions when switching color selections

3.6 Pattern Reveal Enhancement
Enhanced pattern reveal with fade-in/fade-out animation
Integrated pattern reveal opacity with grid animations
Smooth transitions when pattern appears and disappears

3.7 Success/Error Feedback
Added entrance animations for result dialog (fade + scale)
Enhanced visual feedback for level completion
Added celebration timing for perfect scores

4. Implemented fade-in and fade-out animations for all page navigations.

Fade-in when navigating to a new page
Fade-out when going back

5. Implement colorful level design

6. Implement colorful dialog design

Version 1.0.12+22: Update Detail

1. Modify number of level for optimization of game

1.1. Level boundaries updated: Changed from 80/160/240 to 40/80/120
2x2 grid: Levels 1-40 (was 1-80)
3x3 grid: Levels 41-80 (was 81-160)
4x4 grid: Levels 81-120 (was 161-240)

1.2. Milestone levels updated: Modifiers now introduced every 5 levels consistently across all tiers
2x2: 11, 16, 21, 26, 31, 36
3x3: 46, 51, 56, 61, 66, 71
4x4: 86, 91, 96, 101, 106, 111

1.3. Rotate270 modifier removed: Removed from enum and all switch statements

1.4. Probability system updated: Changed from 10-level blocks to 5-level blocks with updated comments

1.5. All functions updated: Memorization times, normalized level calculations, and modifier availability checks all reflect the new structure

1.6. Documentation updated: GAME_FEATURES.md reflects the new level ranges and modifier intervals

1.7. User-facing text updated: Tutorial and about descriptions updated to reflect 120 levels and 5-level intervals

2. Add Daily Challenge

The daily special level system is implemented and ready to use. Players will see a daily challenge card at the top of the Level Selection Page, and each day will have a unique, seed-based pattern that's the same for all players.

Version 1.0.12+23: Update Detail

1. Fix bugs

1.1 Fix notification button

1.2 Fix 4x4 level dialog overflow

1.3 Fix animated background display error

1.4 Fix splash screen display error


Tester Feedbacks:

1. splash screen when opened the game

2. insufficient use of coin - only for reveal a correct block

3. background music still playing when running on the background

4. awesome UI and animation

5. 2x2 grid go on for too long, level design needs to be modified