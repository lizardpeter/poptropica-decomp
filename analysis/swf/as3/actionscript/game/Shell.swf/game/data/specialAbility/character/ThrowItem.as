package game.data.specialAbility.character
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.entity.character.part.MetaPart;
   import game.components.hit.CurrentHit;
   import game.data.animation.entity.character.Throw;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.entity.character.NpcNode;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.GameScene;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   
   public class ThrowItem extends SpecialAbility
   {
      
      public const ITEM_HIT_NPC:String = "throw_item_hit_npc";
      
      public var _actionClass:Class = Throw;
      
      public var _triggerLabel:String = "trigger";
      
      public var _offsetX:Number = 0;
      
      public var _offsetY:Number = 0;
      
      public var _speedX:Number = 0;
      
      public var _speedY:Number = 0;
      
      public var _rotationSpeed:Number = 50;
      
      public var _gravity:Number = 700;
      
      public var _friction:Number = 0.1;
      
      public var _hideInHand:Boolean = true;
      
      public var _swfPath:String;
      
      public var _bounce:Boolean = false;
      
      public var _applyCollision:Boolean = false;
      
      public var _responderClass:Class;
      
      public var _launchSound:String;
      
      public var _popupPath:String;
      
      public var _colors:Array = [];
      
      private var _clip:MovieClip;
      
      private var _isFlying:Boolean = false;
      
      private var _thrownEntity:Entity;
      
      private var _startY:Number;
      
      private var _currentColor:int = -1;
      
      private var _counter:int = 0;
      
      private var _responderClassObject:Object;
      
      public function ThrowItem()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = null;
         var scale:Boolean = false;
         var path:String = null;
         var metaPart:MetaPart = null;
         var pos:int = 0;
         var color:int = 0;
         if(!super.data.isActive)
         {
            currentState = CharUtils.getStateType(entity);
            if(currentState == "stand" || currentState == "climb")
            {
               super.setActive(true);
               if(_responderClass)
               {
                  _responderClassObject = new _responderClass();
                  _responderClassObject.init(GameScene(super.group).hitContainer,super.group);
               }
               scale = false;
               if(_swfPath == null || _swfPath == "")
               {
                  scale = true;
                  metaPart = CharUtils.getPart(super.entity,"item").get(MetaPart);
                  path = "entity/character/" + metaPart.currentData.partId + "/" + metaPart.currentData.asset + ".swf";
               }
               else
               {
                  path = _swfPath;
                  if(_colors.length != 0)
                  {
                     pos = _swfPath.indexOf(".swf");
                     do
                     {
                        color = Math.floor(_colors.length * Math.random());
                     }
                     while(color == _currentColor);
                     _currentColor = color;
                     path = _swfPath.substr(0,pos) + (_currentColor + 1) + ".swf";
                  }
               }
               super.loadAsset(path,loadComplete,scale);
            }
         }
      }
      
      private function loadComplete(clip:MovieClip, scale:Boolean = false) : void
      {
         if(clip == null)
         {
            return;
         }
         _clip = clip;
         if(scale)
         {
            clip.scaleX = super.entity.get(Spatial).scaleX;
            clip.scaleY = super.entity.get(Spatial).scaleY;
         }
         CharUtils.setAnim(super.entity,_actionClass);
         CharUtils.getTimeline(super.entity).handleLabel(_triggerLabel,throwItem);
      }
      
      private function throwItem() : void
      {
         var itemPart:Entity = null;
         _counter = 0;
         _isFlying = true;
         CharUtils.getRigAnim(super.entity).ended.remove(throwItem);
         if(_hideInHand)
         {
            itemPart = CharUtils.getPart(super.entity,"item");
            itemPart.get(Display).visible = false;
         }
         _thrownEntity = new Entity();
         var display:Display = new Display(_clip,super.entity.get(Display).container);
         _thrownEntity.add(display);
         var handSpatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charSpatial:Spatial = super.entity.get(Spatial);
         _startY = charSpatial.y;
         var xPos:Number = charSpatial.x - handSpatial.x * charSpatial.scale + _offsetX;
         var yPos:Number = _startY + handSpatial.y * charSpatial.scale + _offsetY;
         var dir:Number = 1;
         var direction:String = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
         if(direction == "left")
         {
            dir = -1;
            xPos = charSpatial.x + handSpatial.x * charSpatial.scale - _offsetX;
         }
         var spatial:Spatial = new Spatial(xPos,yPos);
         var motion:Motion = new Motion();
         _thrownEntity.add(spatial);
         _thrownEntity.add(motion);
         super.group.addEntity(_thrownEntity);
         motion.friction = new Point(_friction,0);
         motion.acceleration = new Point(0,_gravity);
         if(_speedX && _speedY)
         {
            motion.velocity = new Point(dir * _speedX,_speedY);
         }
         else
         {
            motion.velocity = new Point(dir * (Math.random() * 50 + 200),-100 + Math.random() * -200);
         }
         motion.rotationMaxVelocity = dir * 100;
         motion.rotationMinVelocity = -dir * 100;
         motion.rotationAcceleration = 0;
         motion.rotationVelocity = dir * _rotationSpeed;
         if(_launchSound)
         {
            AudioUtils.playSoundFromEntity(_thrownEntity,"effects/" + _launchSound,600,0.8,1.2);
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var display:Display = null;
         var spatial:Spatial = null;
         var motion:Motion = null;
         var container:DisplayObjectContainer = null;
         var npcList:NodeList = null;
         var npcNode:NpcNode = null;
         var npcEntity:Entity = null;
         var npcClip:DisplayObjectContainer = null;
         var npcID:Id = null;
         var itemRect:Rectangle = null;
         var npcRect:Rectangle = null;
         var intersectionRect:Rectangle = null;
         var npcDict:Dictionary = null;
         var path:String = null;
         var pos:int = 0;
         var currHit:CurrentHit = null;
         var hitEnt:Entity = null;
         if(_isFlying)
         {
            _counter++;
            display = _thrownEntity.get(Display);
            spatial = _thrownEntity.get(Spatial);
            motion = _thrownEntity.get(Motion);
            container = super.entity.get(Display).container.parent;
            npcList = group.systemManager.getNodeList(NpcNode);
            npcNode = npcList.head;
            while(npcNode)
            {
               npcEntity = npcNode.entity;
               npcClip = npcEntity.get(Display).displayObject;
               npcID = npcEntity.get(Id);
               if(!(npcID && npcID.id == "popFollower"))
               {
                  itemRect = display.displayObject.getBounds(container);
                  npcRect = npcClip.getBounds(container);
                  npcRect.inflate(-20,0);
                  intersectionRect = npcRect.intersection(itemRect);
                  if(intersectionRect != null && intersectionRect.size.length > 0)
                  {
                     npcDict = new Dictionary();
                     npcDict["npc"] = npcEntity;
                     npcDict["color"] = _colors[_currentColor];
                     npcDict["container"] = display.container;
                     if(_popupPath)
                     {
                        path = _popupPath;
                        if(_colors.length != 0)
                        {
                           pos = _popupPath.indexOf(".swf");
                           path = _popupPath.substr(0,pos) + (_currentColor + 1) + ".swf";
                        }
                        npcDict["popup"] = path;
                     }
                     this.actionCall("npc_actions",npcDict);
                     shellApi.triggerEvent("throw_item_hit_npc");
                     if(_bounce)
                     {
                        if(MovieClip(npcClip).bounceEntity != _thrownEntity)
                        {
                           MovieClip(npcClip).bounceEntity = _thrownEntity;
                           motion.velocity.x = -motion.velocity.x;
                        }
                     }
                     else
                     {
                        motion.velocity = new Point(0,0);
                        if(_responderClassObject != null)
                        {
                           _responderClassObject.activate(npcNode.entity,_thrownEntity,endFlying);
                           _isFlying = false;
                        }
                        else
                        {
                           endFlying();
                        }
                     }
                  }
               }
               npcNode = npcNode.next;
            }
            if(_applyCollision)
            {
               if(!_thrownEntity.has(CurrentHit))
               {
                  _thrownEntity.add(new CurrentHit());
                  MotionUtils.addColliders(_thrownEntity);
               }
               currHit = _thrownEntity.get(CurrentHit);
               hitEnt = currHit.hit;
               if(hitEnt != null)
               {
                  if(_responderClassObject != null)
                  {
                     _responderClassObject.activate(hitEnt,_thrownEntity,endFlying);
                     _isFlying = false;
                  }
                  else
                  {
                     endFlying();
                  }
               }
            }
            else if(_isFlying)
            {
               if(spatial.y - display.displayObject.height > _startY + 260 || _counter > 120)
               {
                  if(_responderClassObject != null)
                  {
                     _responderClassObject.activate(npcEntity,_thrownEntity,endFlying);
                     _isFlying = false;
                  }
                  else
                  {
                     endFlying();
                  }
               }
            }
         }
      }
      
      private function endFlying() : void
      {
         var itemPart:Entity = null;
         _isFlying = false;
         super.group.removeEntity(_thrownEntity);
         if(_hideInHand)
         {
            itemPart = CharUtils.getPart(super.entity,"item");
            itemPart.get(Display).visible = true;
         }
         super.setActive(false);
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_responderClassObject)
         {
            _responderClassObject.destroy();
            _responderClassObject = null;
         }
         if(_thrownEntity)
         {
            super.group.removeEntity(_thrownEntity);
            _thrownEntity = null;
         }
         super.deactivate(node);
      }
   }
}

