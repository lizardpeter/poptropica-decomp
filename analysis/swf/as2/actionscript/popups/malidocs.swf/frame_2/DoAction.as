function talkWait()
{
   wait++;
   if(wait > maxWait)
   {
      wait = 0;
      nextFrame();
   }
}
function grow()
{
   this.sizeBubbles();
   if(this._xscale < 99)
   {
      this._xscale = this._yscale += (100 - this._xscale) / 2;
   }
   else
   {
      this._xscale = this._yscale = 100;
      delete this.onEnterFrame;
   }
}
function shrink()
{
   if(this._xscale > 1)
   {
      this._xscale = this._yscale += (- this._xscale) / 2;
   }
   else
   {
      this._xscale = this._yscale = 0;
      delete this.onEnterFrame;
   }
}
stop();
if(_root.camera.scene.char.avatar.checkEvent("gotDeclaration"))
{
   gotoAndStop("puzzle");
}
wait = 0;
win = false;
maxWait = 124;
onEnterFrame = talkWait;
bubble._xscale = bubble._yscale = 0;
bubble.fld.text = "You seem most interested\nin this foreign document.";
bubble.onEnterFrame = grow;
npc.avatar.head.mouth.gotoAndStop("talk");
mouthFrame = npc.avatar.mouthFrame;
onMouseDown = function()
{
   nextFrame();
};
