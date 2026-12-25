package game.scenes.carrot.processing.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.scenes.carrot.processing.nodes.DialNode;
   import org.osflash.signals.Signal;
   
   public class DialSystem extends System
   {
      
      private static const DIAL_ROTATION_STEP:Number = 0.5;
      
      private static const DIAL_STOP_POSITION:int = -50;
      
      private static const MIN_MIX:int = -33;
      
      private static const MIN_BLEND:int = 0;
      
      private static const MIN_LIQUIFY:int = 51;
      
      private static const MIN_VAPORIZE:int = 111;
      
      private static const MAX_VAPORIZE:uint = 180;
      
      public var moved:Signal;
      
      public var ready:Boolean;
      
      private var _nodes:NodeList;
      
      private var _state:String;
      
      private var _changedState:Boolean;
      
      public function DialSystem()
      {
         super();
         super._defaultPriority = 2;
         moved = new Signal(String);
         _state = "off";
         _changedState = false;
         ready = false;
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         _nodes = systemsManager.getNodeList(DialNode);
      }
      
      override public function update(time:Number) : void
      {
         var node:DialNode = null;
         var spatial:Spatial = null;
         var label:String = null;
         node = _nodes.head;
         while(node)
         {
            spatial = node.spatial;
            if(spatial.rotation != -50 && ready)
            {
               spatial.rotation -= 0.5;
               if(spatial.rotation <= 180 && spatial.rotation > 111)
               {
                  label = "vaporize";
                  if(_state != label)
                  {
                     _state = "vaporize";
                     _changedState = true;
                  }
               }
               else if(spatial.rotation <= 111 && spatial.rotation > 51)
               {
                  label = "liquify";
                  if(_state != label)
                  {
                     _state = "liquify";
                     _changedState = true;
                  }
               }
               else if(spatial.rotation <= 51 && spatial.rotation > 0)
               {
                  label = "blend";
                  if(_state != label)
                  {
                     _state = "blend";
                     _changedState = true;
                  }
               }
               else if(spatial.rotation <= 0 && spatial.rotation > -33)
               {
                  label = "mix";
                  if(_state != label)
                  {
                     _state = "mix";
                     _changedState = true;
                  }
               }
               else if(spatial.rotation <= -33 && spatial.rotation > -50)
               {
                  label = "off";
                  if(_state != label)
                  {
                     _state = "off";
                     _changedState = true;
                  }
               }
               else if(spatial.rotation <= -50)
               {
                  label = "off";
                  _changedState = true;
                  spatial.rotation = -50;
               }
               if(_changedState)
               {
                  moved.dispatch(label);
               }
               _changedState = false;
            }
            else
            {
               ready = false;
            }
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(DialNode);
         _nodes = null;
         moved.removeAll();
         moved = null;
      }
   }
}

