stop();
npc.avatar.head.mouth.gotoAndStop(mouthFrame);
if(_root.camera.scene.char.avatar.checkEvent("gotDeclaration"))
{
   _root.showSay(_root.camera.scene.char1, "You're getting good at that!");
   _root.camera.scene.char1.sayFunction = function()
   {
      _root.camera.scene.char1.talkyText = "You have the document you wanted,\nbut you can piece the painting\ntogether again if you'd like.";
      _root.camera.scene.char1.sayFunction = function()
      {
         _root.popup("malidocs.swf", true);
      };
   };
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
else
{
   _root.showSay(_root.camera.scene.char1, "A promise is a promise.\nThe document is yours.");
   _root.camera.scene.char1.sayFunction = function()
   {
      _root.camera.scene.char.avatar.completeEvent("gotDeclaration");
      _root.camera.scene.char.avatar.getItem(31);
      _root.pickedItem = 31;
      _root.popup("getcard.swf");
      _root.camera.scene.char1.talkyText = "You have the document you wanted,\nbut you can piece the painting\ntogether again if you'd like.";
      _root.camera.scene.char1.sayFunction = function()
      {
         _root.popup("malidocs.swf", true);
      };
   };
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
