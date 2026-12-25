package game.scenes.viking.beach
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Npc;
   import game.components.entity.character.Skin;
   import game.components.motion.Destination;
   import game.components.motion.TargetEntity;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Laugh;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.Shovel;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Stomp;
   import game.data.animation.entity.character.Throw;
   import game.data.animation.entity.character.Wave;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.comm.PopResponse;
   import game.data.display.BitmapWrapper;
   import game.scene.template.ItemGroup;
   import game.scenes.viking.VikingScene;
   import game.scenes.viking.beach.particles.SandDiggingParticles;
   import game.scenes.viking.shared.DodoGroup;
   import game.ui.hud.Hud;
   import game.ui.inventory.Inventory;
   import game.ui.popup.IslandEndingPopup;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   import game.util.Utils;
   import org.osflash.signals.Signal;
   
   public class Beach extends VikingScene
   {
      
      private var completionsUpdated:Boolean;
      
      private var endingPopupWaiting:Boolean;
      
      private var sand:Entity;
      
      private var mya:Entity;
      
      private var oliver:Entity;
      
      private var jorge:Entity;
      
      private var octavian:Entity;
      
      private var sandScale:Number = 1;
      
      private var candyBar:Entity;
      
      private var candyBarThrow:Entity;
      
      private var map:Entity;
      
      private var dodoGroup:DodoGroup;
      
      private var crab:Entity;
      
      private var crabStartX:Number;
      
      private var sandOn:Boolean = false;
      
      private var frustration:Boolean = false;
      
      private var _waitingForCandy:Boolean = false;
      
      private var pickedItem:String = "nothing";
      
      private var savedTargetEntity:TargetEntity;
      
      private var savedTarget:Spatial;
      
      public function Beach()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/viking/beach/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var hand:Entity = null;
         var handDisplay:Display = null;
         var mapWrapper:BitmapWrapper = null;
         super.loaded();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         setupCrab();
         if(shellApi.checkEvent("river_completed"))
         {
            mya = this.getEntityById("mya");
            oliver = this.getEntityById("oliver");
            jorge = this.getEntityById("jorge");
            octavian = this.getEntityById("octavian");
            super.getEntityById("foreground").get(Display).displayObject.addChild(_hitContainer["log"]);
            if(!shellApi.checkEvent("gotItem_" + "medal_viking"))
            {
               if(!shellApi.checkHasItem("candybar"))
               {
                  shellApi.getItem("candybar");
               }
               CharUtils.lockControls(player);
               SceneUtil.lockInput(this,true);
               player.get(Spatial).x = 2100;
               player.get(Spatial).y = 1020;
               CharUtils.setDirection(player,false);
               dodoGroup = new DodoGroup();
               hand = Skin(octavian.get(Skin)).getSkinPartEntity("hand1");
               handDisplay = hand.get(Display);
               candyBar = EntityUtils.createSpatialEntity(this,_hitContainer["candyBar"],handDisplay.displayObject);
               candyBar.get(Spatial).x = 0;
               candyBar.get(Spatial).y = 0;
               candyBar.get(Spatial).scaleX = -0.4;
               candyBar.get(Spatial).scaleY = 0.4;
               candyBar.get(Spatial).rotation = -100;
               DisplayObject(candyBar.get(Display).displayObject).parent.setChildIndex(candyBar.get(Display).displayObject,0);
               candyBar.get(Display).visible = false;
               candyBarThrow = EntityUtils.createSpatialEntity(this,_hitContainer["candyBarThrow"],_hitContainer);
               candyBarThrow.get(Display).visible = false;
               map = EntityUtils.createSpatialEntity(this,_hitContainer["map"],_hitContainer);
               map.get(Display).visible = false;
               mapWrapper = DisplayUtils.convertToBitmap(_hitContainer["map"]["map"]);
               if(!AppConfig.mobile)
               {
                  mapWrapper.bitmap.smoothing = true;
               }
               DisplayUtils.moveToTop(crab.get(Display).displayObject);
               DisplayUtils.moveToTop(mya.get(Display).displayObject);
               DisplayUtils.moveToTop(jorge.get(Display).displayObject);
               savedTarget = player.get(TargetEntity).target;
               savedTargetEntity = player.get(TargetEntity);
               player.get(TargetEntity).target = null;
               CharUtils.moveToTarget(player,1826,1022,true,farEnough,new Point(10,10));
               CharUtils.moveToTarget(mya,1992,1107,false);
               CharUtils.moveToTarget(oliver,1942,1080,false);
               CharUtils.moveToTarget(jorge,1909,1105,false);
               this._hitContainer["dodoTarget1"].x -= 400;
               this._hitContainer["dodoTarget2"].x -= 400;
               this._hitContainer["dodoTarget3"].x -= 400;
               this._hitContainer["dodoTarget4"].x -= 400;
               this._hitContainer["dodoTarget5"].x -= 400;
               setupDodos();
               setupDoorBlock();
               setupDodoClick();
            }
            else
            {
               _hitContainer["candyBar"].visible = false;
               _hitContainer["candyBarThrow"].visible = false;
               _hitContainer["map"].visible = false;
               _hitContainer["boat"].visible = false;
               this.removeEntity(octavian);
               this.removeEntity(this.getEntityById("dodo1"));
               this.removeEntity(this.getEntityById("dodo2"));
               this.removeEntity(this.getEntityById("dodo3"));
               this.removeEntity(this.getEntityById("dodo4"));
               this.removeEntity(this.getEntityById("oliver"));
               this.removeEntity(this.getEntityById("mya"));
               this.removeEntity(this.getEntityById("jorge"));
            }
         }
         else
         {
            _hitContainer["candyBar"].visible = false;
            _hitContainer["candyBarThrow"].visible = false;
            _hitContainer["map"].visible = false;
            _hitContainer["boat"].visible = false;
            _hitContainer["log"].visible = false;
         }
         setupSand();
      }
      
      private function farEnough(entity:Entity) : void
      {
         CharUtils.setDirection(player,false);
         Dialog(player.get(Dialog)).sayById("farEnough");
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var itemGroup:ItemGroup = null;
         var clip:MovieClip = null;
         var destination2:Destination = null;
         var targX:Number = NaN;
         var targY:Number = NaN;
         if(_waitingForCandy)
         {
            if(event.indexOf("use") != -1)
            {
               if(event.indexOf("candybar") != -1)
               {
                  pickedItem = "candybar";
               }
               else
               {
                  pickedItem = "other";
               }
            }
         }
         else
         {
            itemGroup = super.getGroupById("itemGroup") as ItemGroup;
            if(event == "get_axe")
            {
               clip = _hitContainer["axe"];
               clip.visible = false;
               SceneUtil.lockInput(this,false);
               shellApi.getItem("axe",null,true);
            }
            else if(event == "shovel_used")
            {
               if(shellApi.checkItemEvent("axe"))
               {
                  Dialog(player.get(Dialog)).sayById("nothing_to_dig");
               }
               else
               {
                  SceneUtil.lockInput(this,true);
                  destination2 = CharUtils.moveToTarget(player,1486,1028,false,prepareToShovel);
                  destination2.ignorePlatformTarget = true;
               }
            }
            else if(event == "octavian_laugh")
            {
               CharUtils.setAnim(octavian,Laugh,false);
               SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,sayNotMyConcern,true));
            }
            else if(event == "inconvenient")
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(2,1,sayInconvenientLine,true));
               SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,setOctavianLeft,true));
            }
            else if(event == "let_player_use_candy")
            {
               (player.get(Dialog) as Dialog).blockTriggerEvents = true;
               _waitingForCandy = true;
               openInventory();
            }
            else if(event == "get_away")
            {
               carryOctavianAway();
            }
            else if(event == "pick_up_map")
            {
               targX = map.get(Spatial).x + 60;
               targY = Number(map.get(Spatial).y);
               CharUtils.moveToTarget(mya,targX,targY,false,pickupMap);
            }
            else if(event == "player_turn")
            {
               CharUtils.setDirection(player,true);
               Dialog(jorge.get(Dialog)).sayById("comeWithUs");
            }
            else if(event == "give_medal")
            {
               CharUtils.lockControls(player,false,false);
               SceneUtil.lockInput(this,false);
               shellApi.completedIsland("",onCompletions);
               if(!shellApi.checkEvent("hasItem_" + "medal_viking"))
               {
                  shellApi.getItem("medal_viking",null,true,takePhoto);
               }
               else
               {
                  takePhoto();
               }
            }
         }
      }
      
      private function openInventory(... p) : void
      {
         var hud:Hud = super.getGroupById("hud") as Hud;
         var inventory:Inventory = hud.openInventory();
         inventory.removed.addOnce(inventoryClosed);
         inventory.pauseParent = true;
         inventory.ready.addOnce(unlock);
         pickedItem = "nothing";
      }
      
      private function inventoryClosed(... p) : void
      {
         var oliverDial:Dialog = null;
         var jorgeDial:Dialog = null;
         SceneUtil.lockInput(this,true);
         if(pickedItem == "other")
         {
            oliverDial = oliver.get(Dialog);
            oliverDial.sayById("wrongItem");
            oliverDial.complete.removeAll();
            oliverDial.complete.addOnce(wrongEndingItem);
         }
         else if(pickedItem == "nothing")
         {
            jorgeDial = jorge.get(Dialog);
            jorgeDial.sayById("noItem");
            jorgeDial.complete.removeAll();
            jorgeDial.complete.addOnce(wrongEndingItem);
         }
         else if(pickedItem == "candybar")
         {
            _waitingForCandy = false;
            (player.get(Dialog) as Dialog).blockTriggerEvents = false;
            SceneUtil.addTimedEvent(this,new TimedEvent(0.6,1,usedCandyBar));
         }
      }
      
      private function wrongEndingItem(... p) : void
      {
         var myaDial:Dialog = mya.get(Dialog);
         myaDial.sayById("tryAgain");
         myaDial.complete.removeAll();
         myaDial.complete.addOnce(openInventory);
      }
      
      private function usedCandyBar() : void
      {
         CharUtils.lockControls(player);
         SceneUtil.lockInput(this,true);
         frustration = false;
         setOctavianRight();
         CharUtils.setAnim(octavian,Stand,false);
         waitToThrowCandy();
      }
      
      private function unlock(popup:Inventory) : void
      {
         SceneUtil.lockInput(popup,false);
      }
      
      private function onCompletions(response:PopResponse = null) : void
      {
         completionsUpdated = true;
         if(endingPopupWaiting)
         {
            showEndingPopup();
         }
      }
      
      private function takePhoto(... args) : void
      {
         this.shellApi.takePhoto("13481",showEndingPopup);
      }
      
      private function showEndingPopup() : void
      {
         var islandEndPopup:IslandEndingPopup = null;
         if(completionsUpdated)
         {
            islandEndPopup = new IslandEndingPopup(this.overlayContainer);
            islandEndPopup.closeButtonInclude = false;
            this.addChildGroup(islandEndPopup);
         }
         else
         {
            endingPopupWaiting = true;
         }
      }
      
      private function completeIsland(... args) : void
      {
         DisplayUtils.moveToTop(oliver.get(Display).displayObject);
         DisplayUtils.moveToTop(mya.get(Display).displayObject);
         DisplayUtils.moveToTop(jorge.get(Display).displayObject);
         Dialog(mya.get(Dialog)).setCurrentById("postMedal");
         Dialog(oliver.get(Dialog)).setCurrentById("postMedal");
         Dialog(jorge.get(Dialog)).setCurrentById("postMedal");
         Npc(oliver.get(Npc)).ignoreDepth = true;
         Npc(mya.get(Npc)).ignoreDepth = true;
         Npc(jorge.get(Npc)).ignoreDepth = true;
      }
      
      private function waitForFade() : void
      {
         this.screenEffects.fadeToBlack(0.8,Command.create(reloadScene));
      }
      
      private function reloadScene() : void
      {
         this.shellApi.loadScene(Beach,2100,1020,"right");
      }
      
      private function sayNotMyConcern() : void
      {
         Dialog(octavian.get(Dialog)).sayById("myConcern");
         this.getEntityById("target1").get(Spatial).x = this.getEntityById("target1").get(Spatial).x + 400;
         this.getEntityById("target2").get(Spatial).x = this.getEntityById("target2").get(Spatial).x + 400;
         this.getEntityById("target3").get(Spatial).x = this.getEntityById("target3").get(Spatial).x + 400;
         this.getEntityById("target4").get(Spatial).x = this.getEntityById("target4").get(Spatial).x + 400;
         this.getEntityById("target5").get(Spatial).x = this.getEntityById("target5").get(Spatial).x + 400;
      }
      
      private function pickupMap(entity:Entity) : void
      {
         CharUtils.setDirection(mya,false);
         CharUtils.setAnim(mya,Place,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.7,1,removeMap,true));
      }
      
      private function removeMap() : void
      {
         this.removeEntity(map);
         CharUtils.setDirection(mya,true);
      }
      
      private function waitToThrowCandy(entity:Entity = null) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,throwCandy,true));
      }
      
      private function throwCandy() : void
      {
         Dialog(player.get(Dialog)).sayById("catch");
         CharUtils.setDirection(player,false);
         CharUtils.setAnim(player,Throw,false);
         CharUtils.setAnim(octavian,Wave,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,sayGross,true));
         dodoGroup.clusterAllDodos(this,octavian,40,0,true);
         candyBarThrow.get(Display).visible = true;
         TweenUtils.globalTo(this,candyBarThrow.get(Spatial),1,{
            "x":1593,
            "rotation":100,
            "ease":Sine.easeInOut
         },"candy_throw");
         TweenUtils.globalTo(this,candyBarThrow.get(Spatial),0.5,{
            "y":900,
            "ease":Sine.easeInOut,
            "onComplete":moveCandyDown
         },"candy_throw_y");
      }
      
      private function moveCandyDown() : void
      {
         TweenUtils.globalTo(this,candyBarThrow.get(Spatial),0.5,{
            "y":1000,
            "ease":Sine.easeInOut
         },"candy_throw_y");
      }
      
      private function removeCandyBarThrow() : void
      {
         candyBarThrow.get(Display).visible = false;
         shellApi.removeItem("candybar");
      }
      
      private function setupDodos() : void
      {
         var index:int = 0;
         var target:Entity = null;
         var dodo:Entity = null;
         var offsets:Array = [80,60,10,300,300];
         var offsetChangeTimes:Array = [0.5,1,1,2,2];
         for(index = 5; index > 0; )
         {
            target = EntityUtils.createSpatialEntity(this,this._hitContainer["dodoTarget" + index]);
            target.add(new Id("target" + index));
            dodo = this.getEntityById("dodo" + index);
            if(PlatformUtils.isMobileOS)
            {
               ToolTipCreator.removeFromEntity(dodo);
            }
            dodoGroup.clusterDodo(this,dodo,target,offsets[index - 1],offsetChangeTimes[index - 1]);
            if(octavian.get(Display).container.getChildIndex(octavian.get(Display).displayObject) > dodo.get(Display).container.getChildIndex(dodo.get(Display).displayObject))
            {
               octavian.get(Display).container.swapChildren(octavian.get(Display).displayObject,dodo.get(Display).displayObject);
            }
            index--;
         }
      }
      
      private function sayGross() : void
      {
         removeCandyBarThrow();
         candyBar.get(Display).visible = true;
         Dialog(octavian.get(Dialog)).sayById("gross");
      }
      
      private function carryOctavianAway() : void
      {
         CharUtils.moveToTarget(octavian,264,1027,false,finalDialog);
         Dialog(octavian.get(Dialog)).sayById("aiee");
         Sleep(octavian.get(Sleep)).ignoreOffscreenSleep = true;
         SceneUtil.setCameraTarget(this,octavian);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,mapFall,true));
      }
      
      private function mapFall() : void
      {
         map.get(Spatial).x = octavian.get(Spatial).x;
         map.get(Spatial).y = octavian.get(Spatial).y;
         map.get(Display).visible = true;
         TweenUtils.globalTo(this,map.get(Spatial),0.6,{
            "x":1602,
            "y":1061,
            "rotation":-12
         },"map_fall");
         crabStartX -= 100;
         moveCrab();
         crabStartX -= 100;
      }
      
      private function finalDialog(entiti:Entity) : void
      {
         var index:int = 0;
         SceneUtil.setCameraTarget(this,player);
         this.removeEntity(octavian);
         Dialog(jorge.get(Dialog)).sayById("lastBit");
         for(index = 5; index > 0; )
         {
            this.removeEntity(this.getEntityById("dodo" + index));
            index--;
         }
      }
      
      private function setOctavianLeft() : void
      {
         CharUtils.setDirection(octavian,false);
      }
      
      private function setOctavianRight() : void
      {
         CharUtils.setDirection(octavian,true);
      }
      
      private function startFrustrationSequence() : void
      {
         var delay:Number = Utils.randNumInRange(2,4);
         SceneUtil.addTimedEvent(this,new TimedEvent(delay,1,showFrustration,true));
      }
      
      private function showFrustration() : void
      {
         var num:Number = NaN;
         if(frustration)
         {
            num = Utils.randInRange(0,2);
            trace("NUM = " + num);
            switch(num)
            {
               case 0:
                  CharUtils.setAnim(octavian,Stomp,false);
                  break;
               case 1:
                  CharUtils.setAnim(octavian,Grief,false);
                  break;
               case 2:
                  octavian.get(Spatial).scaleX = octavian.get(Spatial).scaleX * -1;
            }
            startFrustrationSequence();
         }
      }
      
      private function sayInconvenientLine() : void
      {
         setOctavianRight();
         Dialog(octavian.get(Dialog)).sayById("inconvenient");
         frustration = true;
         startFrustrationSequence();
      }
      
      private function setupCrab() : void
      {
         crab = EntityUtils.createSpatialEntity(this,_hitContainer["crab"],_hitContainer);
         BitmapTimelineCreator.convertToBitmapTimeline(crab);
         crab.get(Timeline).gotoAndPlay("idle");
         crabStartX = crab.get(Spatial).x;
         getTimeForMoveCrab();
      }
      
      private function getTimeForMoveCrab() : void
      {
         var delay:Number = Utils.randNumInRange(3,7);
         SceneUtil.addTimedEvent(this,new TimedEvent(delay,1,moveCrab,true));
      }
      
      private function moveCrab() : void
      {
         crab.get(Timeline).gotoAndPlay("walking");
         getTimeForMoveCrab();
         var minX:Number = crabStartX - 250;
         var maxX:Number = crabStartX + 250;
         var targX:Number = Utils.randNumInRange(minX,maxX);
         TweenUtils.globalTo(this,crab.get(Spatial),1,{
            "x":targX,
            "ease":Sine.easeInOut
         },"crab_walk");
      }
      
      private function setupSand() : void
      {
         var clip:MovieClip = null;
         var spatial:Spatial = null;
         var sandClickEntity:Entity = null;
         var sandClick:MovieClip = _hitContainer["sandClick"];
         if(shellApi.checkHasItem("axe"))
         {
            _hitContainer.removeChild(_hitContainer["sand"]);
            _hitContainer.removeChild(_hitContainer["axe"]);
            _hitContainer.removeChild(sandClick);
         }
         else
         {
            clip = _hitContainer["sand"];
            sand = new Entity();
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            sand.add(spatial);
            sand.add(new Display(clip));
            sand.add(new Id("sand"));
            super.addEntity(sand);
            sandClickEntity = ButtonCreator.createButtonEntity(sandClick,this,clickSand);
            sandClickEntity.get(Display).alpha = 0;
            sandClickEntity.add(new Id("sandClick"));
         }
      }
      
      private function clickSand(entity:Entity) : void
      {
         SceneUtil.lockInput(this,true);
         var destination:Destination = CharUtils.moveToTarget(player,1558,1033,false,sayBareHands);
         destination.ignorePlatformTarget = true;
      }
      
      private function sayBareHands(entity:Entity) : void
      {
         SceneUtil.lockInput(this,false);
         Dialog(player.get(Dialog)).sayById("bareHands");
      }
      
      private function prepareToShovel(entity:Entity) : void
      {
         CharUtils.setDirection(player,true);
         var lookData:LookData = new LookData();
         lookData.applyAspect(new LookAspectData("item","comic_shovel"));
         SkinUtils.applyLook(player,lookData,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,shovelSand,true));
      }
      
      private function shovelSand(entity:Entity = null) : void
      {
         var fourDigs:Vector.<Class> = new Vector.<Class>();
         fourDigs.push(Shovel,Shovel,Shovel,Shovel);
         CharUtils.setAnimSequence(player,fourDigs);
         Timeline(player.get(Timeline)).handleLabel("shovel",swingShovel,false);
         Timeline(player.get(Timeline)).handleLabel("reset",resetShovel,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(6,1,removeSand,true));
         shellApi.triggerEvent("digging");
      }
      
      private function swingShovel(entity:Entity = null) : void
      {
         var sandEmitter:SandDiggingParticles = null;
         var sandEntity:Entity = null;
         var hand:Entity = Skin(shellApi.player.get(Skin)).getSkinPartEntity("item");
         var handSpatial:Spatial = hand.get(Spatial);
         TweenUtils.globalTo(this,handSpatial,0.3,{"rotation":-20},"shovel_rot");
         if(!sandOn)
         {
            sandOn = true;
            sandEmitter = new SandDiggingParticles();
            sandEmitter.init();
            sandEntity = EmitterCreator.create(this,super._hitContainer,sandEmitter,15,30,player,"sandEntity",player.get(Spatial));
            sandEntity.add(new Id("sandEntity"));
         }
      }
      
      private function resetShovel(entity:Entity = null) : void
      {
         var hand:Entity = Skin(shellApi.player.get(Skin)).getSkinPartEntity("item");
         var handSpatial:Spatial = hand.get(Spatial);
         TweenUtils.globalTo(this,handSpatial,0.3,{"rotation":50},"shovel_rot2");
         sandScale -= 0.25;
         TweenUtils.globalTo(this,sand.get(Spatial),0.3,{"scaleY":sandScale},"sand_scale");
         shellApi.triggerEvent("dig");
      }
      
      private function removeSand() : void
      {
         var lookData:LookData = new LookData();
         lookData.applyAspect(new LookAspectData("item","empty"));
         SkinUtils.applyLook(player,lookData,false);
         this.removeEntity(this.getEntityById("sandClick"));
         var sand:Entity = this.getEntityById("sandEntity");
         var emitter:Emitter = sand.get(Emitter);
         emitter.remove = true;
         emitter.emitter.counter.stop();
         Dialog(player.get(Dialog)).sayById("whatsThis");
         SceneUtil.lockInput(this,false);
      }
      
      private function setupDodoClick() : void
      {
         var i:uint = 0;
         var int:Interaction = null;
         for(i = 1; i <= 5; )
         {
            int = this.getEntityById("dodo" + i).get(Interaction);
            int.click = new Signal();
            int.click.add(sayDodo);
            i++;
         }
         int = octavian.get(Interaction);
         int.click = new Signal();
         ToolTipCreator.removeFromEntity(octavian);
      }
      
      private function sayDodo(entity:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("hungry");
      }
      
      private function setupDoorBlock() : void
      {
         var door:Entity = super.getEntityById("doorJungle");
         var scenenteraction:SceneInteraction = door.get(SceneInteraction);
         var interaction:Interaction = door.get(Interaction);
         scenenteraction.offsetX = 0;
         interaction.click = new Signal();
         interaction.click.add(moveToJungleDoor);
      }
      
      private function moveToJungleDoor(door:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("stopOctavian");
      }
   }
}

