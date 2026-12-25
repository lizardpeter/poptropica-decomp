function action()
{
   if(this._currentframe == 1)
   {
      gotoAndStop(2);
      this._parent.robotMouth.gotoAndStop(2);
   }
   else
   {
      gotoAndStop(1);
      this._parent.robotMouth.gotoAndStop(1);
   }
}
stop();
