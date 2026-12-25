package duckGamePopup_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol80")]
   public dynamic class evilDuck_7 extends MovieClip
   {
      
      public var mcTf:MovieClip;
      
      public function evilDuck_7()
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

