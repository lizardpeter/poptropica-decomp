class com.poptropica.controllers.commands.TrackCommand extends com.poptropica.controllers.commands.CommandDispatcher
{
   function TrackCommand()
   {
      super();
      com.poptropica.util.Debug.trace("TrackCommand::()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
   }
   function exec(CampaignName, EventToTrack, ChoiceName, SubChoiceName, trackScene, cluster, scene) /*: 16 15 14 12 13 4 7 5 */
   {
      com.poptropica.util.Debug.trace("TrackCommand::exec()", com.poptropica.util.Debug.VERBOSE_MESSAGE);
      if(trackScene == undefined || trackScene == null)
      {
         trackScene = false;
      }
      if(cluster == undefined || cluster == null)
      {
         cluster = "";
      }
      if(scene == undefined || scene == null)
      {
         scene = "";
      }
      var _loc1_ = com.poptropica.models.PopModel.getInstance();
      var _loc2_ = _loc1_.__get__poptropica_user();
      var _loc10_ = _loc2_.__get__gender();
      var _loc9_ = _loc2_.__get__language();
      var _loc11_ = _loc2_.__get__grade();
      var _loc6_ = undefined;
      var _loc8_ = undefined;
      if(trackScene)
      {
         _loc6_ = _loc1_.roomName;
         _loc8_ = String(_loc1_.getIslandProperty(_loc1_.__get__island(), "cluster_name"));
      }
      else
      {
         _loc6_ = scene;
         _loc8_ = cluster;
      }
      var _loc3_ = "/brain/track.php?cluster=" + escape(_loc8_) + "&scene=" + escape(_loc6_) + "&campaign=" + escape(CampaignName) + "&event=" + escape(EventToTrack) + "&grade=" + _loc11_ + "&gender=" + _loc10_ + "&lang=" + _loc9_ + (ChoiceName ? "&choice=" + escape(ChoiceName) : "") + (SubChoiceName ? "&subchoice=" + escape(SubChoiceName) : "") + "&brain=Poptropica&randomNumber=" + random(10000);
      trace("[TrackCommand] :exec str:" + _loc3_);
      loadVariablesNum(_loc3_, 0);
   }
}
