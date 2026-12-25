package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol138")]
   public dynamic class launcher_49 extends MovieClip
   {
      
      public var meter:MovieClip;
      
      public var target:MovieClip;
      
      public var type:String;
      
      public function launcher_49()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "launcher";
      }
   }
}

