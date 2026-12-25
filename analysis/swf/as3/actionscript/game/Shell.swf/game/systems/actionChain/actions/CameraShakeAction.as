package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.motion.ShakeMotion;
   import game.data.TimedEvent;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.systems.motion.ShakeMotionSystem;
   import game.util.SceneUtil;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class CameraShakeAction extends ActionCommand
   {
      
      private var _callback:Function;
      
      private var _time:Number;
      
      private var _offset:Number;
      
      private var _camera:Entity;
      
      public function CameraShakeAction(param1:Number, param2:Number = 2.5)
      {
         super();
         _time = param1;
         _offset = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         _callback = param1;
         _camera = param2.getEntityById("camera");
         _camera.add(new ShakeMotion(new DiscZone(null,_offset)));
         ShakeMotionSystem(param2.addSystem(new ShakeMotionSystem())).configEntity(_camera);
         SceneUtil.addTimedEvent(param2,new TimedEvent(_time,1,shakingFinished));
      }
      
      private function shakingFinished() : void
      {
         _camera.remove(ShakeMotion);
         _callback();
      }
   }
}

