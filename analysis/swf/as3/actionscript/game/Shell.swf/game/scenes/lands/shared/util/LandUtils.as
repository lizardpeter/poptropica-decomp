package game.scenes.lands.shared.util
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.IBitmapDrawable;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import game.components.entity.VariableTimeline;
   import game.components.entity.character.Skin;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Zone;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.components.LandCollectible;
   import game.scenes.lands.shared.components.LightningStrike;
   import game.scenes.lands.shared.components.SimpleWave;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   
   public class LandUtils
   {
      
      public function LandUtils()
      {
         super();
      }
      
      public static function makeZone(group:Group, parent:DisplayObjectContainer, name:String, x:int, y:int, width:int, height:int) : Entity
      {
         var s:Sprite = new Sprite();
         s.graphics.beginFill(0,1);
         s.graphics.drawRect(0,0,width,height);
         s.graphics.endFill();
         s.x = x;
         s.y = y;
         s.mouseChildren = s.mouseEnabled = false;
         parent.addChild(s);
         var d:Display = new Display(s);
         d.alpha = 0;
         var e:Entity = new Entity().add(d,Display).add(new Spatial(x,y),Spatial).add(new Id(name),Id).add(new Zone(),Zone);
         group.addEntity(e);
         return e;
      }
      
      public static function makeTipButton(btn:DisplayObjectContainer, group:LandUIGroup, onClick:Function) : void
      {
         if(btn is MovieClip)
         {
            (btn as MovieClip).gotoAndStop(1);
         }
         group.inputManager.addEventListener(btn,"click",onClick);
         group.sharedTip.addClipTip(btn);
      }
      
      public static function destroyTipButton(btn:DisplayObjectContainer, group:LandUIGroup) : void
      {
         group.inputManager.removeListeners(btn);
         group.sharedTip.removeToolTip(btn);
      }
      
      public static function makeUIBtn(btn:DisplayObjectContainer, group:LandUIGroup, onClick:Function, onKey:Function = null) : DisplayObjectContainer
      {
         if(btn is MovieClip)
         {
            (btn as MovieClip).gotoAndStop(1);
         }
         if(onKey != null)
         {
            group.inputManager.addEventListener(btn.stage,"keyDown",onKey);
         }
         group.inputManager.addEventListener(btn,"click",onClick);
         return btn;
      }
      
      public static function destroyUIButton(btn:DisplayObjectContainer, group:LandUIGroup) : void
      {
         group.inputManager.removeListeners(btn);
      }
      
      public static function makeUpDownBtn(btn:DisplayObjectContainer, input:InputManager, onDown:Function, onUp:Function) : DisplayObjectContainer
      {
         input.addEventListener(btn,"mouseDown",onDown);
         input.addEventListener(btn,"mouseUp",onUp);
         input.addEventListener(btn,"releaseOutside",onUp);
         btn.visible = false;
         return btn;
      }
      
      public static function makeClipCollectible(clip:MovieClip, g:Group, spatial:Spatial, collectible:LandCollectible, parentClip:DisplayObjectContainer) : Entity
      {
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
         clip.gotoAndStop(1);
         var tl:VariableTimeline = new VariableTimeline(false);
         tl.playing = true;
         tl.onTimelineEnd.add(LandUtils.enableClipCollection);
         parentClip.addChild(clip);
         var e:Entity = new Entity().add(new Display(clip),Display).add(collectible,LandCollectible).add(new SimpleWave(3.141592653589793,0,8),SimpleWave).add(tl,VariableTimeline).add(spatial,Spatial);
         g.addEntity(e);
         return e;
      }
      
      public static function makeBitmapCollectible(g:Group, spatial:Spatial, collectible:LandCollectible, parentClip:DisplayObjectContainer) : Entity
      {
         var s:Sprite = new Sprite();
         var b:Bitmap = new Bitmap(collectible.type.bitmap);
         b.x = -b.width / 2;
         b.y = -b.height / 2;
         s.mouseChildren = false;
         s.mouseEnabled = false;
         s.addChild(b);
         parentClip.addChild(s);
         var e:Entity = new Entity().add(new Display(s),Display).add(collectible,LandCollectible).add(new SimpleWave(3.141592653589793,0,8),SimpleWave).add(spatial,Spatial);
         var hit:MovieClipHit = new MovieClipHit("tileItem","player");
         e.add(hit,MovieClipHit);
         g.addEntity(e);
         return e;
      }
      
      public static function enableClipCollection(e:Entity, tl:VariableTimeline) : void
      {
         var hit:MovieClipHit = new MovieClipHit("tileItem","player");
         e.add(hit,MovieClipHit);
         e.remove(VariableTimeline);
      }
      
      public static function makeTileTypeClip(tileType:TileType, size:int, circle:Boolean = true) : Sprite
      {
         var b:BitmapData = null;
         var s:Sprite = new Sprite();
         var g:Graphics = s.graphics;
         g.lineStyle(2,0,0.5);
         if(tileType.image != null)
         {
            b = LandUtils.prepareBitmap(tileType.image,size,size);
            g.beginBitmapFill(b);
         }
         else
         {
            g.beginFill(0);
         }
         if(circle)
         {
            g.drawCircle(0,0,size);
         }
         else
         {
            g.drawRect(0,0,size,size);
         }
         g.endFill();
         return s;
      }
      
      public static function makeBitmapCircle(b:BitmapData, radius:int, drawX:Number = 0, drawY:Number = 0) : Sprite
      {
         var s:Sprite = new Sprite();
         var g:Graphics = s.graphics;
         g.lineStyle(2,0,0.5);
         g.beginBitmapFill(b);
         g.drawCircle(drawX,drawY,radius);
         g.endFill();
         return s;
      }
      
      public static function makeBitmapRect(b:BitmapData, size:Number, xDraw:Number = 0, yDraw:Number = 0) : Sprite
      {
         var s:Sprite = new Sprite();
         var g:Graphics = s.graphics;
         g.lineStyle(2,0,0.5);
         g.beginBitmapFill(b);
         g.drawRect(xDraw,yDraw,size,size);
         g.endFill();
         return s;
      }
      
      public static function prepareBitmap(ib:IBitmapDrawable, width:int = 2, height:int = 2) : BitmapData
      {
         var bmd:BitmapData = null;
         var d:DisplayObject = null;
         var mat:Matrix = null;
         var ds:Number = NaN;
         if(ib is Bitmap)
         {
            return (ib as Bitmap).bitmapData;
         }
         if(ib is BitmapData)
         {
            return ib as BitmapData;
         }
         if(ib is DisplayObject)
         {
            d = ib as DisplayObject;
            mat = new Matrix(1,0,0,1,0,0);
            if(d.width > width)
            {
               mat.a = width / d.width;
            }
            else if(d.width < width)
            {
               mat.tx = (width - d.width) / 2;
            }
            if(d.height > height)
            {
               mat.d = height / d.height;
            }
            else if(d.height < height)
            {
               mat.ty = (height - d.height) / 2;
            }
            if(mat.a < mat.d)
            {
               ds = height - mat.a * d.height;
               mat.d = mat.a;
               mat.ty = ds / 2;
            }
            else if(mat.d < mat.a)
            {
               ds = width - mat.d * d.width;
               mat.a = mat.d;
               mat.tx = ds / 2;
            }
            bmd = new BitmapData(width,height,true,0);
            bmd.draw(d,mat);
            return bmd;
         }
         bmd = new BitmapData(width,height,true,0);
         bmd.draw(ib);
         return bmd;
      }
      
      public static function getDrawBitmap(dest:BitmapData, ib:IBitmapDrawable, width:int = 2, height:int = 2) : BitmapData
      {
         var bmd:* = null;
         var d:DisplayObject = null;
         var mat:Matrix = null;
         if(ib is Bitmap)
         {
            return (ib as Bitmap).bitmapData;
         }
         if(ib is BitmapData)
         {
            return ib as BitmapData;
         }
         if(ib is DisplayObject)
         {
            d = ib as DisplayObject;
            mat = new Matrix(1,0,0,1,0,0);
            if(d.width > width)
            {
               mat.a = width / d.width;
            }
            else if(d.width < width)
            {
               mat.tx = (width - d.width) / 2;
            }
            if(d.height > height)
            {
               mat.d = height / d.height;
            }
            else if(d.height < height)
            {
               mat.ty = (height - d.height) / 2;
            }
            if(mat.a < mat.d)
            {
               mat.d = mat.a;
               mat.ty = (height - mat.a * d.height) / 2;
            }
            else if(mat.d < mat.a)
            {
               mat.a = mat.d;
               mat.tx = (width - mat.a * d.width) / 2;
            }
            dest.draw(d,mat);
            return dest;
         }
         return dest;
      }
      
      public static function addLightningStrike(lightningEntity:Entity, char:Entity, lightningParent:DisplayObjectContainer, offsetX:int = -55, offsetY:int = 28) : void
      {
         var skin:Skin = char.get(Skin) as Skin;
         var item:Entity = skin.getSkinPartEntity("item");
         if(item == null)
         {
            item = char;
         }
         var strike:LightningStrike = new LightningStrike(item.get(Display) as Display,lightningParent);
         strike.sourceOffsetX = offsetX;
         strike.sourceOffsetY = offsetY;
         strike.active = true;
         lightningEntity.add(strike,LightningStrike);
      }
   }
}

