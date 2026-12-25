next_btn._visible = false;
back_btn._visible = true;
APP_NUM = 153;
application.onRollOver = _root.useArrow;
if(_root.avatar.checkItem(APP_NUM) || _root.avatar.checkEvent("rtv_startedSeason"))
{
   application._visible = false;
}
else
{
   application.onRelease = function()
   {
      delete this.onRelease;
      this.vx = 0;
      this.onEnterFrame = function()
      {
         this._rotation += 2;
         if(this._rotation > 20)
         {
            this.vx += 1.5;
            this._x += this.vx;
            if(this._x > 800)
            {
               delete this.onEnterFrame;
               _root.pickedItem = APP_NUM;
               _root.avatar.getItem(APP_NUM);
               _root.popupBack._visible = false;
               _root.popup("getcard.swf");
            }
         }
      };
   };
}
