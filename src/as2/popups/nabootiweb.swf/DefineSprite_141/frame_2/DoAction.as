stop();
_parent.scrollAmount = 4;
_parent.barPageRatio = _parent.webPage_mc._height / _parent.sideBar_mc._height;
_parent.barPageFudge = 11.5;
_parent.visited = 2;
_parent.curPage = 2;
_parent.title_txt.text = "Poptropica Online - Zeke's Totally Awesome Website!";
_parent.webAddress_txt.text = "pop://pop.zekeswebprofile.pop";
homePage_btn.onRelease = function()
{
   _parent.loadPage(1, "pop://pop.bigzekeswildsafari.pop");
};
kayaPage_btn.onRelease = function()
{
   _parent.loadPage(3, "pop://pop.kayaforests.pop");
};
