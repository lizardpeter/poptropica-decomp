package game.scenes.mocktropica.robotBossBattle.classes
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Sleep;
   import game.components.entity.VariableTimeline;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.mocktropica.robotBossBattle.RobotBossBattle;
   import game.scenes.mocktropica.robotBossBattle.components.HitBox3D;
   import game.scenes.mocktropica.robotBossBattle.components.Life;
   import game.scenes.mocktropica.robotBossBattle.components.Motion3D;
   import game.scenes.mocktropica.robotBossBattle.components.MoveTarget3D;
   import game.scenes.mocktropica.robotBossBattle.components.RobotBoss;
   import game.scenes.mocktropica.robotBossBattle.components.RobotMissile;
   import game.scenes.mocktropica.robotBossBattle.components.StateMachine;
   import game.scenes.mocktropica.robotBossBattle.components.Track3D;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthNumber;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthScale;
   import game.scenes.mocktropica.robotBossBattle.systems.DepthScaleSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.LifeSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.Motion3DSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.MoveTarget3DSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.RobotBossSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.RobotMissileSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.Track3DSystem;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.scenes.virusHunter.heart.systems.ColorBlinkSystem;
   import game.scenes.virusHunter.shared.components.Enemy;
   import org.osflash.signals.Signal;
   
   public class RobotBossManager
   {
      
      private var scene:Scene;
      
      private var shellApi:ShellApi;
      
      private var robotEntity:Entity;
      
      public var onLoaded:Signal;
      
      private var boss_prefix:String = "boss_";
      
      private var suffix:String = ".swf";
      
      private var view3D:DisplayObjectContainer;
      
      public function RobotBossManager(curScene:Scene, bossContainer:DisplayObjectContainer)
      {
         super();
         this.scene = curScene;
         this.shellApi = curScene.shellApi;
         this.view3D = bossContainer;
         this.onLoaded = new Signal(Entity);
      }
      
      public function loadAssets(callback:Function) : void
      {
         this.onLoaded.addOnce(callback);
         var prefix:String = this.shellApi.assetPrefix + this.scene.groupPrefix + this.boss_prefix;
         this.shellApi.loadFiles([prefix + "idle" + ".swf",prefix + "boulder_idle" + ".swf",prefix + "boulder_throw" + ".swf",prefix + "missile" + ".swf",prefix + "dodge" + ".swf",prefix + "killed" + ".swf"],this.assetsLoaded);
      }
      
      private function assetsLoaded() : void
      {
         this.addRobotSystems();
         this.createRobot();
         this.initMissiles();
         this.onLoaded.dispatch(this.robotEntity);
         this.onLoaded.removeAll();
         this.onLoaded = null;
      }
      
      private function addRobotSystems() : void
      {
         this.scene.addSystem(new RobotBossSystem(),2);
         this.scene.addSystem(new RobotMissileSystem(),2);
         this.scene.addSystem(new VariableTimelineSystem(),4);
         this.scene.addSystem(new Motion3DSystem(),10);
         this.scene.addSystem(new MoveTarget3DSystem(),7);
         this.scene.addSystem(new LifeSystem(),2);
         this.scene.addSystem(new DepthScaleSystem(),81);
         this.scene.addSystem(new Track3DSystem(),2);
         this.scene.addSystem(new ColorBlinkSystem(),2);
      }
      
      private function createRobot() : void
      {
         var e:Entity = this.robotEntity = new Entity("robot");
         var robot:RobotBoss = new RobotBoss();
         robot.fetchAnimation = this.scene.getEntityById("fetch_animation");
         this.configStates(robot);
         var display:Display = new Display(robot.getStateDisplay("idle"),this.view3D);
         var sp:Spatial = new Spatial(this.shellApi.camera.areaWidth / 2,0.3 * this.shellApi.camera.areaHeight);
         var life:Life = new Life(60);
         life.hitResetTime = 0.5;
         var motion:Motion3D = new Motion3D();
         motion.friction = 0.15;
         e.add(sp,Spatial).add(display,Display).add(life,Life).add(new HitBox3D(display.displayObject.width,display.displayObject.height,40)).add(new ZDepthNumber(800 / 2),ZDepthNumber).add(new Enemy(),Enemy).add(new Motion3D(),Motion3D).add(new MoveTarget3D(),MoveTarget3D).add(new ColorBlink(6684672,0.43,0.5),ColorBlink).add(new Sleep(false,true)).add((this.scene as RobotBossBattle).getScaleComponent(),ZDepthScale).add(new VariableTimeline(),VariableTimeline);
         this.scene.addEntity(e);
         this.setupTracking(e);
      }
      
      private function configStates(robot:RobotBoss) : void
      {
         var prefix:String = this.shellApi.assetPrefix + this.scene.groupPrefix + this.boss_prefix;
         robot.addStateDisplay("idle",this.shellApi.getFile(prefix + "idle" + ".swf",true));
         robot.addStateDisplay("boulder_idle",this.shellApi.getFile(prefix + "boulder_idle" + ".swf",true));
         robot.addStateDisplay("boulder_throw",this.shellApi.getFile(prefix + "boulder_throw" + ".swf",true));
         robot.addStateDisplay("missile",this.shellApi.getFile(prefix + "missile" + ".swf",true));
         robot.addStateDisplay("dodge",this.shellApi.getFile(prefix + "dodge" + ".swf",true));
         robot.addStateDisplay("killed",this.shellApi.getFile(prefix + "killed" + ".swf",true));
         var machine:StateMachine = new StateMachine(this.robotEntity);
         machine.addState(new State("idle"));
         machine.addState(new State("boulder_idle"));
         machine.addState(new State("fetch_boulder"));
         machine.addState(new State("boulder_throw"));
         machine.addState(new State("missile"));
         machine.addState(new State("dodge"));
         machine.addState(new State("killed"));
         this.robotEntity.add(machine,StateMachine);
         this.robotEntity.add(robot,RobotBoss);
      }
      
      private function setupTracking(e:Entity) : void
      {
         var track:Track3D = new Track3D((this.scene as RobotBossBattle).getPlayer());
         track._trackZ = this.robotEntity.get(ZDepthNumber) as ZDepthNumber;
         e.add(track,Track3D);
      }
      
      private function initMissiles() : void
      {
         var robot:RobotBoss = this.robotEntity.get(RobotBoss);
         var clip:MovieClip = this.scene.getAsset("missile.swf",true);
         this.view3D.addChild(clip);
         var display:Display = new Display(clip);
         display.visible = false;
         var e:Entity = new Entity("leftHand").add(new Spatial(0,0),Spatial).add(new Sleep(true,true),Sleep).add(display,Display).add((this.scene as RobotBossBattle).getScaleComponent(),ZDepthScale).add(new RobotMissile(true)).add(new Motion3D(),Motion3D).add(new ZDepthNumber(0));
         this.scene.addEntity(e);
         robot.leftHand = e;
         clip = this.scene.getAsset("missile2.swf",true);
         this.view3D.addChild(clip);
         display = new Display(clip);
         display.visible = false;
         e = new Entity("rightHand").add(new Spatial(0,0),Spatial).add(display,Display).add((this.scene as RobotBossBattle).getScaleComponent(),ZDepthScale).add(new Sleep(true,true),Sleep).add(new RobotMissile(true)).add(new Motion3D(),Motion3D).add(new ZDepthNumber(0));
         this.scene.addEntity(e);
         robot.rightHand = e;
         clip = this.scene.getAsset("boulder.swf",true);
         this.view3D.addChild(clip);
         display = new Display(clip);
         display.visible = false;
         e = new Entity("boulder").add(new Spatial(0,0),Spatial).add(new Sleep(true,true),Sleep).add(display,Display).add((this.scene as RobotBossBattle).getScaleComponent(),ZDepthScale).add(new Motion3D(),Motion3D).add(new RobotMissile(false)).add(new ZDepthNumber(0));
         this.scene.addEntity(e);
         robot.boulder = e;
      }
   }
}

