package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Throw;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.scenes.mocktropica.shared.components.Narf;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import org.flintparticles.common.displayObjects.Blob;
   
   public class ThrowCurd extends SpecialAbility
   {
      
      public var _color:uint = 0;
      
      private var _curdEntity:Entity;
      
      private var _currentCurd:Entity;
      
      public function ThrowCurd()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = null;
         var curd:Blob = null;
         var mc:MovieClip = null;
         if(!super.data.isActive)
         {
            currentState = CharUtils.getStateType(entity);
            if(currentState == "stand" || currentState == "climb")
            {
               super.setActive(true);
               curd = new Blob(4,_color);
               mc = new MovieClip();
               mc.addChild(curd);
               _curdEntity = new Entity();
               _curdEntity.add(new Display(mc,super.entity.get(Display).container));
               CharUtils.setAnim(super.entity,Throw);
               CharUtils.getTimeline(super.entity).handleLabel("trigger",curdThrow);
            }
         }
      }
      
      private function curdThrow() : void
      {
         var handSpatial:Spatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
         var charSpatial:Spatial = super.entity.get(Spatial);
         var direction:Number = 1;
         var xPos:Number = charSpatial.x - handSpatial.x * charSpatial.scale;
         var yPos:Number = charSpatial.y + handSpatial.y * charSpatial.scale;
         if(charSpatial.scaleX > 0)
         {
            xPos = charSpatial.x + handSpatial.x * charSpatial.scale;
            direction = -1;
         }
         _curdEntity.add(new Spatial(xPos,yPos));
         var motion:Motion = new Motion();
         _curdEntity.add(motion);
         super.group.addEntity(_curdEntity);
         var charGroup:CharacterGroup = super.group.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addColliders(_curdEntity);
         var vel:Number = Math.random() * 200 + 150;
         var accel:Number = Math.random() * 150 + 500;
         motion.velocity = new Point(vel * direction,-300);
         motion.acceleration = new Point(0,accel);
         motion.friction = new Point(0.4 * direction,0);
         motion.rotationAcceleration = 200;
         _currentCurd = _curdEntity;
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var motion:Motion = null;
         var narf:Narf = null;
         if(_currentCurd)
         {
            motion = _currentCurd.get(Motion);
            if(motion != null)
            {
               if(motion.velocity.y == 0)
               {
                  motion.velocity.x = 0;
                  motion.rotationVelocity = 0;
                  motion.rotationAcceleration = 0;
                  motion.rotation = 0;
                  motion.acceleration = new Point(0,0);
                  narf = super.entity.get(Narf);
                  if(narf != null)
                  {
                     narf.targetChanged.dispatch(_currentCurd.get(Spatial),_currentCurd);
                     narf.currentCurd = _currentCurd;
                  }
                  SceneUtil.addTimedEvent(super.group,new TimedEvent(5,1,killLastCurd));
                  super.setActive(false);
               }
            }
         }
      }
      
      private function killLastCurd() : void
      {
         var narf:Narf = super.entity.get(Narf);
         if(narf != null)
         {
            if(narf.currentCurd == _currentCurd)
            {
               narf.targetChanged.dispatch(null,null);
            }
         }
         super.group.removeEntity(_currentCurd);
         _currentCurd = null;
      }
   }
}

