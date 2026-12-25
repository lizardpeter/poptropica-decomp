function initChars()
{
   _root.sendSceneVisit();
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(60, 60, 0, 0, "specific", 0, norm, 14851698, 7881505, "open", 11, 1, 1, "hulaLady", "hulaLady", 14, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 0, norm, 16770129, 7881505, "open", 1, 1, 1, 38, "tourist", "tourist", 1, "distressedMom", "camera", 1);
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, norm, 16770129, 7881505, "open", 1, 1, 6, "tourist", "tourist", "tourist", 1, 1, "camera", 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
   trace("new townhall");
}
baseGround = 744;
gravity = 1.5;
leftLimit = 0;
rightLimit = 814;
upLimit = 0;
downLimit = 762;
roomName = "Town Hall";
roomNo = 30;
hasItems = false;
btnPlaque.onRollOver = _root.useArrow;
btnPlaque.onPress = function()
{
   _root.popup("sharkplaque.swf", true);
};
btnSharkMap.onRollOver = _root.useArrow;
btnSharkMap.onPress = function()
{
   _root.popup("sharkmap.swf", true);
};
btnBooks.onRollOver = _root.useArrow;
btnBooks.onPress = function()
{
   _root.hideSay(char.targetPlayer);
   _root.hideSay(char);
   _root.responding = true;
   _root.showSay(char, "These books look more\ndecorative than useful.");
};
_root.makeBackground();
_root.loadSceneChars(3);
