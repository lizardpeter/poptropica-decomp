gotoAndStop("swim");
play();
head.lEye.gotoAndPlay("open");
head.rEye.gotoAndPlay("open");
if(this._parent.char.hurting)
{
   head.gotoAndPlay("idle");
}
else
{
   this.onEnterFrame = this._parent.cudaSwim;
}
