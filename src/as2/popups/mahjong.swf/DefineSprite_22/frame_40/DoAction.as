stop();
if(_parent.win)
{
   if(_root.camera.scene.char.avatar.checkEvent("gotAmulet"))
   {
      _root.showSay(_root.camera.scene.char2, "Lucky guess!");
      _root.camera.scene.char2.sayFunction = function()
      {
         _root.camera.scene.char2.sayFunction = function()
         {
            _root.popup("mahjong.swf", true);
         };
      };
   }
   else
   {
      _root.showSay(_root.camera.scene.char2, "Lucky guess! Here,\ntake the amulet.");
      _root.camera.scene.char2.sayFunction = function()
      {
         _root.camera.scene.char.avatar.completeEvent("gotAmulet");
         _root.camera.scene.char2.avatar.overshirtFrame = 1;
         _root.camera.scene.char2.avatar.setParts();
         _root.camera.scene.char.avatar.getItem(32);
         _root.pickedItem = 32;
         _root.popup("getcard.swf");
         _root.camera.scene.char2.talkyText = "You've already won the\namulet, but you can play\nagain if you'd like.";
         _root.camera.scene.char2.sayFunction = function()
         {
            _root.popup("mahjong.swf", true);
         };
      };
   }
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
else
{
   _root.showSay(_root.camera.scene.char2, "Sorry, that's wrong.\nTry again sometime.");
   _root.camera.scene.char2.sayFunction = function()
   {
      _root.camera.scene.char2.sayFunction = function()
      {
         _root.popup("mahjong.swf", true);
      };
   };
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
