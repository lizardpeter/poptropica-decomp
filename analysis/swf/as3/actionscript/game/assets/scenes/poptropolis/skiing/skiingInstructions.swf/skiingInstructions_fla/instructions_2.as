package skiingInstructions_fla
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol77")]
   public dynamic class instructions_2 extends MovieClip
   {
      
      public var obStat01:MovieClip;
      
      public var obRock02:MovieClip;
      
      public var btnNext:SimpleButton;
      
      public var rampLrg:MovieClip;
      
      public var tiki01:MovieClip;
      
      public var btnBack:SimpleButton;
      
      public var tiki02:MovieClip;
      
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

