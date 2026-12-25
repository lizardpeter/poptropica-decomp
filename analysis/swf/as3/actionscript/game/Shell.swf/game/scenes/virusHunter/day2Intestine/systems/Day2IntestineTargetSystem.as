package game.scenes.virusHunter.day2Intestine.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Tween;
   import game.components.hit.Radial;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Intestine.components.NerveMove;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.SceneWeaponTargetNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   import game.util.Utils;
   
   public class Day2IntestineTargetSystem extends GameSystem
   {
      
      private var creator:EnemyCreator;
      
      private var events:VirusHunterEvents;
      
      public function Day2IntestineTargetSystem(creator:EnemyCreator, events:VirusHunterEvents)
      {
         super(SceneWeaponTargetNode,updateNode);
         this.creator = creator;
         this.events = events;
      }
      
      private function updateNode(node:SceneWeaponTargetNode, time:Number) : void
      {
         var id:String = null;
         var audio:Audio = null;
         var tween:Tween = null;
         var radians:Number = NaN;
         var x:Number = NaN;
         var y:Number = NaN;
         var object:Object = null;
         var nerve:Entity = null;
         var nerveMove:NerveMove = null;
         var sound:String = null;
         var _loc3_:uint = 0;
         if(node.collider.isHit && !node.damageTarget.isTriggered)
         {
            node.collider.isHit = false;
            id = removeTarget(node.id.id);
            if(id.indexOf("tentacle") > -1 && node.collider._colliderId != "player")
            {
               audio = node.entity.get(Audio);
               audio.play("effects/tendrils_hit_0" + Utils.randInRange(1,4) + ".mp3",false,"effects");
            }
            if(node.damageTarget.damage >= node.damageTarget.maxDamage)
            {
               tween = new Tween();
               if(id.indexOf("tentacle") > -1)
               {
                  node.damageTarget.isTriggered = true;
                  this.group.shellApi.completeEvent("worm_cleared_" + id.charAt(8));
                  if(!this.group.shellApi.checkEvent("retract_worms"))
                  {
                     this.group.shellApi.completeEvent("retract_worms");
                  }
                  radians = GeomUtils.degreeToRadian(node.spatial.rotation);
                  x = Math.cos(radians) * 10 + node.spatial.x;
                  y = Math.sin(radians) * 10 + node.spatial.y;
                  creator.createRandomPickup(x,y,false);
                  creator.createRandomPickup(x,y,false);
                  node.entity.add(tween);
                  object = {
                     "alpha":0,
                     "onComplete":this.group.removeEntity,
                     "onCompleteParams":[node.entity]
                  };
                  tween.to(node.entity.get(Display),1,object);
               }
               else if(id.indexOf("nerve") > -1)
               {
                  trace("Nerve");
                  node.damageTarget.damage = 0;
                  nerve = this.group.getEntityById(id);
                  nerveMove = nerve.get(NerveMove);
                  nerveMove.state = "shock_state";
                  nerveMove.elapsedTime = 0;
                  nerveMove.waitTime = Utils.randNumInRange(1,2);
                  sound = "contract_expand_muscle_0" + Utils.randInRange(1,2) + ".mp3";
                  Audio(nerve.get(Audio)).play("effects/" + sound,false);
                  node.entity.add(tween);
                  _loc3_ = uint(id.charAt(5));
                  switch(int(_loc3_) - 1)
                  {
                     case 0:
                        handleNerve(node,[1,3],["y","x"],tween);
                        break;
                     case 1:
                        handleNerve(node,[2],["x"],tween);
                        break;
                     case 2:
                        handleNerve(node,[2,4],["x","y"],tween);
                        break;
                     case 3:
                        handleNerve(node,[6],["y"],tween);
                        break;
                     case 4:
                        handleNerve(node,[3,5],["x","y"],tween);
                        break;
                     case 5:
                        handleNerve(node,[2],["x"],tween);
                        break;
                     case 6:
                        handleNerve(node,[3],["x"],tween);
                  }
               }
            }
         }
      }
      
      private function handleNerve(node:SceneWeaponTargetNode, groups:Array, axes:Array, tween:Tween) : void
      {
         var i:uint = 0;
         var color:Entity = null;
         var radial:Radial = null;
         for(i = 0; i < groups.length; )
         {
            color = this.group.getEntityById("muscleGroup" + groups[i]);
            if(color.get(Radial))
            {
               color.remove(Radial);
               moveMuscle(node,groups[i],axes[i],tween,0.5);
            }
            else
            {
               radial = new Radial();
               radial.rebound = -2;
               color.add(radial);
               moveMuscle(node,groups[i],axes[i],tween,1);
            }
            i++;
         }
      }
      
      private function moveMuscle(node:SceneWeaponTargetNode, group:uint, axis:String, tween:Tween, size:Number) : void
      {
         var clip:* = null;
         if(axis == "x")
         {
            tween.to(node.display.container["muscle" + group + "A"],1,{"scaleX":size});
            tween.to(node.display.container["muscle" + group + "B"],1,{"scaleX":size});
         }
         else if(axis == "y")
         {
            tween.to(node.display.container["muscle" + group + "A"],1,{"scaleY":size});
            tween.to(node.display.container["muscle" + group + "B"],1,{"scaleY":size});
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SceneWeaponTargetNode);
         super.removeFromEngine(systemManager);
      }
      
      private function removeTarget(id:String) : String
      {
         var index:Number = id.indexOf("Target");
         return id.slice(0,index);
      }
   }
}

