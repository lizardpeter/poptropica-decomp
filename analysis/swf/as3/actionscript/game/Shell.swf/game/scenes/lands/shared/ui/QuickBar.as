package game.scenes.lands.shared.ui
{
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.scenes.lands.shared.LandGroup;
   import game.scenes.lands.shared.classes.TypeSelector;
   import game.scenes.lands.shared.components.InputManager;
   import game.scenes.lands.shared.components.SharedToolTip;
   import game.scenes.lands.shared.groups.LandUIGroup;
   import game.scenes.lands.shared.tileLib.tileSets.TileSet;
   import game.scenes.lands.shared.tileLib.tileTypes.ClipTileType;
   import game.scenes.lands.shared.ui.panes.LandPane;
   
   public class QuickBar extends LandPane
   {
      
      private const BUTTON_SIZE:int = 52;
      
      public const MAX_ITEMS:int = 7;
      
      private var startX:int;
      
      private var animating:Boolean;
      
      private var curFrames:int;
      
      private var lastPercent:Number;
      
      private var animateFrames:int = 50;
      
      private var buttonsVisible:Boolean;
      
      private var hiliteClip:Shape;
      
      private var selectedBtn:TileTypeButton;
      
      public function QuickBar(pane:MovieClip, group:LandUIGroup, selectFunc:Function = null)
      {
         super(pane,group,false);
         this.startX = this.myPane.x;
         this.hiliteClip = new Shape();
         this.hiliteClip.y = -26;
         this.myPane.addChild(this.hiliteClip);
      }
      
      public function cacheQuickBarState(cacheObj:Object) : void
      {
         var btn:TileTypeButton = null;
         var type:TypeSelector = null;
         var i:int = 0;
         if(this.buttons.length == 0)
         {
            return;
         }
         var myCache:Array = new Array(this.buttons.length);
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i] as TileTypeButton;
            type = btn.typeSelector;
            myCache[i] = {
               "tileSet":type.tileSet.name,
               "tileType":type.tileType.type,
               "flipped":btn.scaleX < 0
            };
            i--;
         }
         if(this.selectedBtn != null)
         {
            cacheObj.quickSelectIndex = this.getSelectedIndex();
         }
         else
         {
            cacheObj.quickSelectIndex = 0;
         }
         cacheObj.quickBar = myCache;
      }
      
      public function restoreQuickBar(landGroup:LandGroup, cacheObj:Object) : void
      {
         var info:Object = null;
         var tileSet:TileSet = null;
         var i:int = 0;
         var myCache:Array = cacheObj.quickBar;
         if(myCache == null || myCache.length == 0)
         {
            return;
         }
         var tileSets:Dictionary = landGroup.gameData.tileSets;
         for(i = 0; i < myCache.length; )
         {
            info = myCache[i];
            tileSet = tileSets[info.tileSet];
            this.createNewSelector(new TypeSelector(tileSet.getTypeByCode(info.tileType),tileSet),null,info.flipped);
            i++;
         }
         this.selectedBtn = this.buttons[cacheObj.quickSelectIndex];
         this.hiliteSelected(this.selectedBtn,this.selectedBtn.typeSelector.tileSet);
         this.hide();
      }
      
      public function getSelectedIndex() : int
      {
         var i:int = 0;
         if(this.selectedBtn == null)
         {
            return -1;
         }
         for(i = this.buttons.length - 1; i >= 0; )
         {
            if(this.buttons[i] == this.selectedBtn)
            {
               return i;
            }
            i--;
         }
         return -1;
      }
      
      public function getCurrentSelection() : TypeSelector
      {
         if(this.selectedBtn == null)
         {
            return null;
         }
         return this.selectedBtn.typeSelector;
      }
      
      public function isFlipped() : Boolean
      {
         if(this.selectedBtn == null)
         {
            return false;
         }
         return this.selectedBtn.scaleX < 0;
      }
      
      private function typeClicked(e:MouseEvent) : void
      {
         this.selectButton(e.target as TileTypeButton);
      }
      
      public function selectButton(btn:TileTypeButton) : void
      {
         if(btn == null)
         {
            return;
         }
         this.selectedBtn = btn;
         var selector:TypeSelector = btn.typeSelector;
         if(selector)
         {
            this.myGroup.selectTileType(selector,this.selectedBtn.scaleX < 0);
            if(selector.tileType != null)
            {
               this.hiliteSelected(this.selectedBtn,selector.tileSet);
            }
            else
            {
               this.hiliteClip.visible = false;
            }
         }
      }
      
      private function hiliteSelected(btn:Sprite, tileSet:TileSet) : void
      {
         var buttonSize:Number = 52;
         var g:Graphics = this.hiliteClip.graphics;
         g.clear();
         g.lineStyle(4,16776960);
         if(tileSet.setType != "natural")
         {
            g.drawRect(0,0,buttonSize,buttonSize);
         }
         else
         {
            g.drawCircle(buttonSize / 2,buttonSize / 2,(buttonSize + 1) / 2);
         }
         this.hiliteClip.visible = true;
         this.hiliteClip.x = btn.x;
         if(btn.scaleX < 0)
         {
            this.hiliteClip.x -= btn.width;
         }
      }
      
      public function addTypeSelector(selector:TypeSelector, icon:BitmapData = null, flipped:Boolean = false) : void
      {
         var btn:TileTypeButton = null;
         var i:int = 0;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i] as TileTypeButton;
            if(!(flipped && btn.scaleX > 0 || !flipped && btn.scaleX < 0))
            {
               if(btn.typeSelector.tileType == selector.tileType)
               {
                  this.buttons.splice(i,1);
                  this.buttons.push(btn);
                  this.startAnimation();
                  this.reassignSelector(btn,selector,icon,flipped);
                  this.selectButton(btn);
                  return;
               }
            }
            i--;
         }
         if(this.buttons.length < 7)
         {
            this.createNewSelector(selector,icon,flipped);
         }
         else
         {
            this.cycleSelectors(selector,icon,flipped);
         }
         this.startAnimation();
         this.selectButton(this.buttons[this.buttons.length - 1] as TileTypeButton);
      }
      
      public function isEmpty() : Boolean
      {
         return this.buttons.length == 0;
      }
      
      public function removeAll() : void
      {
         var btn:DisplayObjectContainer = null;
         var i:int = 0;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i];
            this.sharedToolTip.removeToolTip(btn);
            this.inputManager.removeListeners(btn);
            this.myPane.removeChild(btn);
            i--;
         }
         if(this.animating)
         {
            this.stopAnimation();
         }
         this.selectedBtn = null;
         this.hiliteClip.visible = false;
         this.myPane.x = this.startX;
         this.buttons.length = 0;
         this.setBarPosition();
      }
      
      private function createNewSelector(selector:TypeSelector, icon:BitmapData, flipped:Boolean) : void
      {
         var btn:TileTypeButton = new TileTypeButton(52,selector);
         if(icon != null)
         {
            btn.useIcon(icon);
         }
         else
         {
            this.tryDrawButton(btn);
         }
         this.myPane.addChildAt(btn,1);
         btn.x = this.buttons.length * (52 + 4) - 52 / 2;
         btn.y = -btn.height / 2;
         if(flipped)
         {
            btn.x += btn.width;
            btn.scaleX = -1;
         }
         this.makeButton(btn,this.typeClicked);
      }
      
      private function cycleSelectors(selector:TypeSelector, icon:BitmapData, flipped:Boolean) : void
      {
         var btn:TileTypeButton = this.buttons.shift() as TileTypeButton;
         this.buttons.push(btn);
         btn.x = this.buttons.length * (52 + 4);
         if(flipped)
         {
            btn.x += btn.width;
         }
         this.reassignSelector(btn,selector,icon,flipped);
      }
      
      public function setBarStart(x:int) : void
      {
         this.startX = x;
         this.setBarPosition();
      }
      
      private function animateBar(e:Event) : void
      {
         var destX:Number = NaN;
         var btn:DisplayObjectContainer = null;
         var i:int = 0;
         if(++this.curFrames >= this.animateFrames)
         {
            this.stopAnimation();
            this.setButtonPositions();
            this.setBarPosition();
            return;
         }
         var t:Number = this.curFrames / this.animateFrames;
         var pct:Number = t * t * (3 - 2 * t);
         var factor:Number = (pct - this.lastPercent) / (1 - this.lastPercent);
         this.lastPercent = pct;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i];
            destX = i * (52 + 4) - 52 / 2;
            if(btn.scaleX < 0)
            {
               destX += btn.width;
            }
            btn.x += factor * (destX - btn.x);
            i--;
         }
         if(this.selectedBtn != null)
         {
            this.hiliteClip.x = this.selectedBtn.x;
            if(this.selectedBtn.scaleX < 0)
            {
               this.hiliteClip.x -= this.selectedBtn.width;
            }
         }
         if(this.buttonsVisible)
         {
            destX = this.startX - this.buttons.length * (52 + 4) + 52 / 2;
         }
         else
         {
            destX = this.startX;
         }
         this.myPane.x += factor * (destX - this.myPane.x);
      }
      
      private function setButtonPositions() : void
      {
         var btn:DisplayObjectContainer = null;
         var i:int = 0;
         var len:int = int(this.buttons.length);
         for(i = len - 1; i >= 0; )
         {
            btn = this.buttons[i];
            btn.x = i * (52 + 4) - 52 / 2;
            if(btn.scaleX < 0)
            {
               btn.x += btn.width;
            }
            i--;
         }
         if(this.selectedBtn != null)
         {
            this.hiliteClip.x = this.selectedBtn.x;
            if(this.selectedBtn.scaleX < 0)
            {
               this.hiliteClip.x -= this.selectedBtn.width;
            }
         }
      }
      
      private function setBarPosition() : void
      {
         if(this.buttonsVisible)
         {
            this.myPane.x = this.startX - this.buttons.length * (52 + 4) + 52 / 2;
         }
         else
         {
            this.myPane.x = this.startX;
         }
      }
      
      private function reassignSelector(btn:TileTypeButton, selector:TypeSelector, icon:BitmapData = null, flipped:Boolean = false) : void
      {
         if(flipped)
         {
            btn.scaleX = -1;
         }
         else
         {
            btn.scaleX = 1;
         }
         btn.setTileType(selector);
         if(icon != null)
         {
            btn.useIcon(icon);
         }
         else
         {
            this.tryDrawButton(btn);
         }
      }
      
      protected function tryDrawButton(btn:TileTypeButton) : void
      {
         var clipType:ClipTileType = null;
         if(!btn.tryRedrawButton(16777215))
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
         btn.redrawButton(16777215);
      }
      
      override public function hide() : void
      {
         var btn:DisplayObjectContainer = null;
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i];
            input.pauseListeners(btn);
            tips.deactivate(btn);
            btn.visible = false;
            i--;
         }
         this.buttonsVisible = false;
         this.hiliteClip.visible = false;
      }
      
      override public function show() : void
      {
         var btn:DisplayObjectContainer = null;
         var i:int = 0;
         var input:InputManager = this.myGroup.inputManager;
         var tips:SharedToolTip = this.myGroup.sharedTip;
         for(i = this.buttons.length - 1; i >= 0; )
         {
            btn = this.buttons[i];
            input.unpauseListeners(btn);
            tips.reactivate(btn);
            btn.visible = true;
            i--;
         }
         this.hiliteClip.visible = this.buttonsVisible = true;
      }
      
      public function startAnimation() : void
      {
         this.curFrames = 0;
         this.lastPercent = 0;
         if(!this.animating)
         {
            this.animating = true;
            this.inputManager.addEventListener(this.myPane,"enterFrame",this.animateBar);
         }
      }
      
      public function stopAnimation() : void
      {
         if(this.animating)
         {
            this.animating = false;
            this.inputManager.removeEventListener(this.myPane,"enterFrame",this.animateBar);
         }
      }
      
      override public function destroy() : void
      {
         if(this.inputManager)
         {
            this.stopAnimation();
         }
         super.destroy();
      }
   }
}

