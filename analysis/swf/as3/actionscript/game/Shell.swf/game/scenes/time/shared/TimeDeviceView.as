package game.scenes.time.shared
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.scene.template.CharacterGroup;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.aztec.Aztec;
   import game.scenes.time.china.China;
   import game.scenes.time.edison.Edison;
   import game.scenes.time.everest.Everest;
   import game.scenes.time.france.France;
   import game.scenes.time.graff.Graff;
   import game.scenes.time.greece.Greece;
   import game.scenes.time.lewis.Lewis;
   import game.scenes.time.mainStreet.MainStreet;
   import game.scenes.time.mali.Mali;
   import game.scenes.time.renaissance.Renaissance;
   import game.scenes.time.viking.Viking;
   import game.ui.popup.Popup;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class TimeDeviceView extends Popup
   {
      
      private var events:TimeEvents;
      
      private var readyToTravel:Boolean = false;
      
      private var hintTimer:TimedEvent;
      
      private var spinDuration:Number = 1;
      
      private var spinRotation:Number = 0;
      
      private var times:Dictionary;
      
      private var locations:Array = ["Greece","Viking","Mali","Renaissance","Aztec","China","Graff","Lewis","Edison","France","Everest"];
      
      private var targetTime:TimeDeviceData;
      
      private var content:MovieClip;
      
      private var hand:Entity;
      
      private var timeDisplays:Vector.<TextField>;
      
      public function TimeDeviceView(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         events = null;
         locations = null;
         times = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.pauseParent = true;
         super.darkenBackground = true;
         super.groupPrefix = "scenes/time/shared/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(setupHeads);
         super.loadFiles(["timeDeviceView.swf","npcs.xml"]);
      }
      
      public function setupHeads() : void
      {
         super.screen = super.getAsset("timeDeviceView.swf",true) as MovieClip;
         super.loadCloseButton();
         content = super.screen.content;
         content.x = shellApi.viewportWidth / 2;
         content.y = shellApi.viewportHeight / 2;
         var characterGroup:CharacterGroup = new CharacterGroup();
         characterGroup.setupGroup(this,content,super.getData("npcs.xml"),allCharactersLoaded);
      }
      
      protected function allCharactersLoaded() : void
      {
         var i:int = 0;
         var head:Entity = null;
         var headclip:Display = null;
         var positionClip:MovieClip = null;
         var faceContainer:DisplayObjectContainer = content["faces"];
         for(i = 1; i < 12; )
         {
            head = super.getEntityById("head" + i);
            headclip = head.get(Display);
            positionClip = faceContainer["face" + i];
            positionClip.y = positionClip.y + 20;
            headclip.setContainer(positionClip);
            i++;
         }
         loaded();
      }
      
      override public function loaded() : void
      {
         events = shellApi.islandEvents as TimeEvents;
         times = new Dictionary();
         times["Greece"] = new TimeDeviceData(Greece,120,"0328BC","goldenVase");
         times["Viking"] = new TimeDeviceData(Viking,150,"0831AD","amulet");
         times["Mali"] = new TimeDeviceData(Mali,180,"1387AD","saltRocks");
         times["Renaissance"] = new TimeDeviceData(Renaissance,210,"1516AD","notebook");
         times["Aztec"] = new TimeDeviceData(Aztec,240,"1519AD","sunstone");
         times["China"] = new TimeDeviceData(China,270,"1593AD","stoneBowl");
         times["Graff"] = new TimeDeviceData(Graff,300,"1776AD","declaration");
         times["Lewis"] = new TimeDeviceData(Lewis,330,"1805AD","silverMedal");
         times["Edison"] = new TimeDeviceData(Edison,0,"1877AD","phonograph");
         times["France"] = new TimeDeviceData(France,30,"1882AD","statuette");
         times["Everest"] = new TimeDeviceData(Everest,60,"1953AD","goggles");
         var date:Date = new Date();
         times["MainStreet"] = new TimeDeviceData(MainStreet,90,date.fullYear.toString() + "AD","time_repaired");
         date.setFullYear(date.fullYear + 50);
         times["MainStreetFuture"] = new TimeDeviceData(MainStreet,90,date.fullYear.toString() + "AD","time_repaired");
         hand = EntityUtils.createSpatialEntity(this,content["hand"]);
         setupKnob();
         setUpGears();
         setUpFlash();
         setUpLid();
         setUpDial();
         setupButtons();
         openWatch();
         super.loaded();
      }
      
      private function setUpGears() : void
      {
         var clip:MovieClip = null;
         var i:int = 0;
         for(i = 0; i < 4; )
         {
            if(i < 3)
            {
               clip = content["reverse" + i];
               EntityUtils.createSpatialEntity(this,clip).add(new Id(clip.name));
            }
            clip = content["forward" + i];
            EntityUtils.createSpatialEntity(this,clip).add(new Id(clip.name));
            i++;
         }
      }
      
      private function setUpDial() : void
      {
         var clip:MovieClip = null;
         var entity:* = null;
         var blurClip:MovieClip = null;
         var blur:Entity = null;
         var tf:TextField = null;
         var i:int = 0;
         var dial:MovieClip = content["dial"];
         var format:TextFormat = new TextFormat(null,12,0,true);
         format.align = "center";
         timeDisplays = new Vector.<TextField>();
         for(i = 0; i < 6; )
         {
            clip = dial["d" + i];
            blurClip = clip["blur"];
            blur = EntityUtils.createSpatialEntity(this,blurClip);
            blur.add(new Id("blur" + i));
            TimelineUtils.convertClip(blurClip,this,blur,null,false);
            EntityUtils.visible(blur,false,true);
            tf = new TextField();
            tf.defaultTextFormat = format;
            tf.alpha = 0.5;
            tf.x = -7;
            tf.width = 14;
            tf.y = -9;
            tf.height = 17;
            clip.addChild(tf);
            timeDisplays.push(tf);
            i++;
         }
      }
      
      private function setUpLid() : void
      {
         var clip:MovieClip = content["lid"];
         var entity:Entity = TimelineUtils.convertClip(clip,this,null,null,false);
         entity.add(new Id("lid"));
      }
      
      private function setUpFlash() : void
      {
         var clip:MovieClip = content["flash"];
         clip.mouseChildren = clip.mouseEnabled = false;
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip);
         TimelineUtils.convertClip(clip,this,entity,null,false);
         entity.add(new Id("flash"));
      }
      
      private function get highPerformance() : Boolean
      {
         return 60 <= PerformanceUtils.qualityLevel;
      }
      
      public function openWatch() : void
      {
         var entity:Entity = getEntityById("lid");
         var timeline:Timeline = entity.get(Timeline);
         SceneUtil.delay(this,0.25,Command.create(onOpenWatchDelay,timeline));
      }
      
      private function onOpenWatchDelay(timeline:Timeline) : void
      {
         if(highPerformance)
         {
            timeline.gotoAndPlay("opening");
         }
         else
         {
            timeline.gotoAndStop("open");
         }
      }
      
      private function setupButtons() : void
      {
         var sceneName:String = null;
         var index:uint = 0;
         var timeData:TimeDeviceData = null;
         var subLevel:Number = Number(shellApi.sceneName.charAt(shellApi.sceneName.length - 1));
         var arrayNum:int = -1;
         if(subLevel)
         {
            sceneName = shellApi.sceneName.substr(0,shellApi.sceneName.length - 1);
         }
         else
         {
            sceneName = shellApi.sceneName;
         }
         index = 0;
         while(index < locations.length)
         {
            setupButton(locations[index]);
            if(locations[index] == sceneName)
            {
               arrayNum = int(index);
            }
            index++;
         }
         if(arrayNum > -1)
         {
            timeData = times[locations[arrayNum]];
            setHand(timeData.rotation);
            setDial(timeData.date);
            targetTime = timeData;
            setupButton("MainStreet");
         }
         else if(sceneName == "Future" || sceneName == "Future2" || sceneName == "Desolation" || sceneName == "AdStreet")
         {
            setupButton("MainStreet");
            setHand(90);
            setDial((new Date().fullYear + 50).toString() + "AD");
         }
         else
         {
            setupButton("MainStreet");
            setHand(90);
            setDial(new Date().fullYear.toString() + "AD");
         }
      }
      
      private function setupKnob() : void
      {
         var clip:MovieClip = content.knob;
         var knob:Entity = EntityUtils.createSpatialEntity(this,clip);
         var interaction:Interaction = InteractionCreator.addToEntity(knob,["click"]);
         interaction.click.add(handleTimeTravel);
         TimelineUtils.convertAllClips(clip,null,this,false,32,knob);
         ToolTipCreator.addToEntity(knob);
         Timeline(knob.get(Timeline)).gotoAndStop("down");
         clip = content.hint;
         TextUtils.refreshText(clip.hint,"CreativeBlock BB");
         var hint:Entity = EntityUtils.createSpatialEntity(this,clip).add(new Id("hint"));
         Display(hint.get(Display)).alpha = 0;
      }
      
      private function setupButton(name:String) : void
      {
         var timeData:TimeDeviceData = times[name];
         var clip:MovieClip = content.getChildByName(name) as MovieClip;
         var button:Entity = ButtonCreator.createButtonEntity(clip,this,Command.create(pickScene,timeData));
         checkButton(button,timeData.event);
      }
      
      private function checkButton(button:Entity, event:String) : void
      {
         var setCleared:Boolean = false;
         var won:Boolean = false;
         var timeline:Timeline = button.get(Timeline);
         var but:Button = button.get(Button);
         timeline.gotoAndStop("up");
         if(event == "time_repaired" && shellApi.checkEvent("time_repaired"))
         {
            if(shellApi.checkItemEvent("medalTime"))
            {
               timeline.gotoAndStop("cleared");
               but.isDisabled = true;
            }
            else
            {
               timeline.gotoAndPlay("cleared");
               but.isDisabled = true;
            }
         }
         else if(shellApi.checkEvent("returned_" + event))
         {
            timeline.gotoAndStop("cleared");
            but.isDisabled = true;
         }
      }
      
      private function handleTimeTravel(ent:Entity) : void
      {
         var flashEntity:Entity = null;
         if(readyToTravel)
         {
            if(highPerformance)
            {
               flashEntity = getEntityById("flash");
               Timeline(flashEntity.get(Timeline)).play();
            }
            Timeline(ent.get(Timeline)).gotoAndPlay("lower");
            SceneUtil.delay(this,1.5,teleport);
            shellApi.triggerEvent("device_warp");
            hideHint();
         }
      }
      
      private function teleport() : void
      {
         super.shellApi.triggerEvent("teleport",true);
         super.shellApi.loadScene(targetTime.scene);
      }
      
      private function pickScene(ent:Entity, timeData:TimeDeviceData) : void
      {
         targetTime = timeData;
         setPressed(ent);
         deactivateKnob();
         turnHand(timeData);
         shellApi.triggerEvent("device_select");
      }
      
      private function setPressed(ent:Entity) : void
      {
         if(!Button(ent.get(Button)).isDisabled)
         {
            Timeline(ent.get(Timeline)).gotoAndStop("over");
         }
      }
      
      private function setHand(rotation:Number) : void
      {
         trace("Checking TimeDevice hand rotation:",rotation);
         if(!isNaN(rotation))
         {
            Spatial(hand.get(Spatial)).rotation = rotation;
         }
      }
      
      private function setDial(date:String, spin:Boolean = false) : void
      {
         var entity:Entity = null;
         var tf:TextField = null;
         var time:Timeline = null;
         var i:uint = 0;
         for(i = 0; i < 6; )
         {
            entity = getEntityById("blur" + i);
            EntityUtils.visible(entity,spin);
            time = entity.get(Timeline);
            if(spin)
            {
               time.play();
            }
            else
            {
               time.stop();
            }
            tf = timeDisplays[i];
            tf.text = date.charAt(i);
            tf.visible = !spin;
            i++;
         }
      }
      
      private function turnHand(timeData:TimeDeviceData) : void
      {
         var gear:Entity = null;
         var i:uint = 0;
         var direction:int = 1;
         var spatial:Spatial = hand.get(Spatial);
         var dif:Number = timeData.rotation - spatial.rotation;
         if(dif > 180)
         {
            dif -= 360;
         }
         if(dif < -180)
         {
            dif += 360;
         }
         if(dif < 0)
         {
            direction = -1;
         }
         spinRotation = direction * 360 + timeData.rotation;
         dif = spinRotation - spatial.rotation;
         if(Math.abs(dif) < 360)
         {
            spinRotation += direction * 360;
         }
         TweenUtils.entityTo(hand,Spatial,spinDuration,{
            "rotation":spinRotation,
            "ease":Quad.easeIn,
            "onComplete":onHandReady
         });
         var foreGears:Number = 4;
         var revGears:Number = 3;
         if(highPerformance)
         {
            for(i = 0; i < foreGears; )
            {
               gear = getEntityById("forward" + i);
               TweenUtils.entityTo(gear,Spatial,spinDuration,{
                  "rotation":spinRotation / 2,
                  "ease":Quad.easeIn
               });
               if(i < revGears)
               {
                  gear = getEntityById("reverse" + i);
                  TweenUtils.entityTo(gear,Spatial,spinDuration,{
                     "rotation":-spinRotation / 2,
                     "ease":Quad.easeIn
                  });
               }
               i++;
            }
            setDial(timeData.date,true);
         }
      }
      
      private function onHandReady() : void
      {
         Spatial(hand.get(Spatial)).rotation = targetTime.rotation;
         setDial(targetTime.date);
         activateKnob();
         readyToTravel = true;
         shellApi.triggerEvent("device_energize");
      }
      
      private function deactivateKnob() : void
      {
         var button:Entity = getEntityById("knob");
         var TL:Timeline = Timeline(button.get(Timeline));
         if(TL.currentFrameData.label != "down")
         {
            TL.gotoAndPlay("lower");
         }
         hideHint();
      }
      
      private function activateKnob() : void
      {
         var button:Entity = getEntityById("knob");
         Timeline(button.get(Timeline)).gotoAndPlay("raise");
         hintTimer = SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,hintAppears,true),"hintTimer");
      }
      
      private function hintAppears() : void
      {
         var hint:Entity = getEntityById("hint");
         TweenUtils.entityTo(hint,Display,1,{"alpha":1});
      }
      
      private function hideHint() : void
      {
         if(hintTimer)
         {
            hintTimer.stop();
         }
         EntityUtils.getDisplay(getEntityById("hint")).alpha = 0;
      }
   }
}

