package game.data.specialAbility.character
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Sword;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.entity.character.NpcNode;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.TimePeriod;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class FreezeRay extends SpecialAbility
   {
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      public var _color:uint = 11270908;
      
      private var _targetEntity:Entity;
      
      private var _blockEntity:Entity;
      
      private var _clip:MovieClip;
      
      public function FreezeRay()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentState:String = CharUtils.getStateType(entity);
         if(currentState == "stand" || currentState == "climb")
         {
            CharUtils.setAnim(super.entity,Sword);
            CharUtils.getTimeline(super.entity).handleLabel("fire",shoot);
            CharUtils.getTimeline(super.entity).handleLabel("hold",freeze);
         }
      }
      
      private function shoot() : void
      {
         var charspatial:Spatial = null;
         var handSpatial:Spatial = null;
         var direction:String = null;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         var rayDirection:Number = NaN;
         var emitter:Emitter2D = null;
         var rayVelocity:Number = NaN;
         var _emitter:Entity = null;
         if(!super.data.isActive)
         {
            charspatial = super.entity.get(Spatial);
            handSpatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
            direction = super.entity.get(Spatial).scaleX > 0 ? "left" : "right";
            xPos = charspatial.x - handSpatial.x * charspatial.scale + 30;
            yPos = charspatial.y + handSpatial.y * charspatial.scale - 6;
            rayDirection = 1;
            if(direction == "left")
            {
               rayDirection = -1;
               xPos = charspatial.x + handSpatial.x * charspatial.scale - 30;
            }
            emitter = new Emitter2D();
            emitter.counter = new TimePeriod(40,0.08);
            emitter.addInitializer(new ImageClass(Dot,[5,3407871],true));
            rayVelocity = 200 * rayDirection;
            emitter.addInitializer(new Velocity(new LineZone(new Point(rayVelocity,0),new Point(rayVelocity,0))));
            emitter.addInitializer(new Lifetime(3,3));
            emitter.addAction(new Age());
            emitter.addAction(new Move());
            emitter.addAction(new Accelerate(rayDirection * 400,0));
            emitter.addAction(new ScaleImage(0.35,1));
            _emitter = EmitterCreator.create(group,super.entity.get(Display).container,emitter,xPos,yPos);
         }
      }
      
      private function freeze() : void
      {
         var playerSpatial:Spatial = null;
         var inSceneNpcs:Vector.<Entity> = undefined;
         var i:int = 0;
         var npc:Entity = null;
         var npcID:Id = null;
         var npcSpatial:Spatial = null;
         var colorF:GlowFilter = null;
         if(!super.data.isActive)
         {
            playerSpatial = super.entity.get(Spatial);
            inSceneNpcs = (super.group.getGroupById("characterGroup") as CharacterGroup).getCharactersInView();
            if(inSceneNpcs)
            {
               for(i = 0; i < inSceneNpcs.length; )
               {
                  npc = inSceneNpcs[i];
                  npcID = npc.get(Id);
                  if(!(npcID && npcID.id == "popFollower"))
                  {
                     npcSpatial = npc.get(Spatial);
                     if(Math.abs(playerSpatial.y - npcSpatial.y) < 48)
                     {
                        if(playerSpatial.scaleX > 0 && playerSpatial.x > npcSpatial.x || playerSpatial.scaleX < 0 && playerSpatial.x < npcSpatial.x)
                        {
                           _targetEntity = npc;
                           super.loadAsset(_swfPath,placeBlock);
                           colorF = new GlowFilter(_color,1,100,100,1,1,true);
                           npc.get(Display).displayObject.filters = [colorF];
                           SceneUtil.addTimedEvent(super.group,new TimedEvent(2.7,1,unFreeze));
                           super.setActive(true);
                           return;
                        }
                     }
                  }
                  i++;
               }
            }
         }
      }
      
      private function placeBlock(asset:DisplayObjectContainer) : void
      {
         if(asset == null)
         {
            return;
         }
         _clip = MovieClip(asset);
         var sceneContainer:DisplayObjectContainer = super.entity.get(Display).container;
         sceneContainer.addChild(_clip);
         _blockEntity = new Entity();
         _blockEntity.add(new Display(_clip,sceneContainer));
         var npcSpatial:Spatial = _targetEntity.get(Spatial);
         var spatial:Spatial = new Spatial(npcSpatial.x,npcSpatial.y + 35);
         _blockEntity.add(spatial);
         super.group.addEntity(_blockEntity);
         CharUtils.freeze(_targetEntity,true);
         var vTimeline:Entity = TimelineUtils.convertClip(_clip,group);
         TimelineUtils.onLabel(vTimeline,"ending",removeBlock);
      }
      
      private function unFreeze() : void
      {
         var nodenpc:NpcNode = null;
         var nodeList:NodeList = super.group.systemManager.getNodeList(NpcNode);
         nodenpc = nodeList.head;
         while(nodenpc)
         {
            nodenpc.entity.get(Display).displayObject.filters = [];
            CharUtils.freeze(nodenpc.entity,false);
            nodenpc = nodenpc.next;
         }
      }
      
      private function removeBlock() : void
      {
         super.setActive(false);
         super.group.removeEntity(_blockEntity);
         _blockEntity = null;
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         unFreeze();
      }
   }
}

