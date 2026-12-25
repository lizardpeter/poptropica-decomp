package duckGamePopup_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol182")]
   public dynamic class redDuck_25 extends MovieClip
   {
      
      public var mcTf:MovieClip;
      
      public function redDuck_25()
      {
         super();
         addFrameScript(30,this.frame31,67,this.frame68);
      }
      
      internal function frame31() : *
      {
         gotoAndPlay("swim");
      }
      
      internal function frame68() : *
      {
         stop();
      }
   }
}

