package game.scenes.lands.shared.tileLib.painters
{
   import flash.display.MovieClip;
   
   public class LandDetail
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var angle:Number;
      
      public var detail:MovieClip;
      
      public var detailFrame:int;
      
      public var drawOrder:Number;
      
      public function LandDetail(detail:MovieClip, dx:Number, dy:Number, angle:Number = 0, frame:int = 1, order:Number = 0)
      {
         super();
         this.x = dx;
         this.y = dy;
         this.angle = angle;
         this.detail = detail;
         this.detailFrame = frame;
         this.drawOrder = order;
      }
   }
}

