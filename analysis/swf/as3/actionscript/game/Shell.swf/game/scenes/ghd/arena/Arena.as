package game.scenes.ghd.arena
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.SpatialOffset;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.Zone;
   import game.components.motion.Edge;
   import game.components.motion.Proximity;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.FrameEvent;
   import game.data.animation.entity.character.Crowbar;
   import game.data.animation.entity.character.Stomp;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.CharacterGroup;
   import game.scenes.ghd.GalacticHotDogScene;
   import game.systems.entity.AnimationLoaderSystem;
   import game.systems.motion.ProximitySystem;
   import game.systems.timeline.TimelineVariableSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class Arena extends GalacticHotDogScene
   {
      
      private var chef:Entity;
      
      private var dagger:Entity;
      
      private var jack0:Entity;
      
      private var jack1:Entity;
      
      private var chemStand:Entity;
      
      private var barrel:Entity;
      
      private var radio:Entity;
      
      private var guardsDistracted:Boolean = false;
      
      private var charGroup:CharacterGroup;
      
      private var guardTimer:TimedEvent;
      
      private var radioIdle:Boolean = true;
      
      private var radioTimer:TimedEvent;
      
      private var _animationLoader:AnimationLoaderSystem;
      
      private var _characterGroup:CharacterGroup;
      
      private var spatula:Entity;
      
      private const SPATULA:String = "ghd_spatula";
      
      private const RADIO:String = "effects/microphone_feedback_01.mp3";
      
      private const POP:String = "effects/big_pop_01.mp3";
      
      private const PRY:String = "effects/pry_lid_01.mp3";
      
      public function Arena()
      {
         super();
      }
      
      override protected function addCharacters() : void
      {
         super.addCharacters();
         _characterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         _characterGroup.preloadAnimations(new <Class>[Crowbar],this);
         _animationLoader = super.getSystem(AnimationLoaderSystem) as AnimationLoaderSystem;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/arena/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function destroy() : void
      {
         if(guardTimer)
         {
            guardTimer.stop();
            guardTimer = null;
         }
         if(radioTimer)
         {
            radioTimer.stop();
            radioTimer = null;
         }
         super.destroy();
      }
      
      override public function loaded() : void
      {
         addSystem(new TimelineVariableSystem());
         switchInSpoon();
         super.loaded();
         shellApi.eventTriggered.add(handleEventTriggered);
         charGroup = getGroupById("characterGroup") as CharacterGroup;
         setupNpcs();
         setupNukeCart();
         correctAlienDialogPositioning();
         runQueenDialog();
      }
      
      private function runQueenDialog() : void
      {
         var queen:Entity = getEntityById("queen");
         if(!shellApi.checkEvent("saw_queen"))
         {
            SceneUtil.lockInput(this,true);
            SceneUtil.setCameraTarget(this,queen);
            SceneUtil.addTimedEvent(this,new TimedEvent(1.2,1,Command.create(queen.get(Dialog).sayById,"evil")));
         }
         else
         {
            removeEntity(queen);
         }
         if(shellApi.checkEvent("cooked_dog"))
         {
            removeEntity(dagger);
         }
      }
      
      private function switchInSpoon() : void
      {
         var number:int = 0;
         var crowbarAnimation:Crowbar = _animationLoader.animationLibrary.getAnimation(Crowbar) as Crowbar;
         while(crowbarAnimation.data.frames[0].events.length > 0)
         {
            crowbarAnimation.data.frames[0].events.pop();
         }
         var frameEvents:Vector.<FrameEvent> = new <FrameEvent>[new FrameEvent("setPart","eyeState","casual")];
         for(number = 0; number < frameEvents.length; )
         {
            crowbarAnimation.data.frames[0].events.push(frameEvents[number]);
            number++;
         }
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         setupRadio();
         setupFloatingStands();
         super.addCharacterDialog(container);
      }
      
      private function setupNpcs() : void
      {
         dagger = getEntityById("dagger");
         var sleep:Sleep = dagger.get(Sleep);
         if(sleep)
         {
            sleep.ignoreOffscreenSleep = true;
         }
         jack0 = getEntityById("jack0");
         charGroup.addFSM(jack0);
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(jack0));
         CharacterMotionControl(jack0.get(CharacterMotionControl)).maxVelocityX = 500;
         Character(jack0.get(Character)).costumizable = false;
         sleep = jack0.get(Sleep);
         if(sleep)
         {
            sleep.ignoreOffscreenSleep = true;
         }
         jack1 = getEntityById("jack1");
         charGroup.addFSM(jack1);
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(jack1));
         CharacterMotionControl(jack1.get(CharacterMotionControl)).maxVelocityX = 500;
         Character(jack1.get(Character)).costumizable = false;
         sleep = jack1.get(Sleep);
         if(sleep)
         {
            sleep.ignoreOffscreenSleep = true;
         }
         Character(getEntityById("alien3").get(Character)).costumizable = false;
      }
      
      private function setupNukeCart() : void
      {
         var TL:BitmapSequence = null;
         var cartZone:Entity = null;
         var zone:Zone = null;
         var clip:MovieClip = _hitContainer["chems"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            TL = BitmapTimelineCreator.createSequence(clip["barrel"]);
         }
         chemStand = EntityUtils.createMovingEntity(this,clip,_hitContainer);
         MotionUtils.addWaveMotion(chemStand,new WaveMotionData("y",6,0.03,"cos"),this);
         var inter:Interaction = InteractionCreator.addToEntity(chemStand,["click"]);
         inter.click.add(cartDialog);
         ToolTipCreator.addToEntity(chemStand,"click",null,new Point(150,-40));
         var plat:Entity = getEntityById("chemsPlat");
         plat.get(Display).visible = false;
         plat.add(chemStand.get(SpatialAddition));
         if(TL)
         {
            barrel = BitmapTimelineCreator.convertToBitmapTimeline(barrel,clip["barrel"],true,TL,PerformanceUtils.defaultBitmapQuality);
            addEntity(barrel);
         }
         else
         {
            barrel = EntityUtils.createMovingTimelineEntity(this,clip["barrel"],clip);
         }
         if(shellApi.checkEvent("broke_nuke_cart"))
         {
            if(shellApi.checkEvent("got_nuclear_pellet"))
            {
               Timeline(barrel.get(Timeline)).gotoAndStop("removedPellet");
            }
            else
            {
               Timeline(barrel.get(Timeline)).gotoAndStop("end");
               if(chemStand.has(SpatialOffset))
               {
                  SpatialOffset(chemStand.get(SpatialOffset)).x = 135;
               }
            }
            removeEntity(jack0);
            removeEntity(jack1);
         }
         else
         {
            cartZone = getEntityById("zone0");
            zone = cartZone.get(Zone);
            zone.entered.add(catchPlayer);
         }
      }
      
      private function correctAlienDialogPositioning() : void
      {
         var alien:Entity = getEntityById("alien3");
         var dialog:Dialog = alien.get(Dialog);
         dialog.dialogPositionPercents = new Point(0,0.7);
      }
      
      private function cantTouch(... p) : void
      {
         Dialog(player.get(Dialog)).sayById("nuke");
      }
      
      private function cartDialog(... p) : void
      {
         if(!shellApi.checkEvent("broke_nuke_cart") && !shellApi.checkHasItem("fuel_cell"))
         {
            Dialog(player.get(Dialog)).sayById("spoon");
         }
         else if(!shellApi.checkEvent("broke_nuke_cart") && shellApi.checkHasItem("fuel_cell"))
         {
            Dialog(player.get(Dialog)).sayById("spoon2");
         }
         else if(!shellApi.checkEvent("got_nuclear_pellet"))
         {
            Dialog(player.get(Dialog)).sayById("nuke");
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("thereIsNoSpoon");
         }
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "use_giant_spatula")
         {
            positionForSpatula();
         }
         else if(event == "use_fuel_cell")
         {
            if(shellApi.checkEvent("broke_nuke_cart") && !shellApi.checkEvent("got_nuclear_pellet"))
            {
               moveToPellet();
            }
            else
            {
               shellApi.triggerEvent("no_use_full_fuel_cell");
            }
         }
         else if(event == "guards_distracted")
         {
            if(!guardsDistracted && !shellApi.checkEvent("broke_nuke_cart"))
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(0.3,1,Command.create(SceneUtil.setCameraTarget,this,jack0)));
               lock();
               Dialog(jack0.get(Dialog)).sayById("radio0");
               Dialog(jack1.get(Dialog)).complete.addOnce(Command.create(moveGuardsToRadio,guardReachedRadio));
            }
         }
         else if(event == "use_seed_pod")
         {
            giveIngredient("seed_pod");
         }
         else if(event == "use_fruit")
         {
            giveIngredient("fruit");
         }
         else if(event == "see_queen")
         {
            queenLeaves();
         }
      }
      
      private function queenLeaves() : void
      {
         var queen:Entity = getEntityById("queen");
         if(queen)
         {
            SceneUtil.setCameraTarget(this,player);
            CharUtils.moveToTarget(queen,1000,1300,false,removeQueen,new Point(100,100));
         }
      }
      
      private function removeQueen(queen:Entity) : void
      {
         removeEntity(queen);
         unlock();
         shellApi.completeEvent("saw_queen");
      }
      
      private function giveIngredient(ingredient:String) : void
      {
         CharUtils.moveToTarget(player,chef.get(Spatial).x,chef.get(Spatial).y + 120,false,Command.create(handItem,ingredient),new Point(30,200));
      }
      
      private function handItem(junk:*, ingredient:String) : void
      {
         Dialog(chef.get(Dialog)).sayById(ingredient);
      }
      
      private function moveToPellet() : void
      {
         var targ:Point = new Point(_hitContainer["nav2"].x,_hitContainer["nav2"].y);
         CharUtils.moveToTarget(player,targ.x,targ.y,false,getPellet,new Point(30,100));
      }
      
      private function getPellet(... p) : void
      {
         shellApi.completeEvent("got_nuclear_pellet");
         shellApi.showItem("fuel_cell",null);
         Timeline(barrel.get(Timeline)).gotoAndStop("removedPellet");
         unlock();
      }
      
      private function setupRadio() : void
      {
         var clip:MovieClip = _hitContainer["radio"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            radio = BitmapTimelineCreator.convertToBitmapTimeline(radio,clip,true,null,PerformanceUtils.defaultBitmapQuality);
            addEntity(radio);
         }
         else
         {
            radio = EntityUtils.createMovingTimelineEntity(this,clip);
         }
         var dialog:Dialog = new Dialog();
         dialog.faceSpeaker = false;
         dialog.dialogPositionPercents = new Point(-1,6.2);
         dialog.start.add(Command.create(runTalk,radio));
         dialog.complete.add(Command.create(runIdle,radio));
         dialog.balloonPath = "ui/elements/wordBalloonRadio.swf";
         radio.add(dialog);
         radio.add(new Id("radio"));
         radio.add(new Edge(50,50,50,50));
         var character:Character = new Character();
         character.costumizable = false;
         radio.add(character);
         InteractionCreator.addToEntity(radio,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.autoSwitchOffsets = false;
         sceneInteraction.offsetDirection = true;
         sceneInteraction.offsetX = 5;
         sceneInteraction.offsetY = 180;
         ToolTipCreator.addToEntity(radio,"click",null,new Point(35,0));
         sceneInteraction.reached.removeAll();
         sceneInteraction.reached.add(useRadio);
         radio.add(sceneInteraction);
         radioTimer = SceneUtil.addTimedEvent(this,new TimedEvent(8,1,Command.create(startRadioDialog,dialog)),"radioTimer");
      }
      
      private function startRadioDialog(dialog:Dialog) : void
      {
         var randComment:int = 0;
         if(radioIdle)
         {
            randComment = GeomUtils.randomInt(0,4);
            dialog.sayById("comment" + randComment);
            dialog.complete.addOnce(delayNextRadioTalk);
            AudioUtils.playSoundFromEntity(radio,"effects/microphone_feedback_01.mp3",700,0.5,1.5);
         }
      }
      
      private function delayNextRadioTalk(... p) : void
      {
         var randDelay:Number = GeomUtils.randomInRange(7,10);
         radioTimer = SceneUtil.addTimedEvent(this,new TimedEvent(randDelay,1,Command.create(startRadioDialog,radio.get(Dialog))),"radioTimer");
      }
      
      private function useRadio(... p) : void
      {
         var RDialog:Dialog = null;
         var PDialog:Dialog = player.get(Dialog);
         if(!guardsDistracted && !PDialog.speaking)
         {
            EntityUtils.removeAllWordBalloons(this,radio);
            EntityUtils.removeAllWordBalloons(this,jack0);
            EntityUtils.removeAllWordBalloons(this,jack1);
            radioIdle = false;
            runIdle(null,radio);
            RDialog = radio.get(Dialog);
            RDialog.complete.addOnce(resumeIdleRadio);
            PDialog.sayById("loudspeaker");
            PDialog.complete.addOnce(Command.create(radioOptions,PDialog,RDialog));
         }
      }
      
      private function radioOptions(d:*, PDialog:Dialog, RDialog:Dialog) : void
      {
         RDialog.sayById("heyRadio");
         if(!shellApi.checkEvent("broke_nuke_cart"))
         {
            PDialog.start.addOnce(Command.create(radioLock));
         }
      }
      
      private function radioLock(data:DialogData) : void
      {
         if(data.id.substr(0,"heyRadio".length) == "heyRadio")
         {
            lock();
            AudioUtils.playSoundFromEntity(radio,"effects/microphone_feedback_01.mp3",700,0.5,1.5);
         }
      }
      
      private function resumeIdleRadio(... p) : void
      {
         radioIdle = true;
         delayNextRadioTalk();
      }
      
      private function runIdle(junk:*, char:Entity) : void
      {
         var timeline:Timeline = char.get(Timeline);
         timeline.gotoAndPlay("idle");
      }
      
      private function runTalk(junk:*, char:Entity) : void
      {
         var timeline:Timeline = char.get(Timeline);
         timeline.gotoAndPlay("talk");
      }
      
      private function moveGuardsToRadio(junk:*, reached:Function) : void
      {
         CharUtils.moveToTarget(jack0,2250,jack0.get(Spatial).y,false);
         CharUtils.moveToTarget(jack1,2520,jack1.get(Spatial).y,false,reached);
      }
      
      private function moveGuardsToBarrel(reached:Function) : void
      {
         CharUtils.moveToTarget(jack0,600,jack0.get(Spatial).y,false);
         CharUtils.moveToTarget(jack1,450,jack1.get(Spatial).y,false,reached);
      }
      
      private function guardReachedRadio(... p) : void
      {
         guardsDistracted = true;
         CharUtils.setAnim(jack1,Stomp);
         SceneUtil.setCameraTarget(this,player);
         Dialog(jack1.get(Dialog)).sayById("radio2");
         Dialog(jack1.get(Dialog)).complete.addOnce(moveBackRadio);
         Dialog(jack0.get(Dialog)).complete.addOnce(checkReturn);
      }
      
      private function moveBackRadio(... p) : void
      {
         CharUtils.moveToTarget(player,2000,1300,true,unlock);
      }
      
      private function checkReturn(... p) : void
      {
         Dialog(jack1.get(Dialog)).complete.addOnce(delayReturn);
      }
      
      private function delayReturn(... p) : void
      {
         if(guardTimer)
         {
            guardTimer.stop();
            guardTimer = null;
         }
         guardTimer = SceneUtil.addTimedEvent(this,new TimedEvent(15,1,guardsReturn),"guardTimer");
      }
      
      private function guardsReturn(... p) : void
      {
         EntityUtils.removeAllWordBalloons(this);
         moveGuardsToBarrel(checkBarrels);
      }
      
      private function checkBarrels(... p) : void
      {
         if(shellApi.checkEvent("broke_nuke_cart"))
         {
            Dialog(jack0.get(Dialog)).complete.removeAll();
            Dialog(jack1.get(Dialog)).complete.removeAll();
            Dialog(jack0.get(Dialog)).sayById("leave");
            Dialog(jack1.get(Dialog)).complete.addOnce(guardsLeave);
         }
         else if(EntityUtils.getPosition(player).x < 600)
         {
            guardsDistracted = false;
            catchPlayer("","player");
         }
         else
         {
            guardsDistracted = false;
            CharUtils.setDirection(jack0,true);
            CharUtils.setDirection(jack1,true);
         }
      }
      
      private function guardsLeave(... p) : void
      {
         CharUtils.moveToTarget(jack0,-100,jack0.get(Spatial).y,false);
         CharUtils.moveToTarget(jack1,-100,jack1.get(Spatial).y,false);
         EntityUtils.removeAllWordBalloons(this,jack0);
         EntityUtils.removeAllWordBalloons(this,jack1);
         SceneUtil.lockInput(this,false,false);
      }
      
      private function positionForSpatula(... p) : void
      {
         var targ:Point = null;
         if(!shellApi.checkEvent("broke_nuke_cart"))
         {
            SceneUtil.lockInput(this);
            targ = new Point(_hitContainer["nav"].x,_hitContainer["nav"].y);
            CharUtils.moveToTarget(player,targ.x,targ.y,false,attemptSpatulaUse,new Point(20,30));
         }
         else
         {
            shellApi.triggerEvent("no_use_giant_spatula");
         }
      }
      
      private function attemptSpatulaUse(... p) : void
      {
         if(guardsDistracted)
         {
            breakNukeCart();
         }
         else
         {
            catchPlayer("","player");
         }
      }
      
      private function catchPlayer(z:String = "", p:String = "") : void
      {
         if(!guardsDistracted && p == "player")
         {
            lock();
            if(Dialog(jack0.get(Dialog)).speaking)
            {
               EntityUtils.removeAllWordBalloons(this,jack0);
            }
            Dialog(jack0.get(Dialog)).sayById("back");
            Dialog(jack1.get(Dialog)).complete.addOnce(moveBack);
         }
      }
      
      private function moveBack(... p) : void
      {
         CharUtils.moveToTarget(player,900,1300,true,unlock,new Point(30,500)).ignorePlatformTarget = true;
      }
      
      private function breakNukeCart(... p) : void
      {
         SkinUtils.setSkinPart(player,"item","ghd_spatula",true,pryOpenSetPart);
      }
      
      private function pryOpenSetPart(... p) : void
      {
         SkinUtils.setSkinPart(player,"item","ghd_spatula",true,pryOpen);
      }
      
      private function pryOpen(... p) : void
      {
         var barrelTl:Timeline = Timeline(barrel.get(Timeline));
         var playerTl:Timeline = Timeline(player.get(Timeline));
         EntityUtils.position(player,380,EntityUtils.getPosition(chemStand).y - 20);
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,Crowbar);
         playerTl.handleLabel("trigger",Command.create(barrelTl.gotoAndPlay,"tip"));
         playerTl.handleLabel("trigger",Command.create(AudioUtils.playSoundFromEntity,chemStand,"effects/big_pop_01.mp3",700,0.5,1.5));
         playerTl.handleLabel("ending",regainControl);
         if(guardTimer && guardTimer.running)
         {
            guardTimer.stop();
            guardTimer = null;
            barrelTl.handleLabel("end",guardsReturn);
         }
         shellApi.triggerEvent("broke_nuke_cart",true);
         AudioUtils.playSoundFromEntity(chemStand,"effects/pry_lid_01.mp3",700,0.5,1.5);
      }
      
      private function regainControl() : void
      {
         SceneUtil.lockInput(this,false);
         SkinUtils.setSkinPart(player,"item","empty",true);
      }
      
      private function setupFloatingStands() : void
      {
         var stand:Entity = null;
         var plat:Entity = null;
         var clip:MovieClip = null;
         var i:int = 0;
         var rateOffset:Number = 0;
         for(i = 0; i < 4; )
         {
            rateOffset = 0.04 + i / 100;
            clip = _hitContainer["stand" + i];
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            }
            stand = EntityUtils.createMovingEntity(this,clip,_hitContainer);
            MotionUtils.addWaveMotion(stand,new WaveMotionData("y",6,rateOffset,"cos"),this);
            plat = getEntityById("stand" + i + "Plat");
            plat.get(Display).visible = false;
            plat.add(stand.get(SpatialAddition));
            if(i == 0)
            {
               insertAlienNpc(stand,"cook0");
            }
            else if(i == 1)
            {
               insertAlienNpc(stand,"chef");
               floatSpatula(stand);
            }
            else if(i == 2)
            {
               insertAlienNpc(stand,"cook1");
            }
            else if(i == 3)
            {
               insertAlienNpc(stand,"cook2");
            }
            i++;
         }
      }
      
      private function floatSpatula(stand:Entity) : void
      {
         var prox:Proximity = null;
         spatula = EntityUtils.createMovingEntity(this,_hitContainer["giant_spatula"],_hitContainer);
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(EntityUtils.getDisplayObject(spatula),PerformanceUtils.defaultBitmapQuality);
         }
         if(spatula)
         {
            if(shellApi.checkHasItem("giant_spatula"))
            {
               removeEntity(spatula);
            }
            else
            {
               super.addSystem(new ProximitySystem());
               ToolTipCreator.addToEntity(spatula);
               spatula.add(stand.get(SpatialAddition));
               prox = new Proximity(160,player.get(Spatial));
               prox.entered.addOnce(getSpatula);
               spatula.add(prox);
            }
         }
      }
      
      private function getSpatula(... p) : void
      {
         shellApi.getItem("giant_spatula",null,true);
         removeEntity(spatula);
      }
      
      private function insertAlienNpc(stand:Entity, charID:String) : void
      {
         var char:Entity = null;
         var clip:MovieClip = _hitContainer[charID];
         if(PerformanceUtils.qualityLevel < 60)
         {
            char = BitmapTimelineCreator.convertToBitmapTimeline(char,clip,true,null,PerformanceUtils.defaultBitmapQuality,28);
            addEntity(char);
         }
         else
         {
            char = EntityUtils.createMovingTimelineEntity(this,clip,null,false,28);
         }
         var dialog:Dialog = new Dialog();
         dialog.faceSpeaker = false;
         dialog.dialogPositionPercents = new Point(0.1,2);
         dialog.start.add(Command.create(runTalk,char));
         dialog.complete.add(Command.create(runIdle,char));
         runIdle(null,char);
         char.add(dialog);
         char.add(new Id(charID));
         char.add(new Edge(50,50,50,50));
         var character:Character = new Character();
         character.costumizable = false;
         char.add(character);
         InteractionCreator.addToEntity(char,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.offsetX = -100;
         sceneInteraction.offsetY = 200;
         ToolTipCreator.addToEntity(char);
         char.add(sceneInteraction);
         char.add(stand.get(SpatialAddition));
         if(charID == "chef")
         {
            chef = char;
         }
      }
      
      private function lock(... p) : void
      {
         SceneUtil.lockInput(this,true);
      }
      
      private function unlock(... p) : void
      {
         SceneUtil.lockInput(this,false,false);
         SceneUtil.setCameraTarget(this,player);
      }
   }
}

