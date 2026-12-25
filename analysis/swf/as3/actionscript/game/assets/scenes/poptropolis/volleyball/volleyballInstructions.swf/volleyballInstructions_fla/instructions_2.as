package volleyballInstructions_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol60")]
   public dynamic class instructions_2 extends MovieClip
   {
      
      public var bud:MovieClip;
      
      public var btnNext:SimpleButton;
      
      public var btnBack:SimpleButton;
      
      public function instructions_2()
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

