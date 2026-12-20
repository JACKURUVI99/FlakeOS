# Chrome ships in the base packages, so it never goes through
# flakeos-install-browser, and fresh installs mark every migration as already
# applied. /etc/skel gives it its flags, but the native messaging hosts the
# bundled extensions talk to have to be registered here.
flakeos-install-chromium-copy-url
flakeos-install-chromium-ytdlp

# Its first profile starts on the system title bar, for FlakeOS's titlebar when
# it floats. A lock left in the profile directory by the image build reads as a
# running browser, so the next login gets the retry.
flakeos-install-chromium-system-title-bar >/dev/null ||
  flakeos-provision-next-boot add flakeos-install-chromium-system-title-bar
