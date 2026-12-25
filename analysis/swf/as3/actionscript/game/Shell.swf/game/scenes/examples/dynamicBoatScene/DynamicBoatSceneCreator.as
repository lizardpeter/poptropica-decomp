package game.scenes.examples.dynamicBoatScene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.components.hit.BitmapHitArea;
   import game.components.motion.Edge;
   import game.creators.scene.DoorCreator;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   
   public class DynamicBoatSceneCreator
   {
      
      private var _container:DisplayObjectContainer;
      
      private var _showHits:Boolean = false;
      
      public function DynamicBoatSceneCreator(container:DisplayObjectContainer)
      {
         super();
         _container = container;
      }
      
      public function createAllFromData(elements:Vector.<GridElementData>, group:Group) : void
      {
         for each(var element:GridElementData in elements)
         {
            createFromData(element,group);
         }
      }
      
      public function createFromData(data:GridElementData, group:Group = null) : Entity
      {
         var entity:Entity = new Entity();
         var entityGridElement:EntityGridElement = new EntityGridElement();
         entityGridElement.creator = this;
         entityGridElement.data = data;
         entity.add(entityGridElement);
         entity.add(new Spatial(data.x,data.y));
         entity.add(new Edge(0,0,511,434));
         var sleep:Sleep = new Sleep();
         sleep.useEdgeForBounds = true;
         entity.add(sleep);
         if(data.id != null)
         {
            entity.add(new Id(data.id));
         }
         if(group != null)
         {
            group.addEntity(entity);
         }
         return entity;
      }
      
      public function show(node:EntityGridElementNode) : void
      {
         EntityUtils.loadAndSetToDisplay(_container,node.entityGridElement.data.url,node.entity,DisplayGroup(node.entity.group),elementLoaded,false);
      }
      
      private function elementLoaded(asset:MovieClip, entity:Entity) : void
      {
         var bitmap:Bitmap = null;
         var doorCreator:DoorCreator = null;
         var doorEntity:Entity = null;
         var doorSpatial:Spatial = null;
         var hitEntity:Entity = null;
         var hitArea:BitmapHitArea = null;
         var hitAreaBitmapData:BitmapData = null;
         var hitAreaSpatial:Spatial = null;
         var bitmapData:BitmapData = null;
         var bounds:Rectangle = null;
         var offsetX:Number = NaN;
         var offsetY:Number = NaN;
         var sourceArea:Rectangle = null;
         var destinationPosition:Point = null;
         var bitmapHitArea:Rectangle = null;
         var hitBitmap:Bitmap = null;
         var entityGridElement:EntityGridElement = entity.get(EntityGridElement);
         var data:GridElementData = entityGridElement.data;
         var spatial:Spatial = entity.get(Spatial);
         if(data.bitmap)
         {
            bitmap = BitmapUtils.createBitmap(asset.art);
            asset.addChildAt(bitmap,asset.getChildIndex(asset.art));
            asset.removeChild(asset.art);
         }
         var display:Display = entity.get(Display);
         if(data.door != null)
         {
            doorCreator = new DoorCreator();
            doorEntity = doorCreator.create(asset.door,data.door,null,entity.group);
            doorSpatial = doorEntity.get(Spatial);
            doorSpatial.x = doorSpatial.x + spatial.x;
            doorSpatial.y += spatial.y;
            EntityUtils.addParentChild(doorEntity,entity);
         }
         if(asset.hit != null)
         {
            hitEntity = entity.group.getEntityById("bitmapHitArea");
            hitArea = hitEntity.get(BitmapHitArea);
            hitAreaBitmapData = hitArea.bitmapData;
            hitAreaSpatial = hitEntity.get(Spatial);
            bitmapData = BitmapUtils.createBitmapData(asset.hit,hitAreaSpatial.scale);
            bounds = asset.hit.getBounds(asset.hit);
            offsetX = -bounds.left * hitAreaSpatial.scale;
            offsetY = -bounds.top * hitAreaSpatial.scale;
            if(entityGridElement.hitArea == null)
            {
               sourceArea = new Rectangle(offsetX,offsetY,asset.hit.width * hitAreaSpatial.scale - offsetX,asset.hit.height * hitAreaSpatial.scale - offsetY);
               destinationPosition = new Point(spatial.x * hitAreaSpatial.scale,spatial.y * hitAreaSpatial.scale);
               bitmapHitArea = new Rectangle(destinationPosition.x,destinationPosition.y,sourceArea.width,sourceArea.height);
               entityGridElement.hitArea = bitmapHitArea;
            }
            else
            {
               sourceArea = new Rectangle(offsetX,offsetY,entityGridElement.hitArea.width,entityGridElement.hitArea.height);
               destinationPosition = new Point(entityGridElement.hitArea.x,entityGridElement.hitArea.y);
            }
            hitAreaBitmapData.copyPixels(bitmapData,sourceArea,destinationPosition);
            asset.removeChild(asset.hit);
            if(_showHits)
            {
               hitBitmap = new Bitmap(hitAreaBitmapData);
               hitBitmap.alpha = 0.3;
               _container.addChild(hitBitmap);
               _container.mouseEnabled = false;
               _container.mouseChildren = false;
               hitBitmap.x = -hitAreaSpatial.x / hitAreaSpatial.scale;
               hitBitmap.y = -hitAreaSpatial.y / hitAreaSpatial.scale;
               hitBitmap.scaleX = 1 / hitAreaSpatial.scale;
               hitBitmap.scaleY = 1 / hitAreaSpatial.scale;
            }
         }
      }
      
      public function hide(node:EntityGridElementNode) : void
      {
         var entity:Entity = new Entity();
         var element:EntityGridElement = node.entityGridElement;
         entity.add(new Spatial(node.spatial.x,node.spatial.y));
         var sleep:Sleep = new Sleep();
         sleep.useEdgeForBounds = true;
         sleep.sleeping = true;
         entity.add(sleep);
         entity.add(new Edge(0,0,511,434));
         entity.add(element);
         if(element.data.id != null)
         {
            entity.add(new Id(element.data.id));
         }
         node.entity.group.addEntity(entity,true);
         var hitEntity:Entity = node.entity.group.getEntityById("bitmapHitArea");
         var hitArea:BitmapHitArea = hitEntity.get(BitmapHitArea);
         var hitAreaBitmapData:BitmapData = hitArea.bitmapData;
         var bitmapData:BitmapData = new BitmapData(element.hitArea.width,element.hitArea.height);
         hitAreaBitmapData.copyPixels(bitmapData,new Rectangle(0,0,element.hitArea.width,element.hitArea.height),new Point(element.hitArea.x,element.hitArea.y));
         node.entity.group.removeEntity(node.entity,true);
      }
   }
}

