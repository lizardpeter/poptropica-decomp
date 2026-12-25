function tryAgain()
{
   _root.trackCampaign(gCampaignName, "Replayed", "Island Retry");
   delete btnTryAgain.onRelease;
   _root.pointer.gotoAndStop("loading");
   _root.avatar.deleteEvent(islandEvents, _root.island);
   _root.camera.scene.sharedContent.poptropolis.doReset();
}
gCampaignName = "TribalPromo";
btnTryAgain.onRelease = Delegate.create(this, tryAgain);
var islandEvents = ["tribal_started", "tribal_startedGames", "tribal_archeryCompleted", "tribal_divingCompleted", "tribal_hurdlesCompleted", "tribal_javelinCompleted", "tribal_longJumpCompleted", "tribal_poleVaultCompleted", "tribal_powerLiftingCompleted", "tribal_shotPutCompleted", "tribal_tripleJumpCompleted", "tribal_wrestlingCompleted", "tribal_bonusCompleted"];
