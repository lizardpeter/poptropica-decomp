package game.data.specialAbility.islands.ghd
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.hit.Bounce;
   import game.components.hit.CurrentHit;
   import game.components.hit.ValidHit;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.creators.entity.AnimationSlotCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Overhead;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class GelatinSaladBounce extends SpecialAbility
   {
      
      private var bounce:Entity;
      
      private var rigAnim:RigAnimation;
      
      private var charMotion:CharacterMotionControl;
      
      public function GelatinSaladBounce()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         charMotion = CharacterMotionControl(super.entity.get(CharacterMotionControl));
         raiseJello();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         super.data.isActive = true;
         if(!rigAnim)
         {
            raiseJello();
         }
      }
      
      private function raiseJello() : void
      {
         var animationSlot:Entity = null;
         var valid:ValidHit = super.entity.get(ValidHit);
         if(!valid)
         {
            valid = new ValidHit();
            super.entity.add(valid);
         }
         valid.inverse = true;
         valid.setHitValidState("climb",false);
         valid.setHitValidState("jello",false);
         rigAnim = CharUtils.getRigAnim(super.entity,1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(super.entity);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = Overhead;
         rigAnim.addParts("hand1","hand2");
         var gello:Entity = SkinUtils.getSkinPartEntity(super.entity,"item");
         Spatial(gello.get(Spatial)).rotation = 0;
         Timeline(gello.get(Timeline)).stop();
         SceneUtil.addTimedEvent(super.group,new TimedEvent(0.5,1,addBounce));
      }
      
      private function addBounce() : void
      {
         var follow:FollowTarget = null;
         bounce = super.group.getEntityById("jello");
         if(bounce)
         {
            bounce.get(Display).isStatic = false;
            bounce.get(Display).visible = false;
            bounce.add(new Sleep(false,true));
            follow = new FollowTarget(super.entity.get(Spatial));
            follow.offset = new Point(0,-super.entity.get(Spatial).height + 45);
            bounce.add(follow);
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.data.isActive = false;
         node.entity.get(ValidHit).setHitValidState("climb",true);
         if(rigAnim)
         {
            rigAnim.manualEnd = true;
            if(bounce)
            {
               bounce.remove(FollowTarget);
               EntityUtils.position(bounce,-100,-100);
            }
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var currHit:CurrentHit = null;
         var hit:Entity = null;
         var gel:Entity = null;
         var meteor:Entity = super.group.getEntityById("meteor");
         if(meteor != null)
         {
            currHit = meteor.get(CurrentHit);
            hit = currHit.hit;
            if(hit && hit.has(Bounce))
            {
               gel = SkinUtils.getSkinPartEntity(node.entity,"item");
               Timeline(gel.get(Timeline)).gotoAndPlay("spring");
            }
         }
         charMotion.spinEnd = true;
      }
   }
}

