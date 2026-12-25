package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol500")]
   public dynamic class winPortraits_116 extends MovieClip
   {
      
      public var portrait:MovieClip;
      
      public var characterSBorder:MovieClip;
      
      public function winPortraits_116()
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

