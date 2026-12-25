function makeHost()
{
   host.createNPC(0, 0, 0, 0, "random", undefined, "both");
   host.avatar.nextFrame();
   delete host.onRollOver;
   delete host.onPress;
   setLook();
}
function setLook()
{
   host._x = Math.random() * 60 - 30;
   host._xscale = 100 * (2 * Math.round(Math.random()) - 1);
   host.avatar.head._yscale = host.avatar.hair._yscale = 100;
   if(_parent.gamesWon > 0)
   {
      host.avatar.loadPartsFromSO();
   }
   else if(Math.random() < 0.5)
   {
      look = robotLooks[Math.floor(Math.random() * robotLooks.length)];
      host.avatar.setLook(look.split(","));
   }
   else
   {
      host.avatar.createRandomParts(undefined, "both");
   }
   if(Math.random() < 0.5)
   {
      host.avatar.itemFrame = Math.ceil(Math.random() * host.avatar.item._totalframes);
   }
   else
   {
      host.avatar.itemFrame = 1;
   }
   host.avatar.setParts();
   host.avatar.head.mouth.gotoAndStop("talk");
   this._xscale = this._yscale = Math.random() * 200 + 100;
   bg.gotoAndStop(_parent.gameShowFrames[Math.floor(Math.random() * _parent.gameShowFrames.length)]);
   offset = this._xscale - 100;
   bg._x = Math.random() * offset - offset / 2;
}
function showTimer()
{
   if(Math.random() * 30 < 1)
   {
      setLook();
      actionName = actionNames[Math.floor(Math.random() * actionNames.length)];
      host.avatar.gotoAndPlay(actionName);
   }
}
actionNames = ["stand", "walk", "run", "falling", "skid", "push", "laugh", "cry", "angry", "roll", "proud", "stomp", "grief", "wave", "think", "drink2", "hurt", "duck", "throw", "score", "sit", "hammer", "soar", "dizzy", "focus", "hurl", "salute", "sing", "attack", "guitar", "sword", "tossup", "twirl", "type"];
robotLooks = ["1,0xA0BFBE,0x999999,8427672,52,squint,1,GSrProf,4,MTferris,MTtownie02,subGuide,1,1,GSrProf,GSrProf,1,none:", "1,0xC4506F,0x0x999999,10240088,52,squint,1,GSrAthlet,4,MTferris,MTtownie02,subGuide,1,1,GSrAthlet,GSrAthlet,1,none:", "1,0x528994,0x999999,4287862,45,squint,1,GSrAthlet02,4,1,1,subGuide,1,1,GSrAthlet02,GSrAthlet02,1,none:", "1,0xE37B0C,0x999999,11887113,60,squint,1,GSrPopc,4,MTferris,GSrPopc,subGuide,1,1,GSrPopc,GsrPopc,1,none:", "1,0xDBB15B,0x999999,11504968,48,squint,1,GSrHost,4,1,GSrHost,subGuide,1,1,GSrHost,GSrHost,1,none:"];
host.loadMovie("char.swf");
onEnterFrame = function()
{
   if(host.loadingFinished && _parent.readyToLoadChars)
   {
      onEnterFrame = showTimer;
      makeHost();
   }
};
