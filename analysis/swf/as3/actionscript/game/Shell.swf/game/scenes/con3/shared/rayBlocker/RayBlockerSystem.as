package game.scenes.con3.shared.rayBlocker
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.con3.shared.rayCollision.RayCollisionNode;
   import game.util.DisplayUtils;
   import game.util.Utils;
   
   public class RayBlockerSystem extends System
   {
      
      private var _rays:NodeList;
      
      private var _blockers:NodeList;
      
      public function RayBlockerSystem()
      {
         super();
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 12;
      }
      
      override public function update(time:Number) : void
      {
         var blockerNode:RayBlockerNode = null;
         var rayNode:RayCollisionNode = null;
         var rayDisplay:DisplayObject = null;
         var closestBlockerNode:RayBlockerNode = null;
         var burnPoint:Point = null;
         var rectangle:Rectangle = null;
         var point:Point = null;
         var distance:Number = NaN;
         var laserSpatial:Spatial = null;
         blockerNode = this._blockers.head;
         while(blockerNode)
         {
            if(blockerNode.blocker.particles)
            {
               Display(blockerNode.blocker.particles.get(Display)).visible = false;
            }
            blockerNode = blockerNode.next;
         }
         rayNode = this._rays.head;
         while(rayNode)
         {
            rayDisplay = rayNode.display.displayObject;
            closestBlockerNode = null;
            burnPoint = null;
            if(rayNode.ray.length != 0)
            {
               blockerNode = this._blockers.head;
               while(blockerNode)
               {
                  rectangle = collisionRect(rayNode.rayCollision.shape,blockerNode.blocker._shape,true);
                  if(!rectangle.isEmpty())
                  {
                     point = new Point(rectangle.x + rectangle.width / 2,rectangle.y + rectangle.height / 2);
                     point = DisplayUtils.localToLocalPoint(point,rayDisplay.stage,rayDisplay.parent);
                     distance = Utils.distance(rayDisplay.x,rayDisplay.y,point.x,point.y);
                     if(distance < rayNode.rayCollision.length)
                     {
                        rayNode.rayCollision.length = distance;
                        closestBlockerNode = blockerNode;
                        burnPoint = DisplayUtils.localToLocalPoint(point,rayDisplay.parent,blockerNode.display.displayObject.parent);
                     }
                  }
                  blockerNode = blockerNode.next;
               }
               if(closestBlockerNode)
               {
                  if(closestBlockerNode.blocker.particles)
                  {
                     laserSpatial = closestBlockerNode.blocker.particles.get(Spatial);
                     laserSpatial.x = burnPoint.x;
                     laserSpatial.y = burnPoint.y;
                     Display(closestBlockerNode.blocker.particles.get(Display)).visible = true;
                  }
                  if(rayNode.entityIdList.entities.indexOf(closestBlockerNode.id.id) == -1)
                  {
                     rayNode.entityIdList.entities.push(closestBlockerNode.id.id);
                  }
                  if(closestBlockerNode.entityIdList.entities.indexOf(rayNode.id.id) == -1)
                  {
                     closestBlockerNode.entityIdList.entities.push(rayNode.id.id);
                  }
               }
            }
            rayNode = rayNode.next;
         }
      }
      
      private function collisionRect(display1:DisplayObject, display2:DisplayObject, precise:Boolean = false, tolerance:int = 255) : Rectangle
      {
         var _loc8_:Rectangle = display1.getBounds(display1.stage);
         var _loc9_:Rectangle = display2.getBounds(display2.stage);
         var _loc7_:Rectangle = _loc8_.intersection(_loc9_);
         if(!precise)
         {
            return _loc7_;
         }
         _loc7_.x = Math.floor(_loc7_.x);
         _loc7_.y = Math.floor(_loc7_.y);
         _loc7_.width = Math.ceil(_loc7_.width);
         _loc7_.height = Math.ceil(_loc7_.height);
         if(_loc7_.isEmpty())
         {
            return _loc7_;
         }
         var _loc6_:BitmapData = new BitmapData(_loc7_.width,_loc7_.height,false);
         var matrix:Matrix = display1.transform.concatenatedMatrix;
         matrix.translate(-_loc7_.left,-_loc7_.top);
         _loc6_.draw(display1,matrix,new ColorTransform(1,1,1,1,255,-255,-255,tolerance),"normal");
         matrix = display2.transform.concatenatedMatrix;
         matrix.translate(-_loc7_.left,-_loc7_.top);
         _loc6_.draw(display2,matrix,new ColorTransform(1,1,1,1,255,255,255,tolerance),"difference");
         var _loc5_:Rectangle = _loc6_.getColorBoundsRect(4294967295,4278255615);
         _loc5_.offset(_loc7_.left,_loc7_.top);
         _loc6_.dispose();
         return _loc5_;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var blockerNode:RayBlockerNode = null;
         this._rays = systemManager.getNodeList(RayCollisionNode);
         this._blockers = systemManager.getNodeList(RayBlockerNode);
         blockerNode = this._blockers.head;
         while(blockerNode)
         {
            this.blockerNodeAdded(blockerNode);
            blockerNode = blockerNode.next;
         }
         this._blockers.nodeAdded.add(this.blockerNodeAdded);
         this._blockers.nodeRemoved.add(this.blockerNodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(RayBlockerNode);
         this._rays = null;
         this._blockers = null;
      }
      
      private function blockerNodeAdded(node:RayBlockerNode) : void
      {
         node.display.displayObject.addChild(node.blocker._shape);
      }
      
      private function blockerNodeRemoved(node:RayBlockerNode) : void
      {
         node.display.displayObject.removeChild(node.blocker._shape);
      }
   }
}

