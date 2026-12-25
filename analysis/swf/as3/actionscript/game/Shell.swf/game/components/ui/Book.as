package game.components.ui
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class Book extends Component
   {
      
      public const SECTION_HORIZONTAL:int = 0;
      
      public const SECTION_VERTICAL:int = 1;
      
      public var invalidate:Boolean = false;
      
      public var ease:Boolean = true;
      
      public var rate:Number = 2;
      
      public var wrap:Boolean = false;
      
      private var _offsetX:Number;
      
      private var _offsetY:Number;
      
      private var _pageWidth:Number;
      
      private var _pageHeight:Number;
      
      private var _page:int;
      
      private var _numPages:int;
      
      private var _numSections:int = 1;
      
      public var section:int = 0;
      
      public var minDelta:Number = 0.1;
      
      public var pageTurnFinished:Signal = new Signal();
      
      public function Book(param1:int, param2:int, param3:Number, param4:Number)
      {
         super();
         this._page = param1;
         this._numPages = param2;
         this._pageWidth = param3;
         this._pageHeight = param4;
         this.recalculate();
      }
      
      public function get page() : int
      {
         return this._page;
      }
      
      public function set page(param1:int) : void
      {
         if(this.wrap && numPages > 0)
         {
            while(param1 < 1)
            {
               param1 = this._numPages + param1;
            }
            while(param1 > this._numPages)
            {
               param1 -= this._numPages;
            }
         }
         else if(param1 < 1)
         {
            param1 = 1;
         }
         else if(param1 > this._numPages)
         {
            param1 = this._numPages;
         }
         if(this._page != param1)
         {
            this._page = param1;
            this.recalculate();
         }
      }
      
      public function get pageWidth() : Number
      {
         return _pageWidth;
      }
      
      public function set pageWidth(param1:Number) : void
      {
         if(this._pageWidth != param1)
         {
            this._pageWidth = param1;
            this.recalculate();
         }
      }
      
      public function get pageHeight() : Number
      {
         return _pageHeight;
      }
      
      public function set pageHeight(param1:Number) : void
      {
         if(this._pageHeight != param1)
         {
            this._pageHeight = param1;
            this.recalculate();
         }
      }
      
      public function get numPages() : int
      {
         return _numPages;
      }
      
      public function set numPages(param1:int) : void
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(this._numPages != param1)
         {
            this._numPages = param1;
            if(this._page > this._numPages)
            {
               this._page = this._numPages;
            }
            this.recalculate();
         }
      }
      
      public function get numSections() : int
      {
         return this._numSections;
      }
      
      public function set numSections(param1:int) : void
      {
         if(param1 < 1)
         {
            param1 = 1;
         }
         if(this._numSections != param1)
         {
            this._numSections = param1;
            this.recalculate();
         }
      }
      
      private function recalculate() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         switch(this.section)
         {
            case 0:
               _loc2_ = this._page - 1;
               while(_loc2_ > this._numSections - 1)
               {
                  _loc2_ -= this._numSections;
                  _loc1_++;
               }
               break;
            case 1:
               _loc1_ = this._page - 1;
               while(_loc1_ > this._numSections - 1)
               {
                  _loc1_ -= this._numSections;
                  _loc2_++;
               }
         }
         this._offsetX = -_loc1_ * this._pageWidth;
         this._offsetY = -_loc2_ * this._pageHeight;
         this.invalidate = true;
      }
      
      public function get offsetX() : int
      {
         return _offsetX;
      }
      
      public function get offsetY() : int
      {
         return _offsetY;
      }
   }
}

