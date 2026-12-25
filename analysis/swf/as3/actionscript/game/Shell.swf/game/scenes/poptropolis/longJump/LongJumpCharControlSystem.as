package game.scenes.poptropolis.longJump
{
   import ash.core.Entity;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.data.animation.entity.character.Fall;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.poptropolis.LongJumpAnim;
   import game.scenes.poptropolis.common.StateString;
   import game.util.CharUtils;
   import org.osflash.signals.Signal;
   
   public class LongJumpCharControlSystem extends System
   {
      
      public var _player:Entity;
      
      public var jumpComplete:Signal;
      
      public var foul:Signal;
      
      public function LongJumpCharControlSystem()
      {
         super();
         jumpComplete = new Signal();
         foul = new Signal();
      }
      
      public function init(__player:Entity) : void
      {
         _player = __player;
      }
      
      override public function update(time:Number) : void
      {
         var spatial:Spatial = null;
         var motion:Motion = null;
         spatial = Spatial(_player.get(Spatial));
         motion = Motion(_player.get(Motion));
         var st:String = _player.get(StateString).state;
         switch(st)
         {
            case "running":
               if(spatial.x > 1600)
               {
                  motion.acceleration.x = -2500;
                  CharUtils.setAnim(_player,Grief);
                  foul.dispatch();
               }
               break;
            case "jumping":
               if(spatial.y > 894 + 30)
               {
                  spatial.y = 894 + 30;
                  stopAndStand();
                  CharUtils.setAnim(_player,Stand);
                  trace("[LongJumpCharControl] ---------------jump landed at player.x:" + spatial.x);
                  jumpComplete.dispatch();
               }
               break;
            case "jumpComplete":
               stopAndStand();
            case "foul":
               motion.acceleration.y = 0;
               motion.velocity.y = 0;
               if(motion.velocity.x < 0)
               {
                  trace("[LongJumpCharControl] skid after jump done...");
                  stopAndStand();
               }
         }
      }
      
      private function stopAndStand() : void
      {
         CharUtils.setAnim(_player,Stand);
         var motion:Motion = Motion(_player.get(Motion));
         motion.velocity.x = 0;
         motion.velocity.y = 0;
         motion.acceleration.x = 0;
         motion.acceleration.y = 0;
      }
      
      public function jump(char:Entity) : void
      {
         var m:Motion = null;
         var st:StateString = char.get(StateString);
         if(st.state == "running")
         {
            trace("[LongJumpCharControl] jump!");
            CharUtils.setAnim(char,LongJumpAnim);
            m = char.get(Motion) as Motion;
            m.velocity.y = -400;
            m.acceleration.y = 650;
            st.state = "jumping";
         }
      }
      
      public function boost(char:Entity) : void
      {
         var m:Motion = null;
         var st:StateString = char.get(StateString);
         if(st.state == "jumping")
         {
            trace("[LongJumpCharControl] boost!");
            CharUtils.setAnim(char,Fall);
            m = char.get(Motion) as Motion;
            m.velocity.y = -200;
         }
      }
   }
}

