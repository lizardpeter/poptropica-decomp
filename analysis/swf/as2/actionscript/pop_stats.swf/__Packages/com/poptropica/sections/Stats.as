class com.poptropica.sections.Stats extends com.poptropica.sections.AbstractSection
{
   var _popController;
   var _popModel;
   var _statsView;
   function Stats(pTarget)
   {
      super(pTarget);
      com.poptropica.util.Debug.trace("Stats::() " + pTarget,com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._popModel = com.poptropica.models.PopModel.getInstance();
      this._popController = new com.poptropica.controllers.PopController(this._popModel);
      this._statsView = new com.poptropica.views.StatsView(this._popModel,this._popController,pTarget,0);
      this._popModel.addObserver(this._statsView);
   }
   function onUnloadHandler()
   {
      com.poptropica.util.Debug.trace("Stats::onUnloadHandler() ",com.poptropica.util.Debug.VERBOSE_MESSAGE);
      this._statsView.clear();
   }
   function get controller()
   {
      return this._popController;
   }
   function get model()
   {
      return this._popModel;
   }
}
