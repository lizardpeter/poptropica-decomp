package game.scenes.examples.customCharacter.states
{
   import ash.core.Entity;
   import engine.util.Command;
   import game.components.Viewport;
   import game.components.timeline.Timeline;
   import game.scenes.examples.customCharacter.CustomCharacterNode;
   import game.systems.animation.FSMState;
   import game.systems.entity.character.states.CharacterState;
   import game.util.TimelineUtils;
   
   public class CustomCharacterState extends FSMState
   {
      
      public static const CLICK_DELAY:Number = 0.15;
      
      public static const JUMP:String = "jump";
      
      public static const CLIMB:String = "climb";
      
      public static const SWIM:String = "swim";
      
      public static const DIVE:String = "dive";
      
      public static const LAND:String = "land";
      
      public static const STAND:String = "stand";
      
      public static const WALK:String = "walk";
      
      public static const RUN:String = "run";
      
      public static const SKID:String = "skid";
      
      public static const DUCK:String = "duck";
      
      public static const FALL:String = "fall";
      
      public static const HURT:String = "hurt";
      
      public static const IDLE:String = "idle";
      
      public static const PUSH:String = "push";
      
      public var animationId:String;
      
      public function CustomCharacterState()
      {
         super();
      }
      
      public function get node() : CustomCharacterNode
      {
         return CustomCharacterNode(super._node);
      }
      
      public function setViewport(viewPort:Viewport) : void
      {
      }
      
      public function mirror(charState:CharacterState) : CharacterState
      {
         return charState;
      }
      
      public function directionByVelocity() : void
      {
         if(node.motion.velocity.x > 0)
         {
            node.spatial.scaleX = -node.spatial.scale;
         }
         else if(node.motion.velocity.x < 0)
         {
            node.spatial.scaleX = node.spatial.scale;
         }
      }
      
      protected function resetMotion() : void
      {
         node.motion.maxVelocity.x = node.characterMotionControl.maxVelocityX;
         node.motion.maxVelocity.y = node.characterMotionControl.maxVelocityY;
         node.motion.friction.x = 0;
      }
      
      protected function setAnim(label:String, play:Boolean = true, callback:Function = null, args:Array = null) : void
      {
         if(node.timeline != null)
         {
            if(play)
            {
               node.timeline.gotoAndPlay(label);
               if(Boolean(callback))
               {
                  if(args == null)
                  {
                     args = [];
                  }
                  args.unshift(label);
                  node.timeline.labelReached.addOnce(Command.create(callback,args));
               }
            }
            else
            {
               node.timeline.gotoAndStop(label);
            }
         }
      }
      
      protected function setChildLabel(child:String, label:String, play:Boolean = true) : void
      {
         var timeline:Timeline = null;
         var childEntity:Entity = TimelineUtils.getChildClip(node.entity,child);
         try
         {
            timeline = childEntity.get(Timeline);
            if(play)
            {
               timeline.gotoAndPlay(label);
            }
            else
            {
               timeline.gotoAndStop(label);
            }
         }
         catch(error:Error)
         {
            trace("MovieclipState at: " + child + " ... Couldn\'t find a timeline on the child entity.");
         }
      }
   }
}

