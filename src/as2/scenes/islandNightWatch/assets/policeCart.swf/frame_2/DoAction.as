loadingFinished = true;
charClip.avatar.gotoAndPlay("ride");
charClip.avatar.head.eyes.pupils.gotoAndStop(1);
delete charClip.onEnterFrame;
delete charClip.onRollOver;
delete charClip.onPress;
_root.convertToBitmap(vectorArt, true);
