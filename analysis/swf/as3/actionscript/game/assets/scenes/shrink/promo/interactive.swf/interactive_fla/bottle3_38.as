package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol87")]
   public dynamic class bottle3_38 extends MovieClip
   {
      
      public var particleTarget:MovieClip;
      
      public var cap:MovieClip;
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function bottle3_38()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "bottle";
      }
   }
}

