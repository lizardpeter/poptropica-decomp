package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol227")]
   public dynamic class solitare_12 extends MovieClip
   {
      
      public var num:int;
      
      public function solitare_12()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2,55,this.frame56,90,this.frame91);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         this.num = Math.random() * 10;
         if(this.num < 3)
         {
            this.gotoAndPlay("win");
         }
         else
         {
            this.gotoAndPlay("lose");
         }
      }
      
      internal function frame56() : *
      {
         stop();
      }
      
      internal function frame91() : *
      {
         stop();
      }
   }
}

