package game.scenes.mocktropica.robotBossBattle
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import engine.systems.TweenSystem;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.components.entity.VariableTimeline;
   import game.components.motion.Edge;
   import game.components.ui.Cursor;
   import game.data.scene.SceneParser;
   import game.scene.template.CameraGroup;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.mainStreet.MainStreet;
   import game.scenes.mocktropica.robotBossBattle.classes.RobotBossManager;
   import game.scenes.mocktropica.robotBossBattle.components.CoinShot3D;
   import game.scenes.mocktropica.robotBossBattle.components.HitBox3D;
   import game.scenes.mocktropica.robotBossBattle.components.Life;
   import game.scenes.mocktropica.robotBossBattle.components.Motion3D;
   import game.scenes.mocktropica.robotBossBattle.components.MoveTarget3D;
   import game.scenes.mocktropica.robotBossBattle.components.RobotPlayer;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthNumber;
   import game.scenes.mocktropica.robotBossBattle.components.ZDepthScale;
   import game.scenes.mocktropica.robotBossBattle.systems.CoinShotSystem;
   import game.scenes.mocktropica.robotBossBattle.systems.RobotBossSystem;
   import game.scenes.mocktropica.shared.AchievementGroup;
   import game.scenes.virusHunter.heart.components.ColorBlink;
   import game.scenes.virusHunter.shared.components.Enemy;
   import game.systems.actionChain.ActionCommand;
   import game.systems.actionChain.actions.WaitAction;
   import game.systems.entity.ZDepthSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class RobotBossBattle extends Scene
   {
      
      private const COIN_SCALE:Number = 0.3;
      
      private const COIN_SPEED:Number = 3000;
      
      private var mockEvents:MocktropicaEvents;
      
      private var achievementPhase:int = 1;
      
      private var view3D:MovieClip;
      
      private var robotManager:RobotBossManager;
      
      private var camera:CameraSystem;
      
      private var inputEntity:Entity;
      
      private var playerEntity:Entity;
      
      private var scaleComponent:ZDepthScale;
      
      private var coinBitmap:BitmapData;
      
      public function RobotBossBattle()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/mocktropica/robotBossBattle/";
         super.init(container);
         this.load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(this.loadAssets);
         super.loadFiles(["scene.xml","sounds.xml"]);
      }
      
      protected function loadAssets() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         super.shellApi.fileLoadComplete.addOnce(this.loaded);
         super.loadFiles(super.sceneData.assets);
      }
      
      override public function loaded() : void
      {
         this.mockEvents = this.events as MocktropicaEvents;
         super.addSystem(new TweenSystem(),2);
         this.addSystem(new ZDepthSystem(),81);
         this.addSystem(new CoinShotSystem(),2);
         this.addSystem(new BoundsCheckSystem(),81);
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.setupScene(this,0.8);
         this.camera = this.shellApi.camera;
         this.prepareCoin(this.getAsset("coin.swf",true));
         this.create3DView();
         this.inputEntity = this.shellApi.inputEntity;
         this.initPlayerEntity();
         this.robotManager = new RobotBossManager(this,this.view3D);
         this.robotManager.loadAssets(this.robotLoaded);
         super.loaded();
      }
      
      private function robotLoaded(robotEntity:Entity) : void
      {
         var bossSystem:RobotBossSystem = this.getSystem(RobotBossSystem) as RobotBossSystem;
         bossSystem.onBossDestroyed = this.onBossDied;
         this.initPlayerInput();
      }
      
      private function create3DView() : void
      {
         var viewEntity:Entity = super.getEntityById("view3d");
         this.view3D = Display(viewEntity.get(Display)).displayObject;
         this.scaleComponent = new ZDepthScale(-400);
      }
      
      private function initPlayerInput() : void
      {
         Cursor(super.shellApi.inputEntity.get(Cursor)).defaultType = "target";
         this.view3D.stage.addEventListener("mouseDown",this.onMouseDown);
         EntityUtils.followTarget(this.playerEntity,this.inputEntity,0.1,null,true);
         super.addSystem(new FollowTargetSystem(),10);
      }
      
      private function initPlayerEntity() : void
      {
         var hit:HitBox3D = new HitBox3D(this.shellApi.viewportWidth / 2,this.shellApi.viewportHeight * 0.8,10);
         var spatial:Spatial = new Spatial(this.camera.areaWidth / 2,0.5 * this.camera.areaHeight);
         var sprite:Sprite = this.makeHitSprite();
         var display:Display = new Display(sprite);
         display.visible = false;
         display.alpha = 0;
         var life:Life = new Life(50);
         life.hitResetTime = 2;
         life.onDie.addOnce(this.playerDied);
         this.view3D.addChild(display.displayObject);
         var e:Entity = this.playerEntity = new Entity("playerHit").add(life,Life).add(spatial,Spatial).add(new RobotPlayer(),RobotPlayer).add(display,Display).add(new ZDepthNumber(-1),ZDepthNumber).add(new Edge(this.camera.viewportWidth / 2,this.camera.viewportHeight / 2,this.camera.viewportWidth / 2,this.camera.viewportHeight / 2),Edge).add(new MotionBounds(new Rectangle(0,0,this.camera.areaWidth,this.camera.areaHeight)),MotionBounds).add(hit,HitBox3D);
         (super.getGroupById("cameraGroup") as CameraGroup).setTarget(spatial,true);
         this.addEntity(e);
      }
      
      private function makeHitSprite() : Sprite
      {
         var s:Sprite = new Sprite();
         var g:Graphics = s.graphics;
         g.beginFill(11141120,1);
         g.drawRect(-0.8 * this.camera.viewportWidth,-0.8 * this.camera.viewportHeight,1.6 * this.camera.viewportWidth,1.6 * this.camera.viewportHeight);
         g.endFill();
         return s;
      }
      
      private function onBossDied(entity:Entity) : void
      {
         this.removeEntity(entity,true);
         this.shellApi.completeEvent("defeated_boss");
         var grp:AchievementGroup = new AchievementGroup(this);
         grp.id = "achievement";
         this.addChildGroup(grp);
         grp.setAchievement("achievement_poptropica_master");
         this.shellApi.loadFile(this.shellApi.assetPrefix + this.groupPrefix + "achievementBoss.swf",this.makeAchievementEntity);
      }
      
      private function makeAchievementEntity(clip:MovieClip) : void
      {
         var display:Display = new Display(clip);
         this.view3D.addChild(clip);
         var spatial:Spatial = new Spatial(this.camera.areaWidth / 2,-clip.height);
         var life:Life = new Life(14);
         life.hitResetTime = 0.1;
         life.onDie.add(this.achievementDied);
         var target:MoveTarget3D = new MoveTarget3D(spatial.x,this.camera.areaHeight / 2,180 / 2);
         target.acceleration = 4000;
         target.decceleration = 3000;
         target.active = true;
         target.onReachedTarget.addOnce(this.achievementOnScreen);
         var tl:VariableTimeline = new VariableTimeline(false);
         tl.onTimelineEnd.addOnce(this.achievementBroken);
         tl.gotoAndStop(1);
         var e:Entity = new Entity("achievementBoss").add(spatial,Spatial).add(new Motion3D(),Motion3D).add(new Sleep(false,true),Sleep).add(tl,VariableTimeline);
         e.add(life,Life).add(target,MoveTarget3D).add(new ColorBlink(6684672,0.43,0.5),ColorBlink).add(new Enemy(),Enemy).add(new HitBox3D(clip.width,clip.height,30),HitBox3D).add(new ZDepthNumber(180 / 2),ZDepthNumber).add(display,Display);
         this.addEntity(e);
         SceneUtil.setCameraTarget(this,e);
      }
      
      private function achievementOnScreen(e:Entity) : void
      {
         SceneUtil.setCameraTarget(this,this.playerEntity);
      }
      
      private function achievementDied(e:Entity) : void
      {
         (e.get(VariableTimeline) as VariableTimeline).playing = true;
      }
      
      private function achievementBroken(e:Entity, tl:VariableTimeline) : void
      {
         var display:Display = e.get(Display) as Display;
         this.burstSign(display.displayObject as MovieClip,(e.get(ZDepthNumber) as ZDepthNumber).z);
         display.visible = false;
         this.removeEntity(e,true);
         var action:WaitAction = new WaitAction(1);
         action.run(this,this.achievementBlownUp);
      }
      
      private function achievementBlownUp(a:ActionCommand) : void
      {
         var grp:AchievementGroup = null;
         if(this.achievementPhase == 1)
         {
            this.achievementPhase++;
            this.shellApi.loadFile(this.shellApi.assetPrefix + this.groupPrefix + "achievementBoss2.swf",this.makeAchievementEntity);
         }
         else
         {
            grp = this.getGroupById("achievement") as AchievementGroup;
            grp.setAchievement("achievement_ultimate_achiever");
            this.shellApi.loadScene(MainStreet);
         }
      }
      
      private function burstSign(signClip:MovieClip, zStart:Number) : void
      {
         var mc:MovieClip = null;
         var e:Entity = null;
         var i:int = 0;
         var p:Point = new Point();
         var noSleep:Sleep = new Sleep(false,true);
         for(i = signClip.numChildren - 1; i >= 0; )
         {
            mc = signClip.getChildAt(i) as MovieClip;
            p.setTo(0,0);
            p = this.view3D.globalToLocal(mc.localToGlobal(p));
            this.view3D.addChild(mc);
            e = new Entity().add(new Spatial(p.x,p.y),Spatial).add(new Display(mc),Display).add(new ZDepthNumber(zStart),ZDepthNumber).add(noSleep,Sleep).add(this.scaleComponent,ZDepthScale).add(new Motion3D(-500 + 1000 * Math.random(),-400 + 800 * Math.random(),-40 + 2000 * Math.random(),2 * (-3.141592653589793 + 2 * 3.141592653589793 * Math.random())),Motion3D);
            this.addEntity(e);
            i--;
         }
         shellApi.triggerEvent("break_achievement");
      }
      
      private function playerDied(entity:Entity) : void
      {
         this.view3D.stage.removeEventListener("mouseDown",this.onMouseDown);
         this.shellApi.loadScene(MainStreet);
      }
      
      private function onMouseDown(e:MouseEvent) : void
      {
         var bitmap:Bitmap = new Bitmap(this.coinBitmap,"auto",true);
         bitmap.x = -this.coinBitmap.width / 2;
         bitmap.y = -this.coinBitmap.height / 2;
         var sprite:Sprite = new Sprite();
         sprite.addChild(bitmap);
         this.coinLoaded(sprite);
      }
      
      private function coinLoaded(sprite:Sprite) : void
      {
         sprite.scaleX = sprite.scaleY = 0.3;
         sprite.rotation = 260 * Math.random();
         var igSleep:Sleep = new Sleep(false,true);
         var sp:Spatial = this.inputEntity.get(Spatial);
         var point:Point = DisplayUtils.localToLocal(inputEntity.get(Display).displayObject,view3D);
         var coin:Entity = new Entity().add(igSleep,Sleep).add(new Display(sprite,view3D),Display).add(new ZDepthNumber(1),ZDepthNumber).add(this.scaleComponent,ZDepthScale).add(new Spatial(point.x + 20,point.y + 20)).add(new Motion3D(0,0,3000),Motion3D).add(new CoinShot3D(),CoinShot3D);
         this.addEntity(coin);
         shellApi.triggerEvent("throw_coin");
      }
      
      private function prepareCoin(mc:MovieClip) : void
      {
         this.coinBitmap = new BitmapData(mc.width,mc.height,true,0);
         this.coinBitmap.draw(mc,new Matrix(2 * 0.3,0,0,2 * 0.3,mc.width / 2,mc.height / 2));
      }
      
      public function getPlayer() : Entity
      {
         return this.playerEntity;
      }
      
      public function getScaleComponent() : ZDepthScale
      {
         return this.scaleComponent;
      }
      
      override public function destroy() : void
      {
         this.view3D.stage.removeEventListener("mouseDown",this.onMouseDown);
         super.destroy();
      }
   }
}

