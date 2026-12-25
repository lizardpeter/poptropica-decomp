package game.scenes.examples.bounceMaster.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.examples.bounceMaster.BounceMasterCreator;
   import game.scenes.examples.bounceMaster.components.BounceMasterGameState;
   import game.scenes.examples.bounceMaster.nodes.BounceMasterGameStateNode;
   import game.scenes.examples.bounceMaster.nodes.BouncerNode;
   import game.util.Utils;
   
   public class BounceMasterGameSystem extends System
   {
      
      private var _gameStateNodes:NodeList;
      
      private var _bouncerNodes:NodeList;
      
      private var _group:Group;
      
      private var _creator:BounceMasterCreator;
      
      private var _container:DisplayObjectContainer;
      
      private var _bouncerAsset:String = "scenes/examples/standaloneMotion/ball2.swf";
      
      private var _width:Number;
      
      private var _height:Number;
      
      private var _state:BounceMasterGameState;
      
      private var _firstBouncerLoading:Boolean = false;
      
      private const NEW_BOUNCER_WAIT:Number = 4;
      
      public function BounceMasterGameSystem(group:Group, container:DisplayObjectContainer, creator:BounceMasterCreator, width:Number, height:Number)
      {
         super();
         _group = group;
         _container = container;
         _creator = creator;
         _width = width;
         _height = height;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         _gameStateNodes = systemManager.getNodeList(BounceMasterGameStateNode);
         _bouncerNodes = systemsManager.getNodeList(BouncerNode);
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(BounceMasterGameStateNode);
         systemsManager.releaseNodeList(BouncerNode);
         _gameStateNodes = null;
         _bouncerNodes = null;
      }
      
      override public function update(time:Number) : void
      {
         if(!_gameStateNodes.head)
         {
            return;
         }
         _state = BounceMasterGameStateNode(_gameStateNodes.head).state;
         if(_state.gameActive)
         {
            if(_state.gameStarted)
            {
               if(_bouncerNodes.empty)
               {
                  _state.gameActive = false;
                  _state.gameStarted = false;
                  _state.gameOver.dispatch();
                  return;
               }
               _state.addNewBouncerWait -= time;
               if(_state.addNewBouncerWait < 0)
               {
                  _state.addNewBouncerWait = 4;
                  loadBouncer();
               }
               updateBouncers(time);
            }
            else if(!_firstBouncerLoading)
            {
               _state.totalHits = 0;
               BounceMasterGameStateNode(_gameStateNodes.head).hud.displayObject["hits"].text = 0;
               _firstBouncerLoading = true;
               _state.addNewBouncerWait = 4;
               loadBouncer();
            }
         }
      }
      
      private function updateBouncers(time:Number) : void
      {
         var bouncerNode:BouncerNode = null;
         bouncerNode = _bouncerNodes.head;
         while(bouncerNode)
         {
            if(bouncerNode.hit.isHit)
            {
               if(bouncerNode.motion.velocity.y > 0)
               {
                  if(bouncerNode.hit.colliderId != "bouncer")
                  {
                     bouncerNode.motion.y = bouncerNode.hit.colliderY + bouncerNode.edge.rectangle.top;
                     bouncerNode.motion.velocity.y = -1000;
                     _state.totalHits++;
                     BounceMasterGameStateNode(_gameStateNodes.head).hud.displayObject["hits"].text = _state.totalHits;
                  }
               }
            }
            if(bouncerNode.motionBounds.bottom)
            {
               _group.removeEntity(bouncerNode.entity);
            }
            else
            {
               if(bouncerNode.motionBounds.top)
               {
                  bouncerNode.motion.velocity.y = Math.abs(bouncerNode.motion.velocity.y);
               }
               if(bouncerNode.motionBounds.left)
               {
                  bouncerNode.motion.velocity.x = Math.abs(bouncerNode.motion.velocity.x);
               }
               else if(bouncerNode.motionBounds.right)
               {
                  bouncerNode.motion.velocity.x = -Math.abs(bouncerNode.motion.velocity.x);
               }
               bouncerNode.motion.rotationVelocity = bouncerNode.motion.velocity.x;
            }
            bouncerNode = bouncerNode.next;
         }
      }
      
      private function loadBouncer() : void
      {
         _group.shellApi.loadFile(_group.shellApi.assetPrefix + _bouncerAsset,bouncerLoaded);
      }
      
      private function bouncerLoaded(clip:MovieClip) : void
      {
         var x:Number = 0;
         var y:Number = 0;
         var velX:Number = Utils.randInRange(100,600);
         var velY:Number = 0;
         var ratio:Number = 2 - (1 - velX / 600);
         clip.scaleX = clip.scaleY = ratio;
         if(Math.random() > 0.5)
         {
            x = _width;
            velX = -velX;
         }
         var entity:Entity = _creator.createBouncer(clip,x,y,velX,velY,_width,_height);
         _container.addChild(clip);
         _group.addEntity(entity);
         if(!_state.gameStarted)
         {
            _state.gameStarted = true;
            _firstBouncerLoading = false;
         }
      }
      
      private function bouncerCollision(bouncer1:Entity, bouncer2:Entity, minDistance:Number) : void
      {
         var motion1:Motion = bouncer1.get(Motion);
         var motion2:Motion = bouncer2.get(Motion);
         var dx:Number = motion2.x - motion1.x;
         var dy:Number = motion2.y - motion1.y;
         var angle:Number = Math.atan2(dy,dx);
         var tx:Number = motion1.x + Math.cos(angle) * minDistance;
         var ty:Number = motion1.y + Math.sin(angle) * minDistance;
         var collisionSpring:Number = 1;
         var ax:Number = (tx - motion2.x) * collisionSpring;
         var ay:Number = (ty - motion2.y) * collisionSpring;
         motion1.velocity.x -= ax;
         motion1.velocity.y -= ay;
         motion2.velocity.x += ax;
         motion2.velocity.y += ay;
      }
   }
}

