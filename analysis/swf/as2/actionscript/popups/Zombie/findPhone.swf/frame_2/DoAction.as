function normalMousePointer()
{
   _root.pointer.gotoAndStop("arrow");
}
function unlockDoor()
{
   if(!_root.avatar.checkEvent("zombie_unlockedBunker"))
   {
      _root.avatar.completeEvent("zombie_unlockedBunker");
   }
   pcMC.mapAnimationMC.mapMC.unlockMC._visible = false;
   pcMC.mapAnimationMC.mapMC.magicDoor.gotoAndPlay("unlock");
   pcMC.btnCameraMC._visible = true;
   pcMC.btnCameraMC.gotoAndPlay("bling");
}
function showCamera()
{
   pcMC.btnCameraMC._visible = true;
   pcMC.btnCameraMC.gotoAndPlay("bling");
}
function hideLogin()
{
   trace("hideLogin!");
   pcMC.loginAnimationMC.loginMC._visible = false;
}
function exitApp()
{
   trace("exitAp!");
   pcMC.btnCameraMC._visible = false;
   pcMC.appAnimationMC.gotoAndPlay("exitApp");
   if(pcMC.mapAnimationMC._currentFrame > 1)
   {
      pcMC.mapAnimationMC.gotoAndPlay("exitApp");
   }
   trace("pcMC.loginAnimationMC.currentFrame = " + pcMC.loginAnimationMC._currentFrame);
   if(pcMC.loginAnimationMC._currentFrame != 56)
   {
      pcMC.loginAnimationMC.gotoAndPlay("exitApp");
   }
}
function takePicture()
{
   _root.camera.scene.takeScreenshot();
   pcMC.blingMC._visible = true;
   pcMC.blingMC.gotoAndPlay("takePicture");
}
function showLogin()
{
   trace("showLogin!");
   pcMC.mapAnimationMC.gotoAndStop(1);
   pcMC.loginAnimationMC.loginMC._visible = true;
   pcMC.mapAnimationMC.mapMC.unlockMC._visible = false;
   pcMC.appAnimationMC.appMC.blingMC._visible = pcMC.appAnimationMC.appMC.btnCameraMC._visible = false;
   pcMC.loginAnimationMC.gotoAndPlay("introAnimate");
   pcMC.appAnimationMC._visible = pcMC.loginAnimationMC.loginMC._visible = true;
   pcMC.appAnimationMC.gotoAndPlay("introAnimate");
   pcMC.loginAnimationMC.loginMC.loginErrorMC._visible = false;
   pcMC.loginAnimationMC.loginMC.tUN.text = pcMC.loginAnimationMC.loginMC.tPW.text = "";
}
function checkForEnter()
{
   var _loc1_ = Key.getCode();
   trace("keyPressed = " + _loc1_);
}
function checkLogin()
{
   if(pcMC.loginAnimationMC.loginMC.tUN.text.toUpperCase() == "DOCTOR" && pcMC.loginAnimationMC.loginMC.tPW.text.toUpperCase() == "AWESOME")
   {
      trace("showMap");
      pcMC.loginAnimationMC.gotoAndPlay("exitApp");
      pcMC.mapAnimationMC._visible = true;
      pcMC.mapAnimationMC.gotoAndPlay("scrollMap");
   }
   else
   {
      trace("showError");
      pcMC.loginAnimationMC.loginMC.loginErrorMC._visible = true;
   }
}
function hideError()
{
   pcMC.loginAnimationMC.loginMC.loginErrorMC._visible = false;
   pcMC.loginAnimationMC.loginMC.tUN.text = pcMC.loginAnimationMC.loginMC.tPW.text = "";
}
pcMC.appIconMC.onRollOver = _root.useArrow;
pcMC.appIconMC.onPress = showLogin;
pcMC.loginAnimationMC.loginMC._visible = false;
pcMC.loginAnimationMC.loginMC.btnSubmit.onPress = checkLogin;
pcMC.loginAnimationMC.loginMC.btnSubmit.onRollOver = _root.useArrow;
pcMC.loginAnimationMC.loginMC.loginErrorMC._visible = false;
pcMC.loginAnimationMC.loginMC.tUN.text = pcMC.loginAnimationMC.loginMC.tPW.text = "";
pcMC.loginAnimationMC.loginMC.loginErrorMC.btnRetry.onPress = hideError;
pcMC.loginAnimationMC.loginMC.loginErrorMC.btnRetry.onRollOver = _root.useArrow;
pcMC.loginAnimationMC.loginMC.tPW.onKeyDown = checkForEnter;
pcMC.loginAnimationMC.loginMC.btnExitMC.onPress = exitApp;
pcMC.loginAnimationMC.loginMC.btnExitMC.onRollOver = _root.useArrow;
pcMC.mapAnimationMC.mapMC.unlockMC.btnUnlock.onPress = unlockDoor;
pcMC.mapAnimationMC.mapMC.unlockMC.btnUnlock.onRollOver = _root.useArrow;
pcMC.mapAnimationMC._visible = false;
pcMC.appAnimationMC._visible = pcMC.blingMC._visible = pcMC.btnCameraMC._visible = false;
pcMC.btnCameraMC.onPress = takePicture;
pcMC.btnCameraMC.onRollOver = _root.useArrow;
pcMC.appAnimationMC.appMC.btnExitMC.onPress = exitApp;
pcMC.appAnimationMC.appMC.btnExitMC.onRollOver = _root.useArrow;
pcMC.mapAnimationMC.mapMC.intBuildings.onRollOver = normalMousePointer;
pcMC.loginAnimationMC.loginMC.loginBack.onRollOver = normalMousePointer;
pcMC.desktopMC.onRollOver = normalMousePointer;
var myListener = new Object();
myListener.onKeyDown = function()
{
   var _loc1_ = String(Selection.getFocus());
   while(_loc1_.indexOf(".") != -1)
   {
      _loc1_ = _loc1_.substr(_loc1_.indexOf(".") + 1,_loc1_.length);
   }
   trace("sSelction = " + _loc1_);
   if(_loc1_ == "tPW" && Key.getCode() == 13)
   {
      checkLogin();
   }
};
Key.addListener(myListener);
_root.pointer.gotoAndStop("arrow");
