package game.scenes.virusHunter.condoInterior.popups
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.data.ui.TransitionData;
   import game.scenes.virusHunter.condoInterior.classes.PopupDragItem;
   import game.scenes.virusHunter.condoInterior.systems.DraggableSystem;
   import game.scenes.virusHunter.condoInterior.systems.ScaleBounceSystem;
   import game.ui.elements.StandardButton;
   import game.ui.popup.Popup;
   
   public class SearchPopup extends Popup
   {
      
      public var popupFileName:String;
      
      public var useCloseButton:Boolean = true;
      
      public var useSpecificDrags:Boolean;
      
      public var dragClipPrefix:String = "piece";
      
      public var draggableNames:Vector.<String>;
      
      private var dragsByName:Dictionary;
      
      protected var btnClose:StandardButton;
      
      private var _dragBounds:Rectangle;
      
      private var boundsRect:Rectangle;
      
      public var dragClipsContainer:MovieClip;
      
      public var onSearchComplete:Function;
      
      public function SearchPopup(fileName:String, groupPrefix:String, container:DisplayObjectContainer = null, useSpecificDrags:Boolean = false, dragNames:Vector.<String> = null)
      {
         super(container);
         this.popupFileName = fileName;
         super.groupPrefix = groupPrefix;
         this.useSpecificDrags = useSpecificDrags;
         if(dragNames == null)
         {
            draggableNames = new Vector.<String>();
         }
         else
         {
            draggableNames = dragNames;
         }
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(popupFileName));
      }
      
      override public function loaded() : void
      {
         this.addSystem(new DraggableSystem(),2);
         this.addSystem(new ScaleBounceSystem(),2);
         super.screen = super.getAsset(this.popupFileName,true) as MovieClip;
         initBackground();
         screen.x = -boundsRect.x + 0.5 * (this.shellApi.viewportWidth - boundsRect.width);
         screen.y = -boundsRect.y + 0.5 * (this.shellApi.viewportHeight - boundsRect.height);
         if(this.useCloseButton)
         {
            this.loadCloseButton();
         }
         dragClipsContainer = screen.content["dragClipsContainer"];
         var dragBounds:MovieClip = screen.content["dragBounds"];
         if(dragBounds)
         {
            setDragBounds(dragBounds);
         }
         dragsByName = new Dictionary();
         if(useSpecificDrags)
         {
            initSpecificClips();
         }
         else
         {
            initAllClips();
         }
         super.loaded();
      }
      
      public function disableCloseButton() : void
      {
         if(btnClose)
         {
            btnClose.displayObject.mouseEnabled = false;
            btnClose.click.removeAll();
            btnClose.up.removeAll();
         }
      }
      
      protected function disableDrags() : void
      {
         for each(var dragItem:PopupDragItem in dragsByName)
         {
            dragItem.disable();
         }
      }
      
      protected function enableDrags() : void
      {
         for each(var dragItem:PopupDragItem in dragsByName)
         {
            dragItem.enable();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      protected function initBackground() : void
      {
         var bg:MovieClip = screen["background"];
         if(bg == null)
         {
            return;
         }
         var bounds:MovieClip = screen.content["popupBounds"];
         if(bounds == null)
         {
            boundsRect = new Rectangle(0,0,bg.width,bg.height);
         }
         else
         {
            super.screen.content.removeChild(bounds);
            boundsRect = new Rectangle(bounds.x,bounds.y,bounds.width,bounds.height);
         }
         var bm:BitmapData = new BitmapData(boundsRect.width,boundsRect.height,false,0);
         bm.draw(bg);
         var bitmap:Bitmap = new Bitmap(bm);
         bitmap.x = boundsRect.x;
         bitmap.y = boundsRect.y;
         bitmap.name = bg.name;
         screen.addChildAt(bitmap,0);
         screen.removeChild(bg);
         screen[bg.name] = bitmap;
      }
      
      protected function initAllClips() : void
      {
         var clip:DisplayObjectContainer = null;
         var dragItem:PopupDragItem = null;
         for(var s:String in dragClipsContainer)
         {
            clip = dragClipsContainer[s];
            if(clip is DisplayObjectContainer)
            {
               dragItem = new PopupDragItem(this,clip);
               dragItem.draggable.bounds = _dragBounds;
               dragsByName[clip.name] = dragItem;
            }
         }
      }
      
      public function getDraggableByName(name:String) : PopupDragItem
      {
         return dragsByName[name];
      }
      
      protected function initSpecificClips() : void
      {
         var dragItem:PopupDragItem = null;
         var i:int = 0;
         var clip:MovieClip = dragClipsContainer["piece" + i];
         while(clip != null)
         {
            dragItem = new PopupDragItem(this,clip);
            dragItem.draggable.bounds = _dragBounds;
            dragsByName[clip.name] = dragItem;
            i++;
            clip = dragClipsContainer[dragClipPrefix + i];
         }
         for(i = draggableNames.length - 1; i >= 0; )
         {
            clip = dragClipsContainer[draggableNames[i]];
            dragItem = new PopupDragItem(this,clip);
            dragItem.draggable.bounds = _dragBounds;
            dragsByName[clip.name] = dragItem;
            i--;
         }
      }
      
      public function setDragBounds(clip:MovieClip) : void
      {
         clip.parent.removeChild(clip);
         dragBounds = new Rectangle(clip.x - dragClipsContainer.x,clip.y - dragClipsContainer.y,clip.width,clip.height);
      }
      
      public function get dragBounds() : Rectangle
      {
         return _dragBounds;
      }
      
      public function set dragBounds(r:Rectangle) : void
      {
         _dragBounds = r;
      }
   }
}

