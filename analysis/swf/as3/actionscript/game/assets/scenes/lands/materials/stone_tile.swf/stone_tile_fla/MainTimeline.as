package stone_tile_fla
{
   import flash.display.MovieClip;
   
   [SWF(width="100",height="100",backgroundColor="#ffffff",frameRate="24")]
   public dynamic class MainTimeline extends MovieClip
   {
      
      public function MainTimeline()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         trace(1 & 4);
      }
   }
}

