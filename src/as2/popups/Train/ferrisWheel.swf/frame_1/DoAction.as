fair._visible = false;
overlay._alpha = 0;
overlay.onRollOver = _root.useArrow;
onEnterFrame = function()
{
   overlay._alpha += 2;
   if(overlay._alpha >= 150)
   {
      fair._visible = true;
      onEnterFrame = function()
      {
         overlay._alpha -= 2;
         if(overlay._alpha <= 0)
         {
            delete onEnterFrame;
            _root.popupClose._visible = true;
            _root.closePopupFunction = function()
            {
               char.loadScene("TrainMain", 3100, 1620);
            };
         }
      };
   }
};
