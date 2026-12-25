package game.ui.popup
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.creators.ui.ToolTipCreator;
   import game.data.ParamData;
   import game.data.ParamList;
   import game.data.display.BitmapWrapper;
   import game.scenes.survival1.shared.components.PageComponent;
   import game.scenes.timmy.shared.popups.DetectiveLogPopup;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   
   public class HandBookPopup extends Popup
   {
      
      private const TOTAL_PAGES:String = "totalPages";
      
      private const PAGE_EVENT:String = "pageEvent";
      
      private const BOOK_EVENT:String = "bookEvent";
      
      private const SCREEN_ASSET:String = "screenAsset";
      
      private const GROUP_PREFIX:String = "groupPrefix";
      
      private const WRAPPER_01:String = "paper_flap_01.mp3";
      
      private const WRAPPER_02:String = "pick_up_wrapper_02.mp3";
      
      private const COVER_FRONT:String = "coverpage";
      
      private const REVERSE_PAGE:String = "reversePage";
      
      private const COVER_BACK:String = "coverpageBack";
      
      private const BOOK_BASE:String = "book";
      
      protected const PAGE:String = "page";
      
      private const FLIP_PAGES:String = "flipPages";
      
      private var _pageCollectedEvent:String;
      
      private var _bookCollectedEvent:String;
      
      private var _pages:Vector.<BitmapWrapper>;
      
      private var _pageBackBitmap:BitmapData;
      
      private var _coverScale:Number;
      
      private var _flipPages:Boolean = false;
      
      private var _haveBook:Boolean = false;
      
      private var _coverClosed:Boolean = true;
      
      private var _pageDistance:Number;
      
      protected var _totalPages:uint;
      
      protected var _pagesCollected:Array = [];
      
      protected var _currentPageNumber:int = 0;
      
      protected var _targetPage:String;
      
      protected var _ringed:Boolean = false;
      
      private var leftClick:Entity;
      
      private var rightClick:Entity;
      
      public function HandBookPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function close(removeOnClose:Boolean = true, onClosedHandler:Function = null) : void
      {
         remove();
         super.shellApi.defaultCursor = "navigationArrow";
      }
      
      override public function destroy() : void
      {
         var i:int = 0;
         for(i = 0; i < _pages.length; )
         {
            _pages[i].destroy();
            i++;
         }
         _pages.length = 0;
         _pages = null;
         if(_pageBackBitmap)
         {
            _pageBackBitmap.dispose();
            _pageBackBitmap = null;
         }
         super.destroy();
      }
      
      public function configData(screenAsset:String, groupPrefix:String = null, pages:uint = 0, pageEvent:String = null, bookEvent:String = null) : void
      {
         if(groupPrefix == null)
         {
            super.groupPrefix = "scenes/" + shellApi.island + "/shared/popups/";
         }
         else
         {
            super.groupPrefix = groupPrefix;
         }
         super.screenAsset = screenAsset;
         _totalPages = pages;
         _pageCollectedEvent = pageEvent;
         _bookCollectedEvent = bookEvent;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.init(container);
         super.load();
      }
      
      override public function setParams(params:ParamList) : void
      {
         for each(var param:ParamData in params.params)
         {
            if(param.id == "totalPages")
            {
               _totalPages = param.value;
            }
            if(param.id == "pageEvent")
            {
               _pageCollectedEvent = param.value;
            }
            if(param.id == "bookEvent")
            {
               _bookCollectedEvent = param.value;
            }
            if(param.id == "screenAsset")
            {
               super.screenAsset = param.value;
            }
            if(param.id == "groupPrefix")
            {
               super.groupPrefix = param.value;
            }
            if(param.id == "flipPages")
            {
               _flipPages = param.value;
            }
         }
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         _pages = new Vector.<BitmapWrapper>();
         super.layout.centerUI(super.screen.contents);
         loadCloseButton();
         _haveBook = shellApi.checkEvent(_bookCollectedEvent);
         if(!_haveBook)
         {
            _haveBook = shellApi.checkEvent("gotItem_" + _bookCollectedEvent);
         }
         setupPages();
         super.groupReady();
      }
      
      protected function setupPages() : void
      {
         var clip:MovieClip = null;
         var display:* = null;
         var frontEntity:Entity = null;
         var backEntity:Entity = null;
         var interaction:* = null;
         var page:* = null;
         var spatial:* = null;
         var contents:MovieClip = super.screen.contents as MovieClip;
         _pageDistance = contents["page1"].width;
         if(_haveBook)
         {
            clip = contents.getChildByName("coverpage") as MovieClip;
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            frontEntity = createPage(clip,"coverpage",true);
            _pagesCollected.push(frontEntity);
            _coverScale = clip.scaleX;
            clip = contents.getChildByName("coverpageBack") as MovieClip;
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            backEntity = createPage(clip,"coverpageBack",false);
            EntityUtils.visible(backEntity,false);
            clip = contents.getChildByName("book") as MovieClip;
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            if(PerformanceUtils.qualityLevel > 50)
            {
               _pages.push(DisplayUtils.convertToBitmapSprite(clip,null,clip.scaleX));
            }
         }
         else
         {
            contents.removeChild(contents.getChildByName("coverpage"));
            contents.removeChild(contents.getChildByName("coverpageBack"));
            contents.removeChild(contents.getChildByName("book"));
         }
         var pageNum:uint = 1;
         while(pageNum <= _totalPages)
         {
            clip = contents.getChildByName("page" + pageNum) as MovieClip;
            clip.mouseChildren = false;
            clip.mouseEnabled = false;
            if(shellApi.checkEvent("gotItem_" + _pageCollectedEvent + pageNum) || shellApi.checkEvent(_pageCollectedEvent + pageNum))
            {
               _pagesCollected.push(createPage(clip,"page" + pageNum,!_haveBook));
               if(_flipPages)
               {
                  clip = contents.getChildByName("reversePage" + pageNum) as MovieClip;
                  clip.mouseChildren = false;
                  clip.mouseEnabled = false;
                  backEntity = createPage(clip,"reversePage" + pageNum,!_haveBook);
                  EntityUtils.visible(backEntity,false);
               }
            }
            else
            {
               contents.removeChild(clip);
               if(_flipPages)
               {
                  clip = contents.getChildByName("reversePage" + pageNum) as MovieClip;
                  clip.mouseChildren = false;
                  clip.mouseEnabled = false;
                  contents.removeChild(clip);
               }
            }
            pageNum++;
         }
         tracePages();
         createPageInteractions(true,true);
      }
      
      private function tracePages() : void
      {
         var i:int = 0;
         trace("CURR PAGE: " + _currentPageNumber);
         for(i = 0; i < _pagesCollected.length; )
         {
            trace("PAGE: " + _pagesCollected[i].get(Id).id + ", IsLeft: " + PageComponent(_pagesCollected[i].get(PageComponent)).isLeft);
            i++;
         }
         SceneUtil.delay(this,2,tracePages);
      }
      
      protected function createPage(clip:MovieClip, id:String, addInteractivity:Boolean = true) : Entity
      {
         var bitmapWrapper:BitmapWrapper = null;
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip);
         var display:Display = entity.get(Display);
         if(PerformanceUtils.qualityLevel > 50)
         {
            bitmapWrapper = DisplayUtils.convertToBitmapSprite(clip,null,clip.scaleX);
            display.refresh(bitmapWrapper.sprite);
            _pages.push(bitmapWrapper);
         }
         entity.add(new Id(id));
         entity.add(new PageComponent());
         entity.add(new Tween());
         return entity;
      }
      
      protected function addPageInteractivity(entity:Entity, add:Boolean = true) : void
      {
         if(add)
         {
            ToolTipCreator.addToEntity(entity);
            InteractionCreator.addToEntity(entity,["click"]);
            Interaction(entity.get(Interaction)).click.add(pageFlip);
         }
         else
         {
            ToolTipCreator.removeFromEntity(entity);
            Interaction(entity.get(Interaction)).click.remove(pageFlip);
            entity.remove(Interaction);
         }
      }
      
      protected function createPageInteractions(addLeft:Boolean = false, addRight:Boolean = true) : void
      {
         var clip:MovieClip = null;
         var leftInt:Interaction = null;
         var rightInt:Interaction = null;
         if(addLeft)
         {
            clip = this.screen.contents["leftClick"];
            leftClick = EntityUtils.createSpatialEntity(this,clip);
            leftInt = InteractionCreator.addToEntity(leftClick,["click"]);
            leftInt.click.addOnce(flipRight);
            ToolTipCreator.addToEntity(leftClick);
         }
         if(addRight)
         {
            clip = this.screen.contents["rightClick"];
            rightClick = EntityUtils.createSpatialEntity(this,clip);
            rightInt = InteractionCreator.addToEntity(rightClick,["click"]);
            rightInt.click.addOnce(flipLeft);
            ToolTipCreator.addToEntity(rightClick);
         }
      }
      
      private function flipLeft(ent:Entity) : void
      {
         var next:Entity = null;
         var inter:Interaction = leftClick.get(Interaction);
         inter.click.removeAll();
         var curr:Entity = _pagesCollected[_currentPageNumber];
         if(_currentPageNumber + 1 < _pagesCollected.length)
         {
            next = _pagesCollected[_currentPageNumber++];
            if(next)
            {
               pageFlip(next,resetFlips);
            }
            else
            {
               resetFlips();
            }
         }
         else if(curr)
         {
            pageFlip(curr,resetFlips);
            _currentPageNumber = _pagesCollected.length;
         }
         else
         {
            resetFlips();
         }
      }
      
      private function flipRight(ent:Entity) : void
      {
         var prev:Entity = null;
         var pageId:Id = null;
         var rev:Entity = null;
         var inter:Interaction = rightClick.get(Interaction);
         inter.click.removeAll();
         if(_currentPageNumber > 0)
         {
            prev = _pagesCollected[_currentPageNumber - 1];
            if(prev)
            {
               pageId = prev.get(Id);
               if(pageId.id == "coverpage")
               {
                  rev = getEntityById("coverpageBack");
               }
               else if(pageId.id.indexOf("page") == 0)
               {
                  rev = getEntityById("reversePage" + pageId.id.substr(4));
                  if(!rev)
                  {
                     rev = prev;
                  }
               }
               if(rev)
               {
                  pageFlip(rev,resetFlips);
                  _currentPageNumber--;
               }
               else
               {
                  resetFlips();
               }
            }
            else
            {
               resetFlips();
            }
         }
         else
         {
            resetFlips();
         }
      }
      
      private function resetFlips(... p) : void
      {
         trace("RESET FLIP");
         var inter:Interaction = rightClick.get(Interaction);
         inter.click.removeAll();
         inter.click.addOnce(flipLeft);
         inter = leftClick.get(Interaction);
         inter.click.removeAll();
         inter.click.addOnce(flipRight);
      }
      
      protected function pageFlip(entity:Entity, handler:Function = null) : void
      {
         var page:PageComponent = null;
         var value:Number = NaN;
         var reversePage:Entity = null;
         var otherCover:Entity = null;
         var open:Boolean = false;
         var pageId:Id = entity.get(Id);
         trace("pageID:" + pageId.id);
         var tween:Tween = entity.get(Tween);
         var spatial:Spatial = entity.get(Spatial);
         AudioUtils.play(this,"effects/" + "paper_flap_01.mp3");
         if(pageId.id.indexOf("page") == 0 || pageId.id.indexOf("reversePage") == 0)
         {
            page = entity.get(PageComponent);
            if(page.isLeft)
            {
               page.isLeft = false;
               value = _pageDistance;
            }
            else
            {
               page.isLeft = true;
               value = -_pageDistance;
            }
            if(PerformanceUtils.qualityLevel > 50)
            {
               if(_flipPages)
               {
                  if(pageId.id.indexOf("reversePage") == 0)
                  {
                     reversePage = getEntityById("page" + pageId.id.substr(11));
                  }
                  else
                  {
                     reversePage = getEntityById("reversePage" + pageId.id.substr(4));
                  }
                  Spatial(reversePage.get(Spatial)).scaleX = 0;
                  tween.to(spatial,0.2,{
                     "scaleX":0,
                     "onComplete":openCover,
                     "onCompleteParams":[entity,reversePage,false,true,handler]
                  });
               }
               else
               {
                  tween.to(spatial,0.2,{
                     "x":spatial.x + value,
                     "onComplete":handler
                  });
               }
            }
            else
            {
               trace("value:: " + value);
               spatial.x += value;
               if(_flipPages)
               {
                  if(pageId.id.indexOf("reversePage") == 0)
                  {
                     reversePage = getEntityById("page" + pageId.id.substr(11));
                  }
                  else
                  {
                     reversePage = getEntityById("reversePage" + pageId.id.substr(4));
                  }
                  Spatial(reversePage.get(Spatial)).x = Spatial(reversePage.get(Spatial)).x + -value;
                  DisplayUtils.moveToTop(EntityUtils.getDisplayObject(reversePage));
               }
               if(_ringed)
               {
                  DisplayUtils.moveToTop(EntityUtils.getDisplayObject(entity));
               }
               handler();
            }
            if(!_ringed)
            {
               DisplayUtils.moveToTop(EntityUtils.getDisplayObject(entity));
            }
         }
         else
         {
            if(pageId.id == "coverpage")
            {
               otherCover = super.getEntityById("coverpageBack");
               open = true;
            }
            else
            {
               otherCover = super.getEntityById("coverpage");
               open = false;
            }
            if(PerformanceUtils.qualityLevel > 50)
            {
               Spatial(otherCover.get(Spatial)).scaleX = 0;
               tween.to(spatial,0.25,{
                  "scaleX":0,
                  "onComplete":openCover,
                  "onCompleteParams":[entity,otherCover,open,false,handler]
               });
            }
            else
            {
               handler();
               EntityUtils.visible(entity,false);
               EntityUtils.visible(otherCover,true);
               DisplayUtils.moveToTop(EntityUtils.getDisplayObject(otherCover));
               givePagesInteractivity(open);
            }
         }
      }
      
      protected function givePagesInteractivity(add:Boolean, isPage:Boolean = false) : void
      {
         var pageNum:int = 0;
         var pageEntity:Entity = null;
         for(pageNum = 1; pageNum <= _totalPages; )
         {
            pageEntity = isPage ? getEntityById("reversePage" + pageNum) : getEntityById("page" + pageNum);
            if(pageEntity != null)
            {
            }
            pageNum++;
         }
      }
      
      protected function openCover(cover:Entity, other:Entity, opening:Boolean, isPage:Boolean = false, handler:Function = null) : void
      {
         var tween:Tween = other.get(Tween);
         var spatial:Spatial = other.get(Spatial);
         EntityUtils.visible(other,true);
         EntityUtils.visible(cover,false);
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(other));
         tween.to(spatial,0.25,{
            "scaleX":_coverScale,
            "onComplete":coverOpened,
            "onCompleteParams":[cover,other,true,isPage,handler]
         });
      }
      
      protected function coverOpened(cover:Entity, other:Entity, opening:Boolean, isPage:Boolean, handler:Function = null) : void
      {
         givePagesInteractivity(opening,isPage);
         if(Boolean(handler))
         {
            handler();
         }
      }
      
      public function openToPage(detectivePopup:DetectiveLogPopup, pageNumber:int) : void
      {
         _targetPage = "page" + pageNumber;
         flipToPage();
      }
      
      private function flipToPage() : void
      {
         var value:Number = NaN;
         var pageNum:uint = 0;
         var currentPage:Entity = null;
         var onPage:Boolean = false;
         var cover:Entity = null;
         var backCover:Entity = null;
         var page:PageComponent = null;
         var pageId:Id = _pagesCollected[_currentPageNumber].get(Id);
         if(PerformanceUtils.qualityLevel > 50)
         {
            if(_targetPage != pageId.id)
            {
               pageFlip(_pagesCollected[_currentPageNumber],flipToPage);
               _currentPageNumber++;
            }
            else
            {
               SceneUtil.lockInput(shellApi.currentScene,false);
            }
         }
         else
         {
            value = _pageDistance;
            pageNum = 1;
            onPage = false;
            cover = super.getEntityById("coverpage");
            backCover = super.getEntityById("coverpageBack");
            EntityUtils.visible(cover,false);
            EntityUtils.visible(backCover,true);
            givePagesInteractivity(true);
            pageNum;
            while(pageNum <= _pagesCollected.length)
            {
               if(!onPage)
               {
                  currentPage = _pagesCollected[pageNum];
                  page = currentPage.get(PageComponent);
                  pageId = currentPage.get(Id);
                  if(_targetPage == pageId.id)
                  {
                     onPage = true;
                     page.isLeft = false;
                     _currentPageNumber = pageNum;
                  }
                  else
                  {
                     Spatial(currentPage.get(Spatial)).x = Spatial(currentPage.get(Spatial)).x - value;
                     DisplayUtils.moveToTop(Display(currentPage.get(Display)).displayObject);
                     page.isLeft = true;
                  }
               }
               pageNum++;
            }
            SceneUtil.lockInput(shellApi.currentScene,false);
         }
      }
   }
}

