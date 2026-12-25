function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.navBar.btnSave._x = _root.navBar.btnInventory._x = _root.navBar.btnWardrobe._x = _root.navBar.btnMap._x = -1000;
   _root.btnPause._visible = false;
   _root.trackCampaign(campaignName, "RedirectingRegistration");
   checkSaved();
   popup.bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   popup.btnSave.onRollOver = _root.useArrow;
   popup.btnSave.onRelease = function()
   {
      _root.navBar.btnSave.onRelease();
   };
   popup.btnExit.onRollOver = _root.useArrow;
   popup.btnExit.onRelease = function()
   {
      _root.loadSceneAS3("game.scenes.hub.town.Town");
   };
   savedCloseFunction = _root.closePopup2;
   _root.closePopup2 = function()
   {
      savedCloseFunction();
      checkSaved();
   };
}
function init2()
{
}
function checkSaved()
{
   if(char.avatar.isRegistred())
   {
      popup.btnSave._visible = false;
      popup.intro.nextFrame();
   }
}
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
baseGround = char._y;
roomName = "Redirect to Registration";
roomNo = 1129;
var campaignName = "Realms";
_root.loadSceneChars(0);
