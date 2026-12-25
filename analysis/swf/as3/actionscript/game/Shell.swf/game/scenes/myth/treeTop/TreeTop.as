package game.scenes.myth.treeTop
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Item;
   import game.components.hit.Platform;
   import game.components.hit.Zone;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.ui.TextDisplay;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.TextDisplayCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.SoarDown;
   import game.data.animation.entity.character.Stomp;
   import game.data.display.BitmapWrapper;
   import game.data.text.TextStyleData;
   import game.particles.emitter.specialAbility.FlameBlast;
   import game.scenes.myth.shared.MythScene;
   import game.systems.motion.ThresholdSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class TreeTop extends MythScene
   {
      
      private const HIDE_SATYR:String = "hide_satyr";
      
      private const SATYR_LEAVES:String = "saytr_leaves";
      
      private const SHOW_PATH:String = "show_path";
      
      private const CHASE_MUSIC:String = "myth_honey_chase_countdown_02.mp3";
      
      private const COLLECTABLES_NEEDED:int = 10;
      
      private const NUM_POTS:int = 16;
      
      private const COLLECTION_TIME:int = 100;
      
      private const APPLE_THRESHOLD:int = 765;
      
      private var _bitmapQuality:Number = 1;
      
      private var _collectedCount:Number = 0;
      
      private var _countDown:TimedEvent;
      
      private var _timeLeft:int;
      
      private var _countText:Entity;
      
      private var _timerText:Entity;
      
      private var _tweenText:Entity;
      
      private var _locked:Boolean = false;
      
      private var sparkles:Emitter2D;
      
      private var _hangingApple:Entity;
      
      private var _appleItem:Entity;
      
      private var _scrollItem:Entity;
      
      private var _zeus:Entity;
      
      private var _clouds:Entity;
      
      private var _lightningEnt:Entity;
      
      private var _hiddenTree:Entity;
      
      public function TreeTop()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/myth/treeTop/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function loaded() : void
      {
         super.shellApi.eventTriggered.add(eventTriggers);
         _bitmapQuality = PerformanceUtils.qualityLevel < 40 ? 0.5 : 1;
         setupForeground();
         setupCollectionPuzzle();
         setupNpcs();
         setupTree();
         setupApple();
         super.loaded();
         setupScroll();
      }
      
      private function eventTriggers(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var clip:* = null;
         var entity:Entity = null;
         var spatial:* = null;
         switch(event)
         {
            case "quest_started":
               exitZeus();
               break;
            case "honey_chase_started":
               startCollectionChallenge();
               break;
            case "honey_chase_failed":
               shellApi.removeEvent("honey_chase_started");
               break;
            case "honey_chase_passed":
               shellApi.removeEvent("honey_chase_started");
               break;
            case "gotItem_goldenApple":
               entity = getEntityById("char1");
               SceneInteraction(entity.get(SceneInteraction)).activated = true;
               Dialog(entity.get(Dialog)).complete.addOnce(hideSatyr);
               break;
            case "show_path":
               showHiddenPath();
               break;
            case "gotItem_zeusScroll":
               if(sparkles != null)
               {
                  sparkles.stop();
               }
         }
      }
      
      private function hideSatyr(... args) : void
      {
         var entity:Entity = getEntityById("char1");
         var spatial:Spatial = entity.get(Spatial);
         makePoof(spatial.x,spatial.y);
         removeEntity(entity);
         enterZeus();
      }
      
      private function setupForeground() : void
      {
         var clip:DisplayObject = null;
         var i:int = 0;
         var foregroundDisplay:DisplayObjectContainer = EntityUtils.getDisplayObject(super.getEntityById("foreground"));
         for(i = 1; i < 4; )
         {
            clip = foregroundDisplay.getChildByName("light" + i);
            if(clip)
            {
               if(PerformanceUtils.qualityLevel > 50)
               {
                  DisplayUtils.moveToBack(clip);
               }
               else
               {
                  clip.parent.removeChild(clip);
               }
            }
            i++;
         }
      }
      
      private function setupCollectionPuzzle() : void
      {
         var format:TextFormat = null;
         var styleData:TextStyleData = null;
         var textDisplay:TextDisplay = null;
         var offset:Number = NaN;
         var clip:MovieClip = null;
         var sourceWrapper:BitmapWrapper = null;
         var zoneEntity:Entity = null;
         var zoneSpatial:Spatial = null;
         var wrapper:BitmapWrapper = null;
         var entity:Entity = null;
         var spatial:Spatial = null;
         var number:int = 0;
         var sleep:Sleep = null;
         var display:Display = null;
         if(!shellApi.checkEvent("honey_chase_passed"))
         {
            format = null;
            styleData = shellApi.textManager.getStyleData("ui","timer");
            _timerText = TextDisplayCreator.create(this,overlayContainer,(100).toString(),format,shellApi.viewportWidth / 2,20);
            EntityUtils.visible(_timerText,false);
            textDisplay = _timerText.get(TextDisplay);
            TextUtils.applyStyle(styleData,textDisplay.tf);
            Spatial(_timerText.get(Spatial)).x = shellApi.viewportWidth / 2 - textDisplay.tf.width / 2;
            Sleep(_timerText.get(Sleep)).sleeping = true;
            _countText = TextDisplayCreator.create(this,overlayContainer,_collectedCount + "/" + 10,format,0,20);
            EntityUtils.visible(_countText,false);
            textDisplay = _countText.get(TextDisplay);
            TextUtils.applyStyle(styleData,textDisplay.tf);
            offset = textDisplay.tf.width / 2;
            Sleep(_countText.get(Sleep)).sleeping = true;
            _tweenText = TextDisplayCreator.create(this,overlayContainer,"",format,shellApi.viewportWidth / 2,shellApi.viewportHeight / 2);
            _tweenText.add(new Tween());
            EntityUtils.visible(_tweenText,false);
            textDisplay = _tweenText.get(TextDisplay);
            TextUtils.applyStyle(styleData,textDisplay.tf);
            Spatial(_tweenText.get(Spatial)).x = shellApi.viewportWidth / 2 - offset;
            Sleep(_tweenText.get(Sleep)).sleeping = true;
            clip = _hitContainer["honeyPot"];
            sourceWrapper = this.convertToBitmapSprite(clip,null,true,_bitmapQuality);
            for(number = 0; number < 16; )
            {
               zoneEntity = getEntityById("zone" + number);
               zoneSpatial = zoneEntity.get(Spatial);
               display = zoneEntity.get(Display);
               MovieClip(display.displayObject).mouseEnabled = false;
               MovieClip(display.displayObject).mouseChildren = false;
               wrapper = sourceWrapper.duplicate();
               entity = EntityUtils.createSpatialEntity(this,wrapper.sprite,_hitContainer);
               wrapper.sprite.mouseEnabled = false;
               wrapper.sprite.mouseChildren = false;
               spatial = entity.get(Spatial);
               spatial.rotation = zoneSpatial.rotation;
               spatial.x = zoneSpatial.x;
               spatial.y = zoneSpatial.y;
               entity.add(new Id("pot" + number));
               sleep = zoneEntity.get(Sleep);
               sleep.sleeping = true;
               sleep.ignoreOffscreenSleep = true;
               EntityUtils.addParentChild(entity,zoneEntity);
               number++;
            }
         }
         else
         {
            clip = _hitContainer["honeyPot"];
            _hitContainer.removeChild(clip);
            for(number = 0; number < 16; )
            {
               removeEntity(getEntityById("zone" + number));
               number++;
            }
         }
      }
      
      private function setupNpcs() : void
      {
         var sleep:Sleep = null;
         var cloudClip:MovieClip = _hitContainer["clouds"];
         if(!shellApi.checkEvent("zeus_appears_tree"))
         {
            _zeus = getEntityById("char2");
            sleep = _zeus.get(Sleep);
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            _zeus.remove(SceneInteraction);
            ToolTipCreator.removeFromEntity(_zeus);
            _zeus.remove(Interaction);
            _clouds = EntityUtils.createSpatialEntity(this,cloudClip);
            _clouds.get(Display).alpha = 0;
            _clouds.add(new Sleep(true,true));
         }
         else
         {
            removeEntity(getEntityById("char2"));
            _hitContainer.removeChild(cloudClip);
         }
         if(shellApi.checkItemEvent("goldenApple"))
         {
            removeEntity(getEntityById("char1"));
         }
      }
      
      private function setupTree() : void
      {
         var sleep:Sleep = null;
         var clip:MovieClip = _hitContainer["foliage"];
         DisplayUtils.moveToTop(clip);
         var wrapper:BitmapWrapper = super.convertToBitmapSprite(clip,null,true,_bitmapQuality);
         _hiddenTree = EntityUtils.createSpatialEntity(this,wrapper.sprite);
         super.getEntityById("secretPath").remove(Platform);
         var appleBranch:Entity = super.getEntityById("branchInteraction");
         if(shellApi.checkItemEvent("goldenApple"))
         {
            super.removeEntity(appleBranch);
         }
         else
         {
            sleep = appleBranch.get(Sleep);
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
         }
      }
      
      private function setupApple() : void
      {
         var bmp:BitmapWrapper = null;
         var sleep:Sleep = null;
         var display:Display = null;
         var displayObject:MovieClip = null;
         var clip:MovieClip = _hitContainer["appleHanger"];
         if(!shellApi.checkItemEvent("goldenApple"))
         {
            bmp = DisplayUtils.convertToBitmapSprite(clip);
            _hangingApple = EntityUtils.createSpatialEntity(this,bmp.sprite);
         }
         else
         {
            _hitContainer.removeChild(clip);
         }
         _appleItem = getEntityById("goldenApple");
         if(_appleItem != null)
         {
            sleep = _appleItem.get(Sleep);
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            _appleItem.remove(Item);
            ToolTipCreator.removeFromEntity(_appleItem);
            display = _appleItem.get(Display);
            displayObject = display.displayObject;
            displayObject.mouseEnabled = false;
            displayObject.mouseChildren = false;
         }
      }
      
      private function setupScroll() : void
      {
         var sleep:Sleep = null;
         var display:Display = null;
         var displayObject:MovieClip = null;
         _scrollItem = getEntityById("zeusScroll");
         if(_scrollItem != null)
         {
            sleep = _scrollItem.get(Sleep);
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            _scrollItem.remove(Item);
            ToolTipCreator.removeFromEntity(_scrollItem);
            display = _scrollItem.get(Display);
            display.visible = false;
            displayObject = display.displayObject;
            displayObject.mouseEnabled = false;
            displayObject.mouseChildren = false;
            if(shellApi.checkItemEvent("goldenApple"))
            {
               showScroll();
            }
         }
      }
      
      public function startCollectionChallenge() : void
      {
         var display:* = null;
         var entity:Entity = null;
         var number:int = 0;
         var sleep:Sleep = null;
         var textDisplay:TextDisplay = null;
         var zone:Zone = null;
         var zoneEntity:Entity = null;
         Sleep(_timerText.get(Sleep)).sleeping = false;
         EntityUtils.visible(_timerText);
         Sleep(_countText.get(Sleep)).sleeping = false;
         EntityUtils.visible(_countText);
         Sleep(_tweenText.get(Sleep)).sleeping = false;
         EntityUtils.visible(_tweenText);
         for(number = 0; number < 16; )
         {
            entity = getEntityById("pot" + number);
            MotionUtils.addWaveMotion(entity,new WaveMotionData("y",12,0.05),this);
            zoneEntity = getEntityById("zone" + number);
            sleep = zoneEntity.get(Sleep);
            sleep.sleeping = false;
            sleep.ignoreOffscreenSleep = false;
            zone = zoneEntity.get(Zone);
            zone.entered.add(gotHoneyPot);
            number++;
         }
         _collectedCount = 0;
         _timeLeft = 100;
         textDisplay = _countText.get(TextDisplay);
         textDisplay.tf.text = _collectedCount + "/" + 10;
         textDisplay = _timerText.get(TextDisplay);
         textDisplay.tf.text = _timeLeft.toString();
         if(_countDown == null)
         {
            _countDown = new TimedEvent(1,0,countDown);
         }
         SceneUtil.addTimedEvent(this,_countDown);
         _countDown.start();
         AudioUtils.play(this,"music/" + "myth_honey_chase_countdown_02.mp3",0.8,true,"fade");
      }
      
      private function countDown() : void
      {
         var textDisplay:TextDisplay = null;
         var spatial:Spatial = null;
         if(!(shellApi.checkEvent("honey_chase_passed") || shellApi.checkEvent("honey_chase_failed")))
         {
            _timeLeft--;
            if(_timeLeft == 0)
            {
               collectionFailed();
               _countDown.stop();
            }
            else
            {
               textDisplay = _timerText.get(TextDisplay);
               textDisplay.tf.text = _timeLeft.toString();
               spatial = _timerText.get(Spatial);
               spatial.x = shellApi.viewportWidth / 2 - textDisplay.tf.width / 2;
            }
         }
         else
         {
            _countDown.stop();
         }
      }
      
      private function gotHoneyPot(zoneString:String, playerString:String) : void
      {
         var spatial:* = null;
         var zone:Zone = null;
         var entity:Entity = getEntityById("pot" + zoneString.substr(4));
         var textDisplay:TextDisplay = _countText.get(TextDisplay);
         var tween:Tween = _tweenText.get(Tween);
         _collectedCount++;
         textDisplay.tf.text = _collectedCount + "/" + 10;
         textDisplay = _tweenText.get(TextDisplay);
         textDisplay.tf.text = _collectedCount + "/" + 10;
         textDisplay.tf.x = 0;
         textDisplay.tf.y = 0;
         Spatial(_tweenText.get(Spatial)).x = shellApi.viewportWidth / 2 - textDisplay.tf.width / 2;
         textDisplay.tf.alpha = 1;
         tween.to(textDisplay.tf,0.5,{
            "y":textDisplay.tf.y - 50,
            "alpha":0,
            "onComplete":resetText
         },"fadeslide");
         shellApi.triggerEvent("honey_chase_collect_sound");
         entity = getEntityById(zoneString);
         zone = entity.get(Zone);
         zone.entered.removeAll();
         var sleep:Sleep = entity.get(Sleep);
         sleep.sleeping = true;
         sleep.ignoreOffscreenSleep = true;
         if(_collectedCount == 10)
         {
            collectionComplete();
         }
      }
      
      private function resetText() : void
      {
         var textDisplay:TextDisplay = _tweenText.get(TextDisplay);
         textDisplay.tf.x = shellApi.viewportWidth / 3;
         textDisplay.tf.y = shellApi.viewportHeight / 3;
         textDisplay.tf.alpha = 0;
      }
      
      public function collectionFailed() : void
      {
         var display:Display = null;
         var entity:Entity = null;
         var number:int = 0;
         var sleep:Sleep = null;
         var zone:Zone = null;
         shellApi.triggerEvent("honey_chase_failed");
         AudioUtils.stop(this,"music/" + "myth_honey_chase_countdown_02.mp3");
         for(number = 0; number < 16; )
         {
            entity = getEntityById("zone" + number);
            sleep = entity.get(Sleep);
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            zone = entity.get(Zone);
            zone.entered.removeAll();
            number++;
         }
         display = _timerText.get(Display);
         display.visible = false;
         sleep = _timerText.get(Sleep);
         sleep.sleeping = true;
         display = _countText.get(Display);
         display.visible = false;
         sleep = _countText.get(Sleep);
         sleep.sleeping = true;
         display = _tweenText.get(Display);
         display.visible = false;
         sleep = _tweenText.get(Sleep);
         sleep.sleeping = true;
      }
      
      public function collectionComplete() : void
      {
         var entity:Entity = null;
         var number:int = 0;
         var zone:* = null;
         shellApi.triggerEvent("honey_chase_passed",true);
         AudioUtils.stop(this,"music/" + "myth_honey_chase_countdown_02.mp3");
         Dialog(super.player.get(Dialog)).sayById("collectionComplete");
         for(number = 0; number < 16; )
         {
            entity = getEntityById("zone" + number);
            Zone(entity.get(Zone)).entered.removeAll();
            super.removeEntity(entity);
            number++;
         }
         super.removeEntity(_timerText);
         super.removeEntity(_countText);
         super.removeEntity(_tweenText);
         _countDown.stop();
         _countDown.signal.removeAll();
         _countDown = null;
      }
      
      private function showHiddenPath() : void
      {
         TweenUtils.entityTo(_hiddenTree,Display,3,{
            "alpha":0.35,
            "onComplete":showedPath
         },"reveal");
         super.getEntityById("secretPath").add(new Platform());
         SceneUtil.setCameraTarget(this,_hiddenTree);
      }
      
      private function showedPath() : void
      {
         var sceneInteraction:SceneInteraction = null;
         var sleep:Sleep = null;
         SceneUtil.setCameraTarget(this,player);
         var appleBranch:Entity = getEntityById("branchInteraction");
         if(appleBranch)
         {
            sceneInteraction = appleBranch.get(SceneInteraction);
            sceneInteraction.reached.addOnce(stompApple);
            sceneInteraction.minTargetDelta = new Point(100,100);
            sceneInteraction.faceDirection = "right";
            sceneInteraction.validCharStates = new <String>["walk"];
            sceneInteraction.ignorePlatformTarget = false;
            sceneInteraction.offsetY = -210;
            sleep = appleBranch.get(Sleep);
            sleep.sleeping = false;
            sleep.ignoreOffscreenSleep = false;
         }
      }
      
      private function stompApple(char:Entity, hit:Entity) : void
      {
         CharUtils.setAnim(char,Stomp,false,100);
         CharUtils.getTimeline(char).handleLabel("end",dropApple);
         CharUtils.getTimeline(char).handleLabel("stomp",Command.create(shellApi.triggerEvent,"stomp_sound"));
         super.removeEntity(super.getEntityById("branchInteraction"));
      }
      
      private function dropApple() : void
      {
         var display:Display = null;
         var sleep:Sleep = null;
         var motion:Motion = null;
         var threshold:Threshold = null;
         if(_hangingApple != null)
         {
            removeEntity(_hangingApple);
         }
         if(_appleItem != null)
         {
            display = _appleItem.get(Display);
            display.visible = true;
            sleep = _appleItem.get(Sleep);
            sleep.sleeping = false;
            sleep.ignoreOffscreenSleep = true;
            motion = new Motion();
            motion.acceleration.y = MotionUtils.GRAVITY;
            threshold = new Threshold("y",">=");
            threshold.threshold = 765;
            threshold.entered.add(stopApple);
            _appleItem.add(threshold).add(motion);
            addSystem(new ThresholdSystem());
         }
      }
      
      private function stopApple(... args) : void
      {
         Motion(_appleItem.get(Motion)).zeroMotion();
         Spatial(_appleItem.get(Spatial)).y = 765;
         ToolTipCreator.addToEntity(_appleItem,"click",null,new Point(10,40));
         _appleItem.add(new Item());
         removeSystem(super.getSystem(ThresholdSystem));
      }
      
      private function enterZeus() : void
      {
         var sleep:Sleep = _zeus.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         var display:Display = _zeus.get(Display);
         display.visible = true;
         sleep = _clouds.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(_clouds));
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(_zeus));
         TweenUtils.entityTo(_zeus,Spatial,3,{"y":660});
         CharUtils.setAnim(_zeus,SoarDown);
         var timeline:Timeline = _zeus.get(Timeline);
         timeline.gotoAndStop(9);
         SceneUtil.setCameraTarget(this,EntityUtils.createSpatialEntity(this,_hitContainer["cameraDummy"]));
         super.createLightningCover();
         shellApi.triggerEvent("bigThunder_sound");
         var tween:Tween = new Tween();
         _clouds.add(tween);
         tween.to(_clouds.get(Spatial),3,{"y":360});
         tween.to(_clouds.get(Display),4,{
            "alpha":1,
            "onComplete":speakZeus
         });
      }
      
      private function speakZeus() : void
      {
         CharUtils.faceTargetEntity(player,_zeus);
         MotionUtils.addWaveMotion(_zeus,new WaveMotionData("y",8,0.05),this);
         shellApi.triggerEvent("zeus_appears_tree",true);
      }
      
      private function exitZeus() : void
      {
         var tween:Tween = _zeus.get(Tween);
         tween.to(_zeus.get(Spatial),3,{
            "y":100,
            "onComplete":zeusGone
         });
         tween.to(_clouds.get(Display),2,{"alpha":0});
      }
      
      private function zeusGone() : void
      {
         SceneUtil.lockInput(this,false,false);
         removeEntity(_zeus,true);
         removeEntity(_clouds,true);
         SceneUtil.setCameraTarget(this,player);
         _flashing = false;
         showScroll();
      }
      
      private function showScroll() : void
      {
         var sleep:Sleep = _scrollItem.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         _scrollItem.ignoreGroupPause = false;
         var display:Display = _scrollItem.get(Display);
         display.visible = true;
         _scrollItem.add(new Item());
         ToolTipCreator.addToEntity(_scrollItem);
         MotionUtils.addWaveMotion(_scrollItem,new WaveMotionData("y",8,0.04),this);
         var pt:Point = EntityUtils.getPosition(_scrollItem);
         if(PerformanceUtils.qualityLevel > 50)
         {
            makePoof(pt.x,pt.y);
            makeSparkles(pt.x,pt.y);
         }
      }
      
      private function makeSparkles(x:Number, y:Number) : void
      {
         sparkles = new Emitter2D();
         var box:RectangleZone = new RectangleZone(x - 40,y - 10,x + 40,y + 100);
         sparkles.counter = new Random(20,40);
         sparkles.addInitializer(new ImageClass(Dot,[1.5,15184191],true));
         sparkles.addInitializer(new Position(new RectangleZone(box.right,box.top,box.left,box.bottom - 90)));
         sparkles.addInitializer(new Lifetime(3));
         sparkles.addAction(new Move());
         sparkles.addAction(new Accelerate(0,50));
         sparkles.addAction(new RandomDrift(0,50));
         sparkles.addAction(new DeathZone(box,true));
         sparkles.addAction(new Fade(1,0));
         sparkles.addAction(new Age());
         EmitterCreator.create(this,_hitContainer,sparkles,0,0);
         var scroll:Entity = getEntityById("zeusScroll");
         _audioGroup.addAudioToEntity(scroll);
         var audio:Audio = scroll.get(Audio);
         audio.playCurrentAction("go");
      }
      
      private function makePoof(x:Number, y:Number) : void
      {
         var puff:FlameBlast = new FlameBlast();
         puff.counter = new Blast(20);
         puff.addInitializer(new Lifetime(0.2,0.3));
         puff.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),300,200,-3.141592653589793,3.141592653589793)));
         puff.addInitializer(new Position(new DiscZone(new Point(0,0),18)));
         puff.addInitializer(new ImageClass(Blob,[6.5,16777215],true,6));
         puff.addAction(new Age());
         puff.addAction(new Move());
         puff.addAction(new RotateToDirection());
         puff.addAction(new Fade(0.8,0.1));
         EmitterCreator.create(this,_hitContainer,puff,x,y);
         shellApi.triggerEvent("poof_sound");
      }
   }
}

