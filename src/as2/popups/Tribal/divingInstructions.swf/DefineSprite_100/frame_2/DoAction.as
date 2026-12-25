stop();
nextBtn._alpha = 100;
nextBtn.enabled = true;
backBtn._alpha = 100;
backBtn.enabled = true;
nextBtn.onRelease = function()
{
   nextFrame();
};
backBtn.onRelease = function()
{
   prevFrame();
};
