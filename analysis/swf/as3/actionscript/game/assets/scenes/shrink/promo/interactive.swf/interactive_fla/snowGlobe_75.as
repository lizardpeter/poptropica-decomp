package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol194")]
   public dynamic class snowGlobe_75 extends MovieClip
   {
      
      public var card:MovieClip;
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function snowGlobe_75()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "globe";
      }
   }
}

