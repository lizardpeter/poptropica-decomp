package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol96")]
   public dynamic class sodacan_43 extends MovieClip
   {
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function sodacan_43()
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

