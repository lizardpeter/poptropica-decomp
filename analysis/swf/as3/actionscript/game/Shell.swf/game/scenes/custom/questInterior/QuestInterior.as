package game.scenes.custom.questInterior
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Id;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.scene.RainRandomClips;
   import game.components.timeline.Timeline;
   import game.data.scene.characterDialog.DialogData;
   import game.managers.ads.AdManager;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.ads.AdInteriorScene;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.SetSkinAction;
   import game.systems.actionChain.actions.SetSpatialAction;
   import game.systems.actionChain.actions.ShowOverlayAnimAction;
   import game.systems.actionChain.actions.StopFollowAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.TimelineAction;
   import game.systems.actionChain.actions.WaitAction;
   import game.systems.scene.RainRandomClipsSystem;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class QuestInterior extends AdInteriorScene
   {
      
      private var questInteriorEvents:Object;
      
      private var _returnToInterior:Boolean;
      
      public function QuestInterior()
      {
         super();
      }
      
      override public function loaded() : void
      {
         var node:NpcNode = null;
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
         super.loaded();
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
         var param:String = null;
         var eventListWin:Array = null;
         var eventListReturn:Array = null;
         var funct:Object = null;
         trace("QuestInterior: handleEvent: " + event);
         var arr:Array = event.split("|");
         event = arr[0];
         if(arr.length > 1)
         {
            param = arr[1];
         }
         var eventList:Array = questInteriorEvents["triggered_" + event];
         if(_returnToInterior)
         {
            if(AdManager(super.shellApi.adManager).wonQuest)
            {
               eventListWin = questInteriorEvents["triggered_" + event + "Win"];
            }
            else
            {
               eventListReturn = questInteriorEvents["triggered_" + event + "Return"];
            }
         }
         if(eventListWin)
         {
            processEvent(eventListWin);
         }
         else if(eventListReturn)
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
            if(param)
            {
               funct(param);
            }
            else
            {
               funct();
            }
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
         var swfPath:String = null;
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
      
      private function loadStartPopup(suffix:String = "") : void
      {
         trace("QuestInterior: load start popup: suffix = " + suffix);
         super.loadGamePopup("AdStartQuestPopup",suffix);
      }
      
      private function startRain(frequency:String = "10", speed:String = "900") : void
      {
         super.shellApi.player.add(new RainRandomClips());
         this.addSystem(new RainRandomClipsSystem(this,int(frequency),int(speed)),25);
      }
   }
}

