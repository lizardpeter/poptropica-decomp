package game.proxy
{
   import com.poptropica.interfaces.IThirdPartyTracker;
   import engine.Manager;
   import engine.util.Command;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLVariables;
   import game.data.profile.ProfileData;
   import game.managers.ScreenManager;
   import game.managers.WallClock;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   
   public class TrackingManager extends Manager implements ITrackingManager
   {
      
      public static const AS3_BRAIN_NAME:String = "Poptropica2";
      
      private var _connection:Connection;
      
      private var _queuedEvents:Vector.<URLVariables> = new Vector.<URLVariables>();
      
      private var _waitingForOperation:Boolean = false;
      
      private var _trackingTimer:WallClock;
      
      private var _queueTrackingCalls:Boolean = false;
      
      private const MAX_EVENT_QUEUE:uint = 100;
      
      private const QUEUED_TRACKING_INTERVAL:Number = 10;
      
      private var thirdPartyTrackers:Vector.<IThirdPartyTracker> = new Vector.<IThirdPartyTracker>(0);
      
      public function TrackingManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         var mgr:Manager = null;
         super.construct();
         mgr = shellApi.siteProxy as Manager;
         if(mgr)
         {
            this.getDataStoreManager(mgr);
         }
         else
         {
            this.shellApi.managerAdded.add(this.getDataStoreManager);
         }
         mgr = shellApi.getManager(ScreenManager);
         if(mgr)
         {
            this.getScreenManager(mgr);
         }
         else
         {
            this.shellApi.managerAdded.add(this.getScreenManager);
         }
         if(_queueTrackingCalls)
         {
            _trackingTimer = new WallClock(10);
            _trackingTimer.chime.add(flushQueue);
         }
      }
      
      private function getDataStoreManager(manager:Manager) : void
      {
         if(manager is IDataStore)
         {
            this.shellApi.managerAdded.remove(this.getDataStoreManager);
            _connection = new Connection();
            _connection.prefix = "http://" + (manager as IDataStore).gameHost;
         }
      }
      
      private function getScreenManager(manager:Manager) : void
      {
         if(manager is ScreenManager)
         {
            this.shellApi.managerAdded.remove(this.getScreenManager);
            if(PlatformUtils.inBrowser)
            {
               thirdPartyTrackers.push(shellApi.platform.getInstance(IThirdPartyTracker,[ScreenManager(manager).devToolsContainer]) as IThirdPartyTracker);
            }
            else
            {
               thirdPartyTrackers.push(shellApi.platform.getInstance(IThirdPartyTracker) as IThirdPartyTracker);
            }
         }
      }
      
      public function track(event:String, platform:String = null, choice:String = null, subchoice:String = null, campaign:String = null, cluster:String = null, scene:String = null, grade:String = null, gender:String = null, numValLabel:String = null, numVal:Number = NaN, count:String = null, vars:URLVariables = null) : void
      {
         triggerQueuing();
         if(!vars)
         {
            vars = new URLVariables();
         }
         vars.event = event;
         vars.brain = "Poptropica2";
         if(PlatformUtils.inBrowser)
         {
            vars.randomNumber = Math.floor(10000000 * Math.random());
         }
         if(!DataUtils.isNull(platform))
         {
            vars.platform = PlatformUtils.platformDescription;
         }
         if(!DataUtils.isNull(choice))
         {
            vars.choice = choice;
         }
         if(!DataUtils.isNull(subchoice))
         {
            vars.subchoice = subchoice;
         }
         if(!DataUtils.isNull(campaign))
         {
            vars.campaign = campaign;
         }
         if(!DataUtils.isNull(cluster))
         {
            vars.cluster = cluster;
         }
         if(!DataUtils.isNull(scene))
         {
            vars.scene = scene;
         }
         if(!DataUtils.isNull(grade))
         {
            vars.grade = grade;
         }
         if(!DataUtils.isNull(gender))
         {
            vars.gender = gender;
         }
         if(numValLabel != null && !isNaN(numVal))
         {
            vars.numvals = numValLabel + ":" + numVal;
         }
         if(!DataUtils.isNull(count))
         {
            vars.count = count;
         }
         for each(var tracker:IThirdPartyTracker in thirdPartyTrackers)
         {
            tracker.track(vars);
         }
         sendToBrain(vars);
      }
      
      public function trackEventWithVars(vars:URLVariables) : void
      {
         triggerQueuing();
         if(!vars.hasOwnProperty("brain"))
         {
            vars.brain = "Poptropica2";
         }
         vars.platform = PlatformUtils.platformDescription;
         for each(var tracker:IThirdPartyTracker in thirdPartyTrackers)
         {
            tracker.track(vars);
         }
         sendToBrain(vars);
      }
      
      public function trackEvent(eventName:String, data:Object) : void
      {
         var profile:ProfileData = shellApi.profileManager.active;
         var vars:URLVariables = new URLVariables();
         vars.event = eventName;
         vars.platform = PlatformUtils.platformDescription;
         vars.cluster = data.cluster;
         vars.choice = data.choice;
         vars.dimensions = {
            "age":String(profile.age),
            "gender":(profile.gender == "female" ? "F" : "M"),
            "isMember":(profile.isMember ? "Y" : "N")
         };
         trackEventWithVars(vars);
      }
      
      public function trackPageView(island:String, scene:String) : void
      {
         for each(var tracker:IThirdPartyTracker in thirdPartyTrackers)
         {
            tracker.trackPageView(island,scene);
         }
      }
      
      public function trackPageViewWithVars(vars:URLVariables) : void
      {
         for each(var tracker:IThirdPartyTracker in thirdPartyTrackers)
         {
            tracker.trackPageview(vars);
         }
      }
      
      private function flushQueue() : void
      {
         if(shellApi.networkAvailable())
         {
            trace("BrainTracker :: sendTrackingCallsInQueue() responds to chime. Batch size is",_queuedEvents.length);
            _trackingTimer.stop();
            if(_queuedEvents.length > 1)
            {
               track("EventQueueSent",null,String(_queuedEvents.length));
            }
            dequeue();
            trace("BrainTracker :: All queued tracking events sent.");
         }
         else
         {
            trace("BrainTracker :: sendTrackingCallsInQueue() !no connection, try again in a few seconds");
         }
      }
      
      private function sendTrackEvent(vars:URLVariables) : void
      {
         var numSecondsAgo:int = 0;
         var curSecond:int = Math.round(new Date().time / 1000);
         if(vars.hasOwnProperty("time"))
         {
            numSecondsAgo = vars.time - curSecond;
            if(0 > numSecondsAgo)
            {
               if(numSecondsAgo < -3600)
               {
                  trace("We wound up with a VERY NEGATIVE number here",vars.toString());
               }
               vars.time = numSecondsAgo;
            }
            else
            {
               delete vars.time;
            }
         }
         trace("TrackingManager::sendTrackEvent() Doing queued track.  " + _queuedEvents.length + " calls remaining.");
         _connection.connect("/brain/track.php",vars,"GET",handleLoaded,Command.create(handleError,vars));
      }
      
      private function handleLoaded(event:Event) : void
      {
         dequeue();
      }
      
      private function handleError(event:IOErrorEvent, vars:URLVariables) : void
      {
         _waitingForOperation = false;
         trace("BrainTracker :: handleError() queues",vars.toString(),"on error",event.text);
         enqueue(vars);
      }
      
      private function enqueue(vars:URLVariables) : void
      {
         if(_queuedEvents.length < 100)
         {
            _queuedEvents.push(vars);
            trace("BrainTracker :: Deferred tracking call. Now waiting for " + _queuedEvents.length + " tracking calls.");
         }
         else
         {
            _queuedEvents.pop();
            _queuedEvents.unshift(vars);
            trace("BrainTracker :: Hit max queue size.");
         }
      }
      
      private function dequeue() : void
      {
         if(_queuedEvents.length > 0)
         {
            sendTrackEvent(_queuedEvents.pop());
         }
         else
         {
            _waitingForOperation = false;
         }
      }
      
      private function triggerQueuing() : void
      {
         if(!shellApi.networkAvailable())
         {
            if(_queueTrackingCalls == false)
            {
               if(!_trackingTimer)
               {
                  _trackingTimer = new WallClock(10);
                  _trackingTimer.chime.add(flushQueue);
               }
               else
               {
                  _trackingTimer.start();
               }
               _queueTrackingCalls = true;
            }
         }
         else
         {
            if(_trackingTimer)
            {
               _trackingTimer.stop();
            }
            _queueTrackingCalls = false;
         }
      }
      
      private function sendToBrain(vars:URLVariables) : void
      {
         if(vars.hasOwnProperty("dimensions"))
         {
            delete vars.dimensions;
         }
         if(_queueTrackingCalls)
         {
            if(!PlatformUtils.inBrowser)
            {
               vars.time = Math.round(new Date().time / 1000);
            }
            trace("BrainTracker :: track() queueing",vars.toString(),"because member flag is set");
            enqueue(vars);
         }
         else if(_waitingForOperation)
         {
            trace("BrainTracker :: track();queueing",vars.toString(),"because a prior tracking call is still underway");
            enqueue(vars);
         }
         else
         {
            _waitingForOperation = true;
            if(_connection)
            {
               _connection.connect("/brain/track.php",vars,"GET",handleLoaded,Command.create(handleError,vars));
            }
            else
            {
               trace(this," :: Error :: track : no connection, cannot track.");
            }
         }
      }
   }
}

