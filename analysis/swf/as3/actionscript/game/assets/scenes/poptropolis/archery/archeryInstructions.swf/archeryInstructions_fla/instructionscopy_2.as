package archeryInstructions_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol24")]
   public dynamic class instructionscopy_2 extends MovieClip
   {
      
      public var btnNext:SimpleButton;
      
      public var btnBack:SimpleButton;
      
      public function instructionscopy_2()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

