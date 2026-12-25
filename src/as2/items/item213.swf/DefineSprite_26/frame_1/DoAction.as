function teleport()
{
   if(cookie.userData.mechData.inMech)
   {
      _root.manualSay(_root.camera.scene.char, "I'm already in the Mech.");
   }
   else if(_root.desc == cookie.userData.mechData.mechScene)
   {
      char.mouseFollow = false;
      char.airControl = false;
      char.savedEnterFrame = char.onEnterFrame;
      mechPlatform = _root.camera.scene.mechPlatform;
      char.currentHit = mechPlatform;
      char._x = mechPlatform._x;
      char._y = mechPlatform._y;
      char.ground = mechPlatform._y;
      char.onEnterFrame = function()
      {
         this.onEnterFrame = this.savedEnterFrame;
      };
   }
   else
   {
      char.loadScene(cookie.userData.mechData.mechScene, cookie.userData.mechData.mechX, cookie.userData.mechData.mechY);
   }
}
char = _root.camera.scene.char;
cookie = char.avatar.FunBrain_so.data;
btnUse.onRelease = function()
{
   if(_root.island == "Steam")
   {
      teleport();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This will only work\non Steamworks Island.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
