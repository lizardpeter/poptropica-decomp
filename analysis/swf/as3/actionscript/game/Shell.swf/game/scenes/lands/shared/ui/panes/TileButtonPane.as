package game.scenes.lands.shared.ui.panes
{
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.classes.ObjectIconPair;
   import game.scenes.lands.shared.classes.TypeSelector;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.tileLib.classes.LandProgress;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.scenes.lands.shared.tileLib.tileTypes.TileType;
   import game.scenes.lands.shared.ui.TileTypeButton;
   
   public class TileButtonPane extends LandPane
   {
      
      private const PADDING:int = 6;
      
      private var tileClickFunc:Function;
      
      private var _buttonSize:int;
      
      private var _curSelectedIndex:int;
      
      private var progress:LandProgress;
      
      public function TileButtonPane(pane:Sprite, group:LandUIGroup, onTileClick:Function, buttonSize:int)
      {
         super(pane,group);
         this.progress = this.myGroup.gameData.progress;
         this.tileClickFunc = onTileClick;
         this._buttonSize = buttonSize;
         this.progress.onLevelUp.add(this.onLevelUp);
         this.progress.onLevelChanged.add(this.onLevelChanged);
      }
      
      public function flipTiles() : void
      {
         var btn:DisplayObjectContainer = null;
         var i:int = 0;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i];
            btn.scaleX = -btn.scaleX;
            if(btn.scaleX < 0)
            {
               btn.x += btn.width;
            }
            else
            {
               btn.x -= btn.width;
            }
            i--;
         }
      }
      
      public function removeAllButtons() : void
      {
         var btn:TileTypeButton = null;
         var i:int = 0;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i] as TileTypeButton;
            if(btn && btn.parent)
            {
               this.sharedToolTip.removeToolTip(btn);
               this.inputManager.removeListeners(btn);
               btn.parent.removeChild(btn);
               btn.destroy();
            }
            i--;
         }
         this.buttons.length = 0;
      }
      
      private function onLevelChanged(newLevel:int) : void
      {
         var i:int = 0;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            this.tryDrawButton(this.buttons[i] as TileTypeButton,newLevel);
            i--;
         }
      }
      
      private function onLevelUp(newLevel:int, unlocked:Vector.<ObjectIconPair>) : void
      {
         var btn:TileTypeButton = null;
         var selector:TypeSelector = null;
         var i:int = 0;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i] as TileTypeButton;
            selector = btn.typeSelector;
            if(selector == null)
            {
               trace("TileButtonPane: unknown selector.");
            }
            else
            {
               if(selector.tileType.level < newLevel)
               {
                  break;
               }
               this.tryDrawButton(btn,newLevel);
            }
            i--;
         }
      }
      
      public function makeTileButtons(setType:String, row_width:int) : void
      {
         var btn:Sprite = null;
         var curSel:TypeSelector = null;
         var i:int = 0;
         var btnX:Number = 0;
         var btnY:Number = 0;
         var sets:Dictionary = this.myGroup.gameData.tileSets;
         var tileSelectors:Vector.<TypeSelector> = new Vector.<TypeSelector>();
         for each(var tset:TileSet in sets)
         {
            if(tset.setType == setType)
            {
               this.addTypeSelectors(tileSelectors,tset);
            }
         }
         var len:int = int(tileSelectors.length);
         for(i = 0; i < len; )
         {
            curSel = tileSelectors[i];
            btn = this.makeTypeButton(curSel,btnX,btnY);
            btnX += this._buttonSize + 6;
            if(btnX + this._buttonSize > row_width)
            {
               btnX = 0;
               btnY += this._buttonSize + 6;
            }
            i++;
         }
      }
      
      private function addTypeSelectors(tiles:Vector.<TypeSelector>, tileSet:TileSet) : void
      {
         var insertTile:TileType = null;
         var insertSel:TypeSelector = null;
         var nextSel:TypeSelector = null;
         var k:int = 0;
         var insertIndex:int = 0;
         var addTiles:Vector.<TileType> = tileSet.tileTypes;
         var baseInsert:int = int(tiles.length);
         tiles.length += addTiles.length;
         for(k = addTiles.length - 1; k >= 0; )
         {
            insertTile = addTiles[k];
            if(insertTile == null || insertTile.allowEdit == false)
            {
               tiles.pop();
            }
            else
            {
               insertSel = new TypeSelector(insertTile,tileSet);
               for(insertIndex = baseInsert; insertIndex >= 1; )
               {
                  nextSel = tiles[insertIndex - 1];
                  if(nextSel.tileType.level < insertTile.level)
                  {
                     break;
                  }
                  if(nextSel.tileType.level == insertTile.level)
                  {
                     if(nextSel.tileType.type < insertTile.type)
                     {
                        break;
                     }
                  }
                  tiles[insertIndex] = nextSel;
                  insertIndex--;
               }
               tiles[insertIndex] = insertSel;
               baseInsert++;
            }
            k--;
         }
      }
      
      private function tileClicked(evt:MouseEvent) : void
      {
         var btn:TileTypeButton = evt.target as TileTypeButton;
         if(btn == null)
         {
            return;
         }
         if(btn.typeSelector)
         {
            this.tileClickFunc(btn.typeSelector,btn.bitmap.bitmapData,btn.scaleX < 0);
         }
      }
      
      override public function show() : void
      {
         var btn:TileTypeButton = null;
         var i:int = 0;
         super.show();
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i] as TileTypeButton;
            if(!btn.iconIsCurrent)
            {
               this.tryDrawButton(btn,this.progress.curLevel);
            }
            i--;
         }
      }
      
      protected function makeTypeButton(typeSel:TypeSelector, x:Number = 0, y:Number = 0) : Sprite
      {
         var btn:TileTypeButton = new TileTypeButton(this._buttonSize,typeSel);
         btn.x = x;
         btn.y = y;
         this.myPane.addChild(btn);
         this.makeButton(btn,this.tileClicked);
         if(typeSel.tileType.image != null)
         {
            btn.redrawButton(this.progress.curLevel);
         }
         return btn;
      }
      
      protected function tryDrawButton(btn:TileTypeButton, level:int) : void
      {
         var clipType:ClipTileType = null;
         if(!btn.tryRedrawButton(this.progress.curLevel))
         {
            btn.addLoadIcon(this.myGroup);
            clipType = btn.typeSelector.tileType as ClipTileType;
            if(clipType)
            {
               this.myGroup.assetLoader.loadSingleDecal(clipType,Command.create(this.tileTypeLoaded,btn));
            }
         }
      }
      
      protected function tileTypeLoaded(btn:TileTypeButton) : void
      {
         btn.removeLoadIcon();
         btn.redrawButton(this.progress.curLevel);
      }
   }
}

