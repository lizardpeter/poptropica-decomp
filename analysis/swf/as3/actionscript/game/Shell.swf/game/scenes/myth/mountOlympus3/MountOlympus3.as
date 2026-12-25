package game.scenes.myth.mountOlympus3
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraZoomSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.animation.FSMMaster;
   import game.components.entity.Dialog;
   import game.components.entity.EntityPoolComponent;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.character.Player;
   import game.components.hit.Hazard;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   import game.components.motion.TargetSpatial;
   import game.components.scene.SceneInteraction;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.components.timeline.Timeline;
   import game.creators.animation.FSMStateCreator;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Hurt;
   import game.data.animation.entity.character.Soar;
   import game.data.display.BitmapWrapper;
   import game.managers.EntityPool;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.myth.MythEvents;
   import game.scenes.myth.mountOlympus2.MountOlympus2;
   import game.scenes.myth.mountOlympus3.bossStates.BoltsState;
   import game.scenes.myth.mountOlympus3.bossStates.ChargeState;
   import game.scenes.myth.mountOlympus3.bossStates.DefeatState;
   import game.scenes.myth.mountOlympus3.bossStates.GustState;
   import game.scenes.myth.mountOlympus3.bossStates.MoveState;
   import game.scenes.myth.mountOlympus3.bossStates.OrbsState;
   import game.scenes.myth.mountOlympus3.components.Bolt;
   import game.scenes.myth.mountOlympus3.components.FlightComponent;
   import game.scenes.myth.mountOlympus3.components.Gust;
   import game.scenes.myth.mountOlympus3.components.Orb;
   import game.scenes.myth.mountOlympus3.components.ZeusBoss;
   import game.scenes.myth.mountOlympus3.nodes.CloudCharacterStateNode;
   import game.scenes.myth.mountOlympus3.nodes.ZeusStateNode;
   import game.scenes.myth.mountOlympus3.playerStates.CloudAttack;
   import game.scenes.myth.mountOlympus3.playerStates.CloudHurt;
   import game.scenes.myth.mountOlympus3.playerStates.CloudStand;
   import game.scenes.myth.mountOlympus3.popups.LoseZeus;
   import game.scenes.myth.mountOlympus3.systems.BoltSystem;
   import game.scenes.myth.mountOlympus3.systems.FlightSystem;
   import game.scenes.myth.mountOlympus3.systems.GustSystem;
   import game.scenes.myth.mountOlympus3.systems.OrbSystem;
   import game.scenes.myth.shared.components.Cloud;
   import game.scenes.myth.shared.components.CloudMass;
   import game.scenes.myth.shared.components.ElectrifyComponent;
   import game.scenes.myth.shared.systems.CloudSystem;
   import game.scenes.myth.shared.systems.ElectrifySystem;
   import game.systems.entity.character.CharacterMovementSystem;
   import game.systems.hit.HazardHitSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.specialAbility.SpecialAbilityControlSystem;
   import game.ui.hud.Hud;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   
   public class MountOlympus3 extends PlatformerGameScene
   {
      
      private static const SPAWN:String = "spawn";
      
      private const SEQUENCE0:Vector.<String> = new <String>["bolt","gust"];
      
      private const SEQUENCE1:Vector.<String> = new <String>["orbs","bolt","gust"];
      
      private const SEQUENCE2:Vector.<String> = new <String>["charge","orbs","bolt"];
      
      private const SEQUENCE3:Vector.<String> = new <String>["charge","orbs"];
      
      public const SEQUENCES:Vector.<Vector.<String>> = new <Vector.<String>>[SEQUENCE0,SEQUENCE1,SEQUENCE2,SEQUENCE3];
      
      public const SEQUENCES_LEVELS:Vector.<int> = new <int>[60,30,8];
      
      public const ZEUS_HEALTH:int = 100;
      
      private var _audioGroup:AudioGroup;
      
      private var _events:MythEvents;
      
      private var _itemIndex:int = 0;
      
      private var _sacredItems:Entity;
      
      private var _zeus:Entity;
      
      private var _entityPool:EntityPool;
      
      public function MountOlympus3()
      {
         super();
      }
      
      override public function destroy() : void
      {
         _entityPool.destroy();
         _sacredItems = null;
         _zeus = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/mountOlympus3/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         _events = new MythEvents();
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         CharUtils.stateDrivenOff(player,0);
         shellApi.eventTriggered.add(eventTriggers);
         shellApi.defaultCursor = "target";
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 0.65;
         _zeus = getEntityById("zeus");
         setupSacredItems();
         makeBolts();
         removeSystemByClass(CharacterMovementSystem);
         var hud:Hud = super.getGroupById("hud") as Hud;
         hud.disableButton("Inventory");
         hud.disableButton("Costumizer");
         addSystem(new RotateToTargetSystem());
         addSystem(new ThresholdSystem(),2);
         addSystem(new FollowTargetSystem());
         addSystem(new MotionTargetSystem());
         addSystem(new WaveMotionSystem());
         addSystem(new FlightSystem());
         addSystem(new HazardHitSystem());
         addSystem(new MotionControlBaseSystem());
         addSystem(new MoveToTargetSystem(super.shellApi.viewportWidth,super.shellApi.viewportHeight));
      }
      
      private function showPopup() : void
      {
         var popup:LoseZeus = super.addChildGroup(new LoseZeus(super.overlayContainer)) as LoseZeus;
         popup.id = "lose_zeus";
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var audio:Audio = null;
         switch(event)
         {
            case "zeus_downed":
               zeusDefeated();
               break;
            case "return_items":
               SceneUtil.lockInput(this,true,false);
               shellApi.triggerEvent("boss_win_get_items");
               shellApi.removeEvent("zeus_steal_finished");
               SkinUtils.setSkinPart(super.player,"mouth","1",false);
               EntityUtils.setSleep(_sacredItems,false);
               audio = _sacredItems.get(Audio);
               audio.playCurrentAction("spawn");
               returnSacredItems();
               break;
            case "lose_zeus":
               showPopup();
         }
      }
      
      private function setupSacredItems() : void
      {
         var clip:MovieClip = _hitContainer["items"];
         _sacredItems = EntityUtils.createMovingEntity(this,clip);
         BitmapTimelineCreator.convertToBitmapTimeline(_sacredItems,clip,true,null,PerformanceUtils.defaultBitmapQuality * 2);
         _sacredItems.add(new Id("sacred_items"));
         _sacredItems.add(new Tween());
         _sacredItems.add(new Sleep(true,true));
         _audioGroup.addAudioToEntity(_sacredItems);
         var display:Display = _sacredItems.get(Display);
         display.moveToFront();
      }
      
      private function makeBolts() : void
      {
         var bolt:Bolt = null;
         var entity:Entity = null;
         var wrapperDuplicate:BitmapWrapper = null;
         var i:uint = 0;
         var playerComponent:Player = super.player.get(Player);
         var maxPlayerBolts:int = 15;
         var maxBossBolts:int = 12;
         _entityPool = new EntityPool();
         _entityPool.setSize("player_bolt",maxPlayerBolts);
         _entityPool.setSize("boss_bolt",maxBossBolts);
         var wrapper:BitmapWrapper = super.convertToBitmapSprite(_hitContainer["bolt"] as MovieClip,null,false);
         for(i = 0; i < maxPlayerBolts; )
         {
            wrapperDuplicate = wrapper.duplicate();
            entity = EntityUtils.createMovingEntity(this,wrapperDuplicate.sprite,_hitContainer);
            bolt = new Bolt();
            bolt.speed = 800;
            bolt.state = "off";
            bolt.radiusFromSource = 100;
            bolt.isEnemy = false;
            bolt.damage = 2;
            entity.add(new Id("player_bolt_" + i));
            entity.add(bolt);
            entity.add(new Sleep(true,true));
            entity.add(playerComponent);
            _audioGroup.addAudioToEntity(entity);
            _entityPool.release(entity,"player_bolt");
            i++;
         }
         for(i = 0; i < maxBossBolts; )
         {
            wrapperDuplicate = wrapper.duplicate();
            entity = EntityUtils.createMovingEntity(this,wrapperDuplicate.sprite,_hitContainer);
            bolt = new Bolt();
            bolt.index = i;
            bolt.speed = 400;
            bolt.state = "off";
            bolt.radiusFromSource = 100;
            bolt.isEnemy = true;
            entity.add(new Id("boss_bolt_" + i));
            entity.add(bolt);
            entity.add(new Sleep(true,true));
            entity.add(new Hazard(0,0,false));
            _audioGroup.addAudioToEntity(entity);
            _entityPool.release(entity,"boss_bolt");
            i++;
         }
         super.player.add(new EntityPoolComponent(_entityPool));
         _zeus.add(new EntityPoolComponent(_entityPool));
         setupZeus();
      }
      
      private function setupZeus() : void
      {
         var boss:ZeusBoss = null;
         var bossStates:Vector.<Class> = undefined;
         var clip:* = null;
         var display:Display = null;
         var displayObjectBounds:* = null;
         var electrify:ElectrifyComponent = null;
         var entity:Entity = null;
         var filters:* = null;
         var follow:FollowTarget = null;
         var fsm:FSMControl = null;
         var gust:Gust = null;
         var lifeBar:Entity = null;
         var number:int = 0;
         var offsetMatrix:* = null;
         var orb:Orb = null;
         var sleep:Sleep = null;
         var sparkNumber:int = 0;
         var spatial:* = null;
         var shockEntity:Entity = null;
         var sprite:Sprite = null;
         var startX:Number = NaN;
         var startY:Number = NaN;
         var wrapper:BitmapWrapper = null;
         var hazard:Hazard = null;
         var creator:FSMStateCreator = new FSMStateCreator();
         var edge:Edge = new Edge();
         _zeus.add(new Sleep(false,true));
         _zeus.add(new Motion());
         _zeus.add(new Tween());
         _zeus.add(new TargetSpatial(super.player.get(Spatial)));
         CharUtils.setAnim(_zeus,Soar);
         _zeus.remove(SceneInteraction);
         _zeus.remove(Interaction);
         ToolTipCreator.removeFromEntity(_zeus);
         _zeus.remove(CharacterMotionControl);
         display = _zeus.get(Display);
         MovieClip(display.displayObject).mouseEnabled = false;
         MovieClip(display.displayObject).mouseChildren = false;
         var motionControlBase:MotionControlBase = new MotionControlBase();
         motionControlBase.freeMovement = true;
         _zeus.add(motionControlBase);
         _zeus.add(new Navigation());
         var motionControl:MotionControl = new MotionControl();
         motionControl.lockInput = true;
         _zeus.add(motionControl);
         var motionTarget:MotionTarget = new MotionTarget();
         motionTarget.targetSpatial = super.player.get(Spatial);
         _zeus.add(motionTarget);
         lifeBar = EntityUtils.createSpatialEntity(this,_hitContainer["bar"]);
         follow = new FollowTarget();
         follow.target = _zeus.get(Spatial);
         follow.offset = new Point(-70,100);
         lifeBar.add(follow);
         boss = new ZeusBoss(lifeBar,SEQUENCES,SEQUENCES_LEVELS,100);
         _zeus.add(boss);
         electrify = new ElectrifyComponent();
         electrify.on = false;
         _zeus.add(electrify);
         _audioGroup.addAudioToEntity(_zeus);
         for(number = 0; number < 10; )
         {
            sprite = new Sprite();
            startX = Math.random() * 60 - 60;
            startY = Math.random() * 60 - 140;
            sprite.graphics.lineStyle(1,16777215);
            sprite.graphics.moveTo(startX,startY);
            electrify.sparks.push(sprite);
            electrify.lastX.push(startX);
            electrify.lastY.push(startY);
            electrify.childNum.push(display.displayObject.numChildren);
            display.displayObject.addChildAt(sprite,display.displayObject.numChildren);
            number++;
         }
         bossStates = new Vector.<Class>();
         bossStates.push(MoveState,GustState,BoltsState,OrbsState,ChargeState,DefeatState);
         _zeus.add(new FSMControl());
         _zeus.add(new FSMMaster());
         creator.createStateSet(bossStates,_zeus,ZeusStateNode);
         fsm = _zeus.get(FSMControl);
         fsm.setState("move");
         wrapper = this.convertToBitmapSprite(_hitContainer["orb"],null,false);
         var maxBossOrbs:int = 6;
         for(number = 0; number < maxBossOrbs; )
         {
            entity = EntityUtils.createMovingEntity(this,wrapper.duplicate().sprite,_hitContainer);
            entity.add(new Id("orb_" + number));
            display = entity.get(Display);
            orb = new Orb();
            orb.owner = this.getEntityById("zeus");
            orb.orbitTarget = orb.owner.get(Spatial);
            orb.startOrbitStep = 3.141592653589793 / 3;
            orb.radius = 140;
            orb.state = "off";
            entity.add(orb);
            entity.add(new Sleep(true,true));
            electrify = new ElectrifyComponent();
            shockEntity = EntityUtils.createSpatialEntity(this,clip);
            electrify.shockDisplay = shockEntity.get(Display);
            electrify.on = false;
            electrify.shockDisplay.alpha = 1;
            entity.add(electrify);
            hazard = new Hazard();
            hazard.velocityByHitAngle = true;
            hazard.velocity = new Point(100,100);
            hazard.interval = 0.1;
            hazard.coolDown = 0.2;
            hazard.active = false;
            entity.add(hazard);
            entity.add(new Tween());
            _audioGroup.addAudioToEntity(entity);
            if(number == 0)
            {
               boss.orbEntity = entity;
            }
            number++;
         }
         entity = EntityUtils.createMovingEntity(this,hitContainer["gust"]);
         entity.add(new Id("gust"));
         gust = new Gust();
         gust.active = true;
         gust.curID = 0;
         gust.lifeTime = 5;
         gust.speed = 400;
         gust.owner = _zeus;
         gust.ownerSpatial = _zeus.get(Spatial);
         entity.add(gust);
         sleep = new Sleep(true,true);
         entity.add(sleep);
         boss.gust = gust;
         boss.gustSleep = sleep;
         boss.gustDisplay = entity.get(Display);
         _audioGroup.addAudioToEntity(entity);
         setupPlayer();
      }
      
      private function setupPlayer() : void
      {
         SkinUtils.setSkinPart(player,"item","poseidon");
         SkinUtils.setSkinPart(player,"hair","hades");
         player.remove(SpecialAbilityControl);
         this.removeSystemByClass(SpecialAbilityControlSystem);
         makePlayerClouds();
         player.add(new FlightComponent());
         var fsm:FSMControl = player.get(FSMControl);
         player.remove(CharacterMovement);
         MotionUtils.zeroMotion(player);
         addSystem(new OrbSystem(),10);
         addSystem(new GustSystem(),92);
         addSystem(new BoltSystem());
         addSystem(new CloudSystem());
         addSystem(new ElectrifySystem(),92);
         super.loaded();
         fsm.removeAll();
         var creator:FSMStateCreator = new FSMStateCreator();
         var playerStates:Vector.<Class> = new <Class>[CloudAttack,CloudHurt,CloudStand];
         creator.createStateSet(playerStates,player,CloudCharacterStateNode);
         fsm.setState("cloudStand");
      }
      
      private function makePlayerClouds() : void
      {
         var number:int = 0;
         var entity:Entity = null;
         var followTarget:FollowTarget = null;
         var waveMotionData:* = null;
         var spatial:Spatial = null;
         var cloud:Cloud = null;
         var wrapperCopy:BitmapWrapper = null;
         var swirlOffset:Number = NaN;
         var playerSpatial:Spatial = super.player.get(Spatial);
         var playerEdge:Edge = super.player.get(Edge);
         var randX:Number = 0;
         var randY:Number = 0;
         var wrapper:BitmapWrapper = this.convertToBitmapSprite(_hitContainer["cloud"] as MovieClip,null,false);
         var cloudMass:CloudMass = new CloudMass();
         for(number = 0; number < cloudMass.maxClouds; )
         {
            wrapperCopy = wrapper.duplicate();
            entity = EntityUtils.createMovingEntity(this,wrapperCopy.sprite,_hitContainer);
            entity.add(new Id("cloud" + number));
            cloud = new Cloud();
            entity.add(cloud);
            followTarget = new FollowTarget(super.player.get(Spatial));
            followTarget.offset = new Point(0,playerEdge.rectangle.bottom);
            entity.add(followTarget);
            spatial = entity.get(Spatial);
            if(number < cloudMass.startClouds)
            {
               cloud.state = "gather";
               cloud.attached = true;
               MotionUtils.zeroMotion(entity);
               randX = GeomUtils.randomInRange(playerSpatial.x - 30,playerSpatial.x + 30);
               randY = GeomUtils.randomInRange(playerSpatial.y - 10,playerSpatial.y + 10) + playerEdge.rectangle.bottom;
               spatial.x = randX;
               spatial.y = randY;
               cloudMass.clouds.push(cloud);
            }
            else
            {
               cloud.state = "spawn";
               cloud.attached = false;
               spatial.x = Math.random() * 1000 + 500;
               spatial.y = Math.random() * 200 + 400;
               followTarget.rate = 0;
            }
            if(PerformanceUtils.qualityLevel >= 60)
            {
               swirlOffset = GeomUtils.randomInRange(1,1.6);
               MotionUtils.addWaveMotion(entity,new WaveMotionData("x",(Math.random() * 3 + 3) * swirlOffset,0.2),this);
            }
            number++;
         }
         super.player.add(cloudMass);
         CharUtils.stateDrivenOn(player);
      }
      
      private function zeusDefeated() : void
      {
         SceneUtil.lockInput(this,true,false);
         FlightComponent(super.player.get(FlightComponent)).active;
         CloudMass(super.player.get(CloudMass)).invincible = true;
         FlightComponent(super.player.get(FlightComponent)).active = false;
         SceneUtil.setCameraTarget(this,_zeus);
         CharUtils.setAnim(_zeus,Hurt);
         CharUtils.getTimeline(_zeus).handleLabel("ending",dramaticPause);
      }
      
      private function dramaticPause() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,triggerVictory));
      }
      
      private function triggerVictory() : void
      {
         var dialog:Dialog = _zeus.get(Dialog);
         dialog.sayById("zeus_defeat");
         dialog.complete.addOnce(setCamPlayer);
         CharUtils.setAnim(_zeus,Soar,true);
         CharUtils.getTimeline(_zeus).gotoAndStop(3);
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 1;
      }
      
      private function setCamPlayer(... p) : void
      {
         SceneUtil.setCameraTarget(this,super.player);
      }
      
      private function returnSacredItems() : void
      {
         var timeline:Timeline = _sacredItems.get(Timeline);
         EntityUtils.positionByEntity(_sacredItems,super.player);
         var startPosition:Point = EntityUtils.getPosition(_sacredItems);
         _sacredItems.get(Spatial).scale = 0.01;
         startPosition.y -= 150;
         _itemIndex++;
         switch(_itemIndex - 1)
         {
            case 0:
               timeline.gotoAndStop("Pearl");
               EntityUtils.position(_sacredItems,startPosition.x,startPosition.y);
               growItem();
               break;
            case 1:
               timeline.gotoAndStop("Ring");
               startPosition.x += 150;
               EntityUtils.position(_sacredItems,startPosition.x,startPosition.y);
               growItem();
               break;
            case 2:
               timeline.gotoAndStop("Scale");
               startPosition.x -= 150;
               EntityUtils.position(_sacredItems,startPosition.x,startPosition.y);
               growItem();
               break;
            case 3:
               timeline.gotoAndStop("Hair");
               startPosition.x += 100;
               EntityUtils.position(_sacredItems,startPosition.x,startPosition.y);
               growItem();
               break;
            case 4:
               timeline.gotoAndStop("Flower");
               startPosition.x -= 100;
               EntityUtils.position(_sacredItems,startPosition.x,startPosition.y);
               growItem();
               break;
            default:
               super.removeEntity(_sacredItems);
               SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,concludeScene));
         }
      }
      
      private function growItem() : void
      {
         TweenUtils.entityTo(_sacredItems,Spatial,0.4,{
            "scale":1,
            "ease":Quad.easeInOut,
            "onComplete":moveItem
         });
      }
      
      private function moveItem() : void
      {
         var playerSp:Spatial = super.player.get(Spatial);
         TweenUtils.entityTo(_sacredItems,Spatial,0.3,{
            "x":playerSp.x,
            "y":playerSp.y,
            "scale":0.01,
            "ease":Quad.easeInOut,
            "onComplete":returnSacredItems
         });
      }
      
      private function concludeScene() : void
      {
         shellApi.completeEvent("returned_items");
         shellApi.takePhoto("11744",delaySceneEnd);
      }
      
      private function delaySceneEnd(... p) : void
      {
         SceneUtil.delay(this,1.6,loadMountOlympus2);
      }
      
      private function loadMountOlympus2() : void
      {
         trace("MOUNT OLYMPUS 3 SCENE IS OVER");
         shellApi.loadScene(MountOlympus2);
      }
   }
}

