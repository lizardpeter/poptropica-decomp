package hud_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol20")]
   public dynamic class timer_5 extends MovieClip
   {
      
      public var tf:TextField;
      
      public function timer_5()
      {
         super();
         addFrameScript(0,this.frame1,17,this.frame18);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame18() : *
      {
         stop();
      }
   }
}

