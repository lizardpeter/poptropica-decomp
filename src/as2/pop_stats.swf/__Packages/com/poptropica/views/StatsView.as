class com.poptropica.views.StatsView extends com.poptropica.mvc.AbstractView
{
   function StatsView(m, c, target, depth) /*: 7 5 3 4 6 */
   {
      super(m, c);
      com.poptropica.util.Debug.trace("StatsView::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._content_mc = target.createEmptyMovieClip("stats__content_mc", depth);
      this.make();
      <com.poptropica.controllers.PopController>(c).setSectionStatus(com.poptropica.sections.SectionStatus.SECTION_READY);
   }
   function update(pO, pInfoObj)
   {
      com.poptropica.util.Debug.trace("StatsView::update() pInfoObj._type", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      switch(pInfoObj._type)
      {
         case com.poptropica.models.PopUpdateNotificationTypes.SUBSECTION_CHANGE:
            break;
      }
   }
   function make(sName) /*: 4 0 */
   {
      com.poptropica.util.Debug.trace("StatsView::make()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._stats_mc = this._content_mc.attachMovie("LibStats", "stats_mc", 1, {_y: 45, _x: 14});
      this._stats_mc.tabEnabled = false;
   }
   function clear()
   {
      com.poptropica.util.Debug.trace("StatsView::clear()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._model.removeObserver(this);
   }
}
