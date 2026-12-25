package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol12")]
   public dynamic class timedBouncer_1 extends MovieClip
   {
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function timedBouncer_1()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "timedBouncer";
      }
   }
}

