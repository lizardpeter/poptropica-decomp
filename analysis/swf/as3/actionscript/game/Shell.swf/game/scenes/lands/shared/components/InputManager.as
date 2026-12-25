package game.scenes.lands.shared.components
{
   import ash.core.Component;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.EventListener;
   
   public class InputManager extends Component
   {
      
      public var _objectEvents:Dictionary;
      
      public var pausedEvents:Dictionary;
      
      private var _paused:Boolean;
      
      public function InputManager()
      {
         super();
         this._objectEvents = new Dictionary();
         this.pausedEvents = new Dictionary();
      }
      
      final public function get paused() : Boolean
      {
         return this._paused;
      }
      
      final public function set paused(b:Boolean) : void
      {
         if(this._paused == b)
         {
            return;
         }
         this._paused = b;
         if(this._paused)
         {
            this.unpauseComponent();
         }
         else
         {
            this.pauseComponent();
         }
      }
      
      public function addEventListener(obj:IEventDispatcher, evt:String, func:Function) : void
      {
         var evtList:Vector.<EventListener> = this._objectEvents[obj] as Vector.<EventListener>;
         if(evtList == null)
         {
            evtList = this._objectEvents[obj] = new Vector.<EventListener>();
         }
         evtList.push(new EventListener(obj,evt,func));
         if(!this.paused)
         {
            obj.addEventListener(evt,func);
         }
      }
      
      public function removeEventListener(obj:IEventDispatcher, type:String, func:Function) : void
      {
         var evt:EventListener = null;
         var i:int = 0;
         var evtList:Vector.<EventListener> = this._objectEvents[obj] as Vector.<EventListener>;
         var pauseList:Boolean = false;
         if(evtList == null)
         {
            evtList = this.pausedEvents[obj];
            if(!evtList)
            {
               return;
            }
            pauseList = true;
         }
         for(i = evtList.length - 1; i >= 0; )
         {
            evt = evtList[i];
            if(!(evt.eventType != type || evt.listener != func))
            {
               if(!this.paused && !pauseList)
               {
                  obj.removeEventListener(type,func);
               }
               evtList[i] = evtList[evtList.length - 1];
               evtList.pop();
            }
            i--;
         }
         if(evtList.length == 0)
         {
            if(pauseList)
            {
               delete this.pausedEvents[obj];
            }
            else
            {
               delete this._objectEvents[obj];
            }
         }
      }
      
      public function pauseListeners(obj:IEventDispatcher) : void
      {
         var evt:EventListener = null;
         var i:int = 0;
         var evtList:Vector.<EventListener> = this._objectEvents[obj];
         if(!evtList)
         {
            return;
         }
         delete this._objectEvents[obj];
         for(i = evtList.length - 1; i >= 0; )
         {
            evt = evtList[i];
            if(!this.paused)
            {
               obj.removeEventListener(evt.eventType,evt.listener);
            }
            i--;
         }
         this.pausedEvents[obj] = evtList;
      }
      
      public function unpauseListeners(obj:IEventDispatcher) : void
      {
         var evt:EventListener = null;
         var i:int = 0;
         var evtList:Vector.<EventListener> = this.pausedEvents[obj];
         if(!evtList)
         {
            return;
         }
         delete this.pausedEvents[obj];
         for(i = evtList.length - 1; i >= 0; )
         {
            evt = evtList[i];
            if(!this.paused)
            {
               obj.addEventListener(evt.eventType,evt.listener);
            }
            i--;
         }
         this._objectEvents[obj] = evtList;
      }
      
      public function removeListeners(obj:IEventDispatcher) : void
      {
         var evt:EventListener = null;
         var i:int = 0;
         var evtList:Vector.<EventListener> = this._objectEvents[obj];
         if(evtList == null)
         {
            evtList = this.pausedEvents[obj];
            if(evtList != null)
            {
               delete this.pausedEvents[obj];
               evtList.length = 0;
            }
            return;
         }
         delete this._objectEvents[obj];
         if(this.paused)
         {
            evtList.length = 0;
            return;
         }
         for(i = evtList.length - 1; i >= 0; )
         {
            evt = evtList[i];
            obj.removeEventListener(evt.eventType,evt.listener);
            i--;
         }
         evtList.length = 0;
      }
      
      override public function destroy() : void
      {
         var evt:EventListener = null;
         var evtList:Vector.<EventListener> = undefined;
         var i:int = 0;
         this.paused = true;
         for(var obj:IEventDispatcher in this._objectEvents)
         {
            evtList = this._objectEvents[obj];
            delete this._objectEvents[obj];
            for(i = evtList.length - 1; i >= 0; )
            {
               evt = evtList[i];
               obj.removeEventListener(evt.eventType,evt.listener);
               i--;
            }
            evtList.length = 0;
         }
         for each(evtList in this.pausedEvents)
         {
            evtList.length = 0;
         }
         super.destroy();
      }
      
      private function pauseComponent() : void
      {
         var evt:EventListener = null;
         var i:int = 0;
         for each(var evtList:Vector.<EventListener> in this._objectEvents)
         {
            for(i = evtList.length - 1; i >= 0; )
            {
               evt = evtList[i];
               evt.obj.removeEventListener(evt.eventType,evt.listener);
               i--;
            }
         }
      }
      
      private function unpauseComponent() : void
      {
         var evt:EventListener = null;
         var i:int = 0;
         for each(var evtList:Vector.<EventListener> in this._objectEvents)
         {
            for(i = evtList.length - 1; i >= 0; )
            {
               evt = evtList[i];
               evt.obj.addEventListener(evt.eventType,evt.listener);
               i--;
            }
         }
      }
   }
}

