package duckGamePopup_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol148")]
   public dynamic class orangeDuck_20 extends MovieClip
   {
      
      public var mcTf:MovieClip;
      
      public function orangeDuck_20()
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

