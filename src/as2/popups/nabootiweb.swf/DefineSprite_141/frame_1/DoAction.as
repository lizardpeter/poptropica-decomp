stop();
_parent.scrollAmount = 4;
_parent.barPageRatio = _parent.webPage_mc._height / _parent.sideBar_mc._height;
_parent.barPageFudge = 10.9;
_parent.curPage = 1;
_parent.title_txt.text = "Poptropica Online - Big Zeke's Photo Safari";
_parent.webAddress_txt.text = "pop://pop.bigzekeswildsafari.pop";
profilePage_btn.onRelease = function()
{
   _parent.loadPage(2, "pop://pop.zekeswebprofile.pop");
};
