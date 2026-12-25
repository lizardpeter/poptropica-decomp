package game.scenes.lands.shared.tileLib.generation.data
{
   import flash.geom.Point;
   
   public class TreeLine
   {
      
      public var startPt:Point;
      
      public var endPt:Point;
      
      public var dx:Number;
      
      public var dy:Number;
      
      public var halfThickness:Number;
      
      public var endThickness:Number;
      
      public var length:Number;
      
      public function TreeLine()
      {
         super();
      }
      
      public function setEndPoints(p0:Point, p1:Point, halfThickness:Number) : void
      {
         this.startPt = p0;
         this.endPt = p1;
         this.halfThickness = halfThickness;
         this.endThickness = halfThickness;
         this.dx = p1.x - p0.x;
         this.dy = p1.y - p0.y;
         this.length = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
         this.dx /= this.length;
         this.dy /= this.length;
      }
      
      public function recompute() : void
      {
         this.dx = this.endPt.x - this.startPt.x;
         this.dy = this.endPt.y - this.startPt.y;
         this.length = Math.sqrt(this.dx * this.dx + this.dy * this.dy);
         this.dx /= this.length;
         this.dy /= this.length;
      }
   }
}

