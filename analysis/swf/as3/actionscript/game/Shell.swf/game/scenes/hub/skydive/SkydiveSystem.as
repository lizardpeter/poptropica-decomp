package game.scenes.hub.skydive
{
   import engine.components.Motion;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.timeline.Timeline;
   import game.data.animation.entity.character.Dizzy;
   import game.data.animation.entity.character.Jump;
   import game.data.animation.entity.character.Stand;
   import game.systems.GameSystem;
   import game.util.CharUtils;
   
   public class SkydiveSystem extends GameSystem
   {
      
      public function SkydiveSystem()
      {
         super(SkydiveNode,updateNode);
         super._defaultPriority = 15;
      }
      
      private function updateNode(node:SkydiveNode, time:Number) : void
      {
         var rig:RigAnimation = null;
         var motion:Motion = null;
         if(node.playerState.state == "win" || node.playerState.state == "lose")
         {
            rig = node.entity.get(RigAnimation);
            if(node.playerState.state == "win" && !(rig.current is Stand))
            {
               CharUtils.setAnim(node.entity,Stand);
            }
            else if(node.playerState.state == "lose" && !(rig.current is Dizzy))
            {
               CharUtils.setAnim(node.entity,Dizzy);
            }
         }
         if(node.playerState._invalidate)
         {
            motion = node.motion;
            switch(node.playerState.state)
            {
               case "fall":
                  motion.velocity.y = -300;
                  motion.acceleration.y = 900;
                  CharUtils.setAnim(node.entity,Jump);
                  break;
               case "deployChute":
                  updateChute(node,"deploy");
                  node.audio.playCurrentAction("chuteOpened");
                  break;
               case "float":
                  updateChute(node,"deployed");
                  motion.velocity.y = 200;
                  motion.acceleration.y = 0;
                  node.audio.playCurrentAction("chuteDeployed");
                  break;
               case "land":
                  changePlayerState(node,"win");
                  updateChute(node,"land");
                  node.audio.playCurrentAction("landed");
                  break;
               case "crash":
                  changePlayerState(node,"lose");
                  updateChute(node,"remove");
                  node.audio.playCurrentAction("crashed");
                  break;
               case "false_start":
                  node.audio.playCurrentAction("falseStart");
            }
            node.playerState._invalidate = false;
         }
         else if(node.motionBounds.bottom && (node.playerState.state == "float" || node.playerState.state == "fall" || node.playerState.state == "deployChute"))
         {
            if(node.playerState.state == "float")
            {
               CharUtils.setAnim(node.entity,Stand);
               changePlayerState(node,"land");
            }
            else if(node.playerState.state == "fall" || node.playerState.state == "deployChute")
            {
               CharUtils.setAnim(node.entity,Dizzy);
               changePlayerState(node,"crash");
            }
         }
      }
      
      private function updateChute(node:SkydiveNode, label:String) : void
      {
         var parachute:Parachute = node.parachute;
         var timeline:Timeline = parachute.entity.get(Timeline);
         if(label == "remove")
         {
            super.group.removeEntity(parachute.entity);
         }
         else if(timeline)
         {
            timeline.gotoAndPlay(label);
         }
      }
      
      private function changePlayerState(node:SkydiveNode, newState:String) : void
      {
         node.playerState.requestStateChange(newState,int(node.id.id));
      }
   }
}

