package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol207")]
   public dynamic class ANIM_screenreadout_31 extends MovieClip
   {
      
      public var sEAL:MovieClip;
      
      public function ANIM_screenreadout_31()
      {
         super();
         addFrameScript(0,this.frame1,229,this.frame230);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame230() : *
      {
         gotoAndPlay(90);
      }
   }
}

