screen.btnGiveUp._visible = false;
if(_root.desc == "InterrogationRoom")
{
   screen.message.gotoAndStop(2);
}
else if(_root.desc == "Gallery2")
{
   screen.message.gotoAndStop(3);
   screen.btnGiveUp._visible = true;
}
screen.btnTryAgain.onRelease = function()
{
   if(_root.desc == "HallwayCloset")
   {
      _root.char.loadScene("HallwayCloset", 150, 360);
   }
   else if(_root.desc == "StatueRoom")
   {
      _root.char.loadScene("StatueRoom", 255, 530);
   }
   else if(_root.desc == "InterrogationRoom")
   {
      _root.char.avatar.FunBrain_so.data.cf_replayingChair = true;
      _root.char.loadScene("InterrogationRoom", 580, 510);
   }
   else if(_root.desc == "Gallery2")
   {
      _root.char.loadScene("Gallery2", 700, 680);
   }
   else
   {
      _root.char.loadScene("GuardRoom", 2250, 1630);
   }
};
screen.btnGiveUp.onRelease = function()
{
   _root.char.loadScene("Gallery1", 2460, 730);
};
screen._alpha = 0;
screen.onEnterFrame = function()
{
   if(this._alpha < 100)
   {
      this._alpha += 10;
   }
   else
   {
      delete this.onEnterFrame;
   }
};
screen.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
screen.btnTryAgain.onRollOver = screen.btnGiveUp.onRollOver = _root.useArrow;
