function btnPress()
{
   if(this._currentframe == 1)
   {
      this.pressed = true;
      this.play();
   }
   else
   {
      this.pressed = false;
      this.onEnterFrame = moveBack;
   }
}
function moveBack()
{
   if(this._currentframe > 1)
   {
      this.prevFrame();
   }
   else
   {
      delete this.onEnterFrame;
   }
}
function pressSun()
{
   if(btn1.pressed && !btn2.pressed && !btn3.pressed && !btn4.pressed && btn5.pressed && !btn6.pressed && btn7.pressed)
   {
      _root.camera.scene.emptyFountain();
      closeGame();
   }
   i = 0;
   while(i <= 7)
   {
      btn = this["btn" + i];
      btn.pressed = false;
      btn.onEnterFrame = moveBack;
      i++;
   }
}
if(_root.camera.scene.char.avatar.checkItem(116))
{
   i = 0;
   while(i <= 7)
   {
      btn = this["btn" + i];
      btn.num = i;
      btn.pressed = false;
      btn.onRollOver = _root.useArrow;
      btn.onRelease = btnPress;
      i++;
   }
}
