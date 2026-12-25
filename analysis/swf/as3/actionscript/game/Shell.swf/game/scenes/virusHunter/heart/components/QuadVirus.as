package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.scenes.virusHunter.heart.components.virusStates.QuadVirusState;
   import game.scenes.virusHunter.heart.components.virusStates.VirusMultiState;
   
   public class QuadVirus extends Component
   {
      
      public static const FIGHTING:int = 1;
      
      public static const RUNNING:int = 2;
      
      public static const INTRO:int = 3;
      
      public static const DYING:int = 4;
      
      public static const DEAD:int = 5;
      
      public var entity:Entity;
      
      public var group:Group;
      
      public var container:DisplayObjectContainer;
      
      public var clip:MovieClip;
      
      public var targetMoveX:Number;
      
      public var targetMoveY:Number;
      
      public var state:int;
      
      public var curState:QuadVirusState;
      
      public var targetMove:Boolean = false;
      
      public var targetX:Number;
      
      public var targetY:Number;
      
      public var onTargetDone:Function;
      
      public var onVirusWounded:Function;
      
      public var hitCooldown:Number = 1.5;
      
      public var body:Entity;
      
      public var hittable:Boolean = true;
      
      public var armEntities:Vector.<Entity>;
      
      public var arms:Vector.<RigidArm>;
      
      public function QuadVirus()
      {
         super();
         arms = new Vector.<RigidArm>();
      }
      
      public function init() : void
      {
         var e:Entity = null;
         var sleep:Sleep = null;
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            e = armEntities[i];
            if(e != null)
            {
               sleep = e.get(Sleep);
               if(sleep != null)
               {
                  sleep.ignoreOffscreenSleep = true;
               }
            }
            i--;
         }
      }
      
      public function stopArms() : void
      {
         var i:int = 0;
         for(i = arms.length - 1; i >= 0; )
         {
            arms[i].stop();
            i--;
         }
      }
      
      public function restoreArms() : void
      {
         var e:Entity = null;
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            e = armEntities[i];
            (e.get(RigidArmMode) as RigidArmMode).curMode = 16;
            arms[i].followParents = false;
            i--;
         }
      }
      
      public function waveArms() : void
      {
         var e:Entity = null;
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            e = armEntities[i];
            if(e.get(ArmWave) == null)
            {
               e.add(new ArmWave(),ArmWave);
            }
            (e.get(RigidArmMode) as RigidArmMode).curMode = 8;
            arms[i].followParents = true;
            i--;
         }
      }
      
      public function endArmWave() : void
      {
         var e:Entity = null;
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            e = armEntities[i];
            e.remove(ArmWave);
            (e.get(RigidArmMode) as RigidArmMode).removeMode(8);
            arms[i].followParents = false;
            i--;
         }
      }
      
      public function pushArm(rigidArm:RigidArm) : void
      {
         arms.push(rigidArm);
      }
      
      public function getArm(i:int) : RigidArm
      {
         if(i >= arms.length)
         {
            i = arms.length - 1;
         }
         return arms[i];
      }
      
      public function setState(state:QuadVirusState) : void
      {
         curState = state;
         state.start();
         hittable = true;
      }
      
      public function doMultiMode(states:Vector.<QuadVirusState>) : void
      {
         setState(new VirusMultiState(entity,states));
      }
      
      public function targetPlayer() : void
      {
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            if((armEntities[i].get(Id) as Id).id != "topArm")
            {
               (armEntities[i].get(RigidArmMode) as RigidArmMode).curMode = 1;
            }
            i--;
         }
      }
      
      public function setArmMode(modeCode:uint) : void
      {
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            armEntities[i].get(RigidArmMode).curMode = modeCode;
            i--;
         }
      }
      
      public function endTarget() : void
      {
         var mode:RigidArmMode = null;
         var i:int = 0;
         for(i = armEntities.length - 1; i >= 0; )
         {
            mode = armEntities[i].get(RigidArmMode);
            mode.removeMode(1);
            i--;
         }
      }
      
      public function doTargetMove(x:Number, y:Number) : void
      {
         targetMove = true;
         targetX = x;
         targetY = y;
         var sleep:Sleep = entity.get(Sleep);
         sleep.ignoreOffscreenSleep = true;
         sleep.sleeping = false;
      }
      
      public function endTargetMove() : void
      {
         var sleep:Sleep = entity.get(Sleep);
         sleep.ignoreOffscreenSleep = false;
         targetMove = false;
         if(onTargetDone != null)
         {
            onTargetDone(entity);
         }
      }
      
      public function stopMotion() : void
      {
         var motion:Motion = entity.get(Motion);
         motion.velocity.x = motion.velocity.y = 0;
         motion.acceleration.x = motion.acceleration.y = 0;
         motion.previousAcceleration.x = motion.previousAcceleration.y = 0;
         motion.rotationVelocity = 0;
         targetMove = false;
      }
      
      public function setPosition(x:Number, y:Number, angle:Number = 0) : void
      {
         var spatial:Spatial = entity.get(Spatial) as Spatial;
         clip.x = spatial.x = x;
         clip.y = spatial.y = y;
         clip.rotation = spatial.rotation = angle;
      }
   }
}

