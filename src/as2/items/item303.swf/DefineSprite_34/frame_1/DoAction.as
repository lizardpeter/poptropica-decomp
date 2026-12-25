function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, 1, 1, a.hairFrame, "MTHkimono01", "MTHkimono01", 1, 1, 1, "MTHkimono01");
}
function checkPassport()
{
   if(_root.char.avatar.checkItem(317))
   {
      return;
   }
   pauseCheck = _root.camera.scene.createEmptyMovieClip("passportPauseCheck", _root.camera.scene.getNextHighestDepth());
   pauseCheck.onEnterFrame = function()
   {
      if(!this._parent.pausedGame)
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = true;
         _root.manualSay(this._parent.char, "What's this in the\nkimono's pocket?");
         this._parent.char.sayFunction = function()
         {
            delete this.sayFunction;
            this.avatar.getItem(317);
            _root.pickedItem = 317;
            _root.camera.scene.setPassport();
            _root.popup("getcard.swf");
            _root.takeClick._visible = false;
         };
      }
   };
}
btnColor1.onRelease = function()
{
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, 1, 1, a.hairFrame, "MTHkimono01", "MTHkimono01", 1, 1, 1, "MTHkimono01");
   outfit.model.action("pop");
   recolorBitmapChar();
};
btnColor2.onRelease = function()
{
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, 1, 1, a.hairFrame, "MTHkimono02", "MTHkimono02", 1, 1, 1, "MTHkimono02");
   outfit.model.action("pop");
   recolorBitmapChar();
};
btnColor3.onRelease = function()
{
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, 1, 1, a.hairFrame, "MTHkimono03", "MTHkimono03", 1, 1, 1, "MTHkimono03");
   outfit.model.action("pop");
   recolorBitmapChar();
};
btnUse.onRelease = function()
{
   checkPassport();
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
