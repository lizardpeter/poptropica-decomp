package interactive_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol102")]
   public dynamic class book_45 extends MovieClip
   {
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function book_45()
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

