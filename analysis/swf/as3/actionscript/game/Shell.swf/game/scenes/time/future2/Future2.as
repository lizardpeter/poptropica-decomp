package game.scenes.time.future2
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Parent;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.RadiusControl;
   import game.components.motion.Threshold;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Proud;
   import game.data.character.LookData;
   import game.data.comm.PopResponse;
   import game.scene.template.PhotoGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.systems.motion.RadiusToTargetSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.hud.Hud;
   import game.ui.popup.IslandEndingPopup;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class Future2 extends PlatformerGameScene
   {
      
      private var willTakePhoto:Boolean;
      
      private var robotAudio:Audio;
      
      private var timeButton:Entity;
      
      private var radians:Number = 0;
      
      private var _events:TimeEvents;
      
      public function Future2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/future2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var hud:Hud = null;
         super.loaded();
         _events = super.events as TimeEvents;
         if(!super.shellApi.checkHasItem("medalTime"))
         {
            setupConversation();
            super.shellApi.eventTriggered.add(handleEventTrigger);
         }
         super.addSystem(new ThresholdSystem(),2);
         setupChar();
         setupRobot();
         setupEye();
         setupScreen();
         placeTimeDeviceButton();
         var pg:PhotoGroup = getGroupById("photoGroup") as PhotoGroup;
         if(pg)
         {
            if(pg.shouldTakePhoto("11711"))
            {
               willTakePhoto = true;
               hud = getGroupById("hud") as Hud;
               if(hud)
               {
                  hud.photoNotificationCompleted.addOnce(onPhotoTaken);
               }
            }
         }
      }
      
      private function setupChar() : void
      {
         var futurePlayer:Entity = super.getEntityById("char1");
         var playerLook:LookData = SkinUtils.getLook(super.player,true);
         if(playerLook.getAspect("eyes") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"eyes",playerLook.getAspect("eyes").value);
         }
         if(playerLook.getAspect("eyeState") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"eyeState",playerLook.getAspect("eyeState").value);
         }
         if(playerLook.getAspect("gender") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"gender",playerLook.getAspect("gender").value);
         }
         if(playerLook.getAspect("hair") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"hair",playerLook.getAspect("hair").value);
         }
         if(playerLook.getAspect("item") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"item",playerLook.getAspect("item").value);
         }
         if(playerLook.getAspect("marks") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"marks",playerLook.getAspect("marks").value);
         }
         if(playerLook.getAspect("mouth") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"mouth",playerLook.getAspect("mouth").value);
         }
         if(playerLook.getAspect("overpants") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"overpants",playerLook.getAspect("overpants").value);
         }
         if(playerLook.getAspect("overshirt") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"overshirt",playerLook.getAspect("overshirt").value);
         }
         if(playerLook.getAspect("pack") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"pack",playerLook.getAspect("pack").value);
         }
         if(playerLook.getAspect("pants") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"pants",playerLook.getAspect("pants").value);
         }
         if(playerLook.getAspect("shirt") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"shirt",playerLook.getAspect("shirt").value);
         }
         if(playerLook.getAspect("skinColor") != null)
         {
            SkinUtils.setSkinPart(futurePlayer,"skinColor",playerLook.getAspect("skinColor").value);
         }
      }
      
      private function setupConversation() : void
      {
         var hit:Entity = super.getEntityById("zone1");
         var zone:Zone = hit.get(Zone);
         zone.pointHit = true;
         zone.entered.addOnce(conversationTriggered);
      }
      
      private function conversationTriggered(zoneId:String, characterId:String) : void
      {
         var char:Entity = super.getEntityById("char1");
         var interaction:Interaction = char.get(Interaction);
         interaction.click.dispatch(char);
         SceneUtil.lockInput(this,true);
      }
      
      private function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "gotItem_" + "medalTime")
         {
            CharUtils.setAnim(player,Proud);
            super.shellApi.triggerEvent("victory",true);
            if(!willTakePhoto)
            {
               shellApi.completedIsland("",onCompletions);
            }
         }
      }
      
      private function onPhotoTaken() : void
      {
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false,false);
         var islandEndPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndPopup.closeButtonInclude = true;
         this.addChildGroup(islandEndPopup);
      }
      
      private function setupRobot() : void
      {
         var robot:MovieClip = this._hitContainer["robot"];
         var robotEntity:Entity = EntityUtils.createSpatialEntity(this,robot);
         ButtonCreator.createButtonEntity(robot,this,stopFollowingDialog);
         robotAudio = new Audio();
         var soundEntity:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["audioHolder"]);
         soundEntity.add(robotAudio);
         soundEntity.add(new AudioRange(1200,0,1,Sine.easeIn));
         soundEntity.add(new FollowTarget(robotEntity.get(Spatial),1));
         var threshold:Threshold = new Threshold("x",">");
         threshold.threshold = 1550;
         threshold.entered.add(Command.create(robotStop,robotEntity));
         threshold.exitted.add(Command.create(robotFollow,robotEntity));
         shellApi.player.add(threshold);
         robotFollow(robotEntity);
      }
      
      private function stopFollowingDialog(button:Entity) : void
      {
         Dialog(super.player.get(Dialog)).sayById("robot_following");
      }
      
      private function robotFollow(entity:Entity) : void
      {
         var follow:FollowTarget = new FollowTarget(shellApi.player.get(Spatial),0.015);
         follow.properties = new <String>["x"];
         follow.offset = new Point(180,0);
         entity.add(follow);
         robotAudio.play("effects/robot_move_01_L.mp3",true,["position","fade"]);
      }
      
      private function robotStop(entity:Entity) : void
      {
         entity.remove(FollowTarget);
         robotAudio.stop("effects/robot_move_01_L.mp3");
      }
      
      private function setupEye() : void
      {
         var pupil:MovieClip = this._hitContainer["pupil"];
         var pupilEntity:Entity = EntityUtils.createSpatialEntity(this,pupil);
         pupilEntity.add(EntityUtils.createTargetSpatial(shellApi.player));
         var radiusControl:RadiusControl = new RadiusControl(7,90.15,405.5);
         pupilEntity.add(radiusControl);
         this.addSystem(new RadiusToTargetSystem());
      }
      
      private function setupScreen() : void
      {
         var background:Entity = getEntityById("background");
         var bgDisplay:Display = background.get(Display);
         var cloneData:BitmapData = BitmapUtils.createBitmapData(bgDisplay.displayObject);
         var bitmap:Bitmap = new Bitmap(cloneData);
         var sprite:Sprite = new Sprite();
         sprite.addChild(bitmap);
         var backgroundEntity:Entity = EntityUtils.createMovingEntity(this,sprite);
         var display:Display = backgroundEntity.get(Display);
         backgroundEntity.add(new Spatial(-1000,-100));
         backgroundEntity.add(new SpatialAddition());
         SceneUtil.addTimedEvent(this,new TimedEvent(0.03,0,Command.create(updateScreen,backgroundEntity)));
         var screen:MovieClip = this._hitContainer["tvScreen"]["holder"];
         screen.addChild(display.displayObject);
         var screenEntity:Entity = EntityUtils.createSpatialEntity(this,screen);
         screenEntity.add(new Id("tvScreen"));
         backgroundEntity.add(new Parent(screenEntity));
      }
      
      private function updateScreen(entity:Entity) : void
      {
         radians += 0.03;
         var spatialAddition:SpatialAddition = entity.get(SpatialAddition);
         spatialAddition.x = Math.round(100 * Math.cos(radians)) * 2.3;
         spatialAddition.y = Math.round(100 * Math.sin(radians));
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

