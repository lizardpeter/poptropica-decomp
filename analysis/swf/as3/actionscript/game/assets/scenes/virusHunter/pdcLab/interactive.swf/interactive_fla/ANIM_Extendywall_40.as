package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol238")]
   public dynamic class ANIM_Extendywall_40 extends MovieClip
   {
      
      public var doorMech:MovieClip;
      
      public var triggered:Boolean;
      
      public function ANIM_Extendywall_40()
      {
         super();
         addFrameScript(0,this.frame1,24,this.frame25);
      }
      
      internal function frame1() : *
      {
         stop();
         this.triggered = false;
      }
      
      internal function frame25() : *
      {
         if(this.triggered)
         {
            stop();
         }
      }
   }
}

