package game.scenes.viking.diningHall
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.Npc;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.entity.character.part.SkinPart;
   import game.components.hit.Door;
   import game.components.hit.Item;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.AnimationSlotCreator;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.FrameEvent;
   import game.data.animation.entity.character.Drink;
   import game.data.animation.entity.character.Eat;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Hammer;
   import game.data.animation.entity.character.Laugh;
   import game.data.animation.entity.character.Sing;
   import game.data.animation.entity.character.Sit;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Think;
   import game.data.animation.entity.character.Wave;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scenes.viking.VikingScene;
   import game.scenes.viking.shared.balanceGame.BalanceGameGroup;
   import game.systems.entity.AnimationLoaderSystem;
   import game.ui.hud.Hud;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class DiningHall extends VikingScene
   {
      
      private const SERVED:String = "served_";
      
      private const CANDLE:String = "candle";
      
      private const MEAT:String = "viking_meat";
      
      private const CHANDELIER:String = "chandelier";
      
      private const ENDING:String = "ending";
      
      private const LIGHT:String = "light";
      
      private const FLAME:String = "flame";
      
      private const JOKE_SETUP:String = "joke_setup";
      
      private const TRIGGER:String = "trigger";
      
      private const CHEW:String = "chew";
      
      private var _chaliceScale:Number = 1;
      
      private var _finalCup:Boolean = false;
      
      private var _firstItem:Boolean = true;
      
      private var _giantPlacated:Boolean = false;
      
      private var _chewing:Boolean = false;
      
      private var _cook:Entity = null;
      
      private var _currentUnderling:Entity = null;
      
      private var _cookTimer:TimedEvent;
      
      private var _giantTimer:TimedEvent;
      
      public function DiningHall()
      {
         super();
      }
      
      override public function destroy() : void
      {
         if(_cookTimer)
         {
            _cookTimer.stop();
            _cookTimer = null;
         }
         if(_giantTimer)
         {
            _giantTimer.stop();
            _giantTimer = null;
         }
         super.destroy();
      }
      
      override protected function addCharacters() : void
      {
         super.addCharacters();
         var characterGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         characterGroup.preloadAnimations(new <Class>[Hammer,Think,Laugh,Drink,Sing,Eat],this);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/viking/diningHall/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         if(shellApi.checkEvent("goblet_placed") && !shellApi.checkEvent("has_drink_1") && !shellApi.checkEvent("has_drink_2") && !shellApi.checkEvent("has_drink_3"))
         {
            shellApi.removeEvent("goblet_placed");
         }
         if(shellApi.checkEvent("balance_game_started"))
         {
            if(!shellApi.checkEvent("balance_game_complete"))
            {
               setupAssets();
               setupBalanceGame();
            }
            else
            {
               removeEntity(getEntityById("oliver"));
               removeEntity(getEntityById("jorge"));
               removeEntity(getEntityById("mya"));
               removeEntity(getEntityById("giant"));
               removeEntity(getEntityById("giant2"));
               sceneReady();
            }
         }
         else
         {
            sceneReady();
         }
      }
      
      private function sceneReady(... args) : void
      {
         var delay:Number = NaN;
         super.loaded();
         editEat();
         setupAssets();
         if(!shellApi.checkEvent("start_serve_drinks"))
         {
            SceneUtil.lockInput(this);
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,serveTheDrinks));
         }
         else
         {
            delay = GeomUtils.randomInRange(3,5);
            _cookTimer = new TimedEvent(delay,1,moveToCauldron);
            SceneUtil.addTimedEvent(this,_cookTimer);
         }
      }
      
      private function setupBalanceGame() : void
      {
         var balanceGame:BalanceGameGroup = this.addChildGroup(new BalanceGameGroup(_hitContainer)) as BalanceGameGroup;
         var characterGroup:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         var characters:Vector.<Entity> = characterGroup.getCharactersInScene(true);
         for each(var ent:Entity in characters)
         {
            ToolTipCreator.removeFromEntity(ent);
            ent.remove(Interaction);
            ent.remove(SceneInteraction);
            Display(ent.get(Display)).disableMouse();
         }
         removeEntity(getEntityById("doorPen"));
         removeEntity(getEntityById("doorThroneRoom"));
         var chute:Entity = getEntityById("doorRiver");
         SceneInteraction(chute.get(SceneInteraction)).reached.removeAll();
         if(_cookTimer)
         {
            _cookTimer.stop();
         }
         if(_giantTimer)
         {
            _giantTimer.stop();
         }
         var hud:Hud = super.getGroupById("hud") as Hud;
         hud.disableButton("Costumizer");
         hud.disableButton("Inventory");
         balanceGame.balanceGameGroupReady.addOnce(super.loaded);
      }
      
      public function pauseJokers() : void
      {
         EntityUtils.removeAllWordBalloons(this);
      }
      
      private function editEat() : void
      {
         var animLoaderSys:AnimationLoaderSystem = getSystem(AnimationLoaderSystem) as AnimationLoaderSystem;
         var eat:Eat = animLoaderSys.animationLibrary.getAnimation(Eat) as Eat;
         var frameEvent:FrameEvent = new FrameEvent("setPart");
         frameEvent.args = new Array("mouth","talk");
         eat.data.frames[15].addEvent(frameEvent);
         frameEvent = new FrameEvent("setPart");
         frameEvent.args = new Array("mouth","chew");
         eat.data.frames[20].addEvent(frameEvent);
      }
      
      override protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var traySpatial:Spatial = null;
         var destination:Destination = null;
         if(event == "use_goblet")
         {
            if(!shellApi.checkEvent("goblet_placed"))
            {
               if(!shellApi.checkEvent("holding_tray"))
               {
                  traySpatial = getEntityById("tray").get(Spatial);
                  SceneUtil.lockInput(this);
                  destination = CharUtils.moveToTarget(player,traySpatial.x,744,true,placeGoblet);
                  destination.ignorePlatformTarget = true;
               }
               else
               {
                  super.placeGobletOnTray();
               }
            }
         }
         if(event == "pointing")
         {
            showTheService();
         }
         super.eventTriggered(event,makeCurrent,init,removeEvent);
      }
      
      private function placeGoblet(player:Entity) : void
      {
         var display:Display = getEntityById("tray").get(Display);
         display.displayObject["inners"]["goblet"].visible = true;
         SceneUtil.lockInput(this,false);
         shellApi.completeEvent("goblet_placed");
      }
      
      private function setupAssets() : void
      {
         var chair:Entity = null;
         var clip:MovieClip = null;
         var entity:Entity = null;
         var flameSequence:BitmapSequence = null;
         var furs:Entity = null;
         var number:int = 0;
         var sceneInteraction:SceneInteraction = null;
         var sequence:BitmapSequence = null;
         var spatial:Spatial = null;
         var underling:Entity = null;
         var wrapper:* = null;
         var playerSpatial:Spatial = null;
         var underlingSpatial:Spatial = null;
         var on:Boolean = false;
         var door:Entity = null;
         var doors:Vector.<Entity> = undefined;
         clip = _hitContainer["flame1"];
         flameSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
         if(!_audioGroup)
         {
            _audioGroup = getGroupById("audioGroup") as AudioGroup;
         }
         for(number = 1; number < 4; )
         {
            DisplayUtils.convertToBitmapSprite(_hitContainer["chandelier" + number],null,PerformanceUtils.defaultBitmapQuality);
            clip = _hitContainer["flame" + number];
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id(clip.name));
            entity.add(new AudioRange(400));
            _audioGroup.addAudioToEntity(entity);
            Audio(entity.get(Audio)).playCurrentAction("trigger");
            BitmapTimelineCreator.convertToBitmapTimeline(entity,clip,true,flameSequence,PerformanceUtils.defaultBitmapQuality);
            Timeline(entity.get(Timeline)).playing = true;
            number++;
         }
         clip = _hitContainer["chair"];
         BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
         chair = EntityUtils.createSpatialEntity(this,clip);
         chair.add(new Id(clip.name)).add(new Edge(-50,-50,100,100)).add(new Npc());
         clip = _hitContainer["table"];
         BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
         var table:Entity = EntityUtils.createSpatialEntity(this,clip);
         table.add(new Id(clip.name)).add(new Edge(-50,-50,100,100)).add(new Npc());
         for(number = 1; number < 4; )
         {
            underling = getEntityById("underling_" + number);
            if(number == 1)
            {
               DisplayUtils.moveToOverUnder(Display(chair.get(Display)).displayObject,underling.get(Display).displayObject);
            }
            else
            {
               Display(underling.get(Display)).moveToBack();
               underling.remove(Npc);
            }
            SkinUtils.setEyeStates(underling,"","front",true);
            Dialog(underling.get(Dialog)).faceSpeaker = false;
            Sleep(underling.get(Sleep)).ignoreOffscreenSleep = true;
            if(number < 3 && shellApi.checkEvent("served_underling_" + number))
            {
               SkinUtils.setSkinPart(underling,"item","viking_chalice");
               Dialog(underling.get(Dialog)).setCurrentById("thanks");
            }
            else if(number == 3)
            {
               Dialog(underling.get(Dialog)).setCurrentById("thanks");
            }
            number++;
         }
         _cook = getEntityById("cook");
         Dialog(_cook.get(Dialog)).faceSpeaker = false;
         var motionControl:CharacterMotionControl = _cook.get(CharacterMotionControl);
         if(!motionControl)
         {
            motionControl = new CharacterMotionControl();
            _cook.add(motionControl);
         }
         motionControl.maxVelocityX = 300;
         furs = getEntityById("furs");
         if(furs)
         {
            Display(furs.get(Display)).moveToBack();
            furs.remove(Item);
            sceneInteraction = furs.get(SceneInteraction);
            sceneInteraction.reached.add(isGiantPlacated);
         }
         if(!shellApi.checkEvent("balance_game_complete"))
         {
            underling = getEntityById("giant");
            Sleep(underling.get(Sleep)).ignoreOffscreenSleep = true;
            underling.add(new AudioRange(500));
            _audioGroup.addAudioToEntity(underling);
            if(shellApi.checkEvent("served_giant"))
            {
               spatial = underling.get(Spatial);
               spatial.x = 1840;
               spatial.y = 650;
               SkinUtils.setSkinPart(underling,"item","viking_chalice");
               CharUtils.setAnim(underling,Sit,false,0,0,true);
               CharUtils.setDirection(underling,true);
               CharacterGroup(getGroupById("characterGroup")).removeFSM(underling);
               playerSpatial = player.get(Spatial);
               underlingSpatial = underling.get(Spatial);
               Dialog(underling.get(Dialog)).faceSpeaker = false;
               _chaliceScale = playerSpatial.scale / underlingSpatial.scale;
               _giantTimer = new TimedEvent(3,1,giantTookDrink);
               SceneUtil.addTimedEvent(this,_giantTimer);
               _giantPlacated = true;
            }
            else
            {
               CharacterGroup(getGroupById("characterGroup")).addFSM(underling);
            }
         }
         clip = _hitContainer["coals"];
         sequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
         entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new Id(clip.name));
         BitmapTimelineCreator.convertToBitmapTimeline(entity,clip,true,sequence,PerformanceUtils.defaultBitmapQuality);
         Timeline(entity.get(Timeline)).playing = true;
         clip = _hitContainer["tray"];
         if(!shellApi.checkEvent("balance_game_started"))
         {
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id(clip.name));
            ToolTipCreator.addToEntity(entity);
            InteractionCreator.addToEntity(entity,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.minTargetDelta = new Point(50,100);
            sceneInteraction.offsetY = 100;
            entity.add(sceneInteraction);
            on = shellApi.checkEvent("holding_tray") ? false : true;
            toggleTray(on);
            doors = new <Entity>[getEntityById("doorRiver"),getEntityById("doorPen")];
            for each(door in doors)
            {
               sceneInteraction = door.get(SceneInteraction);
               sceneInteraction.reached.removeAll();
               sceneInteraction.reached.add(checkDoor);
            }
         }
         else
         {
            _hitContainer.removeChild(clip);
         }
      }
      
      private function checkDoor(player:Entity, doorEntity:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         var door:Door = doorEntity.get(Door);
         if(!shellApi.checkEvent("holding_tray"))
         {
            door.open = true;
         }
         else if(doorEntity.get(Id).id == "doorPen")
         {
            SceneUtil.lockInput(this);
            dialog.sayById("leave_tray");
            dialog.complete.add(gotoPen);
         }
         else
         {
            dialog.sayById("sneaky");
         }
      }
      
      private function gotoPen(dialogData:DialogData) : void
      {
         shellApi.removeEvent("holding_tray");
         shellApi.removeEvent("has_drink_1");
         shellApi.removeEvent("has_drink_2");
         shellApi.removeEvent("has_drink_3");
         shellApi.removeEvent("goblet_placed");
         var door:Door = getEntityById("doorPen").get(Door);
         door.open = true;
      }
      
      private function vikingJoke() : Entity
      {
         var underlingNumber:int = GeomUtils.randomInRange(1,3);
         var underling:Entity = getEntityById("underling_" + underlingNumber);
         var dialog:Dialog = underling.get(Dialog);
         dialog.sayById("joke_setup");
         dialog.complete.addOnce(awaitResponse);
         var underling3:Entity = getEntityById("underling_3");
         var spatial:Spatial = underling3.get(Spatial);
         if(underlingNumber == 1)
         {
            spatial.x = 2825;
            CharUtils.setDirection(underling3,false);
         }
         else if(underlingNumber == 2)
         {
            spatial.x = 2875;
            CharUtils.setDirection(underling3,true);
         }
         return underling;
      }
      
      private function awaitResponse(dialogData:DialogData) : void
      {
         var underling:Entity = getEntityById(dialogData.entityID);
         var dialog:Dialog = underling.get(Dialog);
         dialog.complete.addOnce(laughItUp);
      }
      
      private function laughItUp(dialogData:DialogData) : void
      {
         var id:Id = null;
         var timeline:Timeline = null;
         var underling:Entity = null;
         var joint:String = null;
         var rigAnim:RigAnimation = null;
         var animationSlot:Entity = null;
         var itemPart:SkinPart = null;
         var underlings:Vector.<Entity> = new <Entity>[getEntityById("underling_1"),getEntityById("underling_2"),getEntityById("underling_3")];
         var joints:Vector.<String> = new <String>["arm2","arm1","hand2","hand1","neck"];
         for each(underling in underlings)
         {
            id = underling.get(Id);
            rigAnim = CharUtils.getRigAnim(underling,2);
            if(rigAnim == null)
            {
               animationSlot = AnimationSlotCreator.create(underling);
               rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
            }
            for each(joint in joints)
            {
               rigAnim.addParts(joint);
            }
            if(id.id != dialogData.entityID)
            {
               rigAnim.next = Laugh;
            }
            else
            {
               itemPart = SkinUtils.getSkinPartEntity(underling,"item").get(SkinPart);
               if(itemPart.value == "viking_chalice")
               {
                  rigAnim.next = Drink;
               }
            }
            timeline = underling.get(Timeline);
            timeline.handleLabel("ending",Command.create(setSit,underling));
         }
         if(!shellApi.checkEvent("start_serve_drinks"))
         {
            shellApi.triggerEvent("start_serve_drinks",true);
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,finishServerInstructions));
         }
      }
      
      private function setSit(underling:Entity) : void
      {
         CharUtils.setAnim(underling,Sit);
      }
      
      private function moveToCauldron() : void
      {
         CharUtils.moveToTarget(_cook,860,744,true,stirCauldron);
      }
      
      private function stirCauldron(cook:Entity) : void
      {
         CharUtils.setAnim(_cook,Think,false,120);
         Timeline(_cook.get(Timeline)).handleLabel("ending",endStir);
      }
      
      private function endStir() : void
      {
         var delay:Number = GeomUtils.randomInRange(5,25);
         _cookTimer = new TimedEvent(delay,1,moveToMeat);
         SceneUtil.addTimedEvent(this,_cookTimer);
      }
      
      private function moveToMeat() : void
      {
         CharUtils.moveToTarget(_cook,1050,744,true,chopMeat);
      }
      
      private function chopMeat(cook:Entity) : void
      {
         CharUtils.setAnim(_cook,Hammer,false,120);
         Timeline(_cook.get(Timeline)).handleLabel("ending",endChop);
      }
      
      private function endChop() : void
      {
         var delay:Number = GeomUtils.randomInRange(10,50);
         _cookTimer = new TimedEvent(delay,1,moveToCauldron);
         SceneUtil.addTimedEvent(this,_cookTimer);
      }
      
      private function isGiantPlacated(player:Entity, furs:Entity) : void
      {
         var dialog:Dialog = null;
         if(!_giantPlacated)
         {
            dialog = getEntityById("giant").get(Dialog);
            dialog.sayById("myFurs");
         }
         else
         {
            removeEntity(getEntityById("furs"));
            shellApi.getItem("furs",null,true);
         }
      }
      
      private function serveTheDrinks() : void
      {
         var motionControl:CharacterMotionControl = player.get(CharacterMotionControl);
         motionControl.maxVelocityX = 300;
         var cook:Entity = getEntityById("cook");
         var timeline:Timeline = cook.get(Timeline);
         SceneUtil.setCameraTarget(this,cook);
         CharUtils.setAnim(cook,Grief);
         timeline.handleLabel("ending",meetTheChef);
      }
      
      private function meetTheChef() : void
      {
         SceneUtil.setCameraTarget(this,player);
         CharUtils.moveToTarget(player,855,744,true,beTheServer);
      }
      
      private function beTheServer(player:Entity) : void
      {
         var motionControl:CharacterMotionControl = player.get(CharacterMotionControl);
         motionControl.maxVelocityX = 800;
         var cook:Entity = getEntityById("cook");
         var dialog:Dialog = cook.get(Dialog);
         dialog.sayById("youThere");
         CharUtils.setDirection(_cook,false);
      }
      
      private function showTheService() : void
      {
         CharUtils.setDirection(_cook,true);
         CharUtils.setAnim(_cook,Wave);
         var timeline:Timeline = _cook.get(Timeline);
         timeline.handleLabel("ending",panToVikings);
      }
      
      private function panToVikings() : void
      {
         SceneUtil.setCameraTarget(this,getEntityById("underling_" + 3),false,0.02);
         var underling:Entity = vikingJoke();
      }
      
      private function finishServerInstructions() : void
      {
         SceneUtil.setCameraTarget(this,player,false,0.02);
         CharUtils.setDirection(_cook,false);
         var dialog:Dialog = getEntityById("cook").get(Dialog);
         dialog.sayById("serveNow");
         dialog.complete.addOnce(agreeToServe);
      }
      
      private function agreeToServe(dialogData:DialogData) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player,false,0.2);
         var delay:Number = GeomUtils.randomInRange(3,5);
         _cookTimer = new TimedEvent(delay,1,moveToCauldron);
         SceneUtil.addTimedEvent(this,_cookTimer);
      }
      
      private function toggleTray(on:Boolean = true) : void
      {
         var sceneInteraction:SceneInteraction = null;
         var clip:MovieClip = null;
         var tray:Entity = getEntityById("tray");
         var display:Display = tray.get(Display);
         if(shellApi.checkEvent("thorlak_framed") && shellApi.checkEvent("served_underling_1") && shellApi.checkEvent("served_underling_2") && shellApi.checkEvent("served_giant"))
         {
            display.displayObject["inners"].alpha = 1;
            clip = display.displayObject as MovieClip;
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            ToolTipCreator.removeFromEntity(tray);
            tray.remove(Interaction);
            tray.remove(SceneInteraction);
         }
         else if(on)
         {
            sceneInteraction = tray.get(SceneInteraction);
            sceneInteraction.reached.removeAll();
            sceneInteraction.reached.addOnce(pickUpTray);
            display.displayObject["inners"].alpha = 1;
            display.displayObject["inners"]["goblet"].visible = shellApi.checkEvent("goblet_placed");
         }
         else
         {
            sceneInteraction = tray.get(SceneInteraction);
            sceneInteraction.reached.removeAll();
            sceneInteraction.reached.addOnce(putDownTray);
            display.displayObject["inners"].alpha = 0;
         }
         if(!shellApi.checkItemEvent("goblet",true))
         {
            display.displayObject["inners"]["goblet"].visible = false;
         }
      }
      
      private function pickUpTray(player:Entity, tray:Entity) : void
      {
         var number:int = 0;
         super.equipTray();
         shellApi.completeEvent("holding_tray");
         for(number = 1; number < 4; )
         {
            shellApi.completeEvent("has_drink_" + number);
            number++;
         }
         toggleTray(false);
         AudioUtils.play(this,"effects/metal_shake_02.mp3");
      }
      
      private function putDownTray(player:Entity, tray:Entity) : void
      {
         var number:int = 0;
         super.hideGobletTray(false);
         shellApi.removeEvent("holding_tray");
         for(number = 1; number < 4; )
         {
            shellApi.removeEvent("has_drink_" + number);
            number++;
         }
         toggleTray(true);
         AudioUtils.play(this,"effects/metal_shake_02.mp3");
      }
      
      override protected function adjustTraySize(itemPart:SkinPart) : void
      {
         var underling:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var number:int = 0;
         super.adjustTraySize(itemPart);
         for(number = 1; number < 4; )
         {
            underling = getEntityById("underling_" + number);
            sceneInteraction = underling.get(SceneInteraction);
            sceneInteraction.reached.add(approachViking);
            number++;
         }
         underling = getEntityById("giant");
         if(!shellApi.checkEvent("served_giant"))
         {
            sceneInteraction = underling.get(SceneInteraction);
            sceneInteraction.reached.add(approachViking);
            Dialog(underling.get(Dialog)).faceSpeaker = false;
         }
      }
      
      override protected function approachViking(player:Entity, viking:Entity) : void
      {
         var spatial:Spatial = null;
         var playerSpatial:Spatial = null;
         var dialog:Dialog = null;
         var id:Id = viking.get(Id);
         var item:SkinPart = SkinUtils.getSkinPartEntity(getEntityById("giant"),"item").get(SkinPart);
         var item2:SkinPart = SkinUtils.getSkinPartEntity(getEntityById("giant"),"item2").get(SkinPart);
         if(shellApi.checkEvent("holding_tray") && (id.id != "giant" || id.id == "giant" && item.value != "viking_chalice" && item2.value != "viking_chalice"))
         {
            spatial = viking.get(Spatial);
            playerSpatial = player.get(Spatial);
            if(playerSpatial.x < spatial.x && spatial.scaleX > 0)
            {
               CharUtils.moveToTarget(player,spatial.x - 100,spatial.y,false,Command.create(giveDrink,viking),new Point(30,100));
            }
            else if(playerSpatial.x > spatial.x && spatial.scaleX > 0)
            {
               CharUtils.moveToTarget(player,spatial.x - 100,spatial.y,false,Command.create(faceViking,viking),new Point(30,100));
            }
            else
            {
               CharUtils.moveToTarget(player,spatial.x + 100,spatial.y,false,Command.create(giveDrink,viking),new Point(30,100));
            }
         }
         else
         {
            dialog = viking.get(Dialog);
            dialog.sayById("thanks");
         }
      }
      
      private function faceViking(player:Entity, viking:Entity) : void
      {
         var spatial:Spatial = viking.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         if(playerSpatial.x < spatial.x)
         {
            CharUtils.setDirection(player,true);
         }
         else
         {
            CharUtils.setDirection(player,false);
         }
         giveDrink(player,viking);
      }
      
      override protected function giveDrink(player:Entity, underling:Entity) : Boolean
      {
         if(!super.giveDrink(player,underling))
         {
            super.approachViking(player,underling);
         }
         return true;
      }
      
      override protected function hideGobletTray(didNotHandDrink:Boolean = true) : void
      {
         super.hideGobletTray();
         toggleTray(true);
      }
      
      override protected function underlingHasDrink(itemPart:SkinPart) : Entity
      {
         var chalice:Entity = null;
         var spatial:Spatial = null;
         var underling:Entity = super.underlingHasDrink(itemPart);
         var id:Id = underling.get(Id);
         var dialog:Dialog = underling.get(Dialog);
         var item:SkinPart = SkinUtils.getSkinPartEntity(getEntityById("giant"),"item").get(SkinPart);
         var item2:SkinPart = SkinUtils.getSkinPartEntity(getEntityById("giant"),"item2").get(SkinPart);
         if(id.id == "giant" && !shellApi.checkEvent("served_giant"))
         {
            dialog.sayById("finally");
            dialog.complete.addOnce(giantMovesToChair);
            chalice = CharUtils.getPart(underling,"item");
            spatial = chalice.get(Spatial);
            _chaliceScale = spatial.scale;
            CharUtils.setAnim(underling,Stand,false,0,0,true);
         }
         else
         {
            SceneUtil.lockInput(this,false);
            dialog.sayById("thanks");
            dialog.allowOverwrite = true;
         }
         shellApi.triggerEvent("served_" + id.id,true);
         _givingDrink = false;
         if(shellApi.checkEvent("served_giant") && shellApi.checkEvent("served_underling_1") && shellApi.checkEvent("served_underling_2") && shellApi.checkEvent("thorlak_framed"))
         {
            shellApi.removeEvent("holding_tray");
            super.hideGobletTray(false);
         }
         var on:Boolean = shellApi.checkEvent("holding_tray") ? false : true;
         toggleTray(on);
         return underling;
      }
      
      private function giantMovesToChair(dialogData:DialogData) : void
      {
         CharUtils.moveToTarget(getEntityById("giant"),1840,730,true,giantSitsDown);
      }
      
      private function giantSitsDown(giant:Entity) : void
      {
         CharUtils.setAnim(giant,Sit,false);
         CharUtils.setDirection(giant,true);
         CharacterGroup(getGroupById("characterGroup")).removeFSM(giant);
         Spatial(giant.get(Spatial)).y = Spatial(giant.get(Spatial)).y - 40;
         takeASwig();
         SceneUtil.lockInput(this,false);
         _giantPlacated = true;
      }
      
      private function takeASwig() : void
      {
         var animationSlot:Entity = null;
         var giant:Entity = getEntityById("giant");
         var animControl:AnimationControl = giant.get(AnimationControl);
         var rigAnim:RigAnimation = CharUtils.getRigAnim(giant,animControl.numSlots - 1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(giant);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = Drink;
         rigAnim.addParts("hand1","neck");
         var timeline:Timeline = CharUtils.getTimeline(giant,animControl.numSlots - 1);
         timeline.handleLabel("ending",giantTookDrink);
         Audio(giant.get(Audio)).stopActionAudio("chew");
         Audio(giant.get(Audio)).playCurrentAction("drink");
      }
      
      private function giantTookDrink() : void
      {
         _chewing = false;
         SkinUtils.setSkinPart(getEntityById("giant"),"item","viking_meat",true,switchItemHands);
         SkinUtils.setSkinPart(getEntityById("giant"),"item2","viking_chalice",true,switchItemHands);
      }
      
      private function switchItemHands(itemPart:SkinPart) : void
      {
         var meat:Entity = null;
         var chalice:Entity = null;
         var delay:Number = NaN;
         var handler:Function = null;
         var giant:Entity = getEntityById("giant");
         if(itemPart.value == "viking_meat")
         {
            meat = SkinUtils.getSkinPartEntity(giant,itemPart.id);
            Spatial(meat.get(Spatial)).scale = 1;
         }
         else if(itemPart.value == "viking_chalice")
         {
            chalice = SkinUtils.getSkinPartEntity(giant,itemPart.id);
            Spatial(chalice.get(Spatial)).scale = _chaliceScale;
         }
         if(_firstItem)
         {
            _firstItem = false;
            delay = GeomUtils.randomInRange(3,5);
            handler = takeABite;
            if(_chewing)
            {
               delay = GeomUtils.randomInRange(20,25);
               handler = takeASwig;
               SkinUtils.setSkinPart(getEntityById("giant"),"mouth","chew",false);
               Audio(getEntityById("giant").get(Audio)).playCurrentAction("chew");
            }
            _giantTimer = new TimedEvent(delay,1,handler);
            SceneUtil.addTimedEvent(this,_giantTimer);
         }
         else
         {
            _firstItem = true;
         }
      }
      
      private function takeABite() : void
      {
         var animationSlot:Entity = null;
         var giant:Entity = getEntityById("giant");
         var animControl:AnimationControl = giant.get(AnimationControl);
         var rigAnim:RigAnimation = CharUtils.getRigAnim(giant,animControl.numSlots - 2);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(giant);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = Eat;
         rigAnim.addParts("neck");
         rigAnim = CharUtils.getRigAnim(giant,animControl.numSlots - 1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(giant);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         rigAnim.next = Sing;
         rigAnim.addParts("hand1");
         var timeline:Timeline = CharUtils.getTimeline(giant,animControl.numSlots - 1);
         timeline.handleLabel("ending",giantTookBite);
         Audio(giant.get(Audio)).playCurrentAction("eat");
      }
      
      private function giantTookBite() : void
      {
         _chewing = true;
         SkinUtils.setSkinPart(getEntityById("giant"),"item2","viking_meat",true,switchItemHands);
         SkinUtils.setSkinPart(getEntityById("giant"),"item","viking_chalice",true,switchItemHands);
      }
   }
}

