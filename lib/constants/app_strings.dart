class AppStrings {
  AppStrings._(); // no object needed, only constants

  // ---------- Common ----------
  static const String email = "Email";
  static const String emailAddress = "Email Address";
  static const String password = "Password";
  static const String confirmPassword = "Confirm Password";
  static const String fullName = "Full Name";
  static const String username = "Username";
  static const String continueText = "Continue";
  static const String saving = "Saving...";
  static const String orContinueWith = "Or continue with";
  static const String apple = "Apple";
  static const String google = "Google";
  static const String somethingWentWrong = "Something went wrong. Please try again.";

  // ---------- Validation ----------
  static const String fillAllFields = "Please fill in all fields";
  static const String enterEmailAndPassword = "Please enter your email and password";
  static const String enterNameAndUsername = "Please enter your name and username";
  static const String nameRequired = "Full name is required";
  static const String usernameRequired = "Username is required";
  static const String usernameNoSpaces = "Username cannot contain spaces";
  static const String emailRequired = "Email is required";
  static const String invalidEmail = "Please enter a valid email";
  static const String passwordRequired = "Password is required";
  static const String passwordTooShort = "Password must be at least 6 characters";
  static const String confirmPasswordRequired = "Please confirm your password";
  static const String passwordsDoNotMatch = "Passwords do not match";
  static const String agreeToTerms = "Please agree to the terms to continue";
  static const String selectAtLeastOneInterest = "Please select at least one interest";

  // ---------- Login ----------
  static const String welcomeBack = "Welcome back";
  static const String loginToContinue = "Login to continue";
  static const String forgotPassword = "Forget Password?";
  static const String logIn = "Log in";
  static const String loggingIn = "Logging in...";
  static const String dontHaveAccount = "Don't have an account? ";
  static const String signUp = "Sign up";
  static const String loginFailed = "Login failed";

  // ---------- Create Account ----------
  static const String createAccount = "Create Account";
  static const String createAccountSubtitle = "Create your account to get started";
  static const String creatingAccount = "Creating account...";
  static const String alreadyHaveAccount = "Already have an account? ";
  static const String iAgreeTo = "I agree to the ";
  static const String termsOfService = "Terms of Service";
  static const String and = " and ";
  static const String privacyPolicy = "Privacy Policy";
  static const String signUpFailed = "Sign up failed";

  // ---------- Forgot Password ----------
  static const String forgotPasswordTitle = "Forgot Password";
  static const String forgotPasswordSubtitle = "Enter your email to reset your password";
  static const String sendResetLink = "Send Reset Link";
  static const String sending = "Sending...";
  static const String backToLogin = "Back to login";
  static const String resetLinkSent = "Password reset link sent. Please check your email.";
  static const String resetEmailFailed = "Failed to send reset email";

  // ---------- Complete Profile ----------
  static const String completeYourProfile = "Complete Your Profile";
  static const String completeProfileSubtitle = "Add a few details to help others\nknow you better.";
  static const String enterFullName = "Enter your full name";
  static const String enterUsername = "Enter username";
  static const String bioOptional = "Bio (optional)";
  static const String bioHint = "Tell us about yourself";
  static const String profileSaveFailed = "Failed to save profile";

  // ---------- Select Interests ----------
  static const String selectInterests = "Select Interests";
  static const String selectInterestsSubtitle = "Choose topics you're interested in\nto personalize your experience.";
  static const String interestsSaveFailed = "Failed to save interests";

  // Interest names (also saved to Firestore, so don't change spelling)
  static const String technology = "Technology";
  static const String design = "Design";
  static const String business = "Business";
  static const String marketing = "Marketing";
  static const String photography = "Photography";
  static const String travel = "Travel";
  static const String music = "Music";
  static const String sports = "Sports";
  static const String books = "Books";
  static const String health = "Health";

  // ---------- Calls ----------
  static const String calls = "Calls";
  static const String all = "All";
  static const String voice = "Voice";
  static const String video = "Video";
  static const String recent = "Recent";
  static const String noCallsYet = "No calls yet";
  static const String callingNotAvailable = "Calling isn't available yet";
  static const String outgoingVoice = "Outgoing Voice";
  static const String outgoingVideo = "Outgoing Video";
  static const String missedVoice = "Missed Voice";
  static const String missedVideo = "Missed Video";
  static const String yesterday = "Yesterday";
  static const String unknown = "Unknown";

  // ---------- OTP Verification ----------
  static const String verifyYourAccount = "Verify Your Account";
  static const String codeSentTo = "We've sent a 6-digit code to";
  static const String didntReceiveCode = "Didn't receive the code?";
  static const String resendCode = "Resend Code";

  // ---------- User Details ----------
  static const String contactInfo = "Contact Info";
  static const String audioCall = "Audio Call";
  static const String videoCall = "Video Call";
  static const String message = "Message";
  static const String bio = "Bio";
  static const String interests = "Interests";
  static const String noBioYet = "No bio yet";
  static const String noUsername = "No username";
  static const String noInterestsYet = "No interests added";

  // ---------- Online Status ----------
  static const String online = "Online";
  static const String offline = "Offline";
  static const String lastSeenToday = "Last seen today at ";
  static const String lastSeenYesterday = "Last seen yesterday at ";
  static const String lastSeenOn = "Last seen ";

  // ---------- Chat ----------
  static const String sayHello = "Say hello 👋";
  static const String typeMessage = "Type a message...";
}