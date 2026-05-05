# Screen Recording Guide for Memory Master

This guide will teach you how to record high-quality gameplay footage for YouTube and TikTok using free screen recording tools.

---

## Table of Contents
1. [Choosing the Right Tool](#choosing-the-right-tool)
2. [OBS Studio Setup](#obs-studio-setup)
3. [Windows Game Bar Setup](#windows-game-bar-setup)
4. [Recording on Android Emulator](#recording-on-android-emulator)
5. [Recording on Physical Device](#recording-on-physical-device)
6. [Optimal Settings](#optimal-settings)
7. [Recording Tips](#recording-tips)
8. [Troubleshooting](#troubleshooting)

---

## Choosing the Right Tool

### Comparison of Free Screen Recording Tools

| Tool | Platform | Best For | Quality | Learning Curve |
|------|----------|----------|---------|----------------|
| **OBS Studio** | Windows, Mac, Linux | Professional recordings, streaming | Excellent | Moderate |
| **Windows Game Bar** | Windows 10/11 | Quick recordings | Good | Easy |
| **Android Emulator** | Windows, Mac, Linux | Android app recording | Good | Easy |
| **SimpleScreenRecorder** | Linux | Simple recordings | Good | Easy |
| **QuickTime** | Mac | Mac screen recording | Good | Easy |

### Recommendation

- **For YouTube (long videos)**: OBS Studio
- **For TikTok (quick clips)**: Windows Game Bar or OBS Studio
- **For Android Emulator**: OBS Studio or emulator's built-in recorder
- **For Beginners**: Windows Game Bar (easiest)

---

## OBS Studio Setup

### Why OBS Studio?

- **Free**: Completely free, no limitations
- **Professional Quality**: Records in high quality
- **Flexible**: Can record game, face cam, and audio separately
- **Customizable**: Full control over settings
- **Streaming**: Can also stream if you want

### Step 1: Download and Install

1. Go to https://obsproject.com/
2. Download OBS Studio for your operating system
3. Run installer
4. Follow installation wizard
5. Launch OBS Studio

### Step 2: Initial Setup Wizard

When you first open OBS, a setup wizard will appear:

1. **Optimize for**: Choose "Optimize for recording"
2. **Video Encoder**: 
   - **NVIDIA GPU**: Choose "NVENC H.264"
   - **AMD GPU**: Choose "AMD HW H.264"
   - **No GPU/Intel**: Choose "x264"
3. Click "Next" and finish wizard

### Step 3: Configure Settings

#### Video Settings

1. **File → Settings → Video**
2. **Base Canvas Resolution**: 
   - **For YouTube**: 1920x1080 (or your screen resolution)
   - **For TikTok**: 1080x1920 (vertical)
3. **Output (Scaled) Resolution**: 
   - **For YouTube**: 1920x1080
   - **For TikTok**: 1080x1920
4. **Common FPS Values**: 60 (or 30 if your PC can't handle 60)
5. Click "Apply"

#### Output Settings

1. **File → Settings → Output**
2. **Output Mode**: Simple
3. **Recording Quality**: 
   - **High Quality**: Large file size, best quality
   - **Indistinguishable Quality**: Very large file, perfect quality
   - **Recommended**: High Quality
4. **Recording Format**: MP4 (best compatibility)
5. **Encoder**: Same as chosen in wizard
6. Click "Apply"

#### Audio Settings

1. **File → Settings → Audio**
2. **Sample Rate**: 48kHz (recommended)
3. **Channels**: Stereo
4. **Desktop Audio Device**: Your speakers/headphones
5. **Mic/Auxiliary Audio Device**: Your microphone (if recording commentary)
6. Click "Apply"

### Step 4: Create Scene

1. **Scenes Panel** (bottom left): Right-click → "Add Scene"
2. Name it: "Memory Master Recording"

### Step 5: Add Sources

#### Add Game Window

1. **Sources Panel** (bottom middle): Click "+"
2. Choose "Window Capture"
3. Name it: "Memory Master Game"
4. **Window**: Select "Memory Master" or your emulator window
5. Click "OK"
6. Resize source to fit canvas (drag corners)

#### Add Face Cam (Optional)

1. **Sources Panel**: Click "+"
2. Choose "Video Capture Device"
3. Name it: "Face Cam"
4. **Device**: Select your webcam
5. Click "OK"
6. Resize and position face cam (usually bottom-right corner)

#### Add Audio Sources

**Desktop Audio** (game sounds):
- Should be added automatically
- Check "Mixer" panel to see audio levels

**Microphone** (your commentary):
1. **Sources Panel**: Click "+"
2. Choose "Audio Input Capture"
3. **Device**: Select your microphone
4. Click "OK"
5. Adjust volume in "Mixer" panel

### Step 6: Test Recording

1. **Start your game** (Memory Master)
2. **In OBS**: Click "Start Recording" (bottom right)
3. **Play game** for 10-20 seconds
4. **Stop Recording**: Click "Stop Recording"
5. **Check file**: Go to File → Show Recordings
6. **Watch video**: Ensure quality is good

### Step 7: Recording Workflow

**Before Recording**:
1. Start Memory Master
2. Open OBS Studio
3. Check audio levels (speakers and mic)
4. Position face cam (if using)
5. Start recording

**During Recording**:
- Play game naturally
- Commentate if desired
- Don't worry about mistakes (edit later)

**After Recording**:
1. Stop recording
2. Check file location (File → Show Recordings)
3. Review footage
4. Edit if needed

### OBS Studio Pro Tips

- **Hotkeys**: Set up hotkeys for start/stop recording (File → Settings → Hotkeys)
- **Scene Collections**: Create different scenes for different content types
- **Filters**: Add filters to sources (right-click source → Filters)
- **Studio Mode**: Preview before going live (useful for streaming)
- **Replay Buffer**: Record last X seconds (useful for capturing moments)

---

## Windows Game Bar Setup

### Why Windows Game Bar?

- **Built-in**: Already on Windows 10/11
- **Easy**: Very simple to use
- **Quick**: Fast to start recording
- **Good Quality**: Decent quality for quick recordings

### Step 1: Enable Game Bar

1. **Settings → Gaming → Xbox Game Bar**
2. Toggle "Enable Xbox Game Bar" to ON
3. Check "Record in the background while I'm playing a game"

### Step 2: Configure Settings

1. **Open Game Bar**: Press Win + G
2. **Settings Icon** (gear icon)
3. **Capturing**:
   - **Record audio**: ON
   - **Record microphone**: ON (if you want commentary)
   - **Audio quality**: High
   - **Video quality**: 1080p (or 720p if PC is slow)
   - **Frame rate**: 60 fps (or 30 fps)
   - **Record in the background**: ON

### Step 3: Recording Workflow

**Start Recording**:
1. **Open Memory Master** (game or emulator)
2. **Press Win + G** (opens Game Bar)
3. **Click Record button** (circle icon) or press Win + Alt + R
4. **Recording indicator** appears (red dot)

**Stop Recording**:
1. **Press Win + G** again
2. **Click Stop button** or press Win + Alt + R
3. **Notification appears** with file location

**Find Recordings**:
- **Default Location**: `C:\Users\[YourUsername]\Videos\Captures`
- **Or**: Click notification to open file location

### Windows Game Bar Limitations

- **Time Limit**: 2 hours maximum per recording
- **File Size**: Large file sizes (can be several GB)
- **Editing**: No built-in editing (use external editor)
- **Customization**: Limited customization options

### Windows Game Bar Pro Tips

- **Shortcuts**: Learn keyboard shortcuts (Win + Alt + R)
- **Trim**: Use built-in trim feature (right-click video → Trim)
- **Storage**: Check available storage (recordings can be large)
- **Background**: Can record in background (useful for long sessions)

---

## Recording on Android Emulator

### Option 1: OBS Studio (Recommended)

**Setup**:
1. Open Android Studio emulator
2. Launch Memory Master in emulator
3. In OBS Studio, add "Window Capture" source
4. Select emulator window
5. Record as normal

**Tips**:
- **Full Screen**: Make emulator full screen for better quality
- **Resolution**: Set emulator resolution to 1080x1920 (portrait) or 1920x1080 (landscape)
- **Performance**: Close other apps for better performance

### Option 2: Emulator Built-in Recording

**Android Studio Emulator**:
1. **Open emulator**
2. **Click "..." button** (three dots) on emulator toolbar
3. **Click "Record"** (camera icon)
4. **Start recording**
5. **Stop recording** when done
6. **File saved**: Usually in emulator folder

**BlueStacks** (if using):
1. **Open BlueStacks**
2. **Click "Record" button** (top toolbar)
3. **Start recording**
4. **Stop recording** when done

### Option 3: ADB Screen Recording

**For Advanced Users**:
```bash
# Connect device/emulator
adb devices

# Start recording
adb shell screenrecord /sdcard/recording.mp4

# Stop recording (Ctrl+C)

# Pull recording to computer
adb pull /sdcard/recording.mp4 recording.mp4
```

---

## Recording on Physical Device

### Android Device

#### Option 1: Built-in Screen Recorder
1. **Swipe down** notification panel
2. **Find "Screen recorder"** or "Screen record"
3. **Tap to start recording**
4. **Play Memory Master**
5. **Stop recording** (notification or power button)
6. **Transfer to computer** via USB or cloud

#### Option 2: Third-Party Apps
- **AZ Screen Recorder**: Free, good quality
- **Mobizen**: Free, easy to use
- **DU Recorder**: Free, many features

**Setup**:
1. Install app from Play Store
2. Grant necessary permissions
3. Open app, start recording
4. Play Memory Master
5. Stop recording
6. Transfer to computer

### iOS Device

#### Built-in Screen Recording
1. **Settings → Control Center → Customize Controls**
2. **Add "Screen Recording"**
3. **Swipe down** Control Center
4. **Tap Screen Recording button** (circle icon)
5. **Play Memory Master**
6. **Stop recording** (tap red bar at top or Control Center)

**Transfer to Computer**:
- **AirDrop**: Transfer to Mac
- **iTunes**: Sync to computer
- **iCloud**: Upload to iCloud, download on computer

---

## Optimal Settings

### For YouTube Videos

**Resolution**: 1920x1080 (1080p)
**Frame Rate**: 60 fps (or 30 fps minimum)
**Bitrate**: 8-12 Mbps (for high quality)
**Audio**: 48kHz, Stereo, 192 kbps
**Format**: MP4 (H.264 codec)
**Aspect Ratio**: 16:9 (landscape)

### For TikTok Videos

**Resolution**: 1080x1920 (vertical/portrait)
**Frame Rate**: 30-60 fps
**Bitrate**: 5-8 Mbps
**Audio**: 48kHz, Stereo, 128 kbps
**Format**: MP4 (H.264 codec)
**Aspect Ratio**: 9:16 (portrait)

### For Both Platforms

**General Settings**:
- **Color Space**: sRGB
- **Audio Sample Rate**: 48kHz
- **Audio Channels**: Stereo
- **File Format**: MP4 (best compatibility)

---

## Recording Tips

### Before Recording

1. **Close Unnecessary Apps**: Free up RAM and CPU
2. **Check Storage**: Ensure enough disk space (recordings are large)
3. **Test Audio**: Check game audio and microphone levels
4. **Clean Screen**: Close distracting apps/notifications
5. **Plan Content**: Know what you're recording

### During Recording

1. **Stay Focused**: Don't get distracted
2. **Natural Commentary**: Be yourself, don't overthink
3. **Record Extra**: Record more than needed (easier to edit)
4. **Don't Worry About Mistakes**: Edit them out later
5. **Check Recording**: Periodically check that recording is still active

### After Recording

1. **Review Footage**: Watch recording to check quality
2. **Organize Files**: Name files clearly (e.g., "memory_master_level50.mp4")
3. **Backup**: Keep original recordings as backup
4. **Edit**: Edit in video editing software
5. **Delete**: Delete unusable footage to save space

### File Organization

**Recommended Folder Structure**:
```
Recordings/
├── Raw/
│   ├── 2024-01-15_level50_gameplay.mp4
│   ├── 2024-01-15_level50_facecam.mp4
│   └── ...
├── Edited/
│   ├── level50_final.mp4
│   └── ...
└── Exports/
    ├── level50_youtube.mp4
    └── level50_tiktok.mp4
```

### Performance Tips

**If Recording is Laggy**:
1. **Lower Resolution**: Record in 720p instead of 1080p
2. **Lower Frame Rate**: Use 30 fps instead of 60 fps
3. **Close Apps**: Close other applications
4. **Update Drivers**: Update graphics drivers
5. **Use Hardware Encoding**: Use GPU encoding (NVENC/AMD)

**If File Size is Too Large**:
1. **Lower Bitrate**: Reduce bitrate in settings
2. **Shorter Recordings**: Record in shorter segments
3. **Compress After**: Compress files after recording
4. **Use Efficient Codec**: Use H.264 or H.265 codec

---

## Troubleshooting

### Common Issues and Solutions

#### Issue: Recording is Black Screen

**Causes**:
- Wrong window selected
- Game in fullscreen exclusive mode
- Graphics driver issue

**Solutions**:
1. **Check Source**: Ensure correct window is selected in OBS
2. **Windowed Mode**: Run game in windowed or borderless windowed mode
3. **Update Drivers**: Update graphics drivers
4. **Display Capture**: Try "Display Capture" instead of "Window Capture"

#### Issue: No Audio in Recording

**Causes**:
- Audio source not added
- Audio device not selected
- Audio muted

**Solutions**:
1. **Check Mixer**: Ensure audio source is in Mixer panel
2. **Check Levels**: Check audio levels (should see green bars)
3. **Select Device**: Ensure correct audio device is selected
4. **Unmute**: Check that audio is not muted

#### Issue: Recording is Laggy/Stuttering

**Causes**:
- CPU/GPU overloaded
- High bitrate
- Too many sources

**Solutions**:
1. **Lower Settings**: Reduce resolution or frame rate
2. **Close Apps**: Close unnecessary applications
3. **Hardware Encoding**: Use GPU encoding (NVENC/AMD)
4. **Reduce Sources**: Remove unnecessary sources

#### Issue: File Size Too Large

**Causes**:
- High bitrate
- Long recording
- High resolution

**Solutions**:
1. **Lower Bitrate**: Reduce bitrate in settings
2. **Shorter Recordings**: Record in segments
3. **Compress**: Compress files after recording
4. **Efficient Codec**: Use H.265 codec (smaller files)

#### Issue: Can't Find Recordings

**Causes**:
- Wrong folder
- Not saved
- Deleted

**Solutions**:
1. **Check Default Folder**: 
   - OBS: File → Show Recordings
   - Game Bar: `C:\Users\[Username]\Videos\Captures`
2. **Check Settings**: Verify recording path in settings
3. **Search**: Search for .mp4 files on computer

---

## Quick Reference

### Keyboard Shortcuts

**OBS Studio**:
- **Start Recording**: Customizable (default: none)
- **Stop Recording**: Customizable
- **Mute Mic**: Customizable

**Windows Game Bar**:
- **Open Game Bar**: Win + G
- **Start Recording**: Win + Alt + R
- **Stop Recording**: Win + Alt + R
- **Screenshot**: Win + Alt + PrtScn

### Recommended Settings Summary

**YouTube**:
- Resolution: 1920x1080
- Frame Rate: 60 fps
- Bitrate: 10 Mbps
- Format: MP4

**TikTok**:
- Resolution: 1080x1920
- Frame Rate: 30-60 fps
- Bitrate: 6 Mbps
- Format: MP4

---

## Next Steps

After recording:
1. **Review Footage**: Check quality and content
2. **Edit**: Use video editing software (see main guide)
3. **Export**: Export in appropriate format
4. **Upload**: Upload to YouTube/TikTok

**See Also**:
- `ZERO_BUDGET_PROMOTION_GUIDE.md` for video creation workflow
- `video_content_ideas.md` for content ideas
- `thumbnail_creation_guide.md` for thumbnail creation

---

**Remember**: Practice makes perfect! Record test videos first to get comfortable with your setup before recording your actual content.

