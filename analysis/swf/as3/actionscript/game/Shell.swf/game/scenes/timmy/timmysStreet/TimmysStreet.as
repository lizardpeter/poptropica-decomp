package game.scenes.timmy.timmysStreet
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextField;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.Npc;
   import game.components.entity.character.Talk;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.hit.Item;
   import game.components.motion.FollowTarget;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Dizzy;
   import game.data.animation.entity.character.PointItem;
   import game.data.animation.entity.character.SitSleepLoop;
   import game.data.scene.characterDialog.DialogData;
   import game.data.text.TextStyleData;
   import game.scene.template.SceneUIGroup;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.timmy.TimmyScene;
   import game.scenes.timmy.chase.Chase;
   import game.scenes.timmy.mainStreet.MainStreet;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.GetItemAction;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.WaitAction;
   import game.systems.hit.ItemHitSystem;
   import game.ui.popup.IslandEndingPopup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class TimmysStreet extends TimmyScene
   {
      
      private var _corrina:Entity;
      
      private var _timmy:Entity;
      
      private var _crocus:Entity;
      
      private const GARBAGE_TRUCK:String = "garbageTruck";
      
      private var _intro:Boolean = false;
      
      private var _truck:Entity;
      
      private var flashbackText:Entity;
      
      private var customScreenEffects:ScreenEffects;
      
      public function TimmysStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/timmy/timmysStreet/";
         super.init(container);
      }
      
      override public function load() : void
      {
         if(!shellApi.checkEvent("intro_complete"))
         {
            SceneUtil.removeIslandParts(this);
         }
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         addSystem(new TriggerHitSystem());
         super.addBaseSystems();
      }
      
      override public function destroy() : void
      {
         if(flashbackText)
         {
            flashbackText.remove(Tween);
            flashbackText.remove(Display);
            removeEntity(flashbackText);
            flashbackText = null;
         }
         super.destroy();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         setupAssets();
         addItemHitSystem();
      }
      
      private function setupAssets() : void
      {
         var dialog:Dialog = null;
         var display:Display = null;
         var entity:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var spatial:Spatial = null;
         var mouth:Entity = null;
         var timeline:Timeline = null;
         var talk:Talk = null;
         var clip:MovieClip = null;
         var cat:Entity = null;
         var garbageTruck:Entity = null;
         _timmy = getEntityById("timmy");
         _corrina = getEntityById("corrina");
         _crocus = getEntityById("crocus");
         var molly:Entity = getEntityById("molly");
         if(shellApi.checkEvent("got_detective_log_page_6"))
         {
            removeEntity(molly);
            molly = null;
            _hitContainer.removeChild(_hitContainer["cat"]);
         }
         else
         {
            DisplayUtils.moveToBack(Display(molly.get(Display)).displayObject);
            mouth = EntityUtils.getChildById(molly,"mouth");
            timeline = mouth.get(Timeline);
            timeline.gotoAndStop("happyIdle");
            talk = molly.get(Talk);
            talk.talkLabel = "happyTalk";
            talk.mouthDefaultLabel = "happyIdle";
            clip = _hitContainer["cat"];
            if(PerformanceUtils.qualityLevel <= 60)
            {
               super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
            }
            cat = EntityUtils.createMovingTimelineEntity(this,clip,null,true);
            _audioGroup.addAudioToEntity(cat);
            ToolTipCreator.addToEntity(cat,"click");
            InteractionCreator.addToEntity(cat,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.minTargetDelta = new Point(30,100);
            sceneInteraction.reached.add(playWithKitty);
            sceneInteraction.validCharStates = new <String>["stand"];
            cat.add(sceneInteraction);
         }
         if(_crocus && _crocus.has(Npc))
         {
            DisplayUtils.moveToBack(Display(_crocus.get(Display)).displayObject);
         }
         if(_corrina)
         {
            DisplayUtils.moveToOverUnder(Display(_corrina.get(Display)).displayObject,Display(_total.get(Display)).displayObject,false);
         }
         var mailboxClip:MovieClip = _hitContainer["mailbox2"];
         if(!shellApi.checkEvent("intro_complete"))
         {
            intro();
         }
         else if(shellApi.checkEvent("chase_complete") && !shellApi.checkItemEvent("medal_timmy"))
         {
            intro(false);
         }
         else if(shellApi.checkItemEvent("medal_timmy"))
         {
            removeExtraAssets(["garbanzo","garbanzoWindow","handbookPage","mailbox"]);
            removeEntity(_corrina);
            spatial = _timmy.get(Spatial);
            spatial.x = 2410;
            totalEatingTrash();
         }
         else
         {
            if(shellApi.checkEvent("crashed_car") && !shellApi.checkEvent("chase_complete"))
            {
               introChase();
            }
            else
            {
               introChase(false);
               removeEntity(_corrina);
            }
            removeExtraAssets(["trash","mailbox2"]);
            mailboxClip = _hitContainer["mailbox"];
            if(!shellApi.checkEvent("garbanzo_dropped"))
            {
               removeExtraAssets(["garbanzo"]);
            }
            else if(!shellApi.checkItemEvent("garbanzo_man_head"))
            {
               removeExtraAssets(["garbanzoWindow"]);
               entity = makeEntity(_hitContainer["garbanzo"]);
               InteractionCreator.addToEntity(entity,["click"]);
               ToolTipCreator.addToEntity(entity);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.addOnce(getGarbanzoMask);
               entity.add(sceneInteraction).add(new Item());
            }
            else
            {
               removeExtraAssets(["garbanzoWindow","garbanzo"]);
            }
            if(!shellApi.checkEvent("returned_cat") || shellApi.checkEvent("got_detective_log_page_7"))
            {
               removeExtraAssets(["handbookPage"]);
            }
            else
            {
               if(!shellApi.checkEvent("saw_garbage_truck"))
               {
                  SceneUtil.lockInput(this);
                  dialog = player.get(Dialog);
                  dialog.sayById("lost_them");
                  dialog.complete.addOnce(lookAtPants);
               }
               entity = makeEntity(_hitContainer["handbookPage"]);
               InteractionCreator.addToEntity(entity,["click"]);
               ToolTipCreator.addToEntity(entity);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.addOnce(getHandbookPage);
               entity.add(sceneInteraction).add(new Item());
            }
            if(!shellApi.checkEvent("crashed_car"))
            {
               removeEntity(_timmy);
               _timmy = null;
            }
         }
         setCarCrash();
         var mailBox:Entity = makeEntity(mailboxClip);
         display = mailBox.get(Display);
         DisplayUtils.moveToTop(display.displayObject);
         if(_intro)
         {
            garbageTruck = getEntityById("garbageTruck");
            display = garbageTruck.get(Display);
            display.displayObject["pants"].alpha = 0;
            DisplayUtils.moveToTop(Display(_total.get(Display)).displayObject);
            DisplayUtils.moveToTop(display.displayObject);
         }
         var triggerHit:TriggerHit = new TriggerHit(null,new <String>["player"]);
         triggerHit.triggered = new Signal();
         triggerHit.triggered.add(moveAboveTotal);
         var ground:Entity = getEntityById("ground");
         ground.add(triggerHit);
         if(_timmy && _timmy.has(SceneInteraction))
         {
            sceneInteraction = _timmy.get(SceneInteraction);
            sceneInteraction.reached.add(talkToTimmy);
            DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_timmy.get(Display)).displayObject,true);
         }
      }
      
      private function cantEnterHere($player:Entity, doorWindow:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("too_tight");
      }
      
      private function moveAboveTotal() : void
      {
         if(shellApi.checkEvent("total_following") || shellApi.checkEvent("total_present"))
         {
            DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_total.get(Display)).displayObject,true);
         }
      }
      
      private function playWithKitty($player:Entity, $cat:Entity) : void
      {
         var molly:Entity = getEntityById("molly");
         var dialog:Dialog = molly.get(Dialog);
         CharUtils.setAnim(player,PointItem);
         dialog.sayById("likes_you");
         var audio:Audio = $cat.get(Audio);
         audio.playCurrentAction("trigger");
      }
      
      private function setCarCrash() : void
      {
         var car:Entity = null;
         var spatial:Spatial = null;
         var dialog:Dialog = null;
         var displayObject:DisplayObject = null;
         var sceneInteraction:SceneInteraction = null;
         if(!shellApi.checkEvent("crashed_car"))
         {
            removeExtraAssets(["crashedCar"]);
            makeEntity(_hitContainer["window"]);
            makeEntity(_hitContainer["bush"]);
            removeEntity(getEntityById("car"));
         }
         else
         {
            removeExtraAssets(["window","bush"]);
            removeEntity(getEntityById("broke_window"));
            car = makeAutomobile(this,_hitContainer["crashedCar"],false);
            DisplayUtils.moveToOverUnder(Display(_crocus.get(Display)).displayObject,Display(car.get(Display)).displayObject);
            if(!shellApi.checkEvent("crocus_mad"))
            {
               spatial = _timmy.get(Spatial);
               spatial.x = 4250;
               MotionUtils.zeroMotion(player);
               CharUtils.setAnim(player,Dizzy);
               SceneUtil.lockInput(this);
               rotateWheels(car,-55);
               vehicleSmoke(car,new Point(-115,-46),new Point(-150,-100));
               dialog = _crocus.get(Dialog);
               dialog.sayById("what_the");
               dialog.complete.addOnce(getAwayFromCrocus);
            }
            displayObject = Display(_timmy.get(Display)).displayObject;
            if(!shellApi.checkEvent("chase_complete"))
            {
               displayObject["shorts"].alpha = 0;
               displayObject["shirt_garbage"].alpha = 0;
               displayObject["head_garbage"].alpha = 0;
            }
            else if(!shellApi.checkItemEvent("medal_timmy"))
            {
               displayObject["undies"].alpha = 0;
            }
            else
            {
               displayObject["shirt_garbage"].alpha = 0;
               displayObject["head_garbage"].alpha = 0;
               displayObject["undies"].alpha = 0;
            }
            sceneInteraction = _crocus.get(SceneInteraction);
            sceneInteraction.reached.add(talkToCrocus);
         }
      }
      
      private function talkToCrocus($player:*, $crocus:*) : void
      {
         var dialog:Dialog = _crocus.get(Dialog);
         if(_totalDistraction)
         {
            dialog.sayById("distracted");
         }
         else
         {
            dialog.sayById("random");
         }
      }
      
      private function introChase(addTruck:Boolean = true) : void
      {
         var spatial:Spatial = null;
         var follow:FollowTarget = null;
         if(addTruck)
         {
            _truck = makeAutomobile(this,_hitContainer["garbageTruck"]);
            spatial = _truck.get(Spatial);
            spatial.x = Spatial(player.get(Spatial)).x + shellApi.viewportWidth * 0.5 + spatial.width;
            Display(_corrina.get(Display)).visible = false;
            Display(_truck.get(Display)).visible = false;
            EntityUtils.position(_corrina,_truck.get(Spatial).x + 700,_corrina.get(Spatial).y);
            follow = new FollowTarget(_truck.get(Spatial),0.05);
            follow.offset = new Point(400,-10);
            _corrina.add(follow);
         }
         _timmy.add(new Sleep(false));
         Display(_timmy.get(Display)).visible = true;
      }
      
      private function talkToTimmy($player:Entity, $timmy:*) : void
      {
         var onLeft:Boolean = false;
         var dialog:Dialog = _timmy.get(Dialog);
         if(_totalDistraction)
         {
            dialog.sayById("distracted");
         }
         else if(shellApi.checkItemEvent("medal_timmy"))
         {
            dialog.sayById("got_medal");
         }
         else if(shellApi.checkEvent("got_all_totalmobile_parts"))
         {
            SceneUtil.lockInput(this);
            onLeft = Spatial(player.get(Spatial)).x < Spatial(_timmy.get(Spatial)).x ? true : false;
            CharUtils.setDirection(player,onLeft);
            positionTotal(onLeft,beginCorrinaDriveBy);
         }
         else
         {
            dialog.sayById("gather_equipment");
         }
      }
      
      private function beginCorrinaDriveBy(... p) : void
      {
         Display(_corrina.get(Display)).visible = true;
         Display(_truck.get(Display)).visible = true;
         DisplayUtils.moveToTop(Display(_corrina.get(Display)).displayObject);
         DisplayUtils.moveToTop(Display(_truck.get(Display)).displayObject);
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new TalkAction(player,"ready"));
         actions.addAction(new TalkAction(_timmy,"one_problem"));
         actions.addAction(new TalkAction(player,"what_now"));
         actions.addAction(new CallFunctionAction(rollBy));
         actions.addAction(new WaitAction(2));
         actions.addAction(new TalkAction(_timmy,"she"));
         actions.addAction(new TalkAction(player,"effort"));
         actions.addAction(new TalkAction(_timmy,"lets_go"));
         actions.addAction(new CallFunctionAction(Command.create(shellApi.loadScene,Chase)));
         actions.execute();
      }
      
      private function rollBy(... p) : void
      {
         Timeline(_corrina.get(Timeline)).gotoAndPlay("bike");
         var pos:Point = EntityUtils.getPosition(player);
         EntityUtils.position(_truck,pos.x + 950,pos.y + 100);
         this.moveVehicle(_truck,pos.x - 1200,-410,hideTruck);
      }
      
      private function hideTruck(... p) : void
      {
         Timeline(_corrina.get(Timeline)).gotoAndPlay("stand");
         Display(_corrina.get(Display)).visible = false;
         Display(_truck.get(Display)).visible = false;
      }
      
      private function celebratePantsRetrieval(truck:Entity) : void
      {
         shellApi.removeItem("chicken_nuggets");
         shellApi.removeItem("pole");
         shellApi.removeItem("rope");
         shellApi.removeItem("wagon");
         removeEntity(truck);
         CharUtils.stateDrivenOn(player);
         Dialog(_timmy.get(Dialog)).faceSpeaker = false;
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new CallFunctionAction(Command.create(face,false)));
         actions.addAction(new TalkAction(_timmy,"got_pants"));
         actions.addAction(new TalkAction(_corrina,"drama"));
         actions.addAction(new CallFunctionAction(Command.create(face,true)));
         actions.addAction(new TalkAction(_timmy,"innocent"));
         actions.addAction(new TalkAction(_corrina,"excuse"));
         actions.addAction(new TalkAction(_timmy,"clearly"));
         actions.addAction(new TalkAction(_timmy,"huckster"));
         actions.addAction(new TalkAction(_corrina,"help"));
         actions.addAction(new TalkAction(_timmy,"magistrate2"));
         actions.addAction(new TalkAction(_corrina,"good_luck2"));
         actions.addAction(new MoveAction(_corrina,new Point(1700,970),new Point(50,100),NaN,true));
         actions.addAction(new CallFunctionAction(Command.create(face,false)));
         actions.addAction(new TalkAction(_timmy,"got_her2"));
         actions.addAction(new TalkAction(player,"not_again"));
         actions.addAction(new TalkAction(_timmy,"medal"));
         actions.addAction(new GetItemAction("medal_timmy"));
         actions.addAction(new CallFunctionAction(completeIsland));
         actions.execute();
      }
      
      private function face(right:Boolean = true) : void
      {
         CharUtils.setDirection(_timmy,right);
      }
      
      private function completeIsland() : void
      {
         removeEntity(_corrina);
         shellApi.completedIsland("",null);
         SceneUtil.lockInput(this,false);
         var islandEndPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndPopup.closeButtonInclude = true;
         this.addChildGroup(islandEndPopup);
      }
      
      private function removeExtraAssets(assets:Array) : void
      {
         var asset:String = null;
         for each(asset in assets)
         {
            _hitContainer.removeChild(_hitContainer[asset]);
         }
      }
      
      public function addItemHitSystem() : void
      {
         var itemHitSystem:ItemHitSystem = getSystem(ItemHitSystem) as ItemHitSystem;
         if(!itemHitSystem)
         {
            itemHitSystem = new ItemHitSystem();
            addSystem(itemHitSystem,12);
         }
         itemHitSystem.gotItem.removeAll();
         itemHitSystem.gotItem.add(itemHit);
      }
      
      public function itemHit(entity:Entity) : void
      {
         var id:Id = entity.get(Id);
         if(id.id == "handbookPage")
         {
            getHandbookPage();
         }
         else
         {
            _itemGroup.showAndGetItem("garbanzo_man_head",null,null,null,entity);
         }
      }
      
      private function getGarbanzoMask(player:Entity, garbanzoMask:Entity) : void
      {
         removeEntity(garbanzoMask);
         shellApi.getItem("garbanzo_man_head",null,true);
      }
      
      private function getHandbookPage(player:Entity = null, handbookPage:Entity = null) : void
      {
         removeEntity(handbookPage);
         shellApi.completeEvent("got_detective_log_page_7");
         showDetectivePage(7);
      }
      
      override protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var charMotion:* = null;
         var sceneUIGroup:SceneUIGroup = null;
         var sceneInteraction:SceneInteraction = null;
         switch(event)
         {
            case "exit_corrina":
               CharUtils.moveToTarget(_corrina,Spatial(player.get(Spatial)).x + shellApi.viewportWidth * shellApi.viewportScale,970,true,corrinaLeft);
               break;
            case "intro_complete":
               if(!shellApi.checkEvent("reminisce") && !shellApi.checkItemEvent("detective_log") && !shellApi.checkItemEvent("chase_complete") && !shellApi.checkItemEvent("medal_timmy"))
               {
                  sceneUIGroup = this.getGroupById("ui") as SceneUIGroup;
                  sceneUIGroup.hud.show(false);
                  customScreenEffects = new ScreenEffects(container,shellApi.viewportWidth,shellApi.viewportHeight,1,0,new Point(-shellApi.viewportWidth / 2,-shellApi.viewportHeight / 2));
                  customScreenEffects.fadeToBlack(2,showFlashbackText);
                  shellApi.completeEvent("reminisce");
               }
               break;
            case "dramatic_pause":
               SceneUtil.addTimedEvent(this,new TimedEvent(2,1,announceTotalmobile,true));
               break;
            case "get_page_9":
               shellApi.triggerEvent("got_detective_log_page_9",true);
               showDetectivePage(9,goGetEm);
               break;
            case "got_all_totalmobile_parts":
               if(_timmy && _timmy.has(SceneInteraction))
               {
                  sceneInteraction = _timmy.get(SceneInteraction);
                  sceneInteraction.reached.add(talkToTimmy);
                  DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_timmy.get(Display)).displayObject,true);
               }
               break;
            default:
               super.eventTriggered(event,makeCurrent,init,removeEvent);
         }
      }
      
      private function announceTotalmobile() : void
      {
         Dialog(_timmy.get(Dialog)).sayById("totalmobile");
      }
      
      private function showFlashbackText(... p) : void
      {
         var styleData:TextStyleData = shellApi.textManager.getStyleData("ui","tutorialwhite");
         styleData.alignment = "center";
         styleData.size = 42;
         var textfield:TextField = new TextField();
         textfield.alwaysShowSelection = false;
         textfield.selectable = false;
         textfield.text = "Earlier.....";
         textfield.width = shellApi.viewportWidth;
         textfield.height = 200;
         TextUtils.applyStyle(styleData,textfield);
         textfield.embedFonts = true;
         textfield.x = 0;
         textfield.y = shellApi.viewportHeight / 2;
         textfield.alpha = 0;
         flashbackText = EntityUtils.createSpatialEntity(this,textfield,overlayContainer);
         var display:Display = flashbackText.get(Display);
         display.alpha = 0;
         TweenUtils.entityTo(flashbackText,Display,2,{
            "alpha":1,
            "onComplete":Command.create(SceneUtil.delay,this,1.5,concludeFlashBack)
         },"er",1);
      }
      
      private function concludeFlashBack(... p) : void
      {
         shellApi.loadScene(MainStreet,4550,1555,"left",NaN,NaN);
      }
      
      private function intro(inMediasRes:Boolean = true) : void
      {
         _intro = true;
         var display:Display = _timmy.get(Display);
         removeExtraAssets(["garbanzo","garbanzoWindow","handbookPage","mailbox"]);
         var garbageTruck:Entity = makeAutomobile(this,_hitContainer["garbageTruck"]);
         display = garbageTruck.get(Display);
         display.displayObject["pants"].alpha = 0;
         _characterGroup.addFSM(_timmy,true,null,"",true);
         _characterGroup.addFSM(_corrina,true,null,"",true);
         SceneUtil.lockInput(this);
         var handler:Function = inMediasRes ? accuseCorrina : celebratePantsRetrieval;
         super.moveVehicle(garbageTruck,-400,-300,handler);
         var spatial:Spatial = garbageTruck.get(Spatial);
         spatial.x = 450;
         spatial.y = 1000;
         spatial = _timmy.get(Spatial);
         spatial.x = 640;
         totalEatingTrash();
         spatial = player.get(Spatial);
         spatial.y = 1230;
         spatial.x = 510;
         MotionUtils.zeroMotion(player);
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,SitSleepLoop);
         setupStink(this,_hitContainer["stink1"],onStinkLoaded);
      }
      
      private function onStinkLoaded() : void
      {
         var clip:MovieClip = null;
         var stink:Entity = null;
         var targetSpatial:* = null;
         var timeline:Timeline = null;
         var number:int = 0;
         var targets:Array = [player,_timmy,_corrina];
         for(number = 0; number < 3; )
         {
            clip = _hitContainer["stink" + number];
            stink = createTimelineStink(this,clip,null,true,targets[number]);
            timeline = stink.get(Timeline);
            timeline.gotoAndPlay(Math.round(Math.random() * (timeline.data.duration - 1)));
            number++;
         }
      }
      
      private function lookAtPants(dialogData:DialogData) : void
      {
         SceneUtil.setCameraTarget(this,getEntityById("handbookPage"));
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,returnCameraToPlayer));
         shellApi.completeEvent("saw_garbage_truck");
      }
      
      private function returnCameraToPlayer() : void
      {
         SceneUtil.setCameraTarget(this,player);
         SceneUtil.lockInput(this,false);
      }
      
      private function totalEatingTrash() : void
      {
         var trash:Entity = getEntityById("trashInteraction");
         var trashBounce:Entity = getEntityById("trashBounce");
         var trashSpatial:Spatial = trashBounce.get(Spatial);
         var totalSpatial:Spatial = _total.get(Spatial);
         var sleep:Sleep = _total.get(Sleep);
         if(!sleep)
         {
            sleep = new Sleep();
            _total.add(sleep);
         }
         sleep.sleeping = false;
         var display:Display = _total.get(Display);
         display.visible = true;
         CharUtils.setDirection(_total,false);
         display = trashBounce.get(Display);
         display.isStatic = false;
         trashSpatial.x = 280;
         totalSpatial.x = trashSpatial.x;
         totalSpatial.y = trashSpatial.y;
         showTrash(false);
         CharUtils.stateDrivenOff(_total);
         Timeline(_total.get(Timeline)).gotoAndPlay("trash_idle");
      }
      
      private function accuseCorrina(truck:Entity) : void
      {
         removeEntity(truck);
         CharUtils.stateDrivenOn(player);
         var motionControl:CharacterMotionControl = _corrina.get(CharacterMotionControl);
         motionControl.maxVelocityX = 300;
         var dialog:Dialog = _timmy.get(Dialog);
         dialog.faceSpeaker = false;
         dialog.sayById("nefarious");
      }
      
      private function corrinaLeft(corrina:Entity) : void
      {
         removeEntity(corrina);
         var dialog:Dialog = _timmy.get(Dialog);
         dialog.faceSpeaker = true;
         dialog.sayById("got_her");
      }
      
      private function getAwayFromCrocus(dialogData:DialogData) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("must_see_timmy");
         dialog.complete.addOnce(mustSeeTimmy);
         CharUtils.stateDrivenOn(player);
      }
      
      private function mustSeeTimmy(dialogData:DialogData) : void
      {
         shellApi.completeEvent("crocus_mad");
         this.shellApi.takePhoto("19044");
         var eyeEntity:Entity = SkinUtils.getSkinPartEntity(player,"eyes");
         var eyes:Eyes = eyeEntity.get(Eyes);
         SkinUtils.setEyeStates(player,eyes.permanentState);
         CharUtils.moveToTarget(_timmy,Spatial(player.get(Spatial)).x + 200,Spatial(_timmy.get(Spatial)).y,true,timmyOnTheScene);
      }
      
      private function timmyOnTheScene($timmy:Entity) : void
      {
         CharUtils.setDirection(player,true);
         var dialog:Dialog = _timmy.get(Dialog);
         dialog.sayById("mishap");
      }
      
      private function goGetEm(... args) : void
      {
         SceneUtil.lockInput(this,false);
      }
   }
}

