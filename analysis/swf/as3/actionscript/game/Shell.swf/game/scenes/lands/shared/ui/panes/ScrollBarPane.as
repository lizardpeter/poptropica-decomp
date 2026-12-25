package game.scenes.lands.shared.ui.panes
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import game.scenes.lands.shared.groups.LandUIGroup;
   
   public class ScrollBarPane extends LandPane
   {
      
      private const MAX_SCROLL_SPEED:Number = 20;
      
      private var thumb:MovieClip;
      
      private var upArrow:MovieClip;
      
      private var downArrow:MovieClip;
      
      private var scrollTarget:DisplayObjectContainer;
      
      private var scrollHeight:int;
      
      private var thumbBounds:Rectangle;
      
      private var arrowTime:int;
      
      private var maxArrowTime:int = 60;
      
      private var scrollDir:int;
      
      private var scrollWindow:Rectangle;
      
      private var onScrollChanged:Function;
      
      public function ScrollBarPane(pane:MovieClip, group:LandUIGroup, window:Rectangle)
      {
         super(pane,group,false);
         this.scrollWindow = window;
         this.initScrollBar();
      }
      
      private function initScrollBar() : void
      {
         var clip:MovieClip = this.clipPane;
         var btn:MovieClip = this.upArrow = clip.upArrow;
         this.makeUpDownButton(btn,this.onArrowPress,this.onArrowRelease);
         btn = this.downArrow = clip.downArrow;
         this.makeUpDownButton(btn,this.onArrowPress,this.onArrowRelease);
         btn = this.thumb = clip.thumb;
         this.makeUpDownButton(btn,this.onThumbPress,this.onThumbRelease);
         this.inputManager.addEventListener(this.myPane,"mouseDown",this.onPagePress);
         this.inputManager.addEventListener(this.myPane,"mouseUp",this.onPageRelease);
         this.inputManager.addEventListener(this.myPane,"releaseOutside",this.onPageRelease);
         var minThumbY:int = this.upArrow.y + this.upArrow.height + 2;
         var maxThumbY:int = this.downArrow.y - 2;
         this.scrollHeight = this.downArrow.y - 2 - minThumbY;
         this.thumbBounds = new Rectangle(this.thumb.x,minThumbY,0,maxThumbY - minThumbY);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.inputManager.removeEventListener(this.myPane.stage,"mouseWheel",this.onScrollWheel);
      }
      
      override public function show() : void
      {
         super.show();
         this.inputManager.addEventListener(this.myPane.stage,"mouseWheel",this.onScrollWheel);
      }
      
      private function onPagePress(e:MouseEvent) : void
      {
         if(e.target as DisplayObject != this.myPane)
         {
            return;
         }
         this.inputManager.addEventListener(this.myPane,"enterFrame",this.onPageScroll);
      }
      
      private function onPageRelease(e:MouseEvent) : void
      {
         if(e.target as DisplayObject != this.myPane)
         {
            return;
         }
         this.inputManager.removeEventListener(this.myPane,"enterFrame",this.onPageScroll);
      }
      
      public function setScrollTarget(target:DisplayObjectContainer, onScroll:Function = null) : void
      {
         this.onScrollChanged = onScroll;
         this.scrollTarget = target;
         var windowRatio:Number = this.scrollWindow.height / target.height;
         if(windowRatio > 1)
         {
            windowRatio = 1;
         }
         this.thumb.height = this.scrollHeight * windowRatio;
         this.thumbBounds.height = this.scrollHeight - this.thumb.height;
         this.thumb.y = this.thumbBounds.y + this.thumbBounds.height * (-target.y / (target.height - this.scrollWindow.height));
      }
      
      private function onArrowPress(e:MouseEvent) : void
      {
         this.arrowTime = 0;
         this.inputManager.addEventListener(this.myPane,"enterFrame",this.onArrowScroll);
         if(e.target == this.upArrow)
         {
            this.scrollDir = -1;
         }
         else
         {
            this.scrollDir = 1;
         }
      }
      
      private function onArrowRelease(e:MouseEvent) : void
      {
         this.inputManager.removeEventListener(this.myPane,"enterFrame",this.onArrowScroll);
      }
      
      private function onThumbPress(e:MouseEvent) : void
      {
         this.inputManager.addEventListener(this.myPane,"enterFrame",this.onDragThumb);
         this.thumb.startDrag(false,this.thumbBounds);
      }
      
      private function onThumbRelease(e:MouseEvent) : void
      {
         this.thumb.stopDrag();
         this.inputManager.removeEventListener(this.myPane,"enterFrame",this.onDragThumb);
      }
      
      private function onDragThumb(e:Event) : void
      {
         this.updateScrollRect();
      }
      
      private function onScrollWheel(e:MouseEvent) : void
      {
         this.thumb.y -= 2 * e.delta;
         this.updateScrollRect();
      }
      
      private function onPageScroll(e:Event) : void
      {
         var ytarget:Number = this.myPane.mouseY;
         if(ytarget < this.thumb.y)
         {
            this.thumb.y += (ytarget - this.thumb.y) / 6;
            this.updateScrollRect();
         }
         else if(ytarget > this.thumb.y + this.thumb.height)
         {
            this.thumb.y += (ytarget - (this.thumb.y + this.thumb.height)) / 6;
            this.updateScrollRect();
         }
      }
      
      private function onArrowScroll(e:Event) : void
      {
         var speedPct:Number = ++this.arrowTime / this.maxArrowTime;
         if(speedPct > 1)
         {
            speedPct = 1;
         }
         this.thumb.y += speedPct * this.scrollDir * 20;
         this.updateScrollRect();
      }
      
      private function updateScrollRect() : void
      {
         if(this.thumb.y < this.thumbBounds.y)
         {
            this.thumb.y = this.thumbBounds.y;
         }
         else if(this.thumb.y > this.thumbBounds.bottom)
         {
            this.thumb.y = this.thumbBounds.bottom;
         }
         this.scrollTarget.y = -(this.scrollTarget.height - this.scrollWindow.height) * (this.thumb.y - this.thumbBounds.y) / this.thumbBounds.height;
         if(Boolean(this.onScrollChanged))
         {
            this.onScrollChanged();
         }
      }
   }
}

