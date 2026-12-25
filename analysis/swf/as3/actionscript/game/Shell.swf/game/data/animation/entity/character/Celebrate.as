package game.data.animation.entity.character
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import game.components.animation.FSMControl;
   import game.components.entity.character.animation.RigAnimation;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.TweenUtils;
   
   public class Celebrate extends Default
   {
      
      private const LABEL_TRIGGER:String = "trigger";
      
      private const LABEL_FALL:String = "fall";
      
      private const _jumpHeight:Number = 160;
      
      private const _jumpDuration:Number = 0.4;
      
      public function Celebrate()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/celebrate.xml";
      }
      
      override public function addComponentsTo(param1:Entity) : void
      {
         var _loc2_:Tween = param1.get(Tween);
         if(!_loc2_)
         {
            param1.add(new Tween());
         }
         if(param1.has(FSMControl))
         {
            CharUtils.stateDrivenOff(param1);
         }
      }
      
      override public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
         if(param2 == "trigger")
         {
            startJump(param1);
         }
      }
      
      private function startJump(param1:Entity) : void
      {
         var _loc2_:Spatial = param1.get(Spatial);
         TweenUtils.entityTo(param1,Spatial,0.4,{
            "y":_loc2_.y - 160,
            "ease":Quad.easeOut,
            "yoyo":true,
            "repeat":1,
            "onComplete":Command.create(onLand,param1)
         });
      }
      
      private function onLand(param1:Entity) : void
      {
         var _loc2_:RigAnimation = param1.get(RigAnimation);
         if(param1.has(FSMControl))
         {
            _loc2_.queue.push(Land);
            CharUtils.stateDrivenOn(param1);
         }
         else
         {
            _loc2_.queue.push(Land);
            _loc2_.queue.push(ClassUtils.getClassByObject(_loc2_.previous));
         }
         _loc2_.manualEnd = true;
      }
   }
}

