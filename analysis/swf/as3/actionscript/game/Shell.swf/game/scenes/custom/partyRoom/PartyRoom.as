package game.scenes.custom.partyRoom
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Id;
   import engine.components.SpatialAddition;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.motion.WaveMotion;
   import game.components.scene.RainRandomClips;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Grief;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.scene.characterDialog.DialogData;
   import game.managers.ads.AdManager;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.SFSceneGroup;
   import game.scene.template.ads.AdInteriorScene;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.*;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.scene.RainRandomClipsSystem;
   import game.util.*;
   
   public class PartyRoom extends AdInteriorScene
   {
      
      private var questInteriorEvents:Object;
      
      private var _triggerButton:Entity;
      
      private var _sceneFunction:String;
      
      private var _numOfTriggers:Number;
      
      private var _popupSWF:String;
      
      private var _broadcast:Boolean = true;
      
      private var _returnToInterior:Boolean;
      
      private var _triggerParams:Array;
      
      private var _adManager:AdManager;
      
      private const _LOOK_ATTRIBUTES:Array = new Array("skinColor","hairColor","eyeState","eyes","marks","mouth","facial","hair","pants","shirt","overpants","overshirt","item","item2","pack");
      
      private const _LOOK_PARAMS:Array = new Array("skinColor","hairColor","eyeState","eyes","marks","mouth","facial","hair","pants","shirt","overpants","overshirt","item","item2","pack");
      
      private var _transformData:LookData;
      
      private var _transformLookString:String;
      
      private var _triggerXML:XML;
      
      public function PartyRoom()
      {
         super();
      }
      
      override public function loaded() : void
      {
         var node:NpcNode = null;
         var sfSceneGroup:SFSceneGroup = new SFSceneGroup();
         this.addChildGroup(sfSceneGroup);
         sfSceneGroup.objectRecieved.add(onObjectRecieved);
         if(_hitContainer["triggerButton"])
         {
            super.shellApi.loadFile("data/scenes/limited/" + super.adData.campaign_name + "_Interior/trigger.xml",setupTrigger);
         }
         questInteriorEvents = {};
         var eventsXML:XML = super.getData("events.xml");
         if(eventsXML)
         {
            parseEvents(eventsXML);
         }
         super.shellApi.eventTriggered.add(handleEventTriggered);
         var npcNodes:NodeList = super.systemManager.getNodeList(NpcNode);
         node = npcNodes.head;
         while(node)
         {
            Dialog(node.entity.get(Dialog)).start.add(Command.create(handleDialogStart,node.entity.get(Id).id));
            node = node.next;
         }
         if(questInteriorEvents["init_player"])
         {
            processEvent(questInteriorEvents["init_player"]);
         }
         super.shellApi.triggerEvent("initScene",false,false);
         _returnToInterior = AdManager(super.shellApi.adManager).returnToInterior;
         _adManager = AdManager(super.shellApi.adManager);
         super.loaded();
      }
      
      private function setupTrigger(triggerXML:XML) : void
      {
         if(triggerXML != null)
         {
            _triggerXML = triggerXML;
            if(triggerXML.sceneFunction)
            {
               _sceneFunction = triggerXML.sceneFunction;
            }
            if(triggerXML.broadcast)
            {
               if(triggerXML.broadcast == "false")
               {
                  _broadcast = false;
               }
            }
            if(triggerXML.popupSWF)
            {
               _popupSWF = triggerXML.popupSWF;
            }
            if(triggerXML.transformLookString)
            {
               _transformLookString = triggerXML.transformLookString;
            }
            if(triggerXML.triggerParam1)
            {
               _triggerParams = [];
               _triggerParams.push(triggerXML.triggerParam1);
            }
            if(triggerXML.triggerParam2)
            {
               _triggerParams.push(triggerXML.triggerParam2);
            }
            if(triggerXML.triggerParam3)
            {
               _triggerParams.push(triggerXML.triggerParam3);
            }
            if(triggerXML.triggerParam4)
            {
               _triggerParams.push(triggerXML.triggerParam4);
            }
            try
            {
               if(this[_sceneFunction] != null)
               {
                  _triggerButton = ButtonCreator.createButtonEntity(_hitContainer["triggerButton"],this,sendTrigger,_hitContainer);
               }
            }
            catch(error:Error)
            {
               trace(this,"Not a valid trigger function " + error.message);
            }
         }
      }
      
      private function onObjectRecieved(obj:Object, whoSentIt:Entity) : void
      {
         trace(" <--- Recieved an object from server");
         if(obj.hasOwnProperty("sceneFunction"))
         {
            this[obj.sceneFunction](whoSentIt);
         }
      }
      
      private function sendTrigger(... p) : void
      {
         trace(" ---> Sending an object to the server");
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         sfSceneGroup.shareObject({"sceneFunction":_sceneFunction});
         _adManager.track(super.adData.campaign_name,"RoomTriggerClick");
      }
      
      private function earthquake(whoSentIt:Entity) : void
      {
         Dialog(whoSentIt.get(Dialog)).say("EARTHQUAKE!");
         cameraShake();
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         for each(var player:Entity in sfSceneGroup.allSFPlayers())
         {
            if(player != whoSentIt)
            {
               CharUtils.setAnim(player,Grief);
            }
         }
      }
      
      private function playPopup(whoSentIt:Entity) : void
      {
         loadPopup(_popupSWF);
      }
      
      private function globalAction(whoSentIt:Entity) : void
      {
         var action:Class = null;
         var sfSceneGroup:SFSceneGroup = null;
         try
         {
            action = ClassUtils.getClassByName(_triggerParams[0]) as Class;
         }
         catch(error:Error)
         {
            trace("Error :: PlayPopupAnim : given animation class was not found: " + _triggerParams[0]);
         }
         if(action != null)
         {
            sfSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
            CharUtils.setAnim(whoSentIt,Grief);
            for each(var player:Entity in sfSceneGroup.allSFPlayers())
            {
               CharUtils.setAnim(player,Grief);
            }
         }
      }
      
      private function applyLook(whoSentIt:Entity) : void
      {
         var sfSceneGroup:SFSceneGroup = getGroupById("sfsSceneGroup") as SFSceneGroup;
         buildLook();
         SkinUtils.applyLook(whoSentIt,_transformData,false);
         for each(var player:Entity in sfSceneGroup.allSFPlayers())
         {
            SkinUtils.applyLook(player,_transformData,false);
         }
      }
      
      private function buildLook() : void
      {
         var i:int = 0;
         var param:String = null;
         _transformData = new LookData();
         for(i = 0; i < _LOOK_ATTRIBUTES.length; )
         {
            param = _LOOK_PARAMS[i];
            if(_triggerXML.child(param) != null)
            {
               _transformData.applyAspect(new LookAspectData(_LOOK_ATTRIBUTES[i],String(_triggerXML.child(param))));
            }
            i++;
         }
         trace("");
      }
      
      private function cameraShake() : void
      {
         var spatialAddition:SpatialAddition = null;
         var cameraEntity:Entity = super.getEntityById("camera");
         var waveMotion:WaveMotion = cameraEntity.get(WaveMotion);
         if(waveMotion != null)
         {
            cameraEntity.remove(WaveMotion);
            spatialAddition = cameraEntity.get(SpatialAddition);
            spatialAddition.y = 0;
         }
         else
         {
            waveMotion = new WaveMotion();
         }
         var waveMotionData:WaveMotionData = new WaveMotionData();
         waveMotionData.property = "y";
         waveMotionData.magnitude = 3;
         waveMotionData.rate = 0.5;
         waveMotion.data.push(waveMotionData);
         cameraEntity.add(waveMotion);
         cameraEntity.add(new SpatialAddition());
         TweenUtils.globalTo(this,waveMotionData,3,{"magnitude":0});
         if(!super.hasSystem(WaveMotionSystem))
         {
            super.addSystem(new WaveMotionSystem(),10);
         }
      }
      
      private function parseEvents(eventsXML:XML) : void
      {
         var i:int = 0;
         var groupArray:Array = null;
         var groupXML:XML = null;
         var groupEvents:XMLList = null;
         var j:int = 0;
         var eventArray:Array = null;
         var groupEventXML:XML = null;
         var params:XMLList = null;
         var k:int = 0;
         var animName:String = null;
         var animClip:MovieClip = null;
         var vTimeline:Entity = null;
         var groups:XMLList = eventsXML.children();
         for(i = groups.length() - 1; i != -1; )
         {
            groupArray = [];
            groupXML = groups[i];
            questInteriorEvents[groupXML.attribute("type") + "_" + groupXML.attribute("id")] = groupArray;
            groupEvents = groupXML.children();
            for(j = groupEvents.length() - 1; j != -1; )
            {
               eventArray = [];
               groupEventXML = groupEvents[j];
               params = groupEventXML.children();
               for(k = params.length() - 1; k != -1; )
               {
                  eventArray.unshift(String(params[k].valueOf()));
                  k--;
               }
               if(eventArray[0] == "playAnim")
               {
                  animName = eventArray[1];
                  animClip = this._hitContainer[animName];
                  if(animClip)
                  {
                     vTimeline = TimelineUtils.convertClip(animClip,this);
                     if(vTimeline)
                     {
                        vTimeline.get(Timeline).gotoAndStop(0);
                     }
                  }
               }
               groupArray.unshift(eventArray);
               j--;
            }
            i--;
         }
      }
      
      private function handleDialogStart(dialogData:DialogData, id:String) : void
      {
         var eventList:Array = questInteriorEvents["dialogStart_" + id];
         if(eventList)
         {
            processEvent(eventList);
         }
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var eventListReturn:Array = null;
         var funct:Object = null;
         var eventList:Array = questInteriorEvents["triggered_" + event];
         if(_returnToInterior)
         {
            eventListReturn = questInteriorEvents["triggered_" + event + "Return"];
         }
         if(eventListReturn)
         {
            processEvent(eventListReturn);
         }
         else if(eventList)
         {
            processEvent(eventList);
         }
         else
         {
            try
            {
               funct = this[event];
            }
            catch(e:Error)
            {
               trace("QuestInterior: no matching function to " + event);
               return;
            }
            funct();
         }
      }
      
      private function processEvent(eventList:Array) : void
      {
         var targetX:Number = NaN;
         var targetY:Number = NaN;
         var charEntity:Entity = null;
         var delay:Number = NaN;
         var sayID:String = null;
         var partID:String = null;
         var partValue:String = null;
         var arr:Array = null;
         var isPlayer:Boolean = false;
         var wait:Boolean = false;
         var minDist:* = null;
         var directionTargetX:Number = NaN;
         var ignorePlatformTarget:Boolean = false;
         var actionCommand:MoveAction = null;
         var test:CallFunctionAction = null;
         var swfPath:String = null;
         var frequency:int = 0;
         var speed:int = 0;
         var clipName:String = null;
         var startLabelName:String = null;
         var endLabelName:String = null;
         var entity:Entity = null;
         var functName:Function = null;
         var callback:Function = null;
         var actChain:ActionChain = new ActionChain(this);
         for each(var event:Array in eventList)
         {
            switch(event[0])
            {
               case "lockInput":
                  if(eventList.length == 1)
                  {
                     SceneUtil.lockInput(this,true);
                     actChain = null;
                  }
                  else
                  {
                     actChain.lockInput = true;
                  }
                  break;
               case "wait":
                  delay = Number(event[1]);
                  actChain.addAction(new WaitAction(delay));
                  break;
               case "talk":
                  charEntity = getEntityByID(String(event[1]));
                  sayID = String(event[2]);
                  actChain.addAction(new TalkAction(charEntity,sayID));
                  break;
               case "setPart":
                  partID = String(event[1]);
                  partValue = String(event[2]);
                  actChain.addAction(new SetSkinAction(super.shellApi.player,partID,partValue,false,true));
                  break;
               case "setSpatial":
                  charEntity = getEntityByID(String(event[1]));
                  arr = event[2].split(",");
                  targetX = Number(arr[0]);
                  targetY = Number(arr[1]);
                  actChain.addAction(new SetSpatialAction(charEntity,new Point(targetX,targetY)));
                  isPlayer = charEntity == super.shellApi.player;
                  actChain.addAction(new StopFollowAction(charEntity,isPlayer,isPlayer));
                  break;
               case "moveToTarget":
                  charEntity = getEntityByID(String(event[1]));
                  arr = event[2].split(",");
                  targetX = Number(arr[0]);
                  targetY = Number(arr[1]);
                  wait = false;
                  if(event.length > 3)
                  {
                     wait = event[3] == "true";
                  }
                  ignorePlatformTarget = false;
                  actionCommand = new MoveAction(charEntity,{
                     "x":targetX,
                     "y":targetY
                  });
                  actionCommand.noWait = !wait;
                  actChain.addAction(actionCommand);
                  test = new CallFunctionAction(reachedTarget);
                  test.args[0] = event[4];
                  actChain.addAction(test);
                  break;
               case "stopFollow":
                  charEntity = getEntityByID(String(event[1]));
                  isPlayer = charEntity == super.shellApi.player;
                  actChain.addAction(new StopFollowAction(charEntity,isPlayer,isPlayer));
                  break;
               case "showOverlayAnim":
                  swfPath = String(event[1]);
                  actChain.addAction(new ShowOverlayAnimAction(swfPath));
                  break;
               case "startRain":
                  frequency = -1;
                  speed = -1;
                  if(event.length > 1)
                  {
                     frequency = int(event[1]);
                  }
                  if(event.length > 2)
                  {
                     speed = int(event[2]);
                  }
                  super.shellApi.player.add(new RainRandomClips());
                  this.addSystem(new RainRandomClipsSystem(this,frequency,speed),25);
                  break;
               case "playAnim":
                  clipName = String(event[1]);
                  if(event.length > 2)
                  {
                     startLabelName = event[2];
                  }
                  if(event.length > 3)
                  {
                     endLabelName = event[3];
                  }
                  entity = this.getEntityById(clipName);
                  if(entity)
                  {
                     actChain.addAction(new TimelineAction(entity,startLabelName,endLabelName));
                  }
                  break;
               case "callFunction":
                  functName = this[String(event[1])];
                  switch(int(event.length) - 1)
                  {
                     case 0:
                        trace("QuestInterior: Missing function name for callFunction action!");
                     case 1:
                        actChain.addAction(new CallFunctionAction(functName));
                        break;
                     case 2:
                        actChain.addAction(new CallFunctionAction(functName,String(event[2])));
                        break;
                     case 3:
                        actChain.addAction(new CallFunctionAction(functName,String(event[2]),String(event[3])));
                        break;
                     case 4:
                        actChain.addAction(new CallFunctionAction(functName,String(event[2]),String(event[3]),String(event[4])));
                        break;
                     default:
                        trace("QuestInterior: callFunction can\'t handle " + event.length + " number of arguments!");
                  }
            }
         }
         if(actChain)
         {
            actChain.execute();
         }
      }
      
      private function getEntityByID(npcID:String) : Entity
      {
         var charEntity:Entity = null;
         if(npcID == "player")
         {
            charEntity = super.shellApi.player;
         }
         else
         {
            charEntity = super.getEntityById(npcID);
         }
         return charEntity;
      }
      
      private function startRain(frequency:String = "10", speed:String = "900") : void
      {
         if(this.hasSystem(RainRandomClipsSystem))
         {
            return;
         }
         if(_triggerParams[0] != null)
         {
            frequency = _triggerParams[0];
         }
         if(_triggerParams[1] != null)
         {
            frequency = _triggerParams[1];
         }
         super.shellApi.player.add(new RainRandomClips());
         this.addSystem(new RainRandomClipsSystem(this,int(frequency),int(speed),false),25);
         if(_triggerParams[2] != null)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(_triggerParams[2],1,removeRainSystem));
         }
      }
      
      private function removeRainSystem() : void
      {
         this.removeSystemByClass(RainRandomClipsSystem);
      }
      
      private function loadStartPopup() : void
      {
         super.loadGamePopup("AdStartQuestPopup","");
      }
      
      private function reachedTarget(entity:Entity, eventName:String) : void
      {
         super.shellApi.triggerEvent(eventName);
      }
      
      private function popupDone(eventName:String) : void
      {
         super.shellApi.triggerEvent(eventName);
      }
      
      private function animDone(eventName:String) : void
      {
         super.shellApi.triggerEvent(eventName);
      }
   }
}

