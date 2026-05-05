# Android Release Signing Setup Guide

## ✅ What's Already Done

1. ✅ Created `android/key.properties` template file
2. ✅ Updated `android/app/build.gradle.kts` to use release signing
3. ✅ Added keystore files to `.gitignore` for security

## 📋 Next Steps: Create Your Keystore

### Step 1: Create the Keystore File

Open a terminal/command prompt and navigate to your project root directory, then run:

**For Windows (PowerShell):**
```powershell
# If keytool is not in your PATH, use the full path from Android Studio:
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# Or if keytool is in your PATH:
keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

**For macOS/Linux:**
```bash
keytool -genkey -v -keystore android/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

**What you'll be asked:**
- **Keystore password**: Create a strong password (you'll need this)
- **Re-enter password**: Confirm the password
- **First and last name**: Your name or company name
- **Organizational unit**: (Optional) Your department/team
- **Organization**: (Optional) Your company name
- **City**: Your city
- **State/Province**: Your state or province
- **Country code**: Two-letter country code (e.g., US, GB, CA)

**⚠️ IMPORTANT:** 
- Remember your passwords! You'll need them to sign your app.
- Store your keystore file safely - if you lose it, you CANNOT update your app!
- The keystore file will be created in the `android/` directory

### Step 2: Update key.properties

Edit `android/key.properties` and replace the placeholder values:

```properties
storePassword=YOUR_ACTUAL_KEYSTORE_PASSWORD
keyPassword=YOUR_ACTUAL_KEY_PASSWORD
keyAlias=upload
storeFile=upload-keystore.jks
```

**Note:** The `storePassword` and `keyPassword` are usually the same (the password you entered when creating the keystore).

### Step 3: Verify Setup

Test your release build:

```bash
flutter build apk --release
```

or for App Bundle (recommended for Google Play):

```bash
flutter build appbundle --release
```

If everything is set up correctly, the build will succeed and use your release signing key.

## 🔒 Security Reminders

- ✅ `key.properties` is already in `.gitignore` - don't commit it!
- ✅ `*.jks` and `*.keystore` files are in `.gitignore` - don't commit them!
- ⚠️ **Backup your keystore file** to a secure location (password manager, encrypted drive, etc.)
- ⚠️ **Never share your keystore file or passwords** publicly
- ⚠️ If you lose your keystore, you'll need to create a new app listing on Google Play

## 📝 Troubleshooting

**Error: "key.properties not found"**
- Make sure `android/key.properties` exists
- Check that the file path in `key.properties` matches your keystore location

**Error: "Keystore was tampered with, or password was incorrect"**
- Double-check your passwords in `key.properties`
- Make sure there are no extra spaces or quotes

**Error: "Keystore file not found"**
- Verify the `storeFile` path in `key.properties` is correct
- The path should be relative to the `android/` directory

## ✅ You're Done!

Once you've completed these steps, your app is ready for release signing. The build system will automatically use your release keystore when building release versions of your app.

