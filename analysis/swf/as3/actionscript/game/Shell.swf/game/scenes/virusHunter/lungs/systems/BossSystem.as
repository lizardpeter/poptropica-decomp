package game.scenes.virusHunter.lungs.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.joesCondo.JoesCondo;
   import game.scenes.virusHunter.lungs.Lungs;
   import game.scenes.virusHunter.lungs.components.BossArm;
   import game.scenes.virusHunter.lungs.components.BossClaw;
   import game.scenes.virusHunter.lungs.components.BossHead;
   import game.scenes.virusHunter.lungs.components.BossState;
   import game.scenes.virusHunter.lungs.nodes.BossNode;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class BossSystem extends ListIteratingSystem
   {
      
      private var elapsedTime:Number;
      
      private var waitTime:Number;
      
      private var events:VirusHunterEvents;
      
      private var scene:Lungs;
      
      public function BossSystem(scene:Lungs, events:VirusHunterEvents)
      {
         super(BossNode,updateNode);
         this.elapsedTime = 0;
         this.waitTime = Utils.randNumInRange(5,10);
         this.events = events;
         this.scene = scene;
      }
      
      private function updateNode(node:BossNode, time:Number) : void
      {
         var camera:CameraSystem = null;
         var j:uint = 0;
         var claw:Entity = null;
         var clawSpatial:Spatial = null;
         var i:uint = 0;
         var segment:Entity = null;
         var display:DisplayObjectContainer = null;
         var point:Point = null;
         var timeline:Timeline = null;
         var bossHead:BossHead = null;
         var enemySpawn:EnemySpawn = null;
         var x:uint = 0;
         var arm:Entity = null;
         var head:Entity = null;
         var state:BossState = node.state;
         var boss:Entity = node.entity;
         var spatial:Spatial = boss.get(Spatial);
         var motion:Motion = boss.get(Motion);
         switch(state.state)
         {
            case "no_state":
               break;
            case "intro_state":
               if(isStateChange(state,time,5,"idle_state"))
               {
                  this.scene.joeHealth.get(Display).visible = true;
                  SceneUtil.lockInput(this.group,false,false);
                  CharUtils.lockControls(this.group.shellApi.player,false,false);
                  camera = this.group.getSystem(CameraSystem) as CameraSystem;
                  camera.target = this.group.shellApi.player.get(Spatial);
                  camera.rate = 0.2;
                  for(j = 1; j <= 4; )
                  {
                     claw = this.group.getEntityById("claw" + j);
                     claw.get(BossClaw).isActive = false;
                     clawSpatial = claw.get(Spatial);
                     clawSpatial.x = -3;
                     clawSpatial.y = -267;
                     clawSpatial.rotation = 0;
                     for(i = 1; i <= 6; )
                     {
                        segment = this.group.getEntityById("segment" + j + i);
                        display = Display(segment.get(Display)).displayObject;
                        Display(segment.get(Display)).container.setChildIndex(display,1);
                        segment.get(BossArm).isActive = false;
                        segment.get(Sleep).sleeping = true;
                        i++;
                     }
                     j++;
                  }
               }
               break;
            case "idle_state":
               point = new Point();
               switch(state.currentLung)
               {
                  case "lung_right":
                     point.x = Utils.randInRange(750,1950);
                     point.y = Utils.randInRange(2600,3800);
                     MotionUtils.followPath(node.entity,new <Point>[point],Command.create(handleIdleMove,node),true,false,new Point(200,200));
                     break;
                  case "lung_left":
                     point.x = Utils.randInRange(3650,4850);
                     point.y = Utils.randInRange(2600,3800);
                     MotionUtils.followPath(node.entity,new <Point>[point],Command.create(handleIdleMove,node),true,false,new Point(200,200));
               }
               state.state = "idle_move_state";
               break;
            case "idle_move_state":
            case "attack_move_state":
            case "attack_state":
               break;
            case "hurt_state":
               if(state.remainingSides.size > 0)
               {
                  switch(state.currentLung)
                  {
                     case "lung_right":
                        state.currentLung = "lung_left";
                        MotionUtils.followPath(node.entity,state.pathToRight,Command.create(handleRetreat,state),true,false,new Point(200,200));
                        break;
                     case "lung_left":
                        state.currentLung = "lung_right";
                        MotionUtils.followPath(node.entity,state.pathToLeft,Command.create(handleRetreat,state),true,false,new Point(200,200));
                  }
                  state.state = "retreat_state";
               }
               else
               {
                  bossHead = this.group.getEntityById("head").get(BossHead);
                  bossHead.damage.get(Display).visible = true;
                  bossHead.damage.get(Timeline).gotoAndPlay("start");
                  timeline = bossHead.crack.get(Timeline);
                  timeline.gotoAndPlay("start");
                  timeline.handleLabel("cracked",handleAudio);
                  timeline.handleLabel("end",fadeToWhite);
                  enemySpawn = boss.get(EnemySpawn);
                  enemySpawn.rate = 0;
                  enemySpawn.max = 0;
                  for(x = 1; x <= 4; )
                  {
                     arm = this.group.getEntityById("arm" + x + "damage");
                     arm.get(Display).visible = true;
                     timeline = arm.get(Timeline);
                     timeline.gotoAndPlay("start");
                     x++;
                  }
                  this.group.shellApi.triggerEvent("lung_boss_defeated",true);
                  this.scene.shipGroup.createWhiteBloodCellSwarm(node.spatial);
                  this.scene.playMessage("sample_taken",false,null,null);
                  state.state = "dead_state";
               }
               break;
            case "retreat_state":
               break;
            case "dead_state":
               head = this.group.getEntityById("head");
               head.get(Spatial).scale = head.get(Spatial).scale + 0.06 * time;
               BossHead(head.get(BossHead)).damage.get(Spatial).scale = BossHead(head.get(BossHead)).damage.get(Spatial).scale + 0.06 * time;
               BossHead(head.get(BossHead)).crack.get(Spatial).scale = BossHead(head.get(BossHead)).crack.get(Spatial).scale + 0.06 * time;
         }
      }
      
      private function isStateChange(state:BossState, time:Number, waitTime:*, nextState:String) : Boolean
      {
         this.elapsedTime += time;
         if(this.elapsedTime >= waitTime)
         {
            this.elapsedTime = 0;
            state.state = nextState;
            return true;
         }
         return false;
      }
      
      private function handleAudio() : void
      {
         var audio:Audio = this.group.shellApi.player.get(Audio);
         audio.play("effects/lungs_boss_death.mp3");
      }
      
      private function handleIdleMove(boss:Entity, node:BossNode) : void
      {
         var alveoli:Spatial = null;
         var point:Point = null;
         var id:String = null;
         var num:uint = 0;
         var i:uint = 0;
         var state:BossState = node.state;
         if(Math.random() > 0.5)
         {
            state.state = "idle_state";
         }
         else
         {
            var _loc9_:String = state.currentLung;
            if("lung_right" !== _loc9_)
            {
               if("lung_left" === _loc9_)
               {
                  state.alveoli = this.group.getEntityById("alveolus" + Utils.randInRange(4,6));
               }
            }
            else
            {
               state.alveoli = this.group.getEntityById("alveolus" + Utils.randInRange(1,3));
            }
            alveoli = state.alveoli.get(Spatial);
            state.target = new Point(alveoli.x + alveoli.width / 2,alveoli.y + alveoli.height / 2);
            point = new Point();
            id = state.alveoli.get(Id).id;
            switch((int(num = uint(id.charAt(id.length - 1)))) - 1)
            {
               case 0:
                  point.x = 1225;
                  point.y = 1700;
                  break;
               case 1:
                  point.x = 1900;
                  point.y = 3200;
                  break;
               case 2:
                  point.x = 850;
                  point.y = 3950;
                  break;
               case 3:
                  point.x = 4325;
                  point.y = 1700;
                  break;
               case 4:
                  point.x = 3800;
                  point.y = 3200;
                  break;
               case 5:
                  point.x = 4850;
                  point.y = 3950;
            }
            MotionUtils.followPath(node.entity,new <Point>[point],Command.create(handleAttackMove,state),true,false,new Point(200,200));
            state.currentIndex = state.remainingSides.itemAt(Utils.randInRange(0,state.remainingSides.size - 1));
            for(i = 1; i <= 6; )
            {
               this.group.getEntityById("segment" + (state.currentIndex + 1) + i).get(Sleep).sleeping = false;
               i++;
            }
            state.state = "attack_move_state";
         }
      }
      
      private function handleAttackMove(boss:Entity, state:BossState) : void
      {
         var i:uint = 0;
         var segment:Entity = null;
         var display:DisplayObjectContainer = null;
         state.state = "attack_state";
         BossClaw(this.group.getEntityById("claw" + (state.currentIndex + 1)).get(BossClaw)).isActive = true;
         for(i = 1; i <= 6; )
         {
            segment = this.group.getEntityById("segment" + (state.currentIndex + 1) + i);
            if(segment)
            {
               display = Display(segment.get(Display)).displayObject;
               Display(segment.get(Display)).container.setChildIndex(display,1);
               segment.get(BossArm).isActive = true;
               segment.get(Sleep).sleeping = false;
            }
            i++;
         }
      }
      
      private function handleRetreat(entity:Entity, state:BossState) : void
      {
         state.state = "idle_state";
      }
      
      private function fadeToWhite() : void
      {
         var explosion:Sprite = Lungs(this.group).explosion;
         var tween:Tween = new Tween();
         tween.to(explosion,0.3,{
            "alpha":1,
            "ease":Quad.easeOut,
            "onComplete":fadeFromWhite,
            "onCompleteParams":[tween,explosion]
         });
         this.group.shellApi.player.add(tween);
      }
      
      private function fadeFromWhite(tween:Tween, explosion:Sprite) : void
      {
         this.group.shellApi.triggerEvent("boss_battle_ended");
         this.scene.shipGroup.whiteBloodCellExit();
         this.group.removeEntity(this.group.getEntityById("boss"));
         this.group.getEntityById("doorHeart").get(Sleep).sleeping = false;
         this.group.getEntityById("doorJoesCondo").get(Sleep).sleeping = false;
         tween.to(explosion,1,{
            "alpha":0,
            "ease":Quad.easeIn,
            "onComplete":handleSneeze
         });
      }
      
      private function handleSneeze() : void
      {
         this.scene.playMessage("sneeze",false,null,null,handleLoadScene);
      }
      
      private function handleLoadScene() : void
      {
         this.group.shellApi.loadScene(JoesCondo);
      }
   }
}

