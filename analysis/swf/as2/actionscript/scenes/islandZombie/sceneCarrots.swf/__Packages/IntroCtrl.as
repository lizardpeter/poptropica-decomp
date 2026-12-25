class IntroCtrl
{
   var display;
   var intro;
   var ldr;
   var loadScreen;
   var loading;
   var pixer;
   var scene;
   var timer;
   function IntroCtrl(sc, ps)
   {
      this.scene = sc;
      this.loadScreen = this.scene.loadScreen;
      this.loadScreen._x = this.loadScreen._y = 0;
      this.display = this.scene.createEmptyMovieClip("pixDisplay",this.scene.getNextHighestDepth());
      this.pixer = ps;
      this.pixer.addList(this.loadScreen,this.display,false,640,480,0,0);
   }
   function doLoad()
   {
      this.intro = this.scene.createEmptyMovieClip("intro",this.scene.getNextHighestDepth());
      this.intro._visible = false;
      this.ldr = new MovieClipLoader();
      this.ldr.addListener(this);
      this.ldr.loadClip("scenes/islandZombie/assets/introTerror.swf",this.intro);
      this.loading = true;
      this.timer = 0;
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.update);
   }
   function onLoadInit(mc)
   {
      this.ldr.removeListener(this);
      this.pixer.changeSrc(this.loadScreen,this.intro);
      this.loading = false;
      this.loadScreen.swapDepths(this.scene.getNextHighestDepth());
      this.loadScreen.removeMovieClip();
      this.intro.introDone = mx.utils.Delegate.create(this,this.introDone);
   }
   function update()
   {
      if(this.loading == true)
      {
         this.timer++;
         if(this.timer == 16)
         {
            this.loadScreen.fldLoading.text = "LOADING.";
         }
         else if(this.timer == 32)
         {
            this.loadScreen.fldLoading.text = "LOADING..";
         }
         else if(this.timer == 48)
         {
            this.loadScreen.fldLoading.text = "LOADING...";
            this.timer = 0;
         }
      }
      this.pixer.update();
   }
   function introDone()
   {
      this.display.onRelease = mx.utils.Delegate.create(this,this.endIntro);
   }
   function endIntro()
   {
      this.pixer.clearList();
      this.display.removeMovieClip();
      this.intro.removeMovieClip();
      delete this.ldr;
      this.scene.introDone();
   }
}
