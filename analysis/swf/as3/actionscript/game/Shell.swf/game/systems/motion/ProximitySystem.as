package game.systems.motion
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import engine.components.Spatial;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.motion.Proximity;
   import game.nodes.motion.ProximityNode;
   import org.flintparticles.twoD.zones.Zone2D;
   
   public class ProximitySystem extends ListIteratingSystem
   {
      
      public function ProximitySystem()
      {
         super(ProximityNode,updateNode);
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         this.systemManager = param1;
      }
      
      private function updateNode(param1:ProximityNode, param2:Number) : void
      {
         var _loc3_:Proximity = param1.proximity;
         var _loc4_:Spatial = param1.proximity.hotSpot;
         var _loc6_:Boolean = false;
         var _loc5_:Spatial = param1.currentLoc;
         if(_loc3_.squareTest)
         {
            _loc6_ = withinSquare(_loc5_,_loc4_,_loc3_.threshold);
         }
         else if(_loc3_.circularTest)
         {
            _loc6_ = withinCircle(_loc5_,_loc4_,_loc3_.threshold);
         }
         else
         {
            if(!_loc3_.zoneTest)
            {
               trace("Error :: ProximitySystem :: updateNode :: No circle, rectangle or zone2D has been specified. Skipping over useless node.");
               return;
            }
            if(_loc3_.zone2D)
            {
               _loc6_ = withinZone(_loc5_,_loc3_.zone2D);
            }
         }
         if(_loc6_)
         {
            inside(param1);
         }
         else
         {
            outside(param1);
         }
      }
      
      private function withinSquare(param1:Spatial, param2:Spatial, param3:int) : Boolean
      {
         var _loc4_:Rectangle = new Rectangle(param2.x - param3 / 2,param2.y - param3 / 2,param3,param3);
         return _loc4_.contains(param1.x,param1.y);
      }
      
      private function withinCircle(param1:Spatial, param2:Spatial, param3:int) : Boolean
      {
         var _loc4_:int = Point.distance(new Point(param1.x,param1.y),new Point(param2.x,param2.y));
         return _loc4_ <= param3;
      }
      
      private function withinZone(param1:Spatial, param2:Zone2D) : Boolean
      {
         return param2.contains(param1.x,param1.y);
      }
      
      private function inside(param1:ProximityNode) : void
      {
         if(!param1.proximity.isInside)
         {
            param1.proximity.isInside = true;
            param1.proximity.entered.dispatch(param1.entity);
         }
      }
      
      private function outside(param1:ProximityNode) : void
      {
         if(param1.proximity.isInside)
         {
            param1.proximity.isInside = false;
            param1.proximity.exited.dispatch(param1.entity);
         }
      }
   }
}

