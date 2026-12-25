package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol807")]
   public dynamic class gameFrame_171 extends MovieClip
   {
      
      public var screw:MovieClip;
      
      public var frameRock:MovieClip;
      
      public function gameFrame_171()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

