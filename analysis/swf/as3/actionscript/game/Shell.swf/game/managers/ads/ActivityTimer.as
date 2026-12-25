package game.managers.ads
{
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import flash.events.TimerEvent;
   import flash.net.SharedObject;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import game.data.ads.ActivityTimerData;
   import game.data.ads.ActivityTimerDataEvent;
   import game.util.ArrayUtils;
   import game.util.DataUtils;
   
   public class ActivityTimer
   {
      
      private const UPDATE_TIME:Number = 1000;
      
      private var _validScenes:Array;
      
      private var _events:Vector.<ActivityTimerData>;
      
      private var _lso:SharedObject;
      
      private var _updateTimer:Timer;
      
      private var _timerStarted:Boolean = false;
      
      private var _initialTime:Number = 0;
      
      private var _baseStartTime:int;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function ActivityTimer()
      {
         super();
         _lso = SharedObject.getLocal("ActivityTimer","/");
         _lso.objectEncoding = 0;
         _updateTimer = new Timer(1000);
         _updateTimer.addEventListener("timer",update);
         if(!DataUtils.isNull(_lso.data.eventData))
         {
            trace("ActivityTimer: create: lso event data: " + _lso.data.eventData + " total time: " + _lso.data.totalTime);
            _initialTime = Math.floor(_lso.data.totalTime / 1000);
            _events = getLSODataAsEvents(_lso.data.eventData);
         }
         else
         {
            trace("ActivityTimer: create: no events in lso");
            _events = new Vector.<ActivityTimerData>();
         }
         _validScenes = [];
         _baseStartTime = getTimer();
      }
      
      public function initialize(campaignName:String) : void
      {
         if(checkCampaign(campaignName))
         {
            trace("ActivityTimer: initialize: found exiting campaign: " + campaignName);
            if(!_timerStarted)
            {
               startTimer();
            }
         }
         else if(campaignName == "")
         {
            trace("ActivityTimer: initialize: clear all events");
            if(_events.length != 0)
            {
               killAllEvents();
            }
            if(_timerStarted)
            {
               endTimer();
            }
            clearLSOData();
         }
         else
         {
            trace("ActivityTimer: initialize: new campaign: " + campaignName);
            if(_events.length != 0)
            {
               trace("ActivityTimer: initialize: clear all existing events");
               killAllEvents();
            }
            createEvent(campaignName);
            saveTimerDataToLSO();
         }
      }
      
      public function addScene(scene:String) : void
      {
         if(_validScenes.indexOf(scene) == -1)
         {
            _validScenes.push(scene);
            saveTimerDataToLSO();
         }
      }
      
      private function createEvent(campaign:String) : void
      {
         startTimer();
         var startTime:int = 0;
         if(!AppConfig.mobile)
         {
            startTime = getTotalTime();
         }
         var eventData:ActivityTimerData = createEventObject(campaign);
         if(!checkForEvent(eventData))
         {
            trace("ActivityTimer: createEvent: Adding new event: " + campaign + " startTime: " + startTime);
            _events.push(eventData);
         }
         else
         {
            trace("ActivityTimer: createEvent: Event already exists: " + campaign + " startTime: " + startTime);
            eventData = getEvent(campaign);
         }
         eventData.started = true;
         eventData.start = startTime;
      }
      
      private function killEvent(eventData:ActivityTimerData) : void
      {
         trace("ActivityTimer: killEvent: " + eventData.campaign);
         eventData.started = false;
         if(eventData.onlyTrackOnComplete)
         {
            removeEvent(eventData.campaign);
         }
         else
         {
            eventComplete(eventData);
         }
      }
      
      private function eventComplete(eventData:ActivityTimerData) : void
      {
         eventData.started = false;
         if(!AppConfig.mobile)
         {
            eventData.end = getTotalTime();
         }
         trace("ActivityTimer: eventComplete: " + eventData.campaign + " start: " + eventData.start + " end: " + eventData.end);
         if(eventData.persist)
         {
            saveTimerDataToLSO();
         }
         else
         {
            removeEvent(eventData.campaign);
         }
         trackEvent(eventData);
         if(_events.length == 0)
         {
            endTimer();
            clearLSOData();
         }
      }
      
      private function trackEvent(eventData:ActivityTimerData) : void
      {
         var elapsedSinceTotal:int = 0;
         var elapsedTime:int = eventData.end - eventData.start;
         trace("ActivityTimer: trackEvent: campaign: " + eventData.campaign + " elapsedTime: " + elapsedTime);
         if(elapsedTime < 0)
         {
            trace("ActivityTimer: trackEvent: NEGATIVE NUMBER RECORDED FOR AD: " + eventData.campaign);
            elapsedSinceTotal = _initialTime - eventData.start;
            if(elapsedSinceTotal > 0)
            {
               elapsedTime = elapsedSinceTotal;
            }
         }
         AdManager(_shellApi.adManager).track(eventData.campaign,"TotalTime",null,null,"TimeSpent",elapsedTime);
      }
      
      private function startTimer() : void
      {
         if(!_timerStarted)
         {
            trace("ActivityTimer: startTimer: initialTime: " + _initialTime);
            _timerStarted = true;
            _updateTimer.start();
         }
      }
      
      private function endTimer() : void
      {
         trace("ActivityTimer: endTimer");
         _initialTime = 0;
         _timerStarted = false;
         _updateTimer.stop();
      }
      
      private function update(event:TimerEvent) : void
      {
         if(_timerStarted)
         {
            if(AppConfig.mobile)
            {
               updateEvents();
            }
            saveTimerDataToLSO();
         }
         else
         {
            endTimer();
         }
      }
      
      private function updateEvents() : void
      {
         var nextEvent:ActivityTimerData = null;
         var n:Number = NaN;
         for(n = 0; n < _events.length; )
         {
            nextEvent = _events[n];
            nextEvent.end++;
            n++;
         }
      }
      
      private function getCurrentTime() : int
      {
         return Math.floor((getTimer() - _baseStartTime) / 1000);
      }
      
      private function getTotalTime() : Number
      {
         return _initialTime + getCurrentTime();
      }
      
      private function getLSODataAsEvents(array:Array) : Vector.<ActivityTimerData>
      {
         var n:Number = NaN;
         var newEvent:ActivityTimerData = null;
         var tempVec:Vector.<ActivityTimerData> = new Vector.<ActivityTimerData>();
         for(n = 0; n < array.length; )
         {
            newEvent = new ActivityTimerData();
            newEvent.event = new ActivityTimerDataEvent();
            newEvent.event.begin = array[n].event.begin;
            newEvent.event.end = array[n].event.end;
            newEvent.event.kill = array[n].event.kill;
            newEvent.started = array[n].started;
            newEvent.start = array[n].start;
            newEvent.campaign = array[n].campaign;
            newEvent.choice = array[n].choice;
            newEvent.persist = array[n].persist;
            if(AppConfig.mobile)
            {
               newEvent.end = array[n].end;
            }
            trace("ActivityTimer: getLSODataAsEvents: campaign: " + newEvent.campaign + " start: " + newEvent.start + " end: " + newEvent.end);
            tempVec.push(newEvent);
            n++;
         }
         return tempVec;
      }
      
      private function saveTimerDataToLSO() : void
      {
         _lso.data.eventData = eventsToLSOFormat();
         _lso.data.totalTime = getTotalTime() * 1000;
         if(_validScenes.length != 0)
         {
            _lso.data.validScenes = _validScenes;
         }
         _lso.flush();
      }
      
      private function eventsToLSOFormat() : Array
      {
         var currentEvent:Object = null;
         var n:Number = NaN;
         var newEvent:Object = null;
         var allEventData:Array = [];
         for(n = 0; n < _events.length; )
         {
            currentEvent = _events[n];
            newEvent = {};
            newEvent.event = {};
            newEvent.event.begin = currentEvent.event.begin;
            newEvent.event.end = currentEvent.event.end;
            newEvent.event.kill = currentEvent.event.kill;
            newEvent.started = currentEvent.started;
            newEvent.start = currentEvent.start;
            newEvent.campaign = currentEvent.campaign;
            newEvent.choice = currentEvent.choice;
            newEvent.persist = currentEvent.persist;
            newEvent.onlyTrackOnComplete = currentEvent.onlyTrackOnComplete;
            if(AppConfig.mobile)
            {
               newEvent.end = currentEvent.end;
            }
            allEventData.push(newEvent);
            n++;
         }
         return allEventData;
      }
      
      private function clearLSOData() : void
      {
         trace("ActivityTimer: clearLSOData");
         _lso.clear();
      }
      
      private function createEventObject(campaign:String) : ActivityTimerData
      {
         var newEvent:ActivityTimerData = new ActivityTimerData();
         newEvent.event = new ActivityTimerDataEvent();
         newEvent.campaign = campaign;
         newEvent.event.begin = new Array(campaign,"EnteredBuilding");
         return newEvent;
      }
      
      private function getEvent(campaignName:String) : ActivityTimerData
      {
         var nextEvent:ActivityTimerData = null;
         var n:Number = NaN;
         for(n = 0; n < _events.length; )
         {
            nextEvent = _events[n];
            if(nextEvent.campaign == campaignName)
            {
               return nextEvent;
            }
            n++;
         }
         return null;
      }
      
      private function checkCampaign(campaign:String) : Boolean
      {
         var n:Number = NaN;
         for(n = 0; n < _events.length; )
         {
            if(_events[n].campaign == campaign)
            {
               return true;
            }
            n++;
         }
         return false;
      }
      
      private function getActiveEvents() : Array
      {
         var nextEvent:ActivityTimerData = null;
         var n:Number = NaN;
         var activeEvents:Array = [];
         for(n = 0; n < _events.length; )
         {
            nextEvent = _events[n];
            if(nextEvent.started)
            {
               activeEvents.push(nextEvent);
            }
            n++;
         }
         return activeEvents;
      }
      
      private function checkForEvent(eventData:ActivityTimerData) : Boolean
      {
         var nextEvent:ActivityTimerData = null;
         var n:Number = NaN;
         for(n = 0; n < _events.length; )
         {
            nextEvent = _events[n];
            if(checkEquality(eventData,nextEvent))
            {
               return true;
            }
            n++;
         }
         return false;
      }
      
      private function checkEquality(event1:Object, event2:Object) : Boolean
      {
         if(DataUtils.isNull(event1.event.end) && DataUtils.isNull(event2.event.end))
         {
            return checkEventMatch(event1.event.begin,event2.event.begin);
         }
         return checkEventMatch(event1.event.begin,event2.event.begin) && checkEventMatch(event1.event.end,event2.event.end);
      }
      
      private function checkEventMatch(event1:*, event2:*) : Boolean
      {
         if(!DataUtils.isNull(event1) && !DataUtils.isNull(event2))
         {
            if(typeof event1 == "string" && typeof event2 == "object")
            {
               return Boolean(ArrayUtils.numOccurences(event1,event2));
            }
            if(typeof event2 == "string" && typeof event1 == "object")
            {
               return Boolean(ArrayUtils.numOccurences(event2,event1));
            }
            if(event1.toString() == event2.toString())
            {
               return true;
            }
            return false;
         }
         return false;
      }
      
      private function killAllEvents() : void
      {
         var n:Number = NaN;
         for(n = 0; n < _events.length; )
         {
            killEvent(_events[n]);
            n++;
         }
      }
      
      private function removeEvent(campaignName:String) : void
      {
         var n:Number = NaN;
         for(n = 0; n < _events.length; )
         {
            if(_events[n].campaign == campaignName)
            {
               _events.splice(n,1);
            }
            n++;
         }
         saveTimerDataToLSO();
      }
   }
}

