package game.scenes.virusHunter.shipTutorial.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import com.greensock.easing.Sine;
   import engine.components.Tween;
   import engine.group.Scene;
   import game.components.hit.Mover;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Radial;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.nodes.SceneWeaponTargetNode;
   import game.systems.GameSystem;
   import game.util.DisplayUtils;
   
   public class SceneWeaponTargetSystem extends GameSystem
   {
      
      public const MUSCLE:String = "muscle";
      
      public const NERVE:String = "nerve";
      
      public const BLOOD_FLOW:String = "bloodFlow";
      
      public const FAT:String = "fat";
      
      private var _scene:Scene;
      
      public function SceneWeaponTargetSystem(scene:Scene)
      {
         super(SceneWeaponTargetNode,updateNode);
         _scene = scene;
      }
      
      private function updateNode(node:SceneWeaponTargetNode, time:Number) : void
      {
         var hitId:String = null;
         var entity:Entity = null;
         var tween:Tween = null;
         var timeline:Timeline = null;
         var artEntity:Entity = null;
         var spawn:EnemySpawn = null;
         var shockOpen:Boolean = false;
         if(node.collider.isHit && !node.damageTarget.isTriggered)
         {
            hitId = removeTarget(node.id.id);
            entity = _scene.getEntityById(hitId);
            shockOpen = false;
            if(node.damageTarget.damage >= node.damageTarget.maxDamage)
            {
               if(hitId == "nerve" || hitId.indexOf("muscle") > -1 || hitId.indexOf("fat") > -1)
               {
                  node.entity.remove(MovieClipHit);
                  entity.remove(Radial);
                  node.damageTarget.isTriggered = true;
                  tween = new Tween();
                  node.entity.add(tween);
                  if(hitId.indexOf("fat") > -1)
                  {
                     artEntity = _scene.getEntityById(hitId + "Art");
                     timeline = artEntity.get(Timeline);
                     timeline.gotoAndPlay("fatOpen");
                     removeEntity(node.entity);
                  }
                  else if(hitId == "muscle1")
                  {
                     tween.to(node.display.container["muscleArt1"],0.75,{
                        "scaleX":1,
                        "ease":Sine.easeIn,
                        "onComplete":removeEntity,
                        "onCompleteParams":[node.entity]
                     });
                     tween.to(node.display.container["muscleArt2"],0.75,{
                        "scaleX":1,
                        "ease":Sine.easeIn
                     });
                     shockOpen = true;
                  }
                  else if(hitId == "muscle2")
                  {
                     tween.to(node.display.container["muscleArt3"],0.75,{
                        "scaleX":1,
                        "ease":Sine.easeIn,
                        "onComplete":removeEntity,
                        "onCompleteParams":[node.entity]
                     });
                     shockOpen = true;
                  }
                  else if(hitId == "nerve")
                  {
                     tween.to(node.display.container["nerve3"],0.75,{
                        "rotation":135,
                        "ease":Sine.easeIn,
                        "onComplete":removeEntity,
                        "onCompleteParams":[node.entity]
                     });
                     tween.to(node.display.container["nerve4"],0.75,{
                        "rotation":11,
                        "ease":Sine.easeIn
                     });
                     shockOpen = true;
                  }
                  if(shockOpen)
                  {
                     _scene.shellApi.triggerEvent("shockOpen");
                  }
               }
               else if(hitId.indexOf("bloodFlow") > -1)
               {
                  node.entity.remove(MovieClipHit);
                  artEntity = _scene.getEntityById(hitId + "Art");
                  timeline = artEntity.get(Timeline);
                  timeline.gotoAndPlay("start");
                  entity.remove(Mover);
                  node.damageTarget.isTriggered = true;
                  spawn = node.entity.get(EnemySpawn);
                  spawn.max = 0;
                  _scene.shellApi.triggerEvent("healWound");
               }
            }
            else if(hitId.indexOf("fat") > -1)
            {
               tween = node.entity.get(Tween);
               if(tween == null)
               {
                  tween = new Tween();
                  node.entity.add(tween);
               }
               if(!TweenMax.isTweening(node.display.container[hitId + "Art"]))
               {
                  DisplayUtils.customBounceTransition(TweenMax,node.display.container[hitId + "Art"],1.5,0.75);
                  _scene.shellApi.triggerEvent("fatBounce");
               }
            }
            else if(hitId.indexOf("bloodFlow") > -1)
            {
               _scene.shellApi.triggerEvent("hitWound");
            }
         }
      }
      
      private function removeEntity(entity:Entity) : void
      {
         _scene.removeEntity(entity);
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

