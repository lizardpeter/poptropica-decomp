function init()
{
   segwayBody.charClip.avatar.head.eyes.pupils.gotoAndStop(1);
   delete segwayBody.charClip.onEnterFrame;
   delete segwayBody.charClip.onRollOver;
   delete segwayBody.charClip.onPress;
   segwayBody.charClip.startY = segwayBody.charClip._y;
   angle = 360;
   onRollOver = _root.exitClickRollOver;
   targetFunction = reachSegway;
   savedHighJump = char.highJump;
   savedLowJump = char.lowJump;
   savedMinJump = char.minJump;
   cookie = char.avatar.FunBrain_so.data;
   cookie.segwayScene = _root.desc;
   if(cookie.segwayEntered)
   {
      _X = char._x;
      _Y = char._y;
      enterSegway();
   }
   else
   {
      _X = cookie.segwayX;
      _Y = cookie.segwayY;
      exitSegway();
   }
   if(char.avatar.checkEvent("nightwatch_gotJob") && !char.avatar.checkEvent("nightwatch_chargedSegway"))
   {
      targetFunction = blockFromSegway;
   }
   else
   {
      delete useCharger;
   }
}
function clickEnterSegway()
{
   segwayBody.charClip.avatar.setLook(char.avatar.getLook());
   segwayBody.charClip.avatar.loadPartsFromSO();
   segwayBody.charClip.avatar.setParts();
   segwayBody.charClip.avatar.hair.hat.gotoAndStop(char.avatar.hair.hat._currentframe);
   segwayBody.charClip.avatar.head.facial.hat.gotoAndStop(char.avatar.head.facial.hat._currentframe);
   char.clickClipTarget(this);
}
function reachSegway()
{
   char.avatar.completeEvent("nightwatch_ridingSegway");
   cookie.segwayEntered = true;
   enterSegway();
}
function enterSegway()
{
   _root.pointer.labelFld.text = labelText = "HOP OFF";
   onRelease = clickExitSegway;
   segwayBody.charClip._y = 0;
   segwayBody.charClip._visible = true;
   char._visible = false;
   onEnterFrame = moveSegway;
   char.highJump = -10;
   char.lowJump = -10;
   char.minJump = -10;
   char.talkHeight = 150;
   char.speedFactor = 1.5;
}
function clickExitSegway()
{
   if(char.jumping)
   {
      return undefined;
   }
   char.avatar.deleteEvent("nightwatch_ridingSegway");
   cookie.segwayEntered = false;
   cookie.segwayX = _X;
   cookie.segwayY = _Y;
   char._y -= 30;
   exitSegway();
}
function exitSegway()
{
   delete onEnterFrame;
   _root.pointer.labelFld.text = labelText = "RIDE";
   onRelease = clickEnterSegway;
   segwayBody.charClip._visible = false;
   char._visible = true;
   char.highJump = savedHighJump;
   char.lowJump = savedLowJump;
   char.minJump = savedMinJump;
   char.talkHeight = null;
   char.speedFactor = 1;
}
function moveSegway()
{
   vx = (char._x - _X) / 4;
   _X = _X + vx;
   _Y = char._y;
   _xscale = char.dir * 100;
   segwayBody._rotation += (- Math.abs(char.speed)) * 0.4;
   ar = (- segwayBody._rotation) / 20;
   vr += ar;
   vr *= 0.8;
   segwayBody._rotation += vr;
   segwayBody.charClip.avatar.head._rotation = segwayBody.charClip.avatar.hair._rotation = - segwayBody._rotation;
   segwayBody.charClip.avatar.head._y += char.vSpeed;
   segwayWheel._rotation += (- Math.abs(vx)) * 2;
   segwayBody.charClip._y += (segwayBody.charClip.startY - segwayBody.charClip._y) / 2;
   segwayBody.charClip.avatar.head.mouth.gotoAndStop(char.avatar.head.mouth._currentframe);
   if(char._visible)
   {
      char._visible = false;
   }
   targetDepth = char.getDepth() - 1;
   if(this.getDepth() != targetDepth)
   {
      this.swapDepths(targetDepth);
      _root.trc("swapped depth " + Math.round(Math.random() * 100));
   }
   char.speedFactor = 1.5;
}
function fallOffSegway()
{
   clickExitSegway();
   char.hitChar(12,-20,char.speed,null);
   char.blur.blurX = 0;
   char.filters = char.filtersArray;
   onEnterFrame = adjustAfterFall;
}
function adjustAfterFall()
{
   segwayBody._rotation += (- segwayBody._rotation) / 4;
   if(!char.jumping)
   {
      delete this.onEnterFrame;
      scene.fellOffSegway();
   }
}
function blockFromSegway()
{
   _root.manualSay(char,"Looks like it needs\nto be charged.");
}
function useCharger()
{
   if(!_visible)
   {
      _root.manualSay(char,"Maybe I could use this\nto charge the scooter.");
      return undefined;
   }
   scene.createEmptyMovieClip("segwayChargeTarget",scene.getNextHighestDepth());
   scene.segwayChargeTarget._x = this._x + 50;
   scene.segwayChargeTarget._y = this._y;
   char.clickClipTarget(scene.segwayChargeTarget);
   scene.segwayChargeTarget.targetFunction = chargeSegway;
}
function chargeSegway()
{
   _root.takeClick._visible = true;
   delete useCharger;
   char._xscale = char.charScale;
   char.action("salute");
   charger.play();
}
function finishCharging()
{
   _root.manualSay(char,"That didn\'t last long.\nLet\'s hope it worked.");
   char.avatar.deleteItem(733);
   char.avatar.completeEvent("nightwatch_chargedSegway");
   targetFunction = reachSegway;
   _root.takeClick._visible = false;
}
loadingFinished = true;
scene = _parent;
char = scene.char;
vx = 0;
vr = 0;
ar = 0;
segwayBody.charClip.avatar.gotoAndPlay("read");
