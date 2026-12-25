package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol30")]
   public dynamic class balloon_11 extends MovieClip
   {
      
      public var hit:MovieClip;
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function balloon_11()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "balloon";
      }
   }
}

