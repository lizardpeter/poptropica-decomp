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
   
   public class NinjaKick extends Default
   {
      
      private const LABEL_TRIGGER:String = "trigger";
      
      private const LABEL_LAND:String = "land";
      
      private const _jumpHeight:Number = 60;
      
      private const _jumpDuration:Number = 0.16;
      
      public function NinjaKick()
      {
         super();
         super.characterXmlPath = "entity/character/animation/human/ninjaKick.xml";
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
         else if(param2 == "ending")
         {
            onComplete(param1);
         }
      }
      
      private function startJump(param1:Entity) : void
      {
         var _loc2_:Spatial = param1.get(Spatial);
         TweenUtils.entityTo(param1,Spatial,0.16,{
            "y":_loc2_.y - 60,
            "ease":Quad.easeOut,
            "yoyo":true,
            "repeat":1,
            "onComplete":Command.create(onLand,param1)
         });
      }
      
      private function onLand(param1:Entity) : void
      {
         CharUtils.getTimeline(param1).gotoAndPlay("land");
      }
      
      private function onComplete(param1:Entity) : void
      {
         var _loc2_:RigAnimation = param1.get(RigAnimation);
         if(param1.has(FSMControl))
         {
            _loc2_.queue.push(Stand);
            CharUtils.stateDrivenOn(param1);
         }
         else
         {
            _loc2_.queue.push(Stand);
            _loc2_.queue.push(ClassUtils.getClassByObject(_loc2_.previous));
         }
         _loc2_.manualEnd = true;
      }
   }
}

