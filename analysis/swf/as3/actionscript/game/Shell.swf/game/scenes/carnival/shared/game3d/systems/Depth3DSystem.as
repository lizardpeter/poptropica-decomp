package game.scenes.carnival.shared.game3d.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import game.scenes.carnival.shared.game3d.components.Camera3D;
   import game.scenes.carnival.shared.game3d.components.Frustum;
   import game.scenes.carnival.shared.game3d.components.Spatial3D;
   import game.scenes.carnival.shared.game3d.nodes.Camera3DNode;
   import game.scenes.carnival.shared.game3d.nodes.Spatial3DNode;
   
   public class Depth3DSystem extends System
   {
      
      private var cameraList:NodeList;
      
      private var cameraNode:Camera3DNode;
      
      private var camera:Camera3D;
      
      private var view:DisplayObjectContainer;
      
      private var frustum:Frustum;
      
      private var depthNodes:NodeList;
      
      private var hash:Dictionary;
      
      public function Depth3DSystem()
      {
         super();
         super._defaultPriority = 92;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         var camNode:Camera3DNode = null;
         var node:Spatial3DNode = null;
         super.addToEngine(systemManager);
         this.hash = new Dictionary(true);
         this.cameraList = systemManager.getNodeList(Camera3DNode);
         camNode = this.cameraList.head;
         while(camNode)
         {
            this.cameraNodeAdded(camNode);
            camNode = camNode.next;
         }
         this.cameraList.nodeAdded.add(this.cameraNodeAdded);
         this.depthNodes = systemManager.getNodeList(Spatial3DNode);
         this.depthNodes.nodeAdded.add(this.zNodeAdded);
         node = this.depthNodes.head;
         while(node)
         {
            this.zNodeAdded(node as Spatial3DNode);
            node = node.next;
         }
      }
      
      override public function update(time:Number) : void
      {
         if(this.view)
         {
            this.updateDepths();
         }
      }
      
      public function updateDepths() : void
      {
         var zNode:Spatial3DNode = null;
         var loc:Spatial3D = null;
         var clip:DisplayObjectContainer = null;
         zNode = depthNodes.head;
         while(zNode)
         {
            loc = zNode.spatial3D;
            clip = zNode.display.displayObject;
            if(!clip)
            {
               loc._displayObject = null;
               loc._updateDepth = false;
            }
            else if(loc._displayObject != clip)
            {
               loc._displayObject = clip;
               loc._updateDepth = true;
               this.view.removeChild(clip);
               this.hash[clip] = loc;
            }
            else if(loc._updateDepth)
            {
               this.view.removeChild(clip);
            }
            zNode = zNode.next;
         }
         zNode = depthNodes.head;
         while(zNode)
         {
            if(zNode.spatial3D._updateDepth)
            {
               this.binaryInsert(zNode.display.displayObject,this.view,zNode.spatial3D._cz);
               zNode.spatial3D._updateDepth = false;
            }
            zNode = zNode.next;
         }
      }
      
      private function binaryInsert(display:DisplayObject, parent:DisplayObjectContainer, z:Number) : void
      {
         var mid:int = 0;
         var min:int = 0;
         var max:int = parent.numChildren - 1;
         while(min <= max)
         {
            mid = (min + max) / 2;
            if(this.hash[parent.getChildAt(mid)]._cz < z)
            {
               max = mid - 1;
            }
            else
            {
               min = mid + 1;
            }
         }
         parent.addChildAt(display,min);
      }
      
      private function zNodeAdded(node:Spatial3DNode) : void
      {
         var display:DisplayObjectContainer = node.display.displayObject;
         if(!display || !display.parent)
         {
            node.spatial3D._updateDepth = false;
            node.spatial3D._displayObject = null;
         }
         else
         {
            this.hash[display] = node.spatial3D;
            node.spatial3D._updateDepth = false;
            node.spatial3D._displayObject = display;
            if(this.view)
            {
               this.binaryInsert(display,this.view,node.spatial3D._cz);
            }
         }
      }
      
      public function cameraNodeAdded(node:Camera3DNode) : void
      {
         this.cameraNode = node;
         this.camera = node.camera;
         this.frustum = node.frustum;
         this.view = node.display.displayObject;
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(Spatial3DNode);
         systemManager.releaseNodeList(Camera3DNode);
         this.cameraList = null;
         this.depthNodes = null;
         super.removeFromEngine(systemManager);
      }
   }
}

