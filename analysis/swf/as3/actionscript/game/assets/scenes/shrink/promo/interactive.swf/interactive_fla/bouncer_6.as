package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol16")]
   public dynamic class bouncer_6 extends MovieClip
   {
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function bouncer_6()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "bouncer";
      }
   }
}

