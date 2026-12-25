package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol70")]
   public dynamic class card_14 extends MovieClip
   {
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function card_14()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "collapsible";
      }
   }
}

