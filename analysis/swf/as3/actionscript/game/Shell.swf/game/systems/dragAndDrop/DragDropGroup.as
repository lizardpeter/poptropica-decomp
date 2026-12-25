package game.systems.dragAndDrop
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.greensock.easing.Linear;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Children;
   import game.components.entity.Parent;
   import game.components.motion.Draggable;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.systems.motion.DraggableSystem;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class DragDropGroup extends Group
   {
      
      public static const GROUP_ID:String = "dragDropGroup";
      
      public var dragging:Boolean;
      
      public var drags:int;
      
      public var drops:int;
      
      public var dragsAtOrigin:Boolean;
      
      public var dropsRefundable:Boolean;
      
      public var dragName:String;
      
      public var dropName:String;
      
      public var dragList:Vector.<Entity>;
      
      public var dropList:Vector.<Entity>;
      
      public var dispatchForInvalidDrops:Boolean = false;
      
      public var container:DisplayObjectContainer;
      
      public var baseContainer:Entity;
      
      public var placedEntity:Signal;
      
      public var pickedUpEntity:Signal;
      
      public function DragDropGroup(param1:DisplayObjectContainer)
      {
         super();
         this.id = "dragDropGroup";
         this.container = param1;
         placedEntity = new Signal(Entity,Entity,Boolean);
         pickedUpEntity = new Signal(Entity);
      }
      
      public function setUpDragAndDrops(param1:Function = null) : void
      {
         var _loc2_:int = 0;
         baseContainer = EntityUtils.createSpatialEntity(parent,container);
         dragList = new Vector.<Entity>();
         dropList = new Vector.<Entity>();
         parent.addSystem(new DraggableSystem());
         if(param1 != null)
         {
            placedEntity.add(param1);
         }
         for each(var _loc3_:DisplayObject in container)
         {
            if(_loc3_.name.indexOf(dropName) == 0)
            {
               setUpDrop(parent,_loc3_ as MovieClip,container);
            }
            if(_loc3_.name.indexOf(dragName) == 0)
            {
               setUpDrag(parent,_loc3_ as MovieClip,container);
            }
         }
         if(dropList.length == 0)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < dragList.length)
         {
            Display(dragList[_loc2_].get(Display)).moveToFront();
            _loc2_++;
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:Children = null;
         for each(var _loc2_:Entity in dropList)
         {
            _loc1_ = _loc2_.get(Children);
            while(_loc1_.children.length > 0)
            {
               parent.removeEntity(_loc1_.children.pop());
            }
            parent.removeEntity(_loc2_);
         }
         for each(_loc2_ in dragList)
         {
            parent.removeEntity(_loc2_);
         }
         placedEntity.removeAll();
         placedEntity = null;
         pickedUpEntity.removeAll();
         pickedUpEntity = null;
         super.destroy();
      }
      
      public function configDragAndDrops(param1:String = "drag", param2:String = "drop", param3:Boolean = true, param4:Boolean = false, param5:int = 1, param6:int = 1) : void
      {
         this.dragName = param1;
         this.dropName = param2;
         this.drops = param6;
         this.dragsAtOrigin = param3;
         this.dropsRefundable = param4;
         this.drags = param5;
         this.drops = param6;
      }
      
      public function setUpDrop(param1:Group, param2:MovieClip, param3:DisplayObjectContainer) : Entity
      {
         var _loc4_:String = null;
         var _loc6_:int = 0;
         var _loc7_:Point = DisplayUtils.localToLocal(param2,param3);
         param2.x = _loc7_.x;
         param2.y = _loc7_.y;
         var _loc5_:Array = param2.name.substr(dropName.length).split("$");
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc6_];
            _loc5_[_loc6_] = dragName + _loc4_;
            _loc6_++;
         }
         var _loc8_:Entity = EntityUtils.createSpatialEntity(param1,param2,param3);
         addDropToEntity(_loc8_,_loc5_,dropsRefundable,Math.max(_loc5_.length,drops));
         _loc8_.add(new Id(param2.name));
         dropList.push(_loc8_);
         return _loc8_;
      }
      
      public function setUpDrag(param1:Group, param2:MovieClip, param3:DisplayObjectContainer) : Entity
      {
         var _loc4_:Point = null;
         if(dragsAtOrigin)
         {
            _loc4_ = DisplayUtils.localToLocal(param2,param3);
         }
         else
         {
            _loc4_ = new RectangleZone(param2.width / 2,param2.height / 2,shellApi.viewportWidth - param2.width,shellApi.viewportHeight - param2.height).getLocation();
         }
         param2.x = _loc4_.x;
         param2.y = _loc4_.y;
         var _loc5_:Entity = EntityUtils.createSpatialEntity(param1,param2,param3);
         if(param2.totalFrames > 1)
         {
            TimelineUtils.convertClip(param2,this,_loc5_,null,false);
         }
         addDragToEntity(_loc5_,dragsAtOrigin,param2.name,drags == 0 ? 0 : Math.max(drags,param2.totalFrames));
         _loc5_.add(new Id(param2.name));
         dragList.push(_loc5_);
         return _loc5_;
      }
      
      public function addDragToEntity(param1:Entity, param2:Boolean = true, param3:String = null, param4:Number = 1, param5:int = 1, param6:DisplayObjectContainer = null) : void
      {
         var _loc7_:Point = null;
         var _loc8_:Spatial = null;
         if(param6 == null)
         {
            param6 = EntityUtils.getDisplayObject(param1);
         }
         if(param2)
         {
            _loc8_ = param1.get(Spatial);
            _loc7_ = new Point(_loc8_.x,_loc8_.y);
         }
         if(param1.get(Children) == null)
         {
            param1.add(new Children());
         }
         param1.add(new Drag(param6,param3,_loc7_,param5)).add(new Capacity(param4,true)).add(new Draggable());
         addInteractionToEntity(param1);
         addDragInteraction(param1);
      }
      
      public function addDropToEntity(param1:Entity, param2:Array = null, param3:Boolean = true, param4:int = 1) : void
      {
         var _loc5_:Interaction = addInteractionToEntity(param1);
         _loc5_.down.add(grabEntity);
         if(param1.get(Children) == null)
         {
            param1.add(new Children());
         }
         param1.add(new Drop(param3)).add(new ValidIds(param2)).add(new Capacity(param4));
      }
      
      public function lockDrags(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < dragList.length)
         {
            lockDrag(dragList[_loc2_],param1);
            _loc2_++;
         }
      }
      
      private function lockDrag(param1:Entity, param2:Boolean) : void
      {
         if(param2)
         {
            ToolTipCreator.removeFromEntity(param1);
         }
         else
         {
            ToolTipCreator.addToEntity(param1);
         }
         Interaction(param1.get(Interaction)).lock = param2;
      }
      
      public function resetDrops(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < dropList.length)
         {
            resetDrop(dropList[_loc2_]);
            _loc2_++;
         }
      }
      
      public function resetDrop(param1:Entity) : void
      {
         var _loc2_:Children = param1.get(Children);
         if(_loc2_.children.length == 0)
         {
            return;
         }
         Capacity(param1.get(Capacity)).remove(1);
         var _loc3_:Entity = _loc2_.children.pop();
         EntityUtils.visible(_loc3_);
         Drag(_loc3_.get(Drag)).enabled = true;
         Capacity(_loc3_.get(Capacity)).add(1);
         _loc3_.add(new Draggable());
         ToolTipCreator.addToEntity(_loc3_);
         setContainer(_loc3_,baseContainer);
         returnToOrigin(_loc3_,true);
         placedEntity.addOnce(Command.create(returnedEntityToOrigin,param1));
      }
      
      private function returnedEntityToOrigin(param1:Entity, param2:Entity, param3:Boolean, param4:Entity) : void
      {
         resetDrop(param4);
      }
      
      private function grabEntity(param1:Entity) : void
      {
         var _loc3_:Children = param1.get(Children);
         if(_loc3_.children.length == 0 || !Drop(param1.get(Drop)).refundable)
         {
            return;
         }
         Capacity(param1.get(Capacity)).remove(1);
         var _loc5_:Entity = _loc3_.children.pop();
         EntityUtils.visible(_loc5_);
         Drag(_loc5_.get(Drag)).enabled = true;
         Capacity(_loc5_.get(Capacity)).add(1);
         dragEntity(_loc5_);
         var _loc4_:Point = DisplayUtils.mouseXY(Display(param1.get(Display)).displayObject);
         var _loc2_:Draggable = _loc5_.get(Draggable);
         _loc2_.offsetX = _loc4_.x;
         _loc2_.offsetY = _loc4_.y;
      }
      
      private function dragEntity(param1:Entity) : void
      {
         var _loc6_:MovieClip = null;
         var _loc5_:Drag = param1.get(Drag);
         var _loc7_:Capacity = param1.get(Capacity);
         if(!_loc5_.enabled || _loc7_.empty || dragging)
         {
            return;
         }
         _loc7_.remove(1);
         if(!_loc7_.empty && param1.get(Parent) == null)
         {
            param1 = duplicateDragEntity(param1);
         }
         else
         {
            addRemoveDropInteractions(param1);
            _loc6_ = EntityUtils.getDisplayObject(param1) as MovieClip;
            if(_loc6_ != null)
            {
               _loc6_.gotoAndStop(_loc7_.capacity);
            }
         }
         var _loc3_:DisplayObjectContainer = EntityUtils.getDisplayObject(param1);
         var _loc4_:Rectangle = _loc3_.getBounds(_loc3_);
         var _loc2_:Draggable = param1.get(Draggable);
         if(_loc2_.offsetX < -_loc4_.right)
         {
            _loc2_.offsetX = -_loc4_.right / 2;
         }
         if(_loc2_.offsetX > -_loc4_.left)
         {
            _loc2_.offsetX = -_loc4_.left / 2;
         }
         if(_loc2_.offsetY < -_loc4_.bottom)
         {
            _loc2_.offsetY = -_loc4_.bottom / 2;
         }
         if(_loc2_.offsetY > -_loc4_.top)
         {
            _loc2_.offsetY = -_loc4_.top / 2;
         }
         setContainer(param1,baseContainer);
         dragging = true;
         pickedUpEntity.dispatch(param1);
      }
      
      private function duplicateDragEntity(param1:Entity) : Entity
      {
         var _loc12_:int = 0;
         var _loc7_:Drag = param1.get(Drag);
         var _loc11_:Capacity = param1.get(Capacity);
         var _loc2_:Parent = new Parent(param1);
         var _loc9_:Draggable = param1.get(Draggable);
         var _loc8_:Spatial = param1.get(Spatial);
         _loc9_._active = false;
         _loc8_.x = _loc7_.origin.x;
         _loc8_.y = _loc7_.origin.y;
         var _loc10_:DisplayObjectContainer = _loc7_.asset;
         var _loc3_:int = int(MovieClip(_loc10_).totalFrames);
         if(_loc3_ > 1)
         {
            _loc12_ = Math.random() * _loc3_;
            if(!_loc11_.infinte)
            {
               _loc12_ = MovieClip(_loc10_).totalFrames - _loc11_.count;
            }
            trace(_loc12_ + " " + _loc11_.count);
            MovieClip(_loc10_).gotoAndStop(_loc12_ + 1);
            Timeline(param1.get(Timeline)).gotoAndStop(_loc12_ + 1);
         }
         var _loc6_:Sprite = BitmapUtils.createBitmapSprite(_loc10_);
         _loc8_ = shellApi.inputEntity.get(Spatial);
         _loc6_.x = _loc8_.x;
         _loc6_.y = _loc8_.y;
         param1 = EntityUtils.createSpatialEntity(this.parent,_loc6_);
         var _loc4_:Draggable = new Draggable();
         _loc4_.offsetX = _loc9_.offsetX;
         _loc4_.offsetY = _loc9_.offsetY;
         param1.add(new Drag(_loc7_.asset,_loc7_.id,_loc7_.origin,_loc7_.rate)).add(new Capacity()).add(_loc2_).add(_loc4_);
         addInteractionToEntity(param1);
         addRemoveDropInteractions(param1);
         addDragInteraction(param1);
         var _loc5_:Children = _loc2_.parent.get(Children);
         _loc5_.children.push(param1);
         SceneUtil.delay(this,0.02,_loc4_.onDrag);
         return param1;
      }
      
      private function addInteractionToEntity(param1:*) : Interaction
      {
         return InteractionCreator.addToEntity(param1,["down","up","releaseOutside"]);
      }
      
      private function addDragInteraction(param1:Entity) : void
      {
         ToolTipCreator.addToEntity(param1);
         var _loc2_:Draggable = param1.get(Draggable);
         _loc2_.drag.add(dragEntity);
      }
      
      private function addRemoveDropInteractions(param1:Entity, param2:Boolean = true) : void
      {
         var _loc3_:Draggable = param1.get(Draggable);
         trace("add Drop interaction: " + param2);
         if(param2)
         {
            _loc3_.drop.add(dropEntity);
         }
         else
         {
            _loc3_.drop.remove(dropEntity);
         }
      }
      
      private function dropEntity(param1:Entity) : void
      {
         var _loc4_:Rectangle = null;
         var _loc5_:DropNode = null;
         var _loc10_:Point = null;
         trace("dropEntity");
         addRemoveDropInteractions(param1,false);
         var _loc8_:Spatial = shellApi.inputEntity.get(Spatial);
         var _loc6_:Point = new Point((_loc8_.x - container.x) / container.scaleX,(_loc8_.y - container.y) / container.scaleY);
         if(parent is Scene)
         {
            _loc6_ = _loc6_.add(shellApi.camera.camera.viewport.topLeft);
         }
         var _loc7_:Drag = param1.get(Drag);
         _loc7_.enabled = false;
         var _loc2_:NodeList = systemManager.getNodeList(DropNode);
         var _loc3_:Boolean = true;
         var _loc9_:Boolean = false;
         _loc5_ = _loc2_.head;
         while(_loc5_)
         {
            if(_loc5_.edge != null)
            {
               _loc4_ = _loc5_.edge.rectangle;
            }
            else
            {
               _loc4_ = EntityUtils.getDisplayObject(_loc5_.entity).getRect(_loc5_.display.displayObject.parent);
            }
            if(_loc4_.contains(_loc6_.x,_loc6_.y) && _loc5_.drop.enabled)
            {
               _loc9_ = true;
               if(_loc5_.validIds != null && _loc5_.drop.rejectInvalidIds)
               {
                  _loc3_ = _loc5_.validIds.isValidId(_loc7_.id);
               }
               if(_loc3_ && !_loc5_.capacity.full)
               {
                  _loc10_ = _loc5_.drop.dropZone.getLocation();
                  if(!_loc5_.drop.refundable)
                  {
                     ToolTipCreator.removeFromEntity(param1);
                     param1.remove(Draggable);
                  }
                  _loc5_.children.children.push(param1);
                  if(PlatformUtils.isMobileOS)
                  {
                     setDragToDrop(param1,_loc5_.entity);
                  }
                  else
                  {
                     TweenUtils.entityTo(param1,Spatial,0.5,{
                        "x":_loc5_.spatial.x + _loc10_.x,
                        "y":_loc5_.spatial.y + _loc10_.y,
                        "ease":Linear.easeNone,
                        "onComplete":Command.create(droppedEntity,param1,_loc5_.entity,true,true)
                     });
                  }
                  return;
               }
            }
            _loc5_ = _loc5_.next;
         }
         returnToOrigin(param1,_loc9_,PlatformUtils.isMobileOS);
      }
      
      public function returnToOrigin(param1:Entity, param2:Boolean, param3:Boolean = false) : void
      {
         var _loc5_:Spatial = null;
         var _loc4_:Drag = param1.get(Drag);
         if(_loc4_.origin != null)
         {
            if(param3)
            {
               _loc5_ = param1.get(Spatial);
               _loc5_.x = _loc4_.origin.x;
               _loc5_.y = _loc4_.origin.y;
               droppedEntity(param1,param1,param2,false);
            }
            else
            {
               TweenUtils.entityTo(param1,Spatial,0.5,{
                  "x":_loc4_.origin.x,
                  "y":_loc4_.origin.y,
                  "ease":Linear.easeNone,
                  "onComplete":Command.create(droppedEntity,param1,param1,param2,false)
               });
            }
         }
         else
         {
            droppedEntity(param1,param1,param2,false);
         }
      }
      
      public function setDragToDrop(param1:Entity, param2:Entity) : void
      {
         var _loc3_:DisplayObject = EntityUtils.getDisplayObject(param1);
         var _loc4_:Spatial = param1.get(Spatial);
         var _loc5_:Spatial = param2.get(Spatial);
         _loc4_.x = _loc3_.x = _loc5_.x;
         _loc4_.y = _loc3_.y = _loc5_.y;
         droppedEntity(param1,param2,true,true);
      }
      
      private function droppedEntity(param1:Entity, param2:Entity, param3:Boolean, param4:Boolean) : void
      {
         var _loc5_:Drop = null;
         var _loc11_:Drag = null;
         var _loc7_:Entity = null;
         var _loc10_:Children = null;
         var _loc8_:int = 0;
         var _loc12_:DisplayObjectContainer = null;
         var _loc6_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:Capacity = param2.get(Capacity);
         if(param2.get(Drop))
         {
            _loc5_ = param2.get(Drop);
            if(_loc5_.hideContents)
            {
               Spatial(param1.get(Spatial)).scale = 0.01;
            }
            EntityUtils.visible(param1,!_loc5_.hideContents);
         }
         if(param2.get(Drag))
         {
            _loc11_ = param1.get(Drag);
            _loc11_.enabled = true;
            if(_loc11_.origin && param1.get(Parent))
            {
               _loc7_ = Parent(param1.get(Parent)).parent;
               _loc10_ = _loc7_.get(Children);
               _loc8_ = _loc10_.children.indexOf(param1);
               _loc10_.children.splice(_loc8_,1);
               parent.removeEntity(param1);
               param1 = param2 = _loc7_;
               _loc9_ = param1.get(Capacity);
               _loc12_ = _loc11_.asset;
               _loc6_ = int(MovieClip(_loc12_).totalFrames);
               if(_loc6_ > 1)
               {
                  _loc13_ = Math.random() * _loc6_;
                  if(!_loc9_.infinte)
                  {
                     _loc13_ = MovieClip(_loc12_).totalFrames - _loc9_.count;
                  }
                  MovieClip(_loc12_).gotoAndStop(_loc13_);
                  Timeline(param1.get(Timeline)).gotoAndStop(_loc13_);
               }
            }
         }
         _loc9_.add(1);
         setContainer(param1,param2);
         dragging = false;
         if(param3 || dispatchForInvalidDrops)
         {
            placedEntity.dispatch(param1,param2,param4);
         }
      }
      
      private function setContainer(param1:Entity, param2:Entity) : void
      {
         if(param1 == param2)
         {
            return;
         }
         var _loc6_:Display = param1.get(Display);
         var _loc5_:Display = param2.get(Display);
         var _loc4_:Point = new Point();
         var _loc3_:Drop = param2.get(Drop);
         if(_loc3_)
         {
            _loc4_ = _loc3_.dropZone.getLocation();
         }
         var _loc8_:Point = DisplayUtils.localToLocalPoint(_loc4_,_loc6_.displayObject,_loc5_.displayObject);
         var _loc7_:Spatial = param1.get(Spatial);
         _loc7_.x = _loc8_.x;
         _loc7_.y = _loc8_.y;
         _loc6_.setContainer(_loc5_.displayObject);
      }
      
      public function get allDropsSatisfied() : Boolean
      {
         var _loc2_:Capacity = null;
         for each(var _loc1_:Entity in dropList)
         {
            _loc2_ = _loc1_.get(Capacity);
            if(!_loc2_.full)
            {
               return false;
            }
         }
         return true;
      }
   }
}

