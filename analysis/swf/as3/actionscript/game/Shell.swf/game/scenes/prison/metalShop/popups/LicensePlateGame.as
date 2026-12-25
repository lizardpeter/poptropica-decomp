package game.scenes.prison.metalShop.popups
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.motion.ShakeMotion;
   import game.components.motion.Threshold;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMasterVariable;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.text.TextStyleData;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.prison.PrisonEvents;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.popup.Popup;
   import game.util.ArrayUtils;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TweenUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class LicensePlateGame extends Popup
   {
      
      private var _events:PrisonEvents;
      
      public var completeSignal:Signal = new Signal();
      
      private var onePlateMade:Boolean = false;
      
      private var gameStarted:Boolean = false;
      
      private var gameComplete:Boolean = false;
      
      private var overHeated:Boolean = false;
      
      private var score:int = 0;
      
      private var quota:int = 5;
      
      private var overheatQuota:int = 7;
      
      private var daysInPrison:int = 0;
      
      private var timelimit:Number = 90;
      
      private var plateSlideSpeed:Number = 100;
      
      private var timerDelay:TimedEvent;
      
      private var timeLeft:int;
      
      private var belt:Entity;
      
      private var light:Entity;
      
      private var gauge:Entity;
      
      private var gaugeHand:Entity;
      
      private var gaugePipe:Entity;
      
      private var timer:Entity;
      
      private var quotaText:Entity;
      
      private var plateDisplay:Entity;
      
      private var stamper:Entity;
      
      private var backGround:Entity;
      
      private var foreGround:Entity;
      
      private var leadingPlate:Entity;
      
      private var buttons:Vector.<Entity>;
      
      private var sparks:Vector.<Entity>;
      
      private var platesVect:Vector.<Entity>;
      
      private var currPlate:int = 0;
      
      private var endEvent:String;
      
      private const PLATES:String = "plates";
      
      private const STAMPSYTLE:String = "plate";
      
      private const UISYTLE:String = "nixie";
      
      public function LicensePlateGame(container:DisplayObjectContainer = null, currentPlates:int = 0)
      {
         this.score = currentPlates;
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "scenes/prison/metalShop/popups/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["licensePlateGame.swf"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("licensePlateGame.swf",true) as MovieClip;
         daysInPrison = shellApi.getUserField("prisonDaysInPrison",shellApi.island);
         super.letterbox(super.screen.content,new Rectangle(0,0,960,640));
         this.darkenAlpha = 0.84;
         super.loadCloseButton();
         super.loaded();
         SceneUtil.lockInput(this,true);
         this.addSystem(new ThresholdSystem());
         this.addSystem(new ShakeMotionSystem());
         this.addSystem(new VariableTimelineSystem());
         applyDifficultyScale();
         setupButtons();
         setupUI();
         setupLicensePlates();
         if(!shellApi.checkEvent("metal_day_1_complete"))
         {
            startGuidePopup();
         }
         else
         {
            setTimer(4,startGame);
         }
      }
      
      private function startGuidePopup() : void
      {
         var popup:LicensePlateGuide = this.addChildGroup(new LicensePlateGuide(container)) as LicensePlateGuide;
         popup.closeClicked.addOnce(guideComplete);
      }
      
      private function guideComplete(... p) : void
      {
         setTimer(4,startGame);
      }
      
      private function applyDifficultyScale(... p) : void
      {
         if(shellApi.checkEvent("metal_day_1_complete"))
         {
            quota = 5;
         }
         else
         {
            quota = 3;
            timeLeft = 60;
         }
      }
      
      private function setupButtons() : void
      {
         var inter:Interaction = null;
         var tf:Entity = null;
         var i:int = 0;
         var clip:MovieClip = null;
         var buttonAnim:Entity = null;
         buttons = new Vector.<Entity>();
         for(i = 0; i < 8; )
         {
            clip = super.screen.content["button" + i];
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapUtils.convertContainer(clip["bg"],1);
            }
            buttonAnim = EntityUtils.createSpatialEntity(this,clip);
            buttonAnim.add(new Id("button" + i));
            inter = InteractionCreator.addToEntity(buttonAnim,["click"]);
            inter.click.add(pressedButton);
            ToolTipCreator.addToEntity(buttonAnim);
            tf = makeTextField(buttonAnim," ",null,80,80,"tf",new Point(0,0),80);
            tf.add(new Id("tf"));
            EntityUtils.addParentChild(tf,buttonAnim);
            buttons.push(buttonAnim);
            i++;
         }
      }
      
      private function makeTextField(parent:Entity, text:String, styleId:String, width:Number = 80, height:Number = 100, tfName:String = "tf", offset:Point = null, size:int = 52) : Entity
      {
         var styleData:TextStyleData = null;
         var parentDisplay:MovieClip = Display(parent.get(Display)).displayObject;
         var textfield:TextField = parentDisplay[tfName];
         if(styleId != null)
         {
            styleData = shellApi.textManager.getStyleData("ui",styleId);
            styleData.size = size;
            TextUtils.applyStyle(styleData,textfield);
         }
         textfield.alwaysShowSelection = false;
         textfield.selectable = false;
         textfield.text = text;
         if(width)
         {
            textfield.width = width;
         }
         if(height)
         {
            textfield.height = height;
         }
         textfield.embedFonts = true;
         if(offset)
         {
            textfield.x += offset.x;
            textfield.y += offset.y;
         }
         return EntityUtils.createSpatialEntity(this,textfield,parentDisplay);
      }
      
      private function pressedButton(button:Entity, ... p) : void
      {
         var up:Function = null;
         var buttonTf:Entity = null;
         var buttonText:TextField = null;
         var license:LicensePlate = null;
         if(!gameComplete && gameStarted)
         {
            up = Command.create(TweenUtils.entityTo,button,Spatial,0.2,{"scale":1});
            TweenUtils.entityTo(button,Spatial,0.2,{
               "scale":0.93,
               "onComplete":up
            });
            buttonSound();
            buttonTf = Children(button.get(Children)).getChildByName("tf");
            buttonText = Display(buttonTf.get(Display)).displayObject;
            license = leadingPlate.get(LicensePlate);
            if(license.pushInputText(buttonText.text))
            {
               stampPlate(license.textPos - 1);
               if(license.plateFull)
               {
                  SceneUtil.delay(this,0.5,speedUpPlate);
               }
            }
         }
      }
      
      private function speedUpPlate(... p) : void
      {
         Motion(leadingPlate.get(Motion)).velocity.x = -plateSlideSpeed * 2.55;
         TimelineMasterVariable(belt.get(TimelineMasterVariable)).frameRate = 38;
      }
      
      private function stampPlate(i:int = 0) : void
      {
         var targ:Point = EntityUtils.getPosition(leadingPlate);
         EntityUtils.position(stamper,targ.x,targ.y);
         var tl:Timeline = stamper.get(Timeline);
         tl.gotoAndPlay("extend");
         tl.handleLabel("impact",stampSound);
         tl.handleLabel("retract",updatePlateText);
         var follow:FollowTarget = new FollowTarget(leadingPlate.get(Spatial),1);
         follow.offset = new Point(0,0);
         switch(i)
         {
            case 0:
               follow.offset.x = -100;
               break;
            case 1:
               follow.offset.x = -50;
               break;
            case 2:
               follow.offset.x = 2;
               break;
            case 3:
               follow.offset.x = 52;
               break;
            case 4:
               follow.offset.x = 102;
         }
         stamper.add(follow);
      }
      
      private function updatePlateText(... p) : void
      {
         var i:int = 0;
         var child:Entity = null;
         var display:Display = null;
         var childs:Children = leadingPlate.get(Children);
         var license:LicensePlate = leadingPlate.get(LicensePlate);
         for(i = 0; i < 5; )
         {
            child = childs.getChildByName("tf" + i);
            if(child)
            {
               display = child.get(Display);
               display.displayObject.text = license.getTextAt(i);
            }
            i++;
         }
      }
      
      private function buttonSound(... p) : void
      {
         AudioUtils.play(this,"effects/switch_03.mp3",1);
      }
      
      private function stampSound(... p) : void
      {
         AudioUtils.play(this,"effects/machine_impact_01.mp3",1);
      }
      
      private function setupUI() : void
      {
         var tf:Entity = null;
         var j:int = 0;
         var k:int = 0;
         var i:int = 0;
         var l:int = 0;
         var spark:Entity = null;
         this.addSystem(new VariableTimelineSystem());
         var clip:MovieClip = super.screen.content["belt"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         belt = EntityUtils.createMovingTimelineEntity(this,clip,null,false,16);
         clip = super.screen.content["lights"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         light = EntityUtils.createMovingTimelineEntity(this,clip);
         clip = super.screen.content["gauge"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         gauge = EntityUtils.createSpatialEntity(this,clip);
         gaugeHand = EntityUtils.createSpatialEntity(this,clip["hand"]);
         EntityUtils.addParentChild(gaugeHand,gauge);
         gaugePipe = EntityUtils.createMovingTimelineEntity(this,clip["pipe"]);
         var shake:ShakeMotion = new ShakeMotion(new RectangleZone(-3,0,3,0));
         shake.onInterval = 1.9;
         shake.offInterval = 1.75;
         shake.shaking = false;
         shake.active = false;
         gauge.add(shake);
         gauge.add(new SpatialAddition());
         timer = EntityUtils.createSpatialEntity(this,super.screen.content["timer"]);
         var convString:Array = "0003".split("");
         for(j = 0; j < convString.length; )
         {
            tf = makeTextField(timer,convString[j],null,80,100,"tf" + j,new Point(-21,0));
            tf.add(new Id("tf" + j));
            EntityUtils.addParentChild(tf,timer);
            j++;
         }
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(timer));
         clip = super.screen.content["quota"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip["bg"],PerformanceUtils.defaultBitmapQuality + 1);
         }
         quotaText = EntityUtils.createSpatialEntity(this,clip);
         if(quota < 10)
         {
            convString = ("0" + score + "0" + quota).split("");
         }
         else
         {
            convString = ("0" + score + quota).split("");
         }
         k = 0;
         while(k < convString.length)
         {
            tf = makeTextField(quotaText,convString[k],null,80,100,"tf" + k,new Point(-21,0));
            tf.add(new Id("tf" + k));
            EntityUtils.addParentChild(tf,quotaText);
            k++;
         }
         clip = super.screen.content["plateDisplay"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip["bg"],PerformanceUtils.defaultBitmapQuality + 1);
         }
         plateDisplay = EntityUtils.createSpatialEntity(this,clip);
         plateDisplay.add(new Sleep(false,true));
         for(i = 0; i < 5; )
         {
            tf = makeTextField(plateDisplay," ",null,80,108,"tf" + i,new Point(-20,0));
            tf.add(new Id("tf" + i));
            EntityUtils.addParentChild(tf,plateDisplay);
            i++;
         }
         clip = super.screen.content["stamper"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            stamper = EntityUtils.createMovingTimelineEntity(this,clip);
            stamper = BitmapTimelineCreator.convertToBitmapTimeline(stamper,clip,true,null,PerformanceUtils.defaultBitmapQuality + 1);
         }
         else
         {
            stamper = EntityUtils.createMovingTimelineEntity(this,clip);
         }
         stamper.add(new Sleep(false,true));
         clip = super.screen.content["FG"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         foreGround = EntityUtils.createSpatialEntity(this,clip);
         clip = super.screen.content["BG"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         backGround = EntityUtils.createSpatialEntity(this,clip);
         sparks = new Vector.<Entity>();
         for(l = 0; l < 4; )
         {
            spark = EntityUtils.createMovingTimelineEntity(this,super.screen.content["spark" + l]);
            sparks.push(spark);
            l++;
         }
      }
      
      private function setTimer(time:int, complete:Function) : void
      {
         timeLeft = time;
         timerDelay = new TimedEvent(1,0,Command.create(tickTimer,time,complete));
         SceneUtil.addTimedEvent(this,timerDelay);
      }
      
      private function tickTimer(time:Number, complete:Function) : void
      {
         var tfEnt:Entity = null;
         var tf:TextField = null;
         var convString:Array = null;
         var tResult:int = 0;
         var i:int = 0;
         timeLeft -= 1;
         var children:Children = timer.get(Children);
         if(timeLeft < 10)
         {
            convString = ("000" + timeLeft).split("");
         }
         else if(timeLeft > 0)
         {
            if(timeLeft == 60)
            {
               convString = "0100".split("");
            }
            else if(timeLeft > 60)
            {
               tResult = timeLeft - 60;
               if(tResult < 10)
               {
                  convString = ("010" + tResult).split("");
               }
               else
               {
                  convString = ("01" + tResult).split("");
               }
            }
            else
            {
               convString = ("00" + timeLeft).split("");
            }
         }
         else
         {
            convString = "0000".split("");
         }
         i = 0;
         while(i < convString.length)
         {
            tfEnt = children.getChildByName("tf" + i);
            if(tfEnt)
            {
               tf = tfEnt.get(Display).displayObject;
               tf.text = convString[i];
            }
            i++;
         }
         if(timeLeft <= 0)
         {
            timeLeft = 0;
            timerDelay.stop();
            complete();
            AudioUtils.play(this,"effects/countdown_01.mp3",0.8);
         }
         else if(timeLeft <= 5)
         {
            AudioUtils.play(this,"effects/countdown_02.mp3",0.8);
         }
      }
      
      private function setupLicensePlates() : void
      {
         var i:int = 0;
         platesVect = new Vector.<Entity>();
         for(i = 0; i < quota; )
         {
            this.loadFile("licensePlate.swf",Command.create(setupLicensePlate,i));
            i++;
         }
      }
      
      private function setupLicensePlate(plateAsset:MovieClip, i:int = 0) : void
      {
         var j:int = 0;
         var tfEnt:Entity = null;
         var clip:MovieClip = plateAsset;
         clip = super.screen.content.addChild(clip) as MovieClip;
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(clip["bg"],PerformanceUtils.defaultBitmapQuality + 1);
         }
         var plate:Entity = EntityUtils.createMovingEntity(this,clip);
         plate.add(new Sleep(false,true));
         for(j = 0; j < 5; )
         {
            tfEnt = makeTextField(plate," ",null,150,100,"tf" + j,new Point(-54,0));
            tfEnt.add(new Id("tf" + j));
            EntityUtils.addParentChild(tfEnt,plate);
            j++;
         }
         var licensePlate:LicensePlate = new LicensePlate();
         licensePlate.targetText = generatePlate(5);
         plate.add(licensePlate);
         Spatial(plate.get(Spatial)).x = 1200;
         Spatial(plate.get(Spatial)).y = 505;
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(plate));
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(belt));
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(backGround));
         platesVect.push(plate);
         if(i >= quota - 1)
         {
            loadFinished();
         }
      }
      
      private function loadFinished() : void
      {
         SceneUtil.lockInput(this,false);
         currPlate = 0;
         leadingPlate = platesVect[currPlate];
      }
      
      private function generatePlate(length:int = 5) : String
      {
         var i:int = 0;
         var chars:String = "BCDFGHJKLMNPQRSTVWXYZ0123456789";
         var numChars:int = chars.length - 1;
         var plateText:String = "";
         for(i = 0; i < length; )
         {
            plateText += chars.charAt(GeomUtils.randomInt(0,numChars));
            i++;
         }
         return plateText;
      }
      
      private function startGame(... p) : void
      {
         if(!gameStarted)
         {
            gameStarted = true;
            launchPlate(leadingPlate);
            setTimer(timelimit,Command.create(completeGame,"timeOut"));
         }
      }
      
      private function launchPlate(plate:Entity) : void
      {
         var license:LicensePlate = null;
         var buttonString:String = null;
         var textArray:Array = null;
         var i:int = 0;
         var tfEnt:Entity = null;
         var buttonText:TextField = null;
         var thresh:Threshold = null;
         if(!gameComplete)
         {
            SceneUtil.lockInput(this,false);
            Sleep(plate.get(Sleep)).sleeping = false;
            Spatial(plate.get(Spatial)).x = 1200;
            Motion(plate.get(Motion)).velocity.x = -plateSlideSpeed;
            if(!Timeline(belt.get(Timeline)).playing)
            {
               Timeline(belt.get(Timeline)).play();
               AudioUtils.play(this,"effects/treadmill_servo_01_loop.mp3",0.55,true);
            }
            TimelineMasterVariable(belt.get(TimelineMasterVariable)).frameRate = 16;
            license = plate.get(LicensePlate);
            buttonString = license.targetText + generatePlate(3);
            textArray = buttonString.split("");
            ArrayUtils.shuffleArray(textArray);
            for(i = 0; i < buttons.length; )
            {
               tfEnt = Children(buttons[i].get(Children)).getChildByName("tf");
               buttonText = tfEnt.get(Display).displayObject;
               buttonText.text = textArray[i];
               i++;
            }
            thresh = new Threshold("x","<");
            thresh.threshold = -155;
            thresh.entered.addOnce(Command.create(scorePlate,plate));
            plate.add(thresh);
            updatePlateDisplay(license.targetText);
            enterPlateDisplay();
         }
         else
         {
            Motion(plate.get(Motion)).zeroMotion();
         }
      }
      
      private function enterPlateDisplay(onComplete:Function = null) : void
      {
         EntityUtils.position(plateDisplay,435,-32);
         TweenUtils.entityTo(plateDisplay,Spatial,0.7,{
            "y":140,
            "ease":Bounce.easeOut,
            "onComplete":onComplete
         });
         AudioUtils.play(this,"effects/metal_hit_01.mp3",1.4);
      }
      
      private function exitPlateDisplay(onComplete:Function = null) : void
      {
         EntityUtils.position(plateDisplay,435,140);
         TweenUtils.entityTo(plateDisplay,Spatial,0.7,{
            "y":308,
            "ease":Bounce.easeOut,
            "onComplete":onComplete
         });
         AudioUtils.play(this,"effects/metal_hit_01.mp3",1.4);
      }
      
      private function updatePlateDisplay(plateText:String) : void
      {
         var i:int = 0;
         var ch:Entity = null;
         var childDisp:Display = null;
         var textArray:Array = plateText.split("");
         var childs:Children = plateDisplay.get(Children);
         for(i = 0; i < textArray.length; )
         {
            ch = childs.getChildByName("tf" + i);
            if(ch)
            {
               childDisp = ch.get(Display);
               childDisp.displayObject.text = textArray[i];
            }
            i++;
         }
      }
      
      private function scorePlate(plate:Entity) : void
      {
         var i:int = 0;
         SceneUtil.lockInput(this);
         var license:LicensePlate = plate.get(LicensePlate);
         var targetAsArray:Array = license.targetText.split("");
         var matches:int = 0;
         for(i = 0; i < targetAsArray.length; )
         {
            if(targetAsArray[i] == license.getTextAt(i))
            {
               matches++;
            }
            i++;
         }
         if(matches == targetAsArray.length)
         {
            grantPoint(plate);
         }
         else
         {
            denyPoint(plate);
         }
         if(currPlate + 1 < platesVect.length)
         {
            currPlate++;
            Sleep(leadingPlate.get(Sleep)).sleeping = true;
            leadingPlate = platesVect[currPlate];
            exitPlateDisplay(Command.create(launchPlate,leadingPlate));
         }
         else
         {
            resetPlates();
            exitPlateDisplay(Command.create(launchPlate,leadingPlate));
         }
      }
      
      private function resetPlates() : void
      {
         var licensePlate:LicensePlate = null;
         var plate:Entity = null;
         var i:int = 0;
         var childs:Children = null;
         var j:int = 0;
         var ch:Entity = null;
         var childDisp:Display = null;
         currPlate = 0;
         for(i = 0; i < platesVect.length; )
         {
            plate = platesVect[i];
            plate.add(new Motion());
            plate.get(Spatial).x = 1200;
            licensePlate = plate.get(LicensePlate);
            licensePlate.targetText = generatePlate(5);
            licensePlate.resetInput();
            childs = plate.get(Children);
            for(j = 0; j < childs.children.length; )
            {
               ch = childs.getChildByName("tf" + j);
               if(ch)
               {
                  childDisp = ch.get(Display);
                  TextField(childDisp.displayObject).text = " ";
               }
               j++;
            }
            i++;
         }
         leadingPlate = platesVect[0];
      }
      
      private function grantPoint(plate:Entity) : void
      {
         Timeline(light.get(Timeline)).gotoAndPlay("greenFlash");
         AudioUtils.play(this,"effects/points_ping_02e.mp3",1);
         exitPlateDisplay(addScore);
      }
      
      private function denyPoint(plate:Entity) : void
      {
         Timeline(light.get(Timeline)).gotoAndPlay("redFlash");
         AudioUtils.play(this,"effects/alarm_04.mp3",1);
         exitPlateDisplay(null);
      }
      
      private function completeGame(endEvent:String) : void
      {
         this.endEvent = endEvent;
         SceneUtil.lockInput(this,true);
         var TL:Timeline = Timeline(light.get(Timeline));
         if(endEvent == "timeOut")
         {
            AudioUtils.play(this,"effects/achievement_02.mp3",0.8);
            TL.gotoAndPlay("flashRed");
            TL.handleLabel("redEnd",Command.create(TL.gotoAndPlay,"flashRed"));
         }
         else if(endEvent == "quotaMet")
         {
            AudioUtils.play(this,"effects/achievement_02.mp3",0.8);
            TL.gotoAndPlay("flashGreen");
            TL.handleLabel("greenEnd",Command.create(TL.gotoAndPlay,"flashGreen"));
         }
         else if(endEvent == "overHeat")
         {
            AudioUtils.play(this,"effects/alarm_04.mp3",1);
            TL.gotoAndPlay("flashRed");
            TL.handleLabel("redEnd",Command.create(TL.gotoAndPlay,"flashRed"));
         }
         else
         {
            AudioUtils.play(this,"effects/alarm_04.mp3",1);
            TL.gotoAndPlay("flashRed");
            TL.handleLabel("redEnd",Command.create(TL.gotoAndPlay,"flashRed"));
         }
         Timeline(belt.get(Timeline)).stop();
         AudioUtils.stop(this,"effects/treadmill_servo_01_loop.mp3");
         for each(var plate:Entity in platesVect)
         {
            Motion(plate.get(Motion)).zeroMotion();
         }
         SceneUtil.delay(this,2.5,close);
      }
      
      private function addScore(... p) : void
      {
         var tfEnt:Entity = null;
         var tf:TextField = null;
         var convString:Array = null;
         var i:int = 0;
         onePlateMade = true;
         score++;
         var children:Children = quotaText.get(Children);
         if(score < 10)
         {
            if(quota < 10)
            {
               convString = ("0" + score + "0" + quota).split("");
            }
            else
            {
               convString = ("0" + score + quota).split("");
            }
         }
         else if(quota < 10)
         {
            convString = (score + "0" + quota).split("");
         }
         else
         {
            convString = (String(score + quota)).split("");
         }
         i = 0;
         while(i < convString.length)
         {
            tfEnt = children.getChildByName("tf" + i);
            if(tfEnt)
            {
               tf = tfEnt.get(Display).displayObject;
               tf.text = convString[i];
            }
            i++;
         }
         increaseTemperature();
         if(!shellApi.checkEvent("metal_day_1_complete") && score >= quota)
         {
            timeLeft = 0;
            timerDelay.stop();
            completeGame("quotaMet");
         }
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         SceneUtil.lockInput(this,false);
         this.popupRemoved.add(Command.create(completeSignal.dispatch,onePlateMade,score,endEvent));
         super.close(true,onClosedHandler);
      }
      
      private function increaseTemperature() : void
      {
         AudioUtils.play(this,"effects/air_shot_03.mp3",1);
         var spat:Spatial = Spatial(gaugeHand.get(Spatial));
         TweenUtils.entityTo(gaugeHand,Spatial,0.8,{
            "rotation":spat.rotation + 175 / overheatQuota,
            "ease":Quad.easeInOut,
            "onComplete":checkOverheat
         });
      }
      
      private function checkOverheat() : void
      {
         var TL:Timeline = null;
         var shake:ShakeMotion = null;
         var i:int = 0;
         var spat:Spatial = Spatial(gaugeHand.get(Spatial));
         if(spat.rotation >= 180)
         {
            TL = Timeline(light.get(Timeline));
            TL.gotoAndPlay("flashRed");
            TL.handleLabel("redEnd",Command.create(TL.gotoAndPlay,"flashRed"));
            TL = belt.get(Timeline);
            TL.stop();
            AudioUtils.stop(this,"effects/treadmill_servo_01_loop.mp3");
            overHeated = true;
            shake = gauge.get(ShakeMotion);
            shake.shakeZone = new RectangleZone(-3,2,3,2);
            shake.active = true;
            foreGround.add(shake);
            foreGround.add(new SpatialAddition());
            belt.add(shake);
            belt.add(new SpatialAddition());
            AudioUtils.play(this,"effects/machinery_heavy_shaking_01_loop.mp3",1.6,true);
            Timeline(gaugePipe.get(Timeline)).gotoAndStop("major");
            for(i = 0; i < sparks.length; )
            {
               sparks[i].get(Timeline).gotoAndPlay("start");
               DisplayUtils.moveToTop(sparks[i].get(Display).displayObject);
               i++;
            }
            gameComplete = true;
            SceneUtil.delay(this,0.7,Command.create(completeGame,"overHeat"));
            SceneUtil.lockInput(this,true);
         }
         else if(spat.rotation >= 150)
         {
            ShakeMotion(gauge.get(ShakeMotion)).active = true;
            Timeline(gaugePipe.get(Timeline)).gotoAndStop("major");
            AudioUtils.play(this,"effects/air_jet_01_loop.mp3",0.5,true);
         }
         else if(spat.rotation >= 110)
         {
            Timeline(gaugePipe.get(Timeline)).gotoAndStop("moderate");
         }
         else if(spat.rotation >= 70)
         {
            Timeline(gaugePipe.get(Timeline)).gotoAndStop("slight");
         }
         else
         {
            Timeline(gaugePipe.get(Timeline)).gotoAndStop("still");
         }
      }
   }
}

