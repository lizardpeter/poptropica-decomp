stop();
backBtn._alpha = 50;
backBtn.enabled = false;
nextBtn._alpha = 100;
nextBtn.enabled = true;
nextBtn.onRelease = function()
{
   nextFrame();
};
