package game.scenes.poptropolis.skiing
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.entity.ZDepth;
   import game.components.entity.character.Skin;
   import game.components.input.Input;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.ZDepthCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.poptropolis.HurdleJump;
   import game.data.animation.entity.character.poptropolis.HurdleStart;
   import game.data.animation.entity.character.poptropolis.HurdleStop;
   import game.data.character.LookData;
   import game.scenes.poptropolis.common.PoptropolisScene;
   import game.scenes.poptropolis.common.StateString;
   import game.scenes.poptropolis.shared.Poptropolis;
   import game.scenes.poptropolis.skiing.components.ObstacleType;
   import game.scenes.poptropolis.skiing.components.OrigSpatial;
   import game.scenes.poptropolis.skiing.systems.SkiingCharControlSystem;
   import game.scenes.poptropolis.skiing.systems.SkiingCollisionSystem;
   import game.scenes.time.shared.emitters.Bubbles;
   import game.scenes.time.shared.emitters.Fire;
   import game.scenes.time.shared.emitters.Smoke;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TribeUtils;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Skiing extends PoptropolisScene
   {
      
      public static const SLOPE_WIDTH:Number = 0.576;
      
      public static const SLOPE_DEPTH:Number = 1.7;
      
      private static const INITIAL_VEL_X:Number = 400;
      
      private static const THROUGH_GAME_VEL_X:Number = 1000;
      
      private static const FINISH_LINE_X:Number = 999999;
      
      private static const ACCEL_AFTER_PASS_FINISH:int = -150;
      
      public static const BG_ACCEL_X:Number = -500;
      
      public static const BG_ACCEL_Y:Number = -288;
      
      public static const COURSE_SPEED:Number = -600;
      
      public static const COURSE_SPEED_JUMP:Number = -800;
      
      public static const COURSE_SPEED_SLOW:Number = -60;
      
      public static const X_VEL_MAX:Number = 1300;
      
      public static const Y_VEL_MAX:Number = 1174;
      
      public static const TREE_MIN_X:Number = -600;
      
      public static const TREE_WRAP_X:Number = 700;
      
      public static const TREE_WRAP_Y:Number = 403.2;
      
      public static const GATE_SEPARATION_X:Number = -105;
      
      public static const GATE_SEPARATION_Y:Number = 60;
      
      public static var PLAYER_OFFSET_Y:Number = 30;
      
      public static var GATE_BONUS_SECONDS:int = 1;
      
      public static var DEBUG_SHOW_COLLISION_RECTS:Boolean = true;
      
      private var _bgEntities:Vector.<Entity>;
      
      private var _bgLooper:SkiingBgLooper;
      
      private var _charControlSystem:SkiingCharControlSystem;
      
      private var _collisionSystem:SkiingCollisionSystem;
      
      private var _checkReachedMaxSpeed:CheckReachedMaxSpeedSystem;
      
      private var _hud:SkiingHud;
      
      private var _obstacleGroups:Array;
      
      private var _lavaHot:Entity;
      
      private var input:Input;
      
      private var _loopingEntities:Vector.<Entity>;
      
      private var _surfboard:Entity;
      
      private var _surfboardSubmerged:Entity;
      
      private var _surfboardShadow:Entity;
      
      private var _surfboardSplash:Entity;
      
      private var _zDepthCreator:ZDepthCreator;
      
      private var _zControlEntity:Entity;
      
      private var _snakeEyesAnim:Entity;
      
      private var _spritesForPooling:Object;
      
      private var _gateThroughEntity:Array;
      
      public function Skiing()
      {
         super();
      }
      
      public static function calcZDepth(x:Number, y:Number) : Number
      {
         return Math.abs(y - 0.576 * x - -10000) / Math.sqrt(1.331776);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/skiing/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var i:int = 0;
         var sp:* = null;
         var e:* = null;
         var st:* = null;
         var sl:Sleep = null;
         var he:Entity = null;
         var mc:MovieClip = null;
         var spr:Sprite = null;
         super.shellApi.defaultCursor = "target";
         super.loaded();
         _zDepthCreator = new ZDepthCreator();
         _zControlEntity = _zDepthCreator.createZDepth(this,super._hitContainer);
         CharUtils.lockControls(super.player);
         _playerDummy = super.getEntityById("playerDummy");
         var playerLook:LookData = SkinUtils.getLook(super.player);
         super.applyTribalLook(playerLook,TribeUtils.getTribeOfPlayer(super.shellApi));
         Skin(_playerDummy.get(Skin)).applyLook(playerLook);
         addMotion(_playerDummy);
         CharUtils.setScale(_playerDummy,0.26);
         _zDepthCreator.addZDepthEntity(_playerDummy,0,_zControlEntity);
         addOrigSpatial(_playerDummy);
         var inputEntity:Entity = shellApi.inputEntity;
         input = inputEntity.get(Input) as Input;
         input.inputDown.add(onMouseDown);
         input.inputUp.add(onMouseUp);
         _playerDummy.add(new StateString("startingLine"));
         sl = _playerDummy.get(Sleep);
         sl.ignoreOffscreenSleep = true;
         sl.sleeping = false;
         _bgEntities = new Vector.<Entity>();
         _loopingEntities = new Vector.<Entity>();
         _lavaHot = new Entity();
         mc = super._hitContainer["hotLava"];
         _lavaHot.add(new Display(mc));
         _lavaHot.add(new Spatial(mc.x,mc.y));
         _lavaHot.add(new Motion());
         _lavaHot.add(new Sleep());
         addOrigSpatial(_lavaHot);
         this.addEntity(_lavaHot);
         sl = _lavaHot.get(Sleep);
         sl.ignoreOffscreenSleep = true;
         sl.sleeping = false;
         var camera:CameraSystem = this.getSystem(CameraSystem) as CameraSystem;
         camera.target = new Spatial(480,320);
         camera.rate = 0.5;
         var lavaBg:Entity = new Entity();
         mc = super._hitContainer["lavaBg"];
         spr = DisplayUtils.convertToBitmapSprite(mc).sprite;
         lavaBg.add(new Display(spr));
         lavaBg.add(new Spatial(mc.x,mc.y));
         lavaBg.add(new Motion());
         addBackgroundEntity(lavaBg);
         this.addEntity(lavaBg);
         for(i = 0; i <= 2; )
         {
            mc = super._hitContainer["backgroundTrees" + i];
            spr = DisplayUtils.convertToBitmapSprite(mc).sprite;
            he = new Entity();
            he.add(new Display(spr));
            he.add(new Spatial(mc.x,mc.y));
            he.add(new Motion());
            this.addEntity(he);
            _loopingEntities.push(he);
            addBackgroundEntity(he);
            i++;
         }
         mc = super._hitContainer["snakeEyesAnim"];
         _snakeEyesAnim = BitmapTimelineCreator.createBitmapTimeline(mc,true,true);
         this.addSystem(new BitmapSequenceSystem(),6);
         _snakeEyesAnim.add(new Spatial(mc.x,mc.y));
         _snakeEyesAnim.add(new Motion());
         addEntity(_snakeEyesAnim);
         addBackgroundEntity(_snakeEyesAnim);
         _snakeEyesAnim.add(new ZDepth(10000));
         mc = super._hitContainer["snakeHead"];
         var snakeHead:Entity = createEntityFromClip(mc);
         addBackgroundEntity(snakeHead);
         snakeHead.add(new ZDepth(10001));
         for(i = 0; i <= 2; )
         {
            mc = super._hitContainer["foregroundTrees" + i];
            spr = DisplayUtils.convertToBitmapSprite(mc).sprite;
            he = new Entity();
            he.add(new Display(spr));
            he.add(new Motion());
            he.add(new Spatial(mc.x,mc.y));
            this.addEntity(he);
            _loopingEntities.push(he);
            addBackgroundEntity(he);
            spr.parent.addChild(spr);
            he.add(new ZDepth(99999));
            i++;
         }
         _surfboard = createEntityFromClip(super._hitContainer["surfBoard"]);
         makeEntityFollowPlayer(_surfboard);
         _zDepthCreator.addZDepthEntity(_surfboard,0,_zControlEntity);
         _surfboardSubmerged = createEntityFromClip(super._hitContainer["surfBoardSubmerged"]);
         makeEntityFollowPlayer(_surfboardSubmerged);
         _zDepthCreator.addZDepthEntity(_surfboardSubmerged,0,_zControlEntity);
         _surfboardShadow = createEntityFromClip(super._hitContainer["surfBoardShadow"]);
         makeEntityFollowPlayer(_surfboardShadow);
         _zDepthCreator.addZDepthEntity(_surfboardShadow,50,_zControlEntity);
         mc = super._hitContainer["surfBoardSplash"];
         _surfboardSplash = BitmapTimelineCreator.createBitmapTimeline(mc,true,true);
         _surfboardSplash.add(new Spatial(mc.x,mc.y));
         _surfboardSplash.add(new Motion());
         addEntity(_surfboardSplash);
         makeEntityFollowPlayer(_surfboardSplash);
         _zDepthCreator.addZDepthEntity(_surfboardSplash,0,_zControlEntity);
         var tl:Timeline = _surfboardSplash.get(Timeline);
         tl.playing = true;
         setSurfboardSubmerged(true);
         _hud = super.addChildGroup(new SkiingHud(super.overlayContainer)) as SkiingHud;
         _hud.stopRaceClicked.add(onStopRaceClicked);
         _hud.exitClicked.add(onExitPracticeClicked);
         _hud.startGunFire.add(startRace);
         _hud.ready.addOnce(initHud);
         _bgLooper = new SkiingBgLooper();
         _bgLooper.init(_loopingEntities);
         super.addSystem(_bgLooper,58);
         _checkReachedMaxSpeed = new CheckReachedMaxSpeedSystem();
         _checkReachedMaxSpeed.init(_bgEntities);
         _checkReachedMaxSpeed.speed = -600;
         super.addSystem(_checkReachedMaxSpeed,58);
         buildCourse();
         _charControlSystem = new SkiingCharControlSystem();
         _charControlSystem.init(_playerDummy,this,_surfboardShadow,_surfboard,_surfboardSubmerged,_surfboardSplash);
         _charControlSystem.jumpComplete.add(onJumpComplete);
         super.addSystem(_charControlSystem,58);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,onSceneAnimateInComplete));
         super.removeEntity(super.player);
      }
      
      private function addOrigSpatial(e:Entity) : void
      {
         var sp:Spatial = e.get(Spatial);
         e.add(new OrigSpatial(sp.x,sp.y));
      }
      
      private function createEntityFromClip(mc:MovieClip) : Entity
      {
         var e:Entity = new Entity();
         var spr:Sprite = DisplayUtils.convertToBitmapSprite(mc).sprite;
         e.add(new Display(spr));
         e.add(new Spatial(mc.x,mc.y));
         e.add(new Motion());
         addEntity(e);
         spr.parent.addChild(spr);
         return e;
      }
      
      private function makePlayerFollowMouseTrue() : void
      {
         makePlayerFollowMouse(true);
      }
      
      private function makePlayerFollowMouse(b:Boolean) : void
      {
         var sp:Spatial = null;
         var follow:FollowTarget = null;
         trace("[Skiing] makePlayerFollowMouse---------: " + b);
         _playerDummy.remove(FollowTarget);
         if(b)
         {
            sp = super.shellApi.inputEntity.get(Spatial);
            follow = new FollowTarget(sp,0.05);
            follow.properties = new <String>["x","y"];
            _playerDummy.add(follow);
         }
      }
      
      private function setSurfboardSubmerged(b:Boolean) : void
      {
         Display(_surfboard.get(Display)).visible = !b;
         Display(_surfboardShadow.get(Display)).visible = !b;
         Display(_surfboardSubmerged.get(Display)).visible = b;
         Display(_surfboardSplash.get(Display)).visible = b;
      }
      
      private function makeEntityFollowPlayer(e:Entity) : void
      {
         var follow:FollowTarget = new FollowTarget(Spatial(_playerDummy.get(Spatial)));
         follow.properties = new <String>["x","y"];
         e.add(follow);
      }
      
      private function buildCourse() : void
      {
         var e:Entity = null;
         var i:int = 0;
         var mc:MovieClip = null;
         var spr:Sprite = null;
         var gp:* = null;
         var sp:Spatial = null;
         var type:String = null;
         var t:int = 0;
         var elemXml:XML = null;
         var e2:Entity = null;
         var sp2:Spatial = null;
         var o:ObstacleType = null;
         var courseXml:XML = getData("course.xml",true);
         var _collisionEntities:Vector.<Entity> = new Vector.<Entity>();
         var _courseEntities:Vector.<Entity> = new Vector.<Entity>();
         var elemTypes:Array = ["gate","rampSmall","rampBig","lavaDecal","obstacleStatue","obstacleHead","obstacleFoot","obstacleRock0","obstacleRock1","obstacleRock2","obstacleRock3","obstacleTree","finishLineFront","finishLineBack"];
         var uncollideableObjectTypes:Array = [];
         uncollideableObjectTypes.push("lavaDecal","finishLineBack");
         _spritesForPooling = {};
         for(t = 0; t < elemTypes.length; )
         {
            type = elemTypes[t];
            _spritesForPooling[type] = [];
            i = 0;
            while(_hitContainer[type + "_" + i] != undefined)
            {
               mc = _hitContainer[type + "_" + i];
               spr = DisplayUtils.convertToBitmapSprite(mc).sprite;
               if(type == "gate")
               {
                  addSmokeAndFire(spr);
               }
               _spritesForPooling[type].push(spr);
               i++;
            }
            t++;
         }
         _gateThroughEntity = [];
         for(i = 0; i < 2; )
         {
            mc = _hitContainer["gateThrough_" + i];
            spr = DisplayUtils.convertToBitmapSprite(mc).sprite;
            e = new Entity();
            e.add(new Display(spr));
            e.add(new Spatial());
            e.add(new Motion());
            this.addEntity(e);
            _zDepthCreator.addZDepthEntity(e,10000,_zControlEntity);
            _gateThroughEntity.push(e);
            i++;
         }
         for(t = 0; t < elemTypes.length; )
         {
            type = elemTypes[t];
            for(i = 0; i < courseXml[type].length(); )
            {
               elemXml = XML(courseXml[type][i][0]);
               e = new Entity();
               e.add(new Motion());
               sp = new Spatial();
               sp.x = Number(elemXml.x);
               sp.y = Number(elemXml.y);
               e.add(sp);
               e.add(new Display());
               e.add(new ObstacleType(type));
               e.add(new StateString("normal"));
               this.addEntity(e);
               addBackgroundEntity(e);
               _courseEntities.push(e);
               _zDepthCreator.addZDepthEntity(e,calcZDepth(sp.x,sp.y),_zControlEntity);
               if(uncollideableObjectTypes.indexOf(type) == -1)
               {
                  _collisionEntities.push(e);
               }
               switch(type)
               {
                  case "gate":
                     e2 = new Entity();
                     e.add(new GatePartner(e2));
                     e2.add(new Motion());
                     sp2 = new Spatial();
                     sp2.x = sp.x + -105;
                     sp2.y = sp.y + 60;
                     e2.add(sp2);
                     o = new ObstacleType("gate");
                     e2.add(o);
                     e2.add(new Display());
                     this.addEntity(e2);
                     addBackgroundEntity(e2);
                     _courseEntities.push(e2);
                     _zDepthCreator.addZDepthEntity(e2,calcZDepth(sp2.x,sp2.y),_zControlEntity);
                     break;
                  case "lavaDecal":
                     e.get(ZDepth).z = 10;
               }
               i++;
            }
            t++;
         }
         var _obstacleSystem:SkiingObstacleSystem = new SkiingObstacleSystem();
         _obstacleSystem.init(_courseEntities,_spritesForPooling);
         addSystem(_obstacleSystem,58);
         _obstacleSystem.group = this;
         _collisionSystem = new SkiingCollisionSystem();
         _collisionSystem.init(_playerDummy,_collisionEntities);
         _collisionSystem.collision.add(onCollision);
      }
      
      private function addBackgroundEntity(e:Entity) : void
      {
         _bgEntities.push(e);
         var sp:Spatial = e.get(Spatial);
         e.add(new OrigSpatial(sp.x,sp.y));
      }
      
      private function addSmokeAndFire(spr:Sprite) : void
      {
         var lz:LineZone = new LineZone(new Point(0,-200),new Point(0,-40));
         var fire:Fire = new Fire();
         fire.init(5,new RectangleZone(-6,6,0,0));
         var h:Number = 47;
         var v:Number = -137;
         EmitterCreator.create(this,spr,fire,h,v,null,"fire");
         var smoke:Smoke = new Smoke();
         smoke.init(new Spatial(),lz);
         smoke.changeDirection();
         EmitterCreator.create(this,spr,smoke,h - 1,v - 2,null,"smoke");
      }
      
      private function addGateParticles(e:Entity) : void
      {
         var spr:Sprite = Sprite(Display(e.get(Display)).displayObject);
         var lz:LineZone = new LineZone(new Point(0,-200),new Point(0,-40));
         var bubbles:Bubbles = new Bubbles();
         bubbles.init(new RectangleZone(-6,6,0,0));
         var h:Number = 47;
         var v:Number = -137;
         EmitterCreator.create(this,spr,bubbles,h,v,null,"bubbles");
      }
      
      private function onSceneAnimateInComplete() : void
      {
         openInstructionsPopup();
      }
      
      private function startRace() : void
      {
         _playerDummy.get(StateString).state = "skiing";
         var m:Motion = _playerDummy.get(Motion) as Motion;
         m.velocity.x = 400;
         m.velocity.y = m.velocity.x * 0.576;
         SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,startBg));
         _hud.startRaceTimer();
         if(!_practice)
         {
            _hud.setMode("race");
         }
         else
         {
            _hud.setMode("practice");
         }
      }
      
      private function startBg() : void
      {
         var m:Motion = null;
         var tween:Tween = null;
         _bgLooper.start();
         for each(var e:Entity in _bgEntities)
         {
            m = e.get(Motion) as Motion;
            m.acceleration.x = -500;
            m.acceleration.y = -288;
            m = _playerDummy.get(Motion) as Motion;
            tween = new Tween();
            e.add(tween);
            tween.to(m.velocity,0.6,{
               "x":0,
               "y":0,
               "ease":Sine.easeOut
            });
            m.acceleration.x = 0;
            m.acceleration.y = 0;
         }
      }
      
      private function stopBg() : void
      {
         var m:Motion = null;
         for each(var e:Entity in _bgEntities)
         {
            m = e.get(Motion) as Motion;
            m.acceleration.x = 0;
            m.acceleration.y = 0;
            m.velocity.x = 0;
            m.velocity.y = 0;
         }
      }
      
      private function setBgVelocity(x:Number, y:Number) : void
      {
         var m:Motion = null;
         for each(var e:Entity in _bgEntities)
         {
            m = e.get(Motion) as Motion;
            m.velocity.x = x;
            m.velocity.y = y;
            m.acceleration.x = -500;
            m.acceleration.y = -288;
         }
      }
      
      private function initHud(hud:SkiingHud) : void
      {
         _hud.setMode("clear");
      }
      
      private function setupRace() : void
      {
         var spatial:Spatial = null;
         var motion:Motion = null;
         CharUtils.setAnim(_playerDummy,HurdleStart);
         spatial = _playerDummy.get(Spatial) as Spatial;
         motion = Motion(_playerDummy.get(Motion));
         motion.acceleration.x = 0;
         motion.acceleration.y = 0;
         motion.velocity.x = 0;
         motion.velocity.y = 0;
         _collisionSystem.setupRace();
         super.addSystem(_collisionSystem,58);
         _hud.resetRaceTimer();
      }
      
      private function setPracticeMode(b:Boolean) : void
      {
         _practice = b;
      }
      
      private function abortRace() : void
      {
         _hud.setMode("clear");
         stopBg();
         openInstructionsPopup();
         _hud.abortRace();
         stopPlayer();
         makePlayerFollowMouse(false);
      }
      
      private function stopPlayer() : void
      {
         var spatial:Spatial = null;
         var motion:Motion = null;
         CharUtils.setAnim(_playerDummy,Stand);
         spatial = _playerDummy.get(Spatial) as Spatial;
         motion = Motion(_playerDummy.get(Motion));
         motion.acceleration.x = 0;
         motion.acceleration.y = 0;
         motion.velocity.x = 0;
         motion.velocity.y = 0;
      }
      
      private function onCollision(e:Entity) : void
      {
         var sp:Spatial = null;
         var follow:FollowTarget = null;
         var r:int = 0;
         var m:Motion = null;
         var playerM:Motion = _playerDummy.get(Motion);
         var t:String = e.get(ObstacleType).type;
         switch(t)
         {
            case "gate":
               sp = e.get(Spatial);
               follow = new FollowTarget(sp,1);
               follow.properties = new <String>["x","y"];
               _gateThroughEntity[0].add(follow);
               _gateThroughEntity[0].get(ZDepth).z = e.get(ZDepth).z + 1;
               sp = e.get(GatePartner).partner.get(Spatial);
               follow = new FollowTarget(sp,1);
               follow.properties = new <String>["x","y"];
               _gateThroughEntity[1].add(follow);
               _gateThroughEntity[1].get(ZDepth).z = e.get(GatePartner).partner.get(ZDepth).z + 1;
               e.get(StateString).state = "hit";
               _hud.showTimeBonus(_playerDummy);
               AudioUtils.play(this,"effects/points_ping_01a.mp3");
               break;
            case "obstacleRock0":
            case "obstacleRock1":
            case "obstacleRock2":
            case "obstacleRock3":
            case "obstacleHead":
            case "obstacleFoot":
            case "obstacleStatue":
            case "obstacleTree":
               makePlayerFollowMouse(false);
               knockPlayerBack();
               SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,makePlayerFollowMouseTrue));
               SceneUtil.addTimedEvent(this,new TimedEvent(1,1,onPlayerHitComplete));
               _playerDummy.get(StateString).state = "hit";
               setBgVelocity(0,0);
               r = Math.floor(Math.random() * 4) + 1;
               AudioUtils.play(this,"effects/stone_break_0" + r + ".mp3");
               _hud.showTimePenalty();
               break;
            case "rampBig":
               jump("big");
               AudioUtils.play(this,"effects/object_toss_01.mp3");
               break;
            case "rampSmall":
               jump("small");
               AudioUtils.play(this,"effects/object_toss_01.mp3");
               break;
            case "finishLineFront":
               _playerDummy.get(StateString).state = "crossedFinish";
               makePlayerFollowMouse(false);
               m = _playerDummy.get(Motion) as Motion;
               m.velocity.x = 1300;
               m.velocity.y = m.velocity.x * 0.576;
               m.acceleration.x = 0;
               m.acceleration.y = 0;
               stopBg();
               _hud.stopRaceTimer();
               CharUtils.setAnim(_playerDummy,HurdleStop);
               SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,raceOver));
               AudioUtils.play(this,"effects/victoryFanfare.mp3");
         }
      }
      
      private function knockPlayerBack() : void
      {
         var v:Number = -300;
         var m:Motion = _playerDummy.get(Motion) as Motion;
         var sp:Spatial = _playerDummy.get(Spatial);
         sp.x -= 50;
         sp.y -= 50 * 0.576;
         trace("[Skiing] _playerDummy.get(Motion).velocity:" + _playerDummy.get(Motion).velocity.x + "," + _playerDummy.get(Motion).velocity.y);
      }
      
      private function onPlayerHitComplete() : void
      {
         _playerDummy.get(StateString).state = "skiing";
      }
      
      private function raceOver() : void
      {
         var pop:Poptropolis = null;
         trace("===========================[Skiing]race over!:");
         if(_practice)
         {
            openInstructionsPopup();
         }
         else
         {
            pop = new Poptropolis(this.shellApi,this.reportResults);
            pop.setup();
         }
      }
      
      private function reportResults(gameInfo:Poptropolis) : void
      {
         trace("[Skiing]  _hud.raceTime:" + _hud.raceTime);
         gameInfo.reportScore(9,_hud.raceTime,true);
      }
      
      private function onJumpComplete() : void
      {
         CharUtils.setAnim(_playerDummy,Stand,true);
         _playerDummy.get(StateString).state = "skiing";
         makePlayerFollowMouse(true);
         setSurfboardSubmerged(true);
         AudioUtils.play(this,"effects/acid_splash_01.mp3");
         _checkReachedMaxSpeed.speed = -600;
      }
      
      override protected function onStartClicked() : void
      {
         trace("[Skiing] ---------------- start!");
         setPracticeMode(false);
         startCommon();
      }
      
      override protected function onPracticeClicked() : void
      {
         trace("[Skiing] ---------------- practice!!");
         setPracticeMode(true);
         startCommon();
      }
      
      override protected function onDebugClicked() : void
      {
         trace("[Skiing] ---------------- debug!!");
         _checkReachedMaxSpeed.speed = -60;
         setPracticeMode(false);
         startCommon();
      }
      
      private function startCommon() : void
      {
         resetRace();
         setupRace();
         var sp:Spatial = _lavaHot.get(Spatial) as Spatial;
         var t:Tween = new Tween();
         _lavaHot.add(t);
         t.to(sp,2,{
            "x":-975,
            "y":-573,
            "ease":Sine.easeInOut,
            "onComplete":onLavaAnimComplete
         });
         startCountdown();
         var tl:Timeline = _snakeEyesAnim.get(Timeline) as Timeline;
         tl.gotoAndPlay(1);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,startLavaGushSound));
      }
      
      private function startLavaGushSound() : void
      {
         AudioUtils.play(this,"effects/LavaGush_01.mp3",3);
      }
      
      private function onLavaAnimComplete() : void
      {
         trace("[Skiing] onLavaAnimComplete");
         makePlayerFollowMouse(true);
         AudioUtils.play(this,"effects/LavaSurf_01_L.mp3");
      }
      
      private function startCountdown() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(0.75,1,_hud.startCountdown));
      }
      
      private function onExitPracticeClicked() : void
      {
         trace("[Skiing] ---------------- stop practice!!");
         abortRace();
      }
      
      private function onStopRaceClicked() : void
      {
         trace("[Skiing] ---------------- stop race!!");
         abortRace();
      }
      
      private function resetRace() : void
      {
         for each(var e:Entity in _bgEntities)
         {
            resetEntityToOrigSpatial(e);
            if(e.get(StateString))
            {
               e.get(StateString).state = "normal";
            }
         }
         resetEntityToOrigSpatial(_playerDummy);
         resetEntityToOrigSpatial(_lavaHot);
      }
      
      private function resetEntityToOrigSpatial(e:Entity) : void
      {
         var spatial:Spatial = null;
         spatial = e.get(Spatial) as Spatial;
         var os:OrigSpatial = e.get(OrigSpatial) as OrigSpatial;
         spatial.x = os.x;
         spatial.y = os.y;
      }
      
      private function onMouseDown(input:Input) : void
      {
      }
      
      private function onMouseUp(input:Input) : void
      {
      }
      
      public function jump(jumpType:String) : void
      {
         CharUtils.setAnim(_playerDummy,HurdleJump);
         var m:Motion = _playerDummy.get(Motion) as Motion;
         trace("[SkiingCharControlSystem] jump:" + _playerDummy.get(Spatial).x);
         _playerDummy.get(StateString).state = "jumping";
         switch(jumpType)
         {
            case "small":
               m.velocity.x = 100;
               m.velocity.y = -400;
               m.acceleration.x = -5;
               m.acceleration.y = 600;
               break;
            case "big":
               m.velocity.x = 250;
               m.velocity.y = -850;
               m.acceleration.x = -15;
               m.acceleration.y = 1100;
         }
         _checkReachedMaxSpeed.speed = -800;
         var sp:Spatial = _playerDummy.get(Spatial);
         _charControlSystem.bForShadow = sp.y - 0.576 * sp.x;
         _playerDummy.get(ZDepth).z = 10000;
         setSurfboardSubmerged(false);
         makePlayerFollowMouse(false);
      }
   }
}

