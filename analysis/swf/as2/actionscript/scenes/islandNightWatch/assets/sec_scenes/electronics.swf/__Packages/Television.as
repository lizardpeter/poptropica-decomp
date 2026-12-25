class Television extends MovieClip
{
   var bounds;
   var curScreen;
   var mask;
   var randScreen;
   var srcScreen;
   function Television()
   {
      super();
   }
   function init()
   {
      this.bounds = new flash.geom.Rectangle(0,0,this.mask._width,this.mask._height);
      this.randScreen.init(this.bounds);
      this.curScreen = this.randScreen;
   }
   function sourceMode()
   {
      this.randScreen.turnOff();
      if(this.srcScreen == null)
      {
         this.srcScreen = SrcScreen(this.attachMovie("SrcScreen","srcScreen",this.getNextHighestDepth()));
         this.srcScreen._x = this.mask._x;
         this.srcScreen._y = this.mask._y;
         this.srcScreen.swapDepths(this.randScreen);
         this.srcScreen.setMask(this.mask);
         this.srcScreen.init(this.bounds);
      }
      this.curScreen = this.srcScreen;
   }
   function turnOn()
   {
   }
   function turnOff()
   {
   }
   function getBounds()
   {
      return this.bounds;
   }
   function getAspectRatio()
   {
      return this.mask._width / this.mask._height;
   }
   function getScreen()
   {
      return this.curScreen;
   }
}
