class com.poptropica.sections.DailyPop extends com.poptropica.sections.AbstractSection
{
   var _dailyPopView;
   var _popController;
   var _popModel;
   function DailyPop(pTarget)
   {
      super(pTarget);
      com.poptropica.util.Debug.trace("DailyPop::() " + pTarget,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._popModel = com.poptropica.models.PopModel.getInstance();
      this._popController = new com.poptropica.controllers.PopController(this._popModel);
      this._dailyPopView = new com.poptropica.views.DailyPopView(this._popModel,this._popController,pTarget,0);
      this._popModel.addObserver(this._dailyPopView);
   }
   function onUnloadHandler()
   {
      com.poptropica.util.Debug.trace("DailyPop::onUnloadHandler() ",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._dailyPopView.clear();
   }
}
