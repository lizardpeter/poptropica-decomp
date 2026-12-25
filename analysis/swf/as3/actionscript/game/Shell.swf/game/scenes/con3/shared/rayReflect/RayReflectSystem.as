package game.scenes.con3.shared.rayReflect
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Id;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.hit.EntityIdList;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.con3.shared.Ray;
   import game.scenes.con3.shared.Vector2D;
   import game.scenes.con3.shared.rayCollision.RayCollision;
   import game.scenes.con3.shared.rayRender.RayRender;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.Utils;
   
   public class RayReflectSystem extends System
   {
      
      private var _rays:NodeList;
      
      private var _reflects:NodeList;
      
      public function RayReflectSystem()
      {
         super();
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 12;
      }
      
      override public function update(time:Number) : void
      {
         var rayNode:RayToReflectCollisionNode = null;
         var rayDisplay:DisplayObject = null;
         var closestReflectNode:ReflectToRayCollisionNode = null;
         var reflectNode:ReflectToRayCollisionNode = null;
         var rectangle:Rectangle = null;
         var point:Point = null;
         var distance:Number = NaN;
         var previousParentReflect:ReflectToRayCollisionNode = null;
         var _loc16_:Sprite = null;
         var entity:Entity = null;
         var collision:RayToReflectCollision = null;
         var parentCollision:RayCollision = null;
         var parentDisplay:DisplayObject = null;
         var parentRadians:Number = NaN;
         var reflectDisplay:DisplayObject = null;
         var point1:Point = null;
         var point2:Point = null;
         var reflectRadians:Number = NaN;
         var reflectVector:Vector2D = null;
         var rayVector:Vector2D = null;
         rayNode = this._rays.head;
         while(rayNode)
         {
            rayDisplay = rayNode.display.displayObject;
            closestReflectNode = null;
            if(rayNode.ray.length != 0)
            {
               reflectNode = this._reflects.head;
               while(reflectNode)
               {
                  if(rayNode.rayToReflectCollision._childReflect != reflectNode)
                  {
                     rectangle = collisionRect(rayNode.rayCollision.shape,reflectNode.reflectoToRay._shape,true);
                     if(!rectangle.isEmpty())
                     {
                        point = new Point(rectangle.x + rectangle.width / 2,rectangle.y + rectangle.height / 2);
                        point = DisplayUtils.localToLocalPoint(point,rayDisplay.stage,rayDisplay.parent);
                        distance = Utils.distance(rayDisplay.x,rayDisplay.y,point.x,point.y);
                        if(distance < rayNode.rayCollision.length)
                        {
                           rayNode.rayCollision.length = distance;
                           closestReflectNode = reflectNode;
                        }
                     }
                  }
                  reflectNode = reflectNode.next;
               }
            }
            previousParentReflect = rayNode.rayToReflectCollision._parentReflect;
            rayNode.rayToReflectCollision._parentReflect = closestReflectNode;
            if(closestReflectNode)
            {
               if(rayNode.entityIdList.entities.indexOf(closestReflectNode.id.id) == -1)
               {
                  rayNode.entityIdList.entities.push(closestReflectNode.id.id);
               }
               if(closestReflectNode.entityIdList.entities.indexOf(rayNode.id.id) == -1)
               {
                  closestReflectNode.entityIdList.entities.push(rayNode.id.id);
               }
               if(rayNode.rayToReflectCollision._parentReflect != previousParentReflect)
               {
                  _loc16_ = new Sprite();
                  _loc16_.mouseChildren = false;
                  _loc16_.mouseEnabled = false;
                  rayDisplay.parent.addChild(_loc16_);
                  entity = EntityUtils.createSpatialEntity(rayNode.entity.group,_loc16_);
                  entity.add(new Ray());
                  entity.add(new RayRender(1000,rayNode.render.color,rayNode.render.thickness));
                  entity.add(new RayCollision());
                  entity.add(new EntityIdList());
                  entity.add(new Id(entity.name));
                  collision = new RayToReflectCollision();
                  collision._parent = rayNode;
                  collision._childReflect = closestReflectNode;
                  entity.add(collision);
               }
            }
            if(rayNode.rayToReflectCollision._parent)
            {
               if(rayNode.rayToReflectCollision._parent.rayToReflectCollision._parentReflect != rayNode.rayToReflectCollision._childReflect)
               {
                  rayNode.entity.group.removeEntity(rayNode.entity);
                  return;
               }
               parentCollision = rayNode.rayToReflectCollision._parent.rayCollision;
               parentDisplay = rayNode.rayToReflectCollision._parent.display.displayObject;
               parentRadians = GeomUtils.degreeToRadian(parentDisplay.rotation);
               rayNode.spatial.x = parentDisplay.x + Math.cos(parentRadians) * parentCollision.length;
               rayNode.spatial.y = parentDisplay.y + Math.sin(parentRadians) * parentCollision.length;
               reflectDisplay = rayNode.rayToReflectCollision._childReflect.display.displayObject;
               point1 = DisplayUtils.localToLocalPoint(new Point(),reflectDisplay,parentDisplay.parent);
               point2 = DisplayUtils.localToLocalPoint(new Point(0,100),reflectDisplay,parentDisplay.parent);
               reflectRadians = -Math.atan2(point1.x - point2.x,point1.y - point2.y);
               reflectVector = new Vector2D(1,0);
               rayVector = new Vector2D(1,0);
               reflectVector.setRadians(reflectRadians);
               rayVector.setRadians(parentRadians + 3.141592653589793);
               rayNode.spatial.rotation = rayVector.reflect(reflectVector.normalize()).degrees;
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
         var reflectCollisionNode:ReflectToRayCollisionNode = null;
         this._rays = systemManager.getNodeList(RayToReflectCollisionNode);
         this._rays.nodeRemoved.add(this.rayCollisionNodeRemoved);
         this._reflects = systemManager.getNodeList(ReflectToRayCollisionNode);
         reflectCollisionNode = this._reflects.head;
         while(reflectCollisionNode)
         {
            this.reflectCollisionNodeAdded(reflectCollisionNode);
            reflectCollisionNode = reflectCollisionNode.next;
         }
         this._reflects.nodeAdded.add(reflectCollisionNodeAdded);
         this._reflects.nodeRemoved.add(reflectCollisionNodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(RayToReflectCollisionNode);
         systemManager.releaseNodeList(ReflectToRayCollisionNode);
         this._rays = null;
         this._reflects = null;
      }
      
      private function reflectCollisionNodeAdded(node:ReflectToRayCollisionNode) : void
      {
         node.reflectoToRay._shape.visible = false;
         node.display.displayObject.addChild(node.reflectoToRay._shape);
      }
      
      private function reflectCollisionNodeRemoved(node:ReflectToRayCollisionNode) : void
      {
         if(node.reflectoToRay._shape.parent)
         {
            node.reflectoToRay._shape.parent.removeChild(node.reflectoToRay._shape);
         }
      }
      
      private function rayCollisionNodeRemoved(node:RayToReflectCollisionNode) : void
      {
         var rayNode:RayToReflectCollisionNode = null;
         rayNode = this._rays.head;
         while(rayNode)
         {
            if(rayNode.rayToReflectCollision._parent == node)
            {
               rayNode.entity.group.removeEntity(rayNode.entity);
            }
            rayNode = rayNode.next;
         }
         node.rayToReflectCollision._childReflect = null;
         node.rayToReflectCollision._parent = null;
         node.rayToReflectCollision._parentReflect = null;
      }
   }
}

