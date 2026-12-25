function rollOverScreen()
{
   _root.useArrow();
   this.onEnterFrame = function()
   {
      this._alpha += (100 - this._alpha) / 4;
   };
}
function rollOutScreen()
{
   this.onEnterFrame = function()
   {
      this._alpha += (50 - this._alpha) / 4;
   };
}
function chooseScreen()
{
   if(this == mirror.screen3 && _root.avatar.FunBrain_so.data.transportingHercules)
   {
      _root.manualSay(_root.camera.scene.char1, "I really don't want\nto visit Aphrodite.");
      _root.popupBack.btnClose.onRelease();
   }
   else if(this == mirror.screen4 && _root.avatar.FunBrain_so.data.transportingHercules && _root.avatar.checkEvent("myth_openedBlock"))
   {
      _root.manualSay(_root.camera.scene.char1, "Hey, I already\nhelped you there.");
      _root.popupBack.btnClose.onRelease();
   }
   else if(this == mirror.screen2 && _root.avatar.FunBrain_so.data.transportingHercules && _root.avatar.checkEvent("myth_movedBoulder"))
   {
      _root.manualSay(_root.camera.scene.char1, "I already moved the boulder.");
      _root.popupBack.btnClose.onRelease();
   }
   else if(this == mirror.screen1 && _root.avatar.FunBrain_so.data.transportingHercules && (!_root.avatar.checkItem(173) || !_root.avatar.checkItem(174)))
   {
      _root.manualSay(_root.camera.scene.char1, "I don't think\nyou're ready to face\nZeus yet, kid.");
      _root.popupBack.btnClose.onRelease();
   }
   else
   {
      _root.pointer.gotoAndStop("loading");
      takeClick.onRollOver = function()
      {
         _root.pointer.gotoAndStop("loading");
      };
      _root.char.exitRoom(this);
   }
}
if(_root.avatar.FunBrain_so.data.transportingHercules)
{
   savedClose = _root.popupBack.btnClose.onRelease;
   _root.popupBack.btnClose.onRelease = function()
   {
      _root.avatar.FunBrain_so.data.transportingHercules = false;
      this.onRelease = savedClose;
      savedClose();
   };
}
for(i = 1; i <= 4; i++)
{
   screen = mirror["screen" + i];
   screen.onRollOver = rollOverScreen;
   screen.onRollOut = rollOutScreen;
   screen.onRelease = chooseScreen;
}
mirror.screen1.desc = ["MythMain", 2950, 1110];
mirror.screen2.desc = ["Cerberus", 1760, 500];
mirror.screen3.desc = ["PoseidonBeach", 1540, 788];
mirror.screen4.desc = ["PoseidonWater", 1643, 2032];
if(!_root.avatar.checkEvent("myth_sawPoseidonBlock"))
{
   mirror.screen4._visible = false;
}
if(!_root.avatar.checkEvent("myth_sawCerberus"))
{
   mirror.screen2._visible = false;
}
