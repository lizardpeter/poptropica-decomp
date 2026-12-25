class com.poptropica.views.DailyPopView extends com.poptropica.mvc.AbstractView
{
   static var sectionNames = ["comics", "games", "sneak_peeks", "creator_clips", "challenges"];
   function DailyPopView(m, c, target, depth)
   {
      super(m, c);
      com.poptropica.util.Debug.trace("DailyPopView::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._content_mc = target.createEmptyMovieClip("store__content_mc", depth);
      this.makeNav(this._content_mc, 0);
      var _loc3_ = "comics";
      if(<com.poptropica.models.PopModel>(m).__get__pathArray()[1] != undefined)
      {
         _loc3_ = <com.poptropica.models.PopModel>(m).__get__pathArray()[1];
      }
      this.setSubSectionView(_loc3_);
      this.updateNavBar(_loc3_);
   }
   function update(pO, pInfoObj)
   {
      com.poptropica.util.Debug.trace("DailyPopView::update()=>" + pInfoObj._type, com.poptropica.util.Debug.VERBOSE_MESSAGE);
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.SUBSECTION_CHANGE:
            _loc3_ = String(pInfoObj._data);
            this.updateNavBar(_loc3_);
            this.removeSubSectionView();
            this.setSubSectionView(_loc3_);
            break;
         case com.poptropica.models.PopUpdateNotificationTypes.SET_PATH:
            _loc2_ = String(pInfoObj._data).split("/");
            if(_loc2_[0] == "dailypop" && this._currentSubSectionName != _loc2_[1])
            {
               this.updateNavBar(_loc2_[1]);
               this.removeSubSectionView();
               this.setSubSectionView(_loc2_[1]);
            }
            break;
      }
   }
   function setSubSectionView(pSName)
   {
      com.poptropica.util.Debug.trace("DailyPopView::setSubSectionView()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      switch(pSName)
      {
         case "games":
            this._subView = new com.poptropica.views.dailypop.DailyPopGamesView(this._model, this._controller, this._content_mc, 1);
            break;
         case "sneak_peeks":
            this._subView = new com.poptropica.views.dailypop.DailyPopSneakPeeksView(this._model, this._controller, this._content_mc, 1);
            break;
         case "creator_clips":
            this._subView = new com.poptropica.views.dailypop.DailyPopCreatorClipsView(this._model, this._controller, this._content_mc, 1);
            break;
         case "challenges":
            this._subView = new com.poptropica.views.dailypop.DailyPopChallengesView(this._model, this._controller, this._content_mc, 1);
            break;
         default:
            this._subView = new com.poptropica.views.dailypop.DailyPopComicsHomeView(this._model, this._controller, this._content_mc, 1);
      }
      this._currentSubSectionName = pSName;
   }
   function removeSubSectionView()
   {
      com.poptropica.util.Debug.trace("DailyPopView::removeSubSectionView()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      if(this._subView != undefined)
      {
         this._subView.clear();
         delete this._subView;
      }
   }
   function makeNav(target, depth) /*: 6 4 5 */
   {
      com.poptropica.util.Debug.trace("DailyPopView::makeNav()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._nav_mc = target.attachMovie("LibSubNav", "store__nav_mc", depth, {_x: 10, _y: 10});
      this._nav_mc.nav0.onRelease = com.poptropica.util.EventDelegate.create(this, this.itemClick, 0);
      this._nav_mc.nav1.onRelease = com.poptropica.util.EventDelegate.create(this, this.itemClick, 1);
      this._nav_mc.nav2.onRelease = com.poptropica.util.EventDelegate.create(this, this.itemClick, 2);
      this._nav_mc.nav3.onRelease = com.poptropica.util.EventDelegate.create(this, this.itemClick, 3);
      this._nav_mc.nav4.onRelease = com.poptropica.util.EventDelegate.create(this, this.itemClick, 4);
      this._nav_mc.nav0.onRollOver = this._nav_mc.nav0.onDragOver = com.poptropica.util.EventDelegate.create(this, this.navItemRollOver, this._nav_mc.nav0);
      this._nav_mc.nav1.onRollOver = this._nav_mc.nav1.onDragOver = com.poptropica.util.EventDelegate.create(this, this.navItemRollOver, this._nav_mc.nav1);
      this._nav_mc.nav2.onRollOver = this._nav_mc.nav2.onDragOver = com.poptropica.util.EventDelegate.create(this, this.navItemRollOver, this._nav_mc.nav2);
      this._nav_mc.nav3.onRollOver = this._nav_mc.nav3.onDragOver = com.poptropica.util.EventDelegate.create(this, this.navItemRollOver, this._nav_mc.nav3);
      this._nav_mc.nav4.onRollOver = this._nav_mc.nav4.onDragOver = com.poptropica.util.EventDelegate.create(this, this.navItemRollOver, this._nav_mc.nav4);
      this._nav_mc.nav0.onRollOut = this._nav_mc.nav0.onDragOut = this._nav_mc.nav0.onReleaseOutside = com.poptropica.util.EventDelegate.create(this, this.navItemRollOut, this._nav_mc.nav0);
      this._nav_mc.nav1.onRollOut = this._nav_mc.nav1.onDragOut = this._nav_mc.nav1.onReleaseOutside = com.poptropica.util.EventDelegate.create(this, this.navItemRollOut, this._nav_mc.nav1);
      this._nav_mc.nav2.onRollOut = this._nav_mc.nav2.onDragOut = this._nav_mc.nav2.onReleaseOutside = com.poptropica.util.EventDelegate.create(this, this.navItemRollOut, this._nav_mc.nav2);
      this._nav_mc.nav3.onRollOut = this._nav_mc.nav3.onDragOut = this._nav_mc.nav3.onReleaseOutside = com.poptropica.util.EventDelegate.create(this, this.navItemRollOut, this._nav_mc.nav3);
      this._nav_mc.nav4.onRollOut = this._nav_mc.nav4.onDragOut = this._nav_mc.nav4.onReleaseOutside = com.poptropica.util.EventDelegate.create(this, this.navItemRollOut, this._nav_mc.nav4);
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("DailyPopView::clear()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this.removeSubSectionView();
      this._model.removeObserver(this);
      this._nav_mc.removeMovieClip();
      this._content_mc.removeMovieClip();
   }
   function updateNavBar(sName)
   {
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      for(_loc3_ = 0; _loc3_ < com.poptropica.views.DailyPopView.sectionNames.length; _loc3_++)
      {
         _loc2_ = this._nav_mc["nav" + _loc3_];
         if(com.poptropica.views.DailyPopView.sectionNames[_loc3_] == sName)
         {
            _loc2_.selected = true;
            _loc2_.gotoAndStop(2);
         }
         else
         {
            _loc2_.selected = false;
            _loc2_.enabled = true;
            _loc2_.gotoAndStop(1);
         }
      }
   }
   function itemClick(index)
   {
      var _loc4_ = com.poptropica.models.PopModel.getInstance().getCampaignName();
      var _loc3_ = com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME;
      var _loc2_ = undefined;
      switch(index)
      {
         case 0:
            _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.COMIC_TAB_CLICKED;
            break;
         case 1:
            _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.GAME_TAB_CLICKED;
            break;
         case 2:
            _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.SNEAK_PEEK_TAB_CLICKED;
            break;
         case 4:
            _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.CHALLENGES_TAB_CLICKED;
            break;
         default:
            _loc2_ = com.poptropica.events.trackEvents.DailypopEvent.COMIC_TAB_CLICKED;
            break;
      }
      com.poptropica.controllers.PopController.getInstance().track(_loc4_, _loc3_, _loc2_);
      <com.poptropica.controllers.PopController>(this._controller).setSubSection(com.poptropica.views.DailyPopView.sectionNames[index]);
   }
   function navItemRollOver(item)
   {
      com.poptropica.controllers.PopController.getInstance().setPointerDisplay("click");
      if(item.selected)
      {
         return;
      }
      item.gotoAndStop(2);
   }
   function navItemRollOut(item)
   {
      com.poptropica.controllers.PopController.getInstance().setPointerDisplay("arrow");
      if(item.selected)
      {
         return;
      }
      item.gotoAndStop(1);
   }
}
