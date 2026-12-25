class LoseScreen extends MovieClip
{
   var fldScore;
   var onEnterFrame;
   var pix;
   var timer;
   function LoseScreen()
   {
      super();
   }
   function init(s, pClip, size)
   {
      this._alpha = 0;
      this.timer = 0;
      this.fldScore.text = "Score: " + s;
      this.pix = new PixClip(this,pClip,size,this._width,this._height,true,0,0);
      this.onEnterFrame = this.fadeIn;
   }
   function fadeIn()
   {
      this._x = - _root.camera._x;
      this._y = - _root.camera._y;
      if(this.timer < 1.5707963267948966)
      {
         this.timer += 0.1;
         this.pix.getDest()._alpha = 100 * Math.sin(this.timer);
      }
      else
      {
         this.timer = 0;
         this.pix.getDest()._alpha = 100;
         this.onEnterFrame = this.wait;
      }
      this.pix.update();
   }
   function wait()
   {
      this.pix.update();
      if(this.timer++ >= 60)
      {
         delete this.onEnterFrame;
         this._parent.endGame();
      }
   }
}
