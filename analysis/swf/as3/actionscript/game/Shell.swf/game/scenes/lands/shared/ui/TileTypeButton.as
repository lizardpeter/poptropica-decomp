package game.scenes.lands.shared.ui
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import game.scenes.lands.shared.classes.TypeSelector;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   import game.scenes.lands.shared.util.LandUtils;
   
   public class TileTypeButton extends Sprite
   {
      
      public static var LockBitmap:BitmapData;
      
      private var _selector:TypeSelector;
      
      private var _bitmap:Bitmap;
      
      private var _isCurrent:Boolean;
      
      public function TileTypeButton(buttonSize:int, typeSel:TypeSelector = null)
      {
         super();
         this.mouseChildren = false;
         var bm:BitmapData = new BitmapData(buttonSize,buttonSize,true,0);
         this._bitmap = new Bitmap(bm);
         this.addChild(this._bitmap);
         if(typeSel)
         {
            this._selector = typeSel;
         }
      }
      
      public function get typeSelector() : TypeSelector
      {
         return this._selector;
      }
      
      public function get bitmap() : Bitmap
      {
         return this._bitmap;
      }
      
      public function get iconIsCurrent() : Boolean
      {
         return this._isCurrent;
      }
      
      public function addLoadIcon(group:LandUIGroup) : void
      {
         var leekSpin:LoadingSpinner = new LoadingSpinner(group);
         leekSpin.name = "leekSpin";
         leekSpin.x = this.width / 2;
         leekSpin.y = this.height / 2;
         this.addChild(leekSpin);
      }
      
      public function removeLoadIcon() : void
      {
         var leekSpin:LoadingSpinner = this.getChildByName("leekSpin") as LoadingSpinner;
         if(leekSpin)
         {
            leekSpin.destroy();
            this.removeChild(leekSpin);
         }
      }
      
      public function setTileType(type:TypeSelector) : void
      {
         this._selector = type;
         this._isCurrent = false;
      }
      
      public function useIcon(bitmap:BitmapData) : void
      {
         var mat:Matrix = new Matrix(this._bitmap.width / bitmap.width,0,0,this._bitmap.height / bitmap.height);
         this._bitmap.bitmapData.fillRect(this.bitmap.bitmapData.rect,0);
         this._bitmap.bitmapData.draw(bitmap,mat);
         this._isCurrent = true;
         this.removeLoadIcon();
      }
      
      public function tryRedrawButton(curLevel:int) : Boolean
      {
         var tileLevel:int = this._selector.tileType.level;
         if(tileLevel <= curLevel)
         {
            if(this._selector.tileType.image == null)
            {
               return false;
            }
            this.drawRegularIcon();
            this.mouseEnabled = true;
         }
         else if(tileLevel == curLevel + 1)
         {
            if(this._selector.tileType.image == null)
            {
               return false;
            }
            this.drawPending();
            this.mouseEnabled = false;
         }
         else
         {
            this.drawLocked();
            this.mouseEnabled = false;
         }
         this._isCurrent = true;
         return true;
      }
      
      public function redrawButton(curLevel:int) : void
      {
         var tileLevel:int = this._selector.tileType.level;
         if(tileLevel <= curLevel)
         {
            this.drawRegularIcon();
            this.mouseEnabled = true;
         }
         else if(tileLevel == curLevel + 1)
         {
            this.drawPending();
            this.mouseEnabled = false;
         }
         else
         {
            this.drawLocked();
            this.mouseEnabled = false;
         }
      }
      
      public function drawRegularIcon() : void
      {
         var bm:BitmapData = this.bitmap.bitmapData;
         var buttonSize:int = bm.width;
         var g:Graphics = this.graphics;
         g.beginFill(TileType.ICON_FILL_COLOR);
         if(this._selector.tileSet.setType == "natural")
         {
            g.drawCircle(buttonSize / 2,buttonSize / 2,buttonSize / 2 - 2);
         }
         else
         {
            g.drawRect(1,1,buttonSize - 2,buttonSize - 2);
         }
         g.endFill();
         bm.fillRect(bm.rect,0);
         var b:BitmapData = LandUtils.getDrawBitmap(bm,this._selector.tileType.image,buttonSize,buttonSize);
         g.lineStyle(1.5,TileType.ICON_LINE_COLOR,0.5);
         g.beginBitmapFill(b);
         if(this._selector.tileSet.setType == "natural")
         {
            g.drawCircle(buttonSize / 2,buttonSize / 2,buttonSize / 2 - 2);
         }
         else
         {
            g.drawRect(1,1,buttonSize - 2,buttonSize - 2);
         }
         g.endFill();
         bm.draw(this);
         g.clear();
      }
      
      public function drawLocked() : void
      {
         var bm:BitmapData = this._bitmap.bitmapData;
         var buttonSize:int = bm.width;
         var g:Graphics = this.graphics;
         g.lineStyle(1.5,TileType.ICON_LINE_COLOR,0.5);
         g.beginFill(0,0.8);
         if(_selector.tileSet.setType == "natural")
         {
            g.drawCircle(buttonSize / 2,buttonSize / 2,buttonSize / 2 - 2);
         }
         else
         {
            g.drawRect(1,1,buttonSize - 2,buttonSize - 2);
         }
         g.endFill();
         bm.draw(this);
         g.clear();
         this.drawButtonLock(bm);
      }
      
      public function drawPending() : void
      {
         var bm:BitmapData = this.bitmap.bitmapData;
         var buttonSize:int = bm.width;
         var g:Graphics = this.graphics;
         g.beginFill(TileType.ICON_FILL_COLOR);
         if(_selector.tileSet.setType == "natural")
         {
            g.drawCircle(buttonSize / 2,buttonSize / 2,buttonSize / 2 - 2);
         }
         else
         {
            g.drawRect(1,1,buttonSize - 2,buttonSize - 2);
         }
         g.endFill();
         g.lineStyle(1.5,TileType.ICON_LINE_COLOR,0.5);
         bm.fillRect(bm.rect,0);
         var b:BitmapData = LandUtils.getDrawBitmap(bm,this._selector.tileType.image,buttonSize,buttonSize);
         g.beginBitmapFill(b);
         if(_selector.tileSet.setType == "natural")
         {
            g.drawCircle(buttonSize / 2,buttonSize / 2,buttonSize / 2 - 2);
         }
         else
         {
            g.drawRect(1,1,buttonSize - 2,buttonSize - 2);
         }
         g.endFill();
         bm.draw(this);
         g.clear();
         this.drawButtonLock(bm);
      }
      
      private function drawButtonLock(bm:BitmapData) : void
      {
         bm.draw(TileTypeButton.LockBitmap,new Matrix(1,0,0,1,(bm.width - TileTypeButton.LockBitmap.width) / 2,(bm.width - TileTypeButton.LockBitmap.height) / 2));
      }
      
      public function destroy() : void
      {
         if(this._bitmap.bitmapData)
         {
            this._bitmap.bitmapData.dispose();
         }
         this.removeLoadIcon();
         this.removeChild(this._bitmap);
         this._selector = null;
      }
   }
}

