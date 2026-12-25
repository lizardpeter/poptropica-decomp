package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.CollisionDetection;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.character.part.MetaPart;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.BlockNinja;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.DiscTrail;
   import game.util.CharUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   
   public class DiscThrow extends SpecialAbility
   {
      
      public var _swfPath:String;
      
      public var _color:uint = 0;
      
      private var _moveDisc:Boolean = false;
      
      private var _initSpeed:Number = -900;
      
      private var _bounce:int = 0;
      
      private var _clip:MovieClip;
      
      private var discEntity:Entity;
      
      public function DiscThrow()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = null;
         var scale:Boolean = false;
         var metaPart:MetaPart = null;
         if(!super.data.isActive)
         {
            currentState = CharUtils.getStateType(entity);
            if(currentState == "stand" || currentState == "climb")
            {
               scale = false;
               if(_swfPath == null || _swfPath != "")
               {
                  scale = true;
                  metaPart = CharUtils.getPart(super.entity,"item").get(MetaPart);
                  _swfPath = "entity/character/" + metaPart.currentData.partId + "/" + metaPart.currentData.asset + ".swf";
               }
               super.loadAsset(_swfPath,loadComplete,scale);
            }
         }
      }
      
      private function loadComplete(clip:MovieClip, scale:Boolean = false) : void
      {
         if(clip == null)
         {
            return;
         }
         super.setActive(true);
         _clip = clip;
         _moveDisc = false;
         if(scale)
         {
            clip.scaleX = super.entity.get(Spatial).scaleX;
            clip.scaleY = super.entity.get(Spatial).scaleY;
         }
         CharUtils.lockControls(super.entity,true,true);
         SceneUtil.lockInput(super.group,true,true);
         CharUtils.setAnim(super.entity,BlockNinja);
         CharUtils.getTimeline(super.entity).handleLabel("ending",throwDisc);
      }
      
      private function throwDisc() : void
      {
         _moveDisc = true;
         _bounce = 0;
         CharUtils.getRigAnim(super.entity).ended.remove(throwDisc);
         var itemPart:Entity = CharUtils.getPart(super.entity,"item");
         itemPart.get(Display).visible = false;
         discEntity = new Entity();
         var display:Display = new Display(_clip,super.entity.get(Display).container);
         discEntity.add(display);
         var handSpatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charSpatial:Spatial = super.entity.get(Spatial);
         var xPos:Number = charSpatial.x - handSpatial.x * charSpatial.scale;
         var yPos:Number = charSpatial.y + handSpatial.y * charSpatial.scale;
         var spatial:Spatial = new Spatial(xPos,yPos);
         var motion:Motion = new Motion();
         discEntity.add(spatial);
         discEntity.add(motion);
         var trail:DiscTrail = new DiscTrail();
         trail.init(_clip.width,_clip.height,_color,spatial);
         var emitter:Entity = EmitterCreator.create(super.group,display.container,trail,0,0,discEntity,"discTrail",spatial);
         super.group.addEntity(discEntity);
         var inputSpatial:Spatial = super.shellApi.inputEntity.get(Spatial);
         var radians:Number = GeomUtils.radiansBetween(inputSpatial.x,inputSpatial.y,super.shellApi.offsetX(charSpatial.x),super.shellApi.offsetY(charSpatial.y));
         spatial.rotation = 180 * radians / 3.141592653589793;
         motion.velocity.x = _initSpeed * Math.cos(radians);
         motion.velocity.y = _initSpeed * Math.sin(radians);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var boundsX:Number = NaN;
         var boundsY:Number = NaN;
         var spatial:Spatial = null;
         var display:Display = null;
         var motion:Motion = null;
         var charSpatial:Spatial = null;
         var relativeX:Number = NaN;
         var relativeY:Number = NaN;
         var returnRadians:Number = NaN;
         var container:DisplayObjectContainer = null;
         var radians:Number = NaN;
         if(_moveDisc)
         {
            boundsX = super.shellApi.camera.viewportWidth;
            boundsY = super.shellApi.camera.viewportHeight;
            spatial = discEntity.get(Spatial);
            display = discEntity.get(Display);
            motion = discEntity.get(Motion);
            charSpatial = super.entity.get(Spatial);
            relativeX = super.shellApi.offsetX(spatial.x);
            relativeY = super.shellApi.offsetY(spatial.y);
            if(_bounce >= 4)
            {
               returnRadians = GeomUtils.radiansBetween(super.shellApi.offsetX(charSpatial.x),super.shellApi.offsetY(charSpatial.y),relativeX,relativeY);
               spatial.rotation = 180 * returnRadians / 3.141592653589793;
               motion.velocity.x = _initSpeed * Math.cos(returnRadians);
               motion.velocity.y = _initSpeed * Math.sin(returnRadians);
               container = super.entity.get(Display).container.parent;
               if(CollisionDetection.isColliding(super.entity.get(Display).displayObject,display.displayObject,container))
               {
                  motion.velocity = new Point(0,0);
                  discReturned();
               }
            }
            else
            {
               if(relativeX + display.displayObject.width / 2 > boundsX)
               {
                  _bounce++;
                  spatial.x -= display.displayObject.width;
                  motion.velocity.x *= -1;
               }
               if(relativeX - display.displayObject.width / 2 < 0)
               {
                  _bounce++;
                  spatial.x += display.displayObject.width;
                  motion.velocity.x *= -1;
               }
               if(relativeY + display.displayObject.height / 2 > boundsY)
               {
                  _bounce++;
                  spatial.y -= display.displayObject.height;
                  motion.velocity.y *= -1;
               }
               if(relativeY - display.displayObject.height / 2 < 0)
               {
                  _bounce++;
                  spatial.y += display.displayObject.height;
                  motion.velocity.y *= -1;
               }
               radians = Math.atan2(motion.velocity.y,motion.velocity.x);
               spatial.rotation = 180 * radians / 3.141592653589793;
            }
         }
      }
      
      private function discReturned() : void
      {
         super.setActive(false);
         super.group.removeEntity(discEntity);
         _clip = null;
         var itemPart:Entity = CharUtils.getPart(super.entity,"item");
         itemPart.get(Display).visible = true;
         SceneUtil.lockInput(super.group,false,false);
         CharUtils.lockControls(super.entity,false,false);
      }
   }
}

