package game.scenes.carnival.shared.game3d.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import game.scenes.carnival.shared.game3d.components.Draggable3D;
   import game.scenes.carnival.shared.game3d.nodes.Draggable3DNode;
   import game.scenes.virusHunter.condoInterior.components.SimpleEdge;
   import org.osflash.signals.Signal;
   
   public class Drag3DSystem extends System
   {
      
      private var dragNodes:NodeList;
      
      private var _currentDrag:Entity;
      
      public function Drag3DSystem()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var node:Draggable3DNode = null;
         node = this.dragNodes.head as Draggable3DNode;
         while(node)
         {
            this.updateNode(node,time);
            node = node.next;
         }
      }
      
      public function updateNode(node:Draggable3DNode, time:Number) : void
      {
         var bounds:Rectangle = null;
         var edge:SimpleEdge = null;
         if(node.entity != this._currentDrag)
         {
            return;
         }
         var clip:DisplayObjectContainer = node.display.displayObject;
         var tx:Number = clip.parent.mouseX;
         var ty:Number = clip.parent.mouseY;
         var draggable:Draggable3D = node.draggable;
         if(draggable.bounds)
         {
            bounds = draggable.bounds;
            edge = node.entity.get(SimpleEdge);
            if(edge)
            {
               if(tx < bounds.left + edge.left)
               {
                  tx = bounds.left + edge.left;
               }
               else if(tx + edge.right > bounds.right)
               {
                  tx = bounds.right - edge.right;
               }
               if(ty < bounds.top + edge.top)
               {
                  ty = bounds.top + edge.top;
               }
               else if(ty + edge.bottom > bounds.bottom)
               {
                  ty = bounds.bottom - edge.bottom;
               }
            }
            else
            {
               if(tx < bounds.left)
               {
                  tx = bounds.left;
               }
               else if(tx > bounds.right)
               {
                  tx = bounds.right;
               }
               if(ty < bounds.top)
               {
                  ty = bounds.top;
               }
               else if(ty > bounds.bottom)
               {
                  ty = bounds.bottom;
               }
            }
         }
         node.spatial.x += (tx - clip.x) / 4;
         node.spatial.y += (ty - clip.y) / 4;
         draggable.onDrag.dispatch(node.entity,time);
      }
      
      private function nodeAdded(node:Draggable3DNode) : void
      {
         var display:DisplayObjectContainer = node.display.displayObject;
         InteractionCreator.addToComponent(display,["down","up"],node.interaction);
         node.interaction.down.add(this.mouseDown);
         node.interaction.up.add(this.mouseUp);
         if(node.draggable.onStartDrag == null)
         {
            node.draggable.onStartDrag = new Signal(Entity);
         }
         if(node.draggable.onDrag == null)
         {
            node.draggable.onDrag = new Signal(Entity,Number);
         }
         if(node.draggable.onEndDrag == null)
         {
            node.draggable.onEndDrag = new Signal(Entity);
         }
         display.addEventListener("releaseOutside",this.releaseOutside);
      }
      
      private function nodeRemoved(node:Draggable3DNode) : void
      {
         node.draggable.onStartDrag.removeAll();
         node.draggable.onDrag.removeAll();
         node.draggable.onEndDrag.removeAll();
         node.interaction.down.remove(this.mouseDown);
         node.interaction.up.remove(this.mouseUp);
      }
      
      private function releaseOutside(evt:MouseEvent) : void
      {
         if(this._currentDrag != null)
         {
            this.mouseUp(this._currentDrag);
         }
      }
      
      private function mouseDown(e:Entity) : void
      {
         var draggable:Draggable3D = e.get(Draggable3D);
         if(draggable.enabled)
         {
            this._currentDrag = e;
            draggable.dragging = true;
            draggable.onStartDrag.dispatch(e);
         }
      }
      
      private function mouseUp(e:Entity) : void
      {
         var draggable:Draggable3D = e.get(Draggable3D);
         this._currentDrag = null;
         if(draggable.dragging == true && draggable.enabled)
         {
            draggable.dragging = false;
            draggable.onEndDrag.dispatch(e);
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var node:Draggable3DNode = null;
         this.dragNodes = systemManager.getNodeList(Draggable3DNode);
         node = this.dragNodes.head;
         while(node)
         {
            this.nodeAdded(node);
            node = node.next;
         }
         this.dragNodes.nodeAdded.add(this.nodeAdded);
         this.dragNodes.nodeRemoved.add(this.nodeRemoved);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(Draggable3DNode);
         this.dragNodes = null;
      }
   }
}

