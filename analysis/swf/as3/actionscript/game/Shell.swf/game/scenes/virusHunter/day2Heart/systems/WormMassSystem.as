package game.scenes.virusHunter.day2Heart.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.motion.FollowTarget;
   import game.scenes.virusHunter.day2Heart.components.WormBoss;
   import game.scenes.virusHunter.day2Heart.components.WormTentacle;
   import game.scenes.virusHunter.day2Heart.nodes.WormMassNode;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.Tentacle;
   import game.util.EntityUtils;
   import game.util.Utils;
   
   public class WormMassSystem extends ListIteratingSystem
   {
      
      private static const IDLE_STATE:String = "idle_state";
      
      private static const MOVE_STATE:String = "move_state";
      
      private static const ANGRY_STATE:String = "angry_state";
      
      private var state:String;
      
      private var elapsedTime:Number;
      
      private var waitTime:Number;
      
      private var numComplete:uint;
      
      public function WormMassSystem()
      {
         super(WormMassNode,updateNode);
         this.state = "idle_state";
         this.elapsedTime = 0;
         this.waitTime = Utils.randInRange(2,8);
         this.numComplete = 0;
      }
      
      private function updateNode(node:WormMassNode, time:Number) : void
      {
         var motion:Motion = null;
         var mass2:WormMassNode = null;
         var massNumber:uint = 0;
         var i:uint = 0;
         var tentacle:Entity = null;
         var sprite:Sprite = null;
         var container:DisplayObjectContainer = null;
         var spatial:Spatial = null;
         var tent:Tentacle = null;
         var audio:Audio = null;
         var target:DamageTarget = null;
         var hazard:Hazard = null;
         var tween:Tween = null;
         var object:Object = null;
         var mass:WormMassNode = null;
         if(node.sleep.sleeping)
         {
            return;
         }
         switch(node.mass.wormBoss.state)
         {
            case "idle_state":
               if(node.target.damage > 0)
               {
                  node.mass.boss.add(new FollowTarget(this.group.shellApi.player.get(Spatial),0.001));
                  motion = this.group.getEntityById("body").get(Motion);
                  motion.rotationAcceleration = 50;
                  motion.rotationMaxVelocity = 50;
                  node.mass.wormBoss.state = "move_state";
               }
               break;
            case "angry_state":
            case "move_state":
               if(node.target.isHit)
               {
                  node.target.isHit = false;
                  node.timeline.gotoAndPlay("start");
                  node.audio.play("effects/boss_shell_crack_0" + Utils.randInRange(1,2) + ".mp3",false,"effects");
                  if(node.target.damage >= node.target.maxDamage && !node.target.isTriggered)
                  {
                     node.target.isTriggered = true;
                     node.audio.play("effects/boss_shell_break_0" + Utils.randInRange(1,2) + ".mp3",false,"effects");
                     node.mass.wormBoss.state = "angry_state";
                     this.state = "move_state";
                     this.elapsedTime = 0;
                     this.waitTime = Utils.randInRange(2,8);
                     this.numComplete = 0;
                     mass2 = this.nodeList.head;
                     while(mass2)
                     {
                        mass2.mass.state = "expand_state";
                        mass2 = mass2.next;
                     }
                     massNumber = uint(node.id.id.charAt(4));
                     for(i = 0; i < 2; )
                     {
                        tentacle = new Entity();
                        this.group.addEntity(tentacle);
                        sprite = new Sprite();
                        sprite.mouseChildren = false;
                        sprite.mouseEnabled = false;
                        container = node.mass.boss.get(Display).displayObject["tentacleContainer"];
                        tentacle.add(new Display(sprite,container));
                        spatial = new Spatial(0,0);
                        switch(int(massNumber) - 1)
                        {
                           case 0:
                              spatial.rotation = -157.5;
                              break;
                           case 1:
                              spatial.rotation = -67.5;
                              break;
                           case 2:
                              spatial.rotation = 22.5;
                              break;
                           case 3:
                              spatial.rotation = 112.5;
                        }
                        spatial.rotation += i * 45;
                        tentacle.add(spatial);
                        tentacle.add(new Id("tentacle" + (massNumber + (massNumber - 1 + i))));
                        tent = new Tentacle(17);
                        tent.target = this.group.shellApi.player.get(Spatial);
                        tent.reference = node.mass.boss.get(Spatial);
                        tentacle.add(tent);
                        tentacle.add(new Sleep(false,true));
                        tentacle.add(new WormTentacle(node.mass.boss.get(WormBoss)));
                        tentacle.add(new MovieClipHit("enemyHit","ship"));
                        audio = new Audio();
                        tentacle.add(audio);
                        audio.play("effects/tendrils_idle_01_L.mp3",true,["effects","position"]);
                        tentacle.add(new AudioRange(3000));
                        target = new DamageTarget();
                        target.maxDamage = 10;
                        target.damageFactor = new Dictionary();
                        target.damageFactor["basicGun"] = 1;
                        target.damageFactor["scalpel"] = 1;
                        target.hitParticleColor1 = 3158805;
                        target.hitParticleColor2 = 10924104;
                        tentacle.add(target);
                        hazard = new Hazard();
                        hazard.damage = 0.05;
                        hazard.coolDown = 1;
                        tentacle.add(hazard);
                        EntityUtils.addParentChild(tentacle,node.mass.boss);
                        i++;
                     }
                     node.mass.wormBoss.numMasses--;
                     tween = new Tween();
                     node.entity.add(tween);
                     object = {
                        "alpha":0,
                        "onComplete":this.group.removeEntity,
                        "onCompleteParams":[node.entity]
                     };
                     tween.to(node.entity.get(Display),1,object);
                  }
               }
               switch(this.state)
               {
                  case "idle_state":
                     if(updateState(time,"move_state"))
                     {
                        mass = this.nodeList.head;
                        while(mass)
                        {
                           mass.mass.state = "expand_state";
                           mass = mass.next;
                        }
                     }
                     break;
                  case "move_state":
                     switch(node.mass.wormBoss.state)
                     {
                        case "angry_state":
                           updateMoveState(node,time,80,50);
                           break;
                        case "move_state":
                           updateMoveState(node,time,20,25);
                     }
               }
         }
      }
      
      private function updateState(time:Number, nextState:String) : Boolean
      {
         this.elapsedTime += time;
         if(this.elapsedTime >= waitTime)
         {
            this.elapsedTime = 0;
            this.waitTime = Utils.randInRange(2,8);
            this.state = nextState;
            return true;
         }
         return false;
      }
      
      private function updateMoveState(node:WormMassNode, time:Number, speed:Number, distance:uint) : void
      {
         switch(node.mass.state)
         {
            case "idle_state":
               return;
            case "expand_state":
               node.spatial.x += speed * time;
               node.spatial.y += speed * time;
               if(node.spatial.x > distance && node.spatial.y > distance)
               {
                  node.mass.state = "contract_state";
               }
               break;
            case "contract_state":
               node.spatial.x -= speed * time;
               node.spatial.y -= speed * time;
               if(node.spatial.x < 0 && node.spatial.y < 0)
               {
                  node.spatial.x = 0;
                  node.spatial.y = 0;
                  node.mass.state = "idle_state";
                  this.numComplete++;
                  if(this.numComplete >= node.mass.wormBoss.numMasses)
                  {
                     this.state = "idle_state";
                     this.numComplete = 0;
                  }
               }
         }
      }
   }
}

