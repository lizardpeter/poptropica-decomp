package interactive_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol23")]
   public dynamic class pointsBubble_8 extends MovieClip
   {
      
      public var pointsLabel:TextField;
      
      public var art:MovieClip;
      
      public var type:String;
      
      public function pointsBubble_8()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.type = "pointsBubble";
      }
   }
}

