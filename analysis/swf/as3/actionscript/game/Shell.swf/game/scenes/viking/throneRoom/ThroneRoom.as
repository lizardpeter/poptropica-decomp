package game.scenes.viking.throneRoom
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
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
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.Edge;
   import game.components.motion.MotionThreshold;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.scene.SceneItemCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Angry;
   import game.data.animation.entity.character.Focus;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.Stomp;
   import game.data.animation.entity.character.Throw;
   import game.data.animation.entity.character.Tremble;
   import game.data.animation.entity.character.WalkNinja;
   import game.data.display.BitmapWrapper;
   import game.data.scene.characterDialog.DialogData;
   import game.data.specialAbility.SpecialAbilityData;
   import game.data.specialAbility.character.BobbleHead;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.ItemGroup;
   import game.scenes.viking.VikingScene;
   import game.systems.hit.ItemHitSystem;
   import game.systems.motion.MotionThresholdSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.specialAbility.SpecialAbilityControlSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class ThroneRoom extends VikingScene
   {
      
      private const ERIK:String = "erik";
      
      private const HELMET:String = "helmet";
      
      private const LIGHT:String = "light";
      
      private const CANDLE:String = "candle";
      
      private const FLAME:String = "flame";
      
      private const TORCH:String = "torch";
      
      private const TRIGGER:String = "trigger";
      
      private var _underlings:Vector.<Entity>;
      
      private var alreadyThrough:Boolean = false;
      
      public function ThroneRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/viking/throneRoom/";
         super.init(container);
      }
      
      override protected function addBaseSystems() : void
      {
         addSystem(new MotionThresholdSystem());
         addSystem(new SceneObjectMotionSystem());
         addSystem(new ThresholdSystem());
         addSystem(new SpecialAbilityControlSystem());
         super.addBaseSystems();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         CharUtils.addSpecialAbility(getEntityById("erik"),new SpecialAbilityData(BobbleHead),true);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,addBobbleyHead));
      }
      
      private function setupAssets() : void
      {
         var chair:Entity = null;
         var clip:MovieClip = null;
         var entity:Entity = null;
         var eyes:Eyes = null;
         var flameSequence:* = null;
         var interaction:* = null;
         var number:int = 0;
         var sceneInteraction:SceneInteraction = null;
         var sequence:* = null;
         var spatial:Spatial = null;
         var timeline:Timeline = null;
         var underling:Entity = null;
         var wrapper:BitmapWrapper = null;
         var motionControl:CharacterMotionControl = null;
         var creator:SceneItemCreator = null;
         var itemHitSystem:ItemHitSystem = null;
         var itemGroup:ItemGroup = null;
         clip = _hitContainer["throne"];
         wrapper = DisplayUtils.convertToBitmapSprite(clip,null,PerformanceUtils.defaultBitmapQuality);
         chair = EntityUtils.createSpatialEntity(this,wrapper.sprite);
         chair.add(new Id(clip.name));
         getEntityById("erik").remove(Npc);
         DisplayUtils.moveToOverUnder(Display(getEntityById("erik").get(Display)).displayObject,Display(chair.get(Display)).displayObject,false);
         for(number = 1; number < 3; )
         {
            clip = _hitContainer["light" + number];
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id(clip.name));
            BitmapTimelineCreator.convertToBitmapTimeline(entity,clip,true,sequence,PerformanceUtils.defaultBitmapQuality);
            Timeline(entity.get(Timeline)).playing = true;
            clip = _hitContainer["torch" + number];
            wrapper = DisplayUtils.convertToBitmapSprite(clip,null,PerformanceUtils.defaultBitmapQuality);
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id(clip.name));
            clip = _hitContainer["flame" + number];
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id(clip.name));
            entity.add(new AudioRange(400));
            _audioGroup.addAudioToEntity(entity);
            Audio(entity.get(Audio)).playCurrentAction("trigger");
            BitmapTimelineCreator.convertToBitmapTimeline(entity,clip,true,sequence,PerformanceUtils.defaultBitmapQuality);
            Timeline(entity.get(Timeline)).playing = true;
            number++;
         }
         var helmet:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["helmet"]);
         helmet.add(new Id("helmet"));
         if(!shellApi.checkEvent("thorlak_framed"))
         {
            for(number = 1; number < 4; )
            {
               underling = getEntityById("underling_" + number);
               eyes = SkinUtils.getSkinPartEntity(underling,"eyes").get(Eyes);
               eyes.pupilsFollow = false;
               SkinUtils.setEyeStates(underling,"","front",true);
               if(number == 1)
               {
                  stripUnderling(underling);
                  sceneInteraction = underling.get(SceneInteraction);
                  sceneInteraction.minTargetDelta = new Point(100,100);
                  sceneInteraction.reached.add(approachViking);
               }
               else
               {
                  stripUnderling(underling,true);
                  underling = getEntityById("underling_" + number);
                  underling.remove(SceneInteraction);
                  underling.remove(Interaction);
                  ToolTipCreator.removeFromEntity(underling);
               }
               number++;
            }
            underling = getEntityById("thorlak");
            eyes = SkinUtils.getSkinPartEntity(underling,"eyes").get(Eyes);
            eyes.pupilsFollow = false;
            stripUnderling(underling,true);
            SkinUtils.setEyeStates(underling,"","front",true);
            underling = getEntityById("erik");
            stripUnderling(underling,true);
            timeline = underling.get(Timeline);
            if(!shellApi.checkEvent("looking_for_goblet"))
            {
               SceneUtil.lockInput(this);
               motionControl = player.get(CharacterMotionControl);
               motionControl.maxVelocityX = 300;
               SceneUtil.setCameraTarget(this,underling,false,0.02);
               CharUtils.setAnim(underling,Angry);
               timeline.handleLabel("ending",questionTheMen);
               CharUtils.moveToTarget(player,900,880,true);
            }
            else
            {
               CharUtils.setDirection(underling,false);
               CharUtils.setAnim(underling,Focus);
               SkinUtils.setEyeStates(underling,"closed",true);
               timeline.handleLabel("trigger",timeline.stop);
               returnControl(null);
            }
            Display(helmet.get(Display)).visible = false;
         }
         else
         {
            for each(underling in _underlings)
            {
               removeEntity(underling);
            }
            SkinUtils.setEyeStates(getEntityById("erik"),"open","front",true);
            SkinUtils.setSkinPart(getEntityById("erik"),"hair","comic_erik2");
            SkinUtils.setSkinPart(getEntityById("erik"),"item","viking_goblet");
            if(!shellApi.checkItemEvent("helmet"))
            {
               spatial = helmet.get(Spatial);
               spatial.x = 1203;
               spatial.y = 875;
               creator = new SceneItemCreator();
               creator.make(helmet);
            }
            else
            {
               removeEntity(helmet);
            }
         }
         if(!shellApi.checkItemEvent("helmet"))
         {
            if(!super.getSystem(ItemHitSystem))
            {
               itemHitSystem = new ItemHitSystem();
               super.addSystem(itemHitSystem,12);
            }
            itemGroup = super.getGroupById("itemGroup") as ItemGroup;
            itemHitSystem.gotItem.add(itemGroup.itemHit);
         }
      }
      
      private function stripUnderling(underling:Entity, andTooltip:Boolean = false) : void
      {
         var clip:MovieClip = null;
         Sleep(underling.get(Sleep)).ignoreOffscreenSleep = true;
         var dialog:Dialog = underling.get(Dialog);
         dialog.faceSpeaker = false;
         if(andTooltip)
         {
            clip = Display(underling.get(Display)).displayObject as MovieClip;
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            underling.remove(SceneInteraction);
            underling.remove(Interaction);
            ToolTipCreator.removeFromEntity(underling);
         }
      }
      
      private function addBobbleyHead(... args) : void
      {
         var hairEntity:Entity = null;
         var node:SpecialAbilityNode = null;
         var specialData:SpecialAbilityData = null;
         var spatial:Spatial = null;
         var timeline:Timeline = null;
         var control:SpecialAbilityControl = null;
         var nodes:NodeList = systemManager.getNodeList(SpecialAbilityNode);
         node = nodes.head;
         while(node)
         {
            if(node.entity.get(Id).id == "erik")
            {
               control = node.specialControl;
               timeline = node.entity.get(Timeline);
               if(control != null)
               {
                  specialData = control.specials[0];
                  specialData.specialAbility.activate(node);
               }
               hairEntity = CharUtils.getPart(node.entity,"hair");
               spatial = hairEntity.get(Spatial);
               spatial.scaleX = spatial.scaleY = 1.4;
            }
            node = node.next;
         }
         super.loaded();
         _underlings = new <Entity>[getEntityById("underling_1"),getEntityById("underling_2"),getEntityById("underling_3"),getEntityById("thorlak")];
         setupAssets();
      }
      
      private function removeUnderling(underling:Entity) : void
      {
         removeEntity(underling);
      }
      
      override protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog = null;
         var underling:Entity = null;
         var timeline:Timeline = getEntityById("erik").get(Timeline);
         var erik:Entity = getEntityById("erik");
         if(event == "use_goblet")
         {
            if(shellApi.checkEvent("holding_tray"))
            {
               placeGobletOnTray();
            }
            else
            {
               Dialog(player.get(Dialog)).sayById("dont_get_caught");
            }
         }
         if(event == "turn_blind_eye")
         {
            CharUtils.setDirection(erik,false);
            CharUtils.setAnim(erik,Focus);
            SkinUtils.setEyeStates(erik,"closed",null,true);
            timeline.handleLabel("trigger",turnAndCount);
         }
         if(event == "erik_turns")
         {
            SceneUtil.setCameraTarget(this,erik,false,0.02);
            timeline.play();
            CharUtils.setDirection(erik,true);
            SkinUtils.setEyeStates(erik,"open","front",true);
            dialog = erik.get(Dialog);
            dialog.sayById("done");
            dialog.complete.addOnce(scanMen);
            for each(underling in _underlings)
            {
               CharUtils.setAnim(underling,Grief);
            }
         }
         if(event == "flip_a_lid")
         {
            CharUtils.setAnim(erik,Throw);
            timeline.handleLabel("trigger",erikTantrum);
         }
         if(event == "stagger_response")
         {
            staggerResponse();
         }
         super.eventTriggered(event,makeCurrent,init,removeEvent);
      }
      
      private function questionTheMen() : void
      {
         var dialog:Dialog = getEntityById("erik").get(Dialog);
         dialog.sayById("listen");
      }
      
      private function turnAndCount() : void
      {
         var timeline:Timeline = getEntityById("erik").get(Timeline);
         timeline.stop();
         SceneUtil.setCameraTarget(this,player,false,0.02);
         if(!shellApi.checkEvent("looking_for_goblet"))
         {
            shellApi.completeEvent("looking_for_goblet");
         }
         var number:int = GeomUtils.randomInRange(1,3);
         var dialog:Dialog = getEntityById("underling_" + number).get(Dialog);
         dialog.sayById("grumble");
         dialog.complete.addOnce(returnControl);
      }
      
      private function scanMen(dialogData:DialogData) : void
      {
         var underling:Entity = null;
         var thorlak:Entity = getEntityById("thorlak");
         var itemPart:SkinPart = SkinUtils.getSkinPartEntity(thorlak,"item").get(SkinPart);
         var dialog:Dialog = getEntityById("erik").get(Dialog);
         if(itemPart.value == "viking_goblet")
         {
            player.remove(Threshold);
            CharUtils.setAnim(getEntityById("erik"),Stomp);
            SkinUtils.setEyeStates(getEntityById("erik"),"angry","front",true);
            dialog.sayById("betrayMe");
         }
         else
         {
            dialog.sayById("noOne");
         }
         for each(underling in _underlings)
         {
            dialog = underling.get(Dialog);
            dialog.faceSpeaker = false;
         }
      }
      
      private function staggerResponse() : void
      {
         CharUtils.setAnim(getEntityById("thorlak"),Throw);
         var timeline:Timeline = getEntityById("thorlak").get(Timeline);
         timeline.handleLabel("trigger",tossGoblet);
      }
      
      private function tossGoblet() : void
      {
         var underling:Entity = null;
         var timeline:Timeline = null;
         var motion:Motion = null;
         SkinUtils.setSkinPart(getEntityById("thorlak"),"item","empty");
         for each(underling in _underlings)
         {
            if(underling == getEntityById("thorlak"))
            {
               CharUtils.setAnim(underling,Tremble);
               Dialog(underling.get(Dialog)).sayById("noJudgement");
            }
            else
            {
               CharUtils.stateDrivenOff(underling,0);
               CharUtils.setAnim(underling,WalkNinja);
               SkinUtils.setEyeStates(underling,"open","front");
               timeline = underling.get(Timeline);
               timeline.reverse = true;
               motion = underling.get(Motion);
               if(!motion)
               {
                  motion = new Motion();
                  underling.add(motion);
               }
               motion.velocity.x = 50;
            }
         }
      }
      
      private function returnControl(dialogData:DialogData) : void
      {
         var motionControl:CharacterMotionControl = null;
         var threshold:Threshold = null;
         var number:int = 0;
         if(!shellApi.checkEvent("holding_tray"))
         {
            motionControl = player.get(CharacterMotionControl);
            motionControl.maxVelocityX = 800;
         }
         SceneUtil.setCameraTarget(this,player,false,0.2);
         SceneUtil.lockInput(this,false);
         var item:SkinPart = SkinUtils.getSkinPart(player,"item2");
         var faceMe:Boolean = item.value != "viking_tray" ? false : true;
         if(!alreadyThrough)
         {
            threshold = new Threshold("x","<",getEntityById("underling_1"),20);
            threshold.entered.add(Command.create(approachViking,player,getEntityById("underling_1")));
            player.add(threshold);
            alreadyThrough = true;
         }
         else
         {
            faceMe = false;
         }
         number = 1;
         while(number < 4)
         {
            Dialog(getEntityById("underling_" + number).get(Dialog)).faceSpeaker = faceMe;
            number++;
         }
         Dialog(getEntityById("thorlak").get(Dialog)).faceSpeaker = faceMe;
      }
      
      private function erikTantrum() : void
      {
         var underling:Entity = null;
         for each(underling in _underlings)
         {
            underling.remove(SceneInteraction);
            CharUtils.moveToTarget(underling,1610,820,true,removeUnderling);
         }
         SkinUtils.setSkinPart(getEntityById("erik"),"hair","comic_erik2");
         var hairEntity:Entity = CharUtils.getPart(getEntityById("erik"),"hair");
         var spatial:Spatial = hairEntity.get(Spatial);
         spatial.scaleX = spatial.scaleY = 1.4;
         var helmet:Entity = getEntityById("helmet");
         Display(helmet.get(Display)).visible = true;
         var motion:Motion = new Motion();
         motion.friction = new Point(0,0);
         motion.maxVelocity = new Point(1000,1000);
         motion.minVelocity = new Point(0,0);
         motion.acceleration = new Point(0,MotionUtils.GRAVITY);
         motion.velocity.x = 500;
         motion.velocity.y = -900;
         var sceneObjectMotion:SceneObjectMotion = new SceneObjectMotion();
         sceneObjectMotion.platformFriction = 500;
         sceneObjectMotion.rotateByVelocity = false;
         var motionThreshold:MotionThreshold = new MotionThreshold("velocity");
         motionThreshold.axisValue = "y";
         motionThreshold.operator = "<";
         motionThreshold.threshold = 0;
         motionThreshold.entered.add(helmetInMotion);
         helmet.add(new Edge(50,0,50,0));
         helmet.add(new BitmapCollider());
         helmet.add(new SceneCollider());
         helmet.add(new CurrentHit());
         helmet.add(new ZoneCollider());
         helmet.add(new MotionBounds(player.get(MotionBounds).box));
         helmet.add(new PlatformCollider());
         helmet.add(motion);
         helmet.add(motionThreshold);
         helmet.add(sceneObjectMotion);
      }
      
      private function helmetInMotion() : void
      {
         var helmet:Entity = getEntityById("helmet");
         var motionThreshold:MotionThreshold = helmet.get(MotionThreshold);
         motionThreshold.operator = "==";
         motionThreshold.threshold = 0;
         motionThreshold.entered.removeAll();
         motionThreshold.entered.add(helmetDoneMotion);
         SceneUtil.setCameraTarget(this,player,false,0.02);
         AudioUtils.play(this,"effects/object_toss_01.mp3");
      }
      
      private function helmetDoneMotion() : void
      {
         var helmet:Entity = getEntityById("helmet");
         var creator:SceneItemCreator = new SceneItemCreator();
         creator.make(helmet);
         SceneUtil.lockInput(this,false);
         shellApi.triggerEvent("thorlak_framed",true);
         shellApi.removeItem("goblet");
         SceneUtil.setCameraTarget(this,player,false,0.2);
         var erik:Entity = getEntityById("erik");
         var clip:MovieClip = Display(erik.get(Display)).displayObject as MovieClip;
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
         InteractionCreator.addToEntity(erik,["click"]);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(betrayedMe);
         erik.add(sceneInteraction);
         ToolTipCreator.addToEntity(erik);
         AudioUtils.play(this,"effects/metal_impact_21.mp3");
      }
      
      private function betrayedMe(player:Entity, erik:Entity) : void
      {
         var dialog:Dialog = erik.get(Dialog);
         dialog.sayCurrent();
      }
      
      private function doneGrumbling(dialogData:DialogData, triggerErik:Boolean = false) : void
      {
         CharUtils.setDirection(getEntityById(dialogData.entityID),false);
         if(!triggerErik)
         {
            SceneUtil.lockInput(this,false);
         }
         else
         {
            shellApi.triggerEvent("erik_turns");
         }
      }
      
      override protected function approachViking(player:Entity, viking:Entity) : void
      {
         super.approachViking(player,viking);
         var spatial:Spatial = viking.get(Spatial);
         var dialog:Dialog = viking.get(Dialog);
         dialog.faceSpeaker = true;
         CharUtils.moveToTarget(player,spatial.x + 100,spatial.y,false,Command.create(giveDrink,viking),new Point(30,100));
      }
      
      override protected function giveDrink(player:Entity, viking:Entity) : Boolean
      {
         var gotDialog:Boolean = false;
         var vikingId:Id = null;
         var nextVikingNumber:Number = NaN;
         var nextViking:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var threshold:Threshold = null;
         CharUtils.setDirection(player,false);
         var dialog:Dialog = viking.get(Dialog);
         var triggerErik:Boolean = false;
         if(!shellApi.checkEvent("holding_tray"))
         {
            dialog.sayById("grumble");
            dialog.complete.addOnce(Command.create(doneGrumbling,true));
         }
         else
         {
            gotDialog = super.giveDrink(player,viking);
            vikingId = viking.get(Id);
            nextVikingNumber = DataUtils.getNumber(vikingId.id.substr(vikingId.id.length - 1,vikingId.id.length));
            if(nextVikingNumber)
            {
               if(!gotDialog)
               {
                  nextViking = ++nextVikingNumber == 4 ? getEntityById("thorlak") : getEntityById("underling_" + nextVikingNumber);
                  sceneInteraction = new SceneInteraction();
                  sceneInteraction.minTargetDelta = new Point(100,100);
                  sceneInteraction.reached.add(approachViking);
                  ToolTipCreator.addToEntity(nextViking);
                  InteractionCreator.addToEntity(nextViking,["click"]);
                  nextViking.add(sceneInteraction);
                  threshold = player.get(Threshold);
                  threshold.target = nextViking.get(Spatial);
                  threshold.entered.removeAll();
                  threshold.entered.add(Command.create(approachViking,player,nextViking));
               }
               if(!shellApi.checkEvent("holding_tray"))
               {
                  triggerErik = true;
               }
            }
            else
            {
               triggerErik = true;
            }
            if(!gotDialog)
            {
               dialog.sayById("thanks");
            }
            dialog.complete.addOnce(Command.create(doneGrumbling,triggerErik));
         }
         return true;
      }
      
      override protected function hideGobletTray(didNotHandDrink:Boolean = true) : void
      {
         super.hideGobletTray();
         shellApi.triggerEvent("erik_turns");
      }
   }
}

