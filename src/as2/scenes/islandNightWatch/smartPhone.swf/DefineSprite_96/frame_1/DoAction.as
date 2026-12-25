function initPiP()
{
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf", npc);
   this.onEnterFrame = function()
   {
      if(npc.loadingFinished)
      {
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 10066329, "open", 17, "wwrough", "tyson", "realityteen", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1");
         npc.avatar.nextFrame();
         npc.nextFrame();
         npc.coordinates.x = -5;
         npc.coordinates.y = 0;
         npc.localToGlobal(npc.coordinates);
         npc.talkHeight = 130;
         npc._visible = false;
         _root.sayDepth = _root.popupDepth + 10;
         _root.camera.scene.pausedGame = false;
         this.onEnterFrame = function()
         {
            cD++;
            if(cD >= 30)
            {
               delete this.onEnterFrame;
               npc.avatar.head.eyes.pupils.gotoAndStop(2);
               button_accept.onPress = function()
               {
                  updateName($npc);
                  delete button_accept.onPress;
               };
               button_accept._visible = true;
               button_cancel._visible = true;
            }
         };
      }
   };
}
function showHelp()
{
   _root.trc("Show Help!");
   npc.coordinates.x = -5;
   npc.coordinates.y = 0;
   npc.localToGlobal(npc.coordinates);
   npc.talkHeight = 100;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   npc._visible = true;
   pipBG._visible = true;
   _root.manualSay(npc, "The security camera button\nwill show you a live feed\nfrom the mall's security cameras.");
   securityCamHL.play();
   npc.sayFunction = function()
   {
      _root.manualSay(npc, "The contacts button\nwill show a list of contacts\n that you can call.");
      contactsHL.play();
      npc.sayFunction = function()
      {
         _root.manualSay(npc, "The notes button\nwill show you any notes\nI might scribble down.");
         notesHL.play();
         npc.sayFunction = function()
         {
            if(_parent.char.avatar.checkEvent("nightwatch_usedPhone"))
            {
               delete npc.sayFunction;
               _global.setTimeout(Delegate.create(this, hideHelp), 600);
            }
            else
            {
               _root.manualSay(npc, "So let's give the\nsecurity camera a try.");
               npc.sayFunction = function()
               {
                  delete npc.sayFunction;
                  _parent.freezeControls = false;
                  _root.takeClick._visible = false;
                  _root.useArrow();
                  _root.manualSay(npc, "Press the\nsecurity camera button.");
                  securityCamHL.play();
               };
            }
         };
      };
   };
}
function hideHelp()
{
   _root["say" + _root.sayDepth].removeMovieClip();
   delete _root.closePopupFunction;
   npc._visible = false;
   pipBG._visible = false;
}
npc._visible = false;
pipBG._visible = false;
button_securityCams.onPress = function()
{
   _parent.gotoState("securityCam");
};
button_contacts.onPress = function()
{
   _parent.gotoState("contacts");
};
button_notePad.onPress = function()
{
   _parent.gotoState("notePad");
};
button_planetSlug.onPress = function()
{
   _parent.gotoState("planetSlug");
};
initPiP();
