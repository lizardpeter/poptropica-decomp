stop();
nextBtn._alpha = 50;
nextBtn.enabled = false;
backBtn._alpha = 100;
backBtn.enabled = true;
backBtn.onRelease = function()
{
   prevFrame();
};
