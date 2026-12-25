function closeDesBtn(desClip)
{
   curDesClip._alpha = 0;
   planets._alpha = 100;
   closeBtn._alpha = 0;
   closeBtn.enabled = false;
   controlBtns(true);
}
function controlBtns(bool)
{
   planets.iceBtn.enabled = bool;
   planets.fireBtn.enabled = bool;
   planets.popBtn.enabled = bool;
   planets.mysteryBtn.enabled = bool;
   closeBtn.enabled = bool;
}
function loadDes()
{
   controlBtns(false);
   closeBtn._alpha = 100;
   curDesClip._alpha = 100;
   planets._alpha = 0;
   closeBtn.enabled = true;
   closeBtn.onPress = closeDesBtn;
}
stop();
i = 0;
j = 100;
closeBtn.enabled = false;
curDesClip = planets.iceBtn;
planets.iceBtn.onRelease = planets.iceBtn.onReleaseOutside = function()
{
   curDesClip = iceDes;
   loadDes();
};
planets.fireBtn.onRelease = planets.fireBtn.onReleaseOutside = function()
{
   curDesClip = fireDes;
   loadDes();
};
planets.mysteryBtn.onRelease = planets.mysteryBtn.onReleaseOutside = function()
{
   curDesClip = mysteryDes;
   loadDes();
};
planets.popBtn.onRelease = planets.popBtn.onReleaseOutside = function()
{
   curDesClip = popDes;
   loadDes();
};
planets.astroBtn.onRelease = planets.astroBtn.onReleaseOutside = function()
{
   curDesClip = astroDes;
   loadDes();
};
closeBtn.onRelease = closeBtn.onReleaseOutside = function()
{
};
