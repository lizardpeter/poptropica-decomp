class CharGlow extends MovieClip
{
   var arr;
   var myChar;
   var onEnterFrame;
   var outerGlow;
   function CharGlow()
   {
      super();
      this.outerGlow = new flash.filters.GlowFilter(14613502,0.5,0,0,0,3,false);
      this.arr = [this.outerGlow];
   }
   function doStart(char)
   {
      this.myChar = char;
      char.filters = this.arr;
      this.onEnterFrame = this.doGrow;
   }
   function doGrow()
   {
      this.myChar._alpha -= 0.1;
      if(this.outerGlow.blurX <= 20)
      {
         this.outerGlow.alpha += 0.1;
         this.outerGlow.blurX = this.outerGlow.blurY += 0.1;
         this.outerGlow.strength += 0.5;
      }
      else
      {
         this.outerGlow.blurX = this.outerGlow.blurY += 12;
         this.outerGlow.alpha = 1;
         this.outerGlow.strength += 1;
         this.outerGlow.knockout = true;
         this.onEnterFrame = this.doShrink;
      }
      this.myChar.filters = this.arr;
   }
   function doShrink()
   {
      if(this.outerGlow.blurX > 12)
      {
         this.outerGlow.blurX = this.outerGlow.blurY = 12;
      }
      this.outerGlow.alpha -= 0.1;
      this.outerGlow.blurX = this.outerGlow.blurY -= 0.2;
      this.outerGlow.strength -= 1;
      this.myChar._alpha -= 0.5;
      this.myChar.filters = this.arr;
      if(this.outerGlow.blurX <= 1)
      {
         delete this.onEnterFrame;
         this.myChar._visible = false;
         this.removeMovieClip();
      }
   }
}
