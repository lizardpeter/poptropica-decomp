function grabPage()
{
   nextDepth++;
   this._parent.swapDepths(nextDepth);
   this._parent.xOffset = this._parent._xmouse;
   this._parent.yOffset = this._parent._ymouse;
   this._parent.onEnterFrame = movePage;
}
function dropPage()
{
   this._parent.onEnterFrame = settlePage;
}
function movePage()
{
   this._x += (_xmouse - (this._x + this.xOffset)) / 4;
   this._y += (_ymouse - (this._y + this.yOffset)) / 4;
   this._rotation = (_xmouse - (this._x + this.xOffset)) / 4;
}
function settlePage()
{
   this._rotation += (- this._rotation) / 4;
   if(Math.abs(this._rotation) < 0.1)
   {
      this._rotation = 0;
      delete this.onEnterFrame;
   }
}
function grabSticker()
{
   if(this._parent.isPage)
   {
      nextDepth++;
      this._parent.swapDepths(nextDepth);
   }
   this.onEnterFrame = moveSticker;
}
function dropSticker()
{
   this.page = null;
   i = 1;
   while(i <= numPages)
   {
      curPage = game["page" + i];
      if(curPage.hit.hitTest(this.hit))
      {
         if(this.page == null || curPage.getDepth() > this.page.getDepth())
         {
            this.page = curPage;
         }
      }
      i++;
   }
   this._name = "stickerDying";
   if(this.page != null)
   {
      newSticker = this.page.attachMovie("PageSticker","sticker" + this._currentframe,this.page.getNextHighestDepth());
      newSticker._x = this._parent._x + this._x - this.page._x;
      newSticker._y = this._parent._y + this._y - this.page._y;
      newSticker.gotoAndStop(this._currentframe);
      newSticker.onPress = grabSticker;
      newSticker.onRelease = newSticker.onReleaseOutside = dropSticker;
      checkStickerPages();
      this.removeMovieClip();
   }
   else
   {
      newSticker = attachMovie("PageSticker","sticker" + this._currentframe,getNextHighestDepth());
      newSticker._x = this._parent._x + this._x;
      newSticker._y = this._parent._y + this._y;
      newSticker.gotoAndStop(this._currentframe);
      newSticker.onPress = grabSticker;
      newSticker.onRelease = newSticker.onReleaseOutside = dropSticker;
      this.removeMovieClip();
   }
}
function moveSticker()
{
   this._x += (this._parent._xmouse - this._x) / 2;
   this._y += (this._parent._ymouse - this._y) / 2;
}
function checkStickerPages()
{
   winning = true;
   i = 1;
   while(i <= numPages)
   {
      curPage = game["page" + i];
      if(!curPage["sticker" + i])
      {
         winning = false;
      }
      i++;
   }
   if(winning)
   {
      winGame();
   }
}
function winGame()
{
   setFinalState();
   _root.avatar.completeEvent("backlot_orderedScriptPages");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete onEnterFrame;
         _root.manualSay(_root.char,"That should do it. Now they\'re\nin the right order.");
         _root.closePopup();
      }
   };
   takeHit.swapDepths(getNextHighestDepth());
   takeHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
}
function setFinalState()
{
   i = numPages;
   while(i >= 1)
   {
      curPage = game["page" + i];
      curPage.swapDepths(getNextHighestDepth());
      curPage.slotPoint = game["slotPoint" + i];
      curPage.onEnterFrame = movePageFinal;
      i--;
   }
   nextDepth = getNextHighestDepth();
   instructions._visible = false;
}
function movePageFinal()
{
   this._x += (this.slotPoint.x - this._x) / 12;
   this._y += (this.slotPoint.y - this._y) / 12;
   this._rotation = (this.slotPoint.x - this._x) / 12;
}
nextDepth = 0;
stickerSpacing = 40;
numPages = 4;
game = this;
createEmptyMovieClip("depthSpacer",10000);
slotPoint1 = new flash.geom.Point(page3._x,page3._y);
slotPoint2 = new flash.geom.Point(page4._x,page4._y);
slotPoint3 = new flash.geom.Point(page1._x,page1._y);
slotPoint4 = new flash.geom.Point(page2._x,page2._y);
if(_root.avatar.checkEvent("backlot_orderedScriptPages"))
{
   i = 1;
   while(i <= numPages)
   {
      curPage = this["page" + i];
      curPage.cacheAsBitmap = true;
      curHit = curPage.attachMovie("PageHit","hit",1);
      curHit._alpha = 0;
      curHit.onPress = grabPage;
      curHit.onRelease = curHit.onReleaseOutside = dropPage;
      curSticker = curPage.attachMovie("PageSticker","sticker" + i,curPage.getNextHighestDepth());
      curSticker._x = 100;
      curSticker._y = 160;
      curSticker.gotoAndStop(i);
      i++;
   }
   setFinalState();
}
else
{
   i = 1;
   while(i <= numPages)
   {
      curPage = this["page" + i];
      curPage.isPage = true;
      curPage.pageNumber = i;
      curPage.cacheAsBitmap = true;
      curHit = curPage.attachMovie("PageHit","hit",1);
      curHit._alpha = 0;
      curHit.onPress = grabPage;
      curHit.onRelease = curHit.onReleaseOutside = dropPage;
      curSticker = attachMovie("PageSticker","sticker" + i,getNextHighestDepth());
      curSticker._x = stickerSpacing * i;
      curSticker._y = 450 + Math.random() * 4 - 2;
      curSticker.gotoAndStop(i);
      curSticker.onPress = grabSticker;
      curSticker.onRelease = curSticker.onReleaseOutside = dropSticker;
      i++;
   }
}
