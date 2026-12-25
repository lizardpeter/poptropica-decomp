function makeHost()
{
   host.createNPC(0, 0, 0, 0, "random", undefined, "both");
   host.avatar.nextFrame();
   delete host.onRollOver;
   delete host.onPress;
   delete host.onRelease;
   setLook();
}
function setLook()
{
   host._x = Math.random() * 60 - 30;
   host._xscale = 100 * (2 * Math.round(Math.random()) - 1);
   host.avatar.head._yscale = host.avatar.hair._yscale = 100;
   host.avatar.createRandomParts(undefined, "both");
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
   bg.gotoAndStop(Math.ceil(Math.random() * bg._totalframes));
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
host.loadMovie("char.swf");
onEnterFrame = function()
{
   if(host.loadingFinished)
   {
      onEnterFrame = showTimer;
      makeHost();
   }
};
