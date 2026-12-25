package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol144")]
   public dynamic class blimp_62 extends MovieClip
   {
      
      public var flip:MovieClip;
      
      public var hit:MovieClip;
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function blimp_62()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "blimp";
      }
   }
}

