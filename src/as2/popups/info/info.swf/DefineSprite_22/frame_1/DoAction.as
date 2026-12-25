fldInfo.text = _root.popupText;
btnLink.onPress = function()
{
   _root.trackEvent("FactMonsterSiteClicked");
   getURL(_root.popupLink + "?utm_source=FactMonsterBubbles&utm_medium=Bubbles&utm_campaign=Poptropica", "_blank");
};
