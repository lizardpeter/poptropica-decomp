package game.scenes.shrink.silvaOfficeShrunk01.ShrinkSystem
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   
   public class Shrink extends Component
   {
      
      public var hit:DisplayObject;
      
      public var scale:Number;
      
      public var shrink:Boolean;
      
      public var shrinking:Boolean;
      
      public var isShrunk:Boolean;
      
      public var shrinkable:Boolean;
      
      public var shrinkTime:Number;
      
      public var shrinkGlow:GlowFilter;
      
      public var glowIntensity:Number;
      
      public function Shrink(hit:DisplayObject, scale:Number = 0.25, glowIntensity:Number = 2, shrinkTime:Number = 0.5)
      {
         super();
         this.hit = hit;
         this.glowIntensity = glowIntensity;
         shrinkGlow = new GlowFilter(59034,100,20,20,glowIntensity);
         shrink = false;
         shrinking = false;
         isShrunk = false;
         this.scale = scale;
         this.shrinkTime = shrinkTime;
         shrinkable = true;
      }
      
      public function isTarget(point:Point, container:DisplayObjectContainer = null) : Boolean
      {
         if(container != null)
         {
            point = container.localToGlobal(point);
         }
         return hit.hitTestPoint(point.x,point.y,true);
      }
      
      public function shrunk() : void
      {
         this.isShrunk = true;
      }
   }
}

