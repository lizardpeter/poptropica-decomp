package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol150")]
   public dynamic class plane_66 extends MovieClip
   {
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function plane_66()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "rail";
      }
   }
}

