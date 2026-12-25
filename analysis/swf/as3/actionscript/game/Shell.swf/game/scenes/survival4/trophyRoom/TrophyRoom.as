package game.scenes.survival4.trophyRoom
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.HitTest;
   import game.components.hit.Item;
   import game.components.hit.Platform;
   import game.components.motion.Destination;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionTarget;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Knock;
   import game.data.animation.entity.character.PourPitcher;
   import game.data.character.LookData;
   import game.data.scene.characterDialog.DialogData;
   import game.particles.emitter.PoofBlast;
   import game.scene.template.CharacterGroup;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.survival4.Survival4Events;
   import game.scenes.survival4.shared.Survival4Scene;
   import game.systems.hit.HitTestSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.costumizer.CostumizerPop;
   import game.ui.popup.OneShotPopup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class TrophyRoom extends Survival4Scene
   {
      
      private var survival:Survival4Events;
      
      private var tourDialogIds:Array = ["trophies","forgive me","ready supper","meet me"];
      
      private var heads:Array = ["hyena","alligator"];
      
      private var headSounds:Array = ["pick_axe_impact_01","metal_impact_21"];
      
      private var fallPositions:Array = [1815,885,30,2150,900,135];
      
      private var tourPositions:Array = [1000,2125,2125];
      
      private var showingTrophies:Boolean = false;
      
      private var lightPosition:int;
      
      private var trophyPositions:Array = [1325,1650,1875,2050];
      
      private const TROPHY_TOUR_OFFSET:Number = -75;
      
      private const ROOM_DARKNESS:Number = 0.5;
      
      private var tourPosition:int;
      
      private var tourComplete:Boolean = false;
      
      private const FELL:String = "_fell";
      
      private const MP3:String = ".mp3";
      
      private const HYENA_FALL:String = "pick_axe_impact_01";
      
      private const HYENA_FELL:String = "wood_heavy_impact_01";
      
      private const GATOR_FALL:String = "metal_impact_21";
      
      private const STATUE_BREAKS:String = "large_stone_01";
      
      private const TALLY_HO:String = "tally_ho_01";
      
      private const OPEN_ARMORY:String = "fridge_door_open_01";
      
      private const UNLOCK_ARMORY:String = "unlocked_04";
      
      private var vanBuren:Entity;
      
      private var winston:Entity;
      
      private var costume:Entity;
      
      private var nightVision:Entity;
      
      private var glint:Entity;
      
      private var canIPass:Entity;
      
      private var randomGlint:TimedEvent;
      
      private var lightEffect:ScreenEffects;
      
      private var range:AudioRange;
      
      private var distanceCheck:Number = 250;
      
      public function TrophyRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival4/trophyRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         if(shellApi.profileManager.active.look.gender == 1)
         {
            shellApi.triggerEvent("boy",true);
         }
         else
         {
            shellApi.triggerEvent("girl",true);
         }
         survival = events as Survival4Events;
         shellApi.eventTriggered.add(onEventTriggered);
         addSystem(new HitTestSystem());
         addSystem(new ThresholdSystem());
         range = new AudioRange(1000,0,1,Quad.easeIn);
         setUpElephantTrunk();
         setUpNPCs();
         setUpClicks();
         setUpHeads();
         setUpStatue();
         setUpSpear();
         setUpArmory();
         setUpNewsPaper();
         manageTour();
         setUpSoftHits();
      }
      
      private function setUpDarkness() : void
      {
         lightEffect = new ScreenEffects(groupContainer,shellApi.viewportWidth,shellApi.viewportHeight,0.5);
         lightEffect.box.mouseEnabled = false;
         lightEffect.box.name = "lightLayer";
         lightEffect.box.x -= lightEffect.box.width / 2;
         lightEffect.box.y -= lightEffect.box.height / 2;
         this.groupContainer.setChildIndex(lightEffect.box,this.groupContainer.getChildIndex(getEntityById("uiLayer").get(Display).displayObject));
      }
      
      private function setUpSoftHits() : void
      {
         var softHits:Entity = getEntityById("softFloor");
         softHits.add(new HitTest(puff));
      }
      
      private function puff(entity:Entity, hitId:String) : void
      {
         var hit:Entity = getEntityById(hitId);
         var spatial:Spatial = hit.get(Spatial);
         var poof:PoofBlast = new PoofBlast();
         poof.init(10,5,10787732);
         EmitterCreator.create(this,_hitContainer,poof,spatial.x,spatial.y + spatial.height / 2);
         trace("poof");
      }
      
      private function setUpNewsPaper() : void
      {
         var clip:MovieClip = _hitContainer["newsPaper"];
         var sprite:Sprite = BitmapUtils.createBitmapSprite(clip,0.1);
         var newsPaper:Entity = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
         newsPaper.add(new Id(clip.name)).add(new SceneInteraction());
         InteractionCreator.addToEntity(newsPaper,["click"],sprite);
         SceneInteraction(newsPaper.get(SceneInteraction)).reached.add(lookAtNewspaper);
         ToolTipCreator.addToEntity(newsPaper);
         Display(newsPaper.get(Display)).alpha = 0;
         Display(newsPaper.get(Display)).moveToBack();
         _hitContainer.removeChild(clip);
      }
      
      private function lookAtNewspaper(... args) : void
      {
         addChildGroup(new OneShotPopup(overlayContainer,"newspaper.swf","scenes/survival4/trophyRoom/newspaperPopup/",false));
      }
      
      private function setUpClicks() : void
      {
         var sprite:Sprite = null;
         var animal:String = null;
         var entity:Entity = null;
         var interaction:Interaction = null;
         for each(var click:DisplayObjectContainer in _hitContainer)
         {
            if(click.name.indexOf("Click") != -1)
            {
               sprite = BitmapUtils.createBitmapSprite(click,0.1);
               animal = click.name.substr(0,click.name.length - 5);
               entity = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
               entity.add(new Id(click.name)).add(new Audio()).add(range);
               interaction = InteractionCreator.addToEntity(entity,["click"],sprite);
               interaction.click.add(Command.create(clickAnimal,animal));
               Display(entity.get(Display)).alpha = 0;
               ToolTipCreator.addToEntity(entity);
               _hitContainer.removeChild(click);
            }
         }
      }
      
      private function clickAnimal(entity:Entity, animal:String) : void
      {
         if(animal == "tally_ho")
         {
            Dialog(entity.get(Dialog)).sayCurrent();
         }
         var audio:Audio = entity.get(Audio);
         if(!audio.isPlaying("effects/" + animal + "_01" + ".mp3"))
         {
            audio.play("effects/" + animal + "_01" + ".mp3");
         }
      }
      
      private function setUpArmory() : void
      {
         var nightVisionDisplay:DisplayObjectContainer = null;
         var interaction:SceneInteraction = null;
         var clip:MovieClip = _hitContainer["armory"];
         var door:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         var costumeDisplay:DisplayObjectContainer = EntityUtils.getDisplayObject(costume);
         DisplayUtils.moveToOverUnder(costumeDisplay,clip,false);
         nightVision = getEntityById("nightVision");
         if(nightVision != null)
         {
            nightVisionDisplay = EntityUtils.getDisplayObject(nightVision);
            DisplayUtils.moveToOverUnder(nightVisionDisplay,clip,false);
         }
         BitmapTimelineCreator.convertToBitmapTimeline(door,clip);
         var time:Timeline = door.get(Timeline);
         if(shellApi.checkEvent("unlocked_armory"))
         {
            time.gotoAndStop("open");
            this.addCostumizingToOutfit();
         }
         else
         {
            Character(costume.get(Character)).costumizable = false;
            door.add(new Id("armory"));
            door.add(new SceneInteraction());
            InteractionCreator.addToEntity(door,["click"],EntityUtils.getDisplayObject(door));
            interaction = door.get(SceneInteraction);
            interaction.reached.add(locked);
            interaction.validCharStates = new Vector.<String>();
            interaction.validCharStates.push("stand");
            ToolTipCreator.addToEntity(door);
            if(nightVision != null)
            {
               nightVision.remove(Item);
            }
         }
      }
      
      private function addCostumizingToOutfit() : void
      {
         var characterGroup:CharacterGroup = this.getGroupById("characterGroup") as CharacterGroup;
         characterGroup.configureCostumizerMannequin(costume);
         Character(costume.get(Character)).costumizable = true;
      }
      
      private function costumize(player:Entity, dummy:Entity) : void
      {
         var dummyLook:LookData = SkinUtils.getLook(dummy,true);
         var costumizer:CostumizerPop = new CostumizerPop(overlayContainer,dummyLook);
         this.addChildGroup(costumizer);
      }
      
      private function locked(player:Entity, door:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("locked");
      }
      
      private function setUpNPCs() : void
      {
         var i:int = 0;
         var threshold:Threshold = null;
         var clip:Sprite = null;
         vanBuren = getEntityById("van buren");
         winston = getEntityById("winston");
         costume = getEntityById("costume");
         var dialog:Dialog = vanBuren.get(Dialog);
         dialog.start.add(lockPlayer);
         for(i = 1; i <= 3; )
         {
            if(shellApi.checkEvent("tour_complete_" + i))
            {
               if(i == 3)
               {
                  removeEntity(winston);
                  winston = null;
                  dialog.complete.add(returnControls);
               }
               else
               {
                  if(i == 2)
                  {
                     Spatial(winston.get(Spatial)).y = 925;
                     Dialog(winston.get(Dialog)).setCurrentById("charmed2");
                  }
                  Spatial(vanBuren.get(Spatial)).x = tourPositions[i];
               }
            }
            i++;
         }
         if(shellApi.checkEvent("ate_meat"))
         {
            removeEntity(vanBuren);
            vanBuren = null;
         }
         else
         {
            threshold = new Threshold("y","<");
            threshold.threshold = 700;
            threshold.entered.add(getDownFromThere);
            player.add(threshold);
            clip = new Sprite();
            canIPass = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            threshold = new Threshold("x",">");
            threshold.target = vanBuren.get(Spatial);
            threshold.entered.add(youShallNotPass);
            canIPass.add(threshold).add(new FollowTarget(player.get(Spatial)));
         }
         var sprite:Sprite = BitmapUtils.createBitmapSprite(_hitContainer["stand"]);
         _hitContainer.addChild(sprite);
         _hitContainer.removeChild(_hitContainer["stand"]);
         DisplayUtils.moveToOverUnder(sprite,_hitContainer["hyena"]);
         Display(player.get(Display)).moveToFront();
      }
      
      private function youShallNotPass() : void
      {
         var phrase:String = "you shall not pass";
         if(tourComplete)
         {
            phrase = "dont tarry";
         }
         continueDialog(phrase,getBack,true);
      }
      
      private function getBack(... args) : void
      {
         var spatial:Spatial = vanBuren.get(Spatial);
         CharUtils.moveToTarget(player,spatial.x - 100,925,true,returnControls);
      }
      
      private function lockPlayer(... args) : void
      {
         SceneUtil.lockInput(this);
      }
      
      private function getDownFromThere() : void
      {
         continueDialog("no tomfoolery",getDown,true);
      }
      
      private function getDown(... args) : void
      {
         var spatial:Spatial = player.get(Spatial);
         var vanBurenSpatial:Spatial = vanBuren.get(Spatial);
         var posX:Number = spatial.x;
         if(posX > vanBurenSpatial.x)
         {
            posX = vanBurenSpatial.x - 100;
         }
         var destination:Destination = CharUtils.moveToTarget(player,posX,925,true,returnControls);
         destination.ignorePlatformTarget = true;
      }
      
      private function setUpSpear() : void
      {
         var entity:Entity = null;
         var interaction:SceneInteraction = null;
         var clip:MovieClip = _hitContainer["spear"];
         var sparkle:MovieClip = _hitContainer["spearSparkle"];
         if(shellApi.checkHasItem("spear"))
         {
            _hitContainer.removeChild(clip);
            _hitContainer.removeChild(sparkle);
         }
         else if(shellApi.checkEvent("ate_meat"))
         {
            BitmapUtils.convertContainer(clip);
            entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            entity.add(new Id(clip.name)).add(new SceneInteraction());
            entity.add(new Item());
            interaction = entity.get(SceneInteraction);
            InteractionCreator.addToEntity(entity,["click"],clip);
            interaction.reached.add(pickUpSpear);
            ToolTipCreator.addToEntity(entity);
            glint = TimelineUtils.convertClip(sparkle,this);
            randomizeGlint(glint);
         }
         else
         {
            _hitContainer.removeChild(sparkle);
         }
      }
      
      private function pickUpSpear(player:Entity, spear:Entity) : void
      {
         if(shellApi.checkEvent("ate_meat"))
         {
            shellApi.getItem("spear",null,true);
            removeEntity(spear);
            removeEntity(glint);
            randomGlint.stop();
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("not now");
         }
      }
      
      private function randomizeGlint(glint:Entity) : void
      {
         randomGlint = SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 3 + 2,1,Command.create(playGlint,glint)));
      }
      
      private function playGlint(glint:Entity) : void
      {
         glint.get(Timeline).gotoAndPlay("glint");
         randomizeGlint(glint);
      }
      
      private function setUpStatue() : void
      {
         var interaction:Interaction = null;
         var dustCloud:Entity = null;
         var voiceRecording:Entity = null;
         var clip:MovieClip = _hitContainer["statue"];
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         entity.add(new Id(clip.name));
         BitmapTimelineCreator.convertToBitmapTimeline(entity,clip);
         if(shellApi.checkEvent("statue_fell"))
         {
            Timeline(entity.get(Timeline)).gotoAndStop(1);
            _hitContainer.removeChild(_hitContainer["dustCloud"]);
            clip.mouseEnabled = false;
            getEntityById("statueHit").remove(Platform);
         }
         else
         {
            interaction = InteractionCreator.addToEntity(entity,["click"],EntityUtils.getDisplayObject(entity));
            interaction.click.add(Command.create(clickAnimal,"tally_ho"));
            ToolTipCreator.addToEntity(entity);
            entity.add(new Audio()).add(range);
            getEntityById("statueBrokeHit").remove(Platform);
            CharUtils.assignDialog(entity,this,"statue",false,0,0.5);
            clip = _hitContainer["dustCloud"];
            if("ate_meat" && !PlatformUtils.isMobileOS)
            {
               dustCloud = BitmapTimelineCreator.convertToBitmapTimeline(null,clip);
               Timeline(dustCloud.get(Timeline)).handleLabel("ending",Command.create(removeEntity,dustCloud,true));
               dustCloud.add(new Id("dustCloud"));
            }
            else
            {
               _hitContainer.removeChild(clip);
            }
            voiceRecording = getEntityById("voiceRecording");
            if(voiceRecording != null)
            {
               Display(voiceRecording.get(Display)).visible = false;
               voiceRecording.remove(Item);
               ToolTipCreator.removeFromEntity(voiceRecording);
            }
         }
      }
      
      private function setUpHeads() : void
      {
         var i:int = 0;
         var clipName:String = null;
         var clip:DisplayObjectContainer = null;
         var newClip:DisplayObjectContainer = null;
         var entity:Entity = null;
         var interaction:Interaction = null;
         for(i = 0; i < heads.length; )
         {
            clipName = heads[i];
            clip = _hitContainer[clipName];
            if(PlatformUtils.isMobileOS)
            {
               newClip = BitmapUtils.createBitmapSprite(clip,1);
               _hitContainer.removeChild(clip);
            }
            entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            entity.add(new Id(clipName));
            Display(entity.get(Display)).moveToBack();
            if(shellApi.checkEvent(clipName + "_fell"))
            {
               dropInteraction(entity,clipName,i);
            }
            else
            {
               interaction = InteractionCreator.addToEntity(entity,["click"],clip);
               interaction.click.add(Command.create(clickAnimal,clipName));
               ToolTipCreator.addToEntity(entity);
               entity.add(new Audio()).add(range);
               if(clipName == "hyena")
               {
                  getEntityById(clipName + "Hit").add(new HitTest(Command.create(headFalls,entity,i)));
               }
               if(clipName == "alligator")
               {
                  if(shellApi.checkEvent("tour_complete_" + 2))
                  {
                     Spatial(entity.get(Spatial)).rotation = -7.5;
                     setUpGatorHit(entity);
                  }
               }
            }
            i++;
         }
      }
      
      private function headFalls(entity:Entity, hitId:String, display:Entity, interactionNumber:int) : void
      {
         var displayName:String = Id(display.get(Id)).id;
         var groupStart:int = interactionNumber * 3;
         TweenUtils.entityTo(display,Spatial,0.75,{
            "x":fallPositions[groupStart],
            "y":fallPositions[groupStart + 1],
            "rotation":fallPositions[groupStart + 2],
            "ease":Quad.easeIn,
            "onComplete":Command.create(headFell,interactionNumber)
         });
         shellApi.completeEvent(displayName + "_fell");
         removeEntity(entity);
         display.remove(Interaction);
         display.remove(Sleep);
         ToolTipCreator.removeFromEntity(display);
         clickAnimal(display,displayName);
         var spatial:Spatial = player.get(Spatial);
         SceneUtil.setCameraPoint(this,spatial.x,spatial.y);
      }
      
      private function headFell(interactionNumber:int) : void
      {
         AudioUtils.play(this,"effects/" + headSounds[interactionNumber] + ".mp3");
         returnControls();
      }
      
      private function dropInteraction(interaction:Entity, interactionId:String, interactionNumber:int) : void
      {
         removeEntity(getEntityById(interactionId + "Hit"));
         _hitContainer[interactionId].mouseEnabled = false;
         if(interactionId == "alligator")
         {
            removeEntity(getEntityById("alligator"));
            return;
         }
         var spatial:Spatial = interaction.get(Spatial);
         var groupStart:int = interactionNumber * 3;
         spatial.x = fallPositions[groupStart];
         spatial.y = fallPositions[groupStart + 1];
         spatial.rotation = fallPositions[groupStart + 2];
      }
      
      private function setUpGatorHit(alligator:Entity) : void
      {
         getEntityById(Id(alligator.get(Id)).id + "Hit").add(new HitTest(Command.create(headFalls,alligator,1)));
         var threshold:Threshold = new Threshold("y",">");
         threshold.threshold = 750;
         threshold.entered.add(breakStatue);
         alligator.add(threshold);
      }
      
      private function breakStatue() : void
      {
         AudioUtils.play(this,"effects/" + "large_stone_01" + ".mp3");
         shellApi.completeEvent("statue_fell");
         removeEntity(getEntityById("alligator"));
         removeEntity(getEntityById("statueHit"));
         returnControls();
         var statue:Entity = getEntityById("statue");
         statue.remove(Interaction);
         ToolTipCreator.removeFromEntity(statue);
         Timeline(statue.get(Timeline)).gotoAndStop(1);
         EntityUtils.getDisplayObject(statue).mouseEnabled = false;
         getEntityById("statueBrokeHit").add(new Platform());
         var voiceRecording:Entity = getEntityById("voiceRecording");
         Display(voiceRecording.get(Display)).visible = true;
         voiceRecording.add(new Item());
         ToolTipCreator.addToEntity(voiceRecording);
         var dust:Entity = getEntityById("dustCloud");
         if(dust != null)
         {
            Timeline(dust.get(Timeline)).play();
         }
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var clip:DisplayObject = null;
         if(event.indexOf("tour_complete_") == 0)
         {
            manageTour();
            if(event == "tour_complete_" + 1 && tourPosition == 1)
            {
               walkToNextPosition();
            }
            if(event == "tour_complete_" + 2 && tourPosition == 2)
            {
               tallyHo();
            }
            if(event == "tour_complete_" + 3 && tourPosition == 3)
            {
               exitTrophyRoom(winston);
               continueDialog("meet me",Command.create(setLastDialog,vanBuren));
            }
         }
         if(event.indexOf("key") != -1)
         {
            useKey(event);
         }
         if(event.indexOf("trophy_lit_") == 0)
         {
            lightPosition = int(event.charAt(11)) - 1;
            walkToNextPosition();
         }
         if(event == "meet_winston")
         {
            meetWinston();
         }
         if(event == "use_empty_pitcher" || event == "use_full_pitcher" || event == "use_spear" || event == "use_tainted_meat")
         {
            player.get(Dialog).sayById("no_use");
         }
         if(event == "gotItem_spear")
         {
            clip = this._hitContainer.getChildByName("spearSparkle");
            if(clip)
            {
               clip.parent.removeChild(clip);
            }
         }
      }
      
      private function meetWinston() : void
      {
         var spatial:Spatial = winston.get(Spatial);
         var destination:Destination = CharUtils.moveToTarget(winston,spatial.x,925,false,droll,new Point(25,25));
         destination.ignorePlatformTarget = true;
         var fsm:FSMControl = winston.get(FSMControl);
         fsm.active = true;
         fsm.setState("stand");
      }
      
      private function droll(... args) : void
      {
         Dialog(winston.get(Dialog)).sayById("droll");
      }
      
      private function useKey(keyType:String) : void
      {
         var interaction:SceneInteraction = null;
         var armory:Entity = getEntityById("armory");
         if(closeToEntity(armory) && !shellApi.checkEvent("unlocked_armory"))
         {
            if(keyType == "use_armory_key")
            {
               interaction = armory.get(SceneInteraction);
               interaction.reached.removeAll();
               interaction.reached.add(unlockArmory);
               interaction.activated = true;
            }
            else
            {
               Dialog(player.get(Dialog)).sayById("wrong_key");
            }
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("no_use");
         }
      }
      
      private function unlockArmory(player:Entity, armory:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "unlocked_04" + ".mp3");
         SceneUtil.lockInput(this);
         CharUtils.setAnim(player,PourPitcher);
         SkinUtils.setSkinPart(player,"item","dd_key",false);
         Timeline(player.get(Timeline)).handleLabel("ending",Command.create(openArmory,armory));
      }
      
      private function openArmory(armory:Entity) : void
      {
         AudioUtils.play(this,"effects/" + "fridge_door_open_01" + ".mp3");
         SkinUtils.emptySkinPart(player,"item",false);
         shellApi.completeEvent("unlocked_armory");
         Timeline(armory.get(Timeline)).gotoAndStop("open");
         ToolTipCreator.removeFromEntity(armory);
         armory.remove(SceneInteraction);
         nightVision.add(new Item());
         this.addCostumizingToOutfit();
         SceneUtil.lockInput(this,false);
      }
      
      private function closeToEntity(entity:Entity) : Boolean
      {
         var entitySpatial:Spatial = entity.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         var entityPos:Point = new Point(entitySpatial.x,entitySpatial.y);
         var playerPos:Point = new Point(playerSpatial.x,playerSpatial.y);
         if(Point.distance(entityPos,playerPos) < distanceCheck)
         {
            return true;
         }
         return false;
      }
      
      private function tallyHo() : void
      {
         CharUtils.setDirection(vanBuren,false);
         CharUtils.setAnim(vanBuren,Knock);
         Timeline(vanBuren.get(Timeline)).handleLabel("ending",sayTallyHo);
      }
      
      private function sayTallyHo() : void
      {
         AudioUtils.play(this,"effects/" + "tally_ho_01" + ".mp3");
         var dialog:Dialog = getEntityById("statue").get(Dialog);
         dialog.sayCurrent();
         dialog.complete.addOnce(tiltAlligator);
      }
      
      private function tiltAlligator(... args) : void
      {
         var alligator:Entity = getEntityById("alligator");
         setUpGatorHit(alligator);
         SceneUtil.setCameraTarget(this,alligator);
         TweenUtils.entityTo(alligator,Spatial,0.5,{"rotation":-7.5});
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(continueDialog,"taxidermist",lockPlayer())));
      }
      
      private function knockOverSpear() : void
      {
         var spear:Entity = getEntityById("spear");
         spear.add(new SceneInteraction());
         InteractionCreator.addToEntity(spear,["click"],EntityUtils.getDisplayObject(spear));
         SceneInteraction(spear.get(SceneInteraction)).reached.add(pickUpSpear);
         ToolTipCreator.addToEntity(spear);
         shellApi.completeEvent("spear_fell");
         CharUtils.setDirection(vanBuren,true);
         TweenUtils.entityTo(spear,Spatial,0.5,{
            "x":fallPositions[0],
            "y":fallPositions[1],
            "rotation":fallPositions[2],
            "ease":Quad.easeIn,
            "onComplete":Command.create(continueDialog,"oh well")
         });
      }
      
      private function continueDialog(dialogId:String, method:Function = null, lockInPut:Boolean = false) : void
      {
         var dialog:Dialog = null;
         if(method == null)
         {
            method = walkToNextPosition;
         }
         if(vanBuren)
         {
            SceneUtil.setCameraTarget(this,vanBuren);
            SceneUtil.lockInput(this,lockInPut);
            CharUtils.setDirection(vanBuren,false);
            dialog = vanBuren.get(Dialog);
            dialog.sayById(dialogId);
            dialog.complete.addOnce(method);
         }
      }
      
      private function walkToNextPosition(... args) : void
      {
         var position:Number = NaN;
         if(vanBuren == null)
         {
            return;
         }
         if(showingTrophies)
         {
            position = Number(trophyPositions[lightPosition]);
            CharUtils.moveToTarget(vanBuren,position + -75,950,true,null,new Point(25,100));
            CharUtils.moveToTarget(player,position + -75 * 2,950,true,null,new Point(25,100));
            CharacterMotionControl(player.get(CharacterMotionControl)).maxVelocityX = 300;
         }
         else
         {
            returnControls();
            position = Number(tourPositions[tourPosition]);
            CharUtils.moveToTarget(vanBuren,position,950,true,setDialog,new Point(25,100));
         }
         CharacterMotionControl(vanBuren.get(CharacterMotionControl)).maxVelocityX = 300;
      }
      
      private function setLastDialog(dialog:DialogData, entity:Entity) : void
      {
         returnControls();
         Dialog(vanBuren.get(Dialog)).complete.add(returnControls);
         setDialog(entity);
      }
      
      private function exitTrophyRoom(entity:Entity) : void
      {
         var spatial:Spatial = getEntityById("door1").get(Spatial);
         if(entity)
         {
            CharUtils.moveToTarget(entity,spatial.x,spatial.y,false,exit,new Point(100,100));
            CharacterMotionControl(entity.get(CharacterMotionControl)).maxVelocityX = 300;
            entity.remove(Sleep);
         }
      }
      
      private function exit(entity:Entity) : void
      {
         removeEntity(entity,true);
      }
      
      private function setDialog(entity:Entity) : void
      {
         Dialog(vanBuren.get(Dialog)).setCurrentById(tourDialogIds[tourPosition]);
      }
      
      private function manageTour() : void
      {
         var i:int = 0;
         var currentDialogId:String = tourDialogIds[0];
         tourPosition = 0;
         showingTrophies = false;
         for(i = 1; i <= 3; )
         {
            if(shellApi.checkEvent("tour_complete_" + i))
            {
               currentDialogId = tourDialogIds[i];
               tourPosition = i;
            }
            i++;
         }
         if(tourPosition == 0)
         {
            showingTrophies = true;
            Timeline(winston.get(Timeline)).stop();
            SkinUtils.setEyeStates(winston,"casual_still");
         }
         if(tourPosition == 1)
         {
            lightPosition = 3;
            walkToNextPosition();
            CharacterMotionControl(player.get(CharacterMotionControl)).maxVelocityX = 800;
            Dialog(winston.get(Dialog)).setCurrentById("charmed2");
         }
         if(tourPosition == 3)
         {
            tourComplete = true;
         }
         if(vanBuren != null)
         {
            Dialog(vanBuren.get(Dialog)).setCurrentById(currentDialogId);
         }
      }
      
      private function setUpElephantTrunk() : void
      {
         addSystem(new TriggerHitSystem());
         var clip:MovieClip = _hitContainer["elephantTrunk"];
         BitmapUtils.convertContainer(clip);
         var bounceEntity:Entity = getEntityById("bounce");
         var trunk:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         TimelineUtils.convertClip(clip,this,trunk,null,false);
         bounceEntity.add(new TriggerHit(trunk.get(Timeline)));
      }
      
      private function returnControls(... args) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
         CharUtils.lockControls(player,false,false);
         var spatial:Spatial = player.get(Spatial);
         MotionTarget(player.get(MotionTarget)).targetDeltaY = spatial.y;
      }
   }
}

