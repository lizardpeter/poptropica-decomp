function startScrollDrag()
{
   this.yOffset = this._ymouse;
   this.onEnterFrame = moveScrollDrag;
}
function stopScrollDrag()
{
   delete this.onEnterFrame;
}
function moveScrollDrag()
{
   this._y = this._parent._ymouse - this.yOffset;
   if(this._y < 0)
   {
      this._y = 0;
   }
   else if(this._y > maxScrollY)
   {
      this._y = maxScrollY;
   }
   excerpt.page._y = -pageScrollHeight * (this._y / maxScrollY);
}
function checkNextPrevButtons()
{
   resetScroll();
   if(excerpt.page._currentframe == excerpt.page._totalframes)
   {
      excerpt.btnNext._visible = false;
   }
   else
   {
      excerpt.btnNext._visible = true;
   }
   if(excerpt.page._currentframe == 1)
   {
      excerpt.btnPrev._visible = false;
   }
   else
   {
      excerpt.btnPrev._visible = true;
   }
}
function loadExcerpt(num)
{
   excerpt._visible = true;
   hideExcerptInterface();
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("popups/Charlie/excerpt" + num + ".swf", excerpt.page);
   _loc1_.onLoadComplete = function()
   {
      showExcerptInterface();
   };
}
function hideExcerptInterface()
{
   excerpt.btnNext._visible = false;
   excerpt.btnPrev._visible = false;
   excerpt.btnScroll._visible = false;
   excerpt.loadingArrow._visible = true;
}
function showExcerptInterface()
{
   excerpt.btnNext._visible = true;
   excerpt.btnPrev._visible = false;
   excerpt.btnScroll._visible = true;
   excerpt.loadingArrow._visible = false;
   resetScroll();
   if(excerpt.page._height > 0)
   {
      pageScrollHeight = excerpt.page._height - excerpt.bg._height;
   }
   else
   {
      pageScrollHeight = pageMaxHeight - excerpt.bg._height;
   }
}
function resetScroll()
{
   excerpt.btnScroll._y = 0;
   excerpt.page._y = 0;
}
stop();
_root.pointer.gotoAndStop("arrow");
scene = _root.camera.scene;
gCampaignName = "DahlStorePromo";
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      btnRead._visible = true;
      btnBuy._visible = true;
      _root.trackCampaign(gCampaignName, "OpenedPopup", scene.currentTitle);
      gotoAndStop(scene.currentNum + 1);
   }
};
maxScrollY = 296;
pageMaxHeight = 800;
excerpt._visible = false;
btnRead._visible = false;
btnBuy._visible = false;
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnRead.onRollOver = btnBuy.onRollOver = _root.useArrow;
btnRead.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "OpenedPopup", "Excerpt of " + scene.currentTitle);
   loadExcerpt(scene.currentNum);
};
btnBuy.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", scene.currentTitle);
   getURL(scene.currentURL, "_blank");
};
excerpt.btnNext.onRollOver = excerpt.btnPrev.onRollOver = excerpt.btnClose.onRollOver = excerpt.btnScroll.onRollOver = _root.useArrow;
excerpt.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
excerpt.btnClose.onRelease = function()
{
   excerpt._visible = false;
};
excerpt.btnNext.onRelease = function()
{
   excerpt.page.nextFrame();
   checkNextPrevButtons();
};
excerpt.btnPrev.onRelease = function()
{
   excerpt.page.prevFrame();
   checkNextPrevButtons();
};
excerpt.btnScroll.onPress = startScrollDrag;
excerpt.btnScroll.onRelease = excerpt.btnScroll.onReleaseOutside = stopScrollDrag;
