function choosePos()
{
   crosshairs._x = Math.random() * 200 + 50;
   crosshairs._y = Math.random() * 150 + 50;
   fldData._x = crosshairs._x + 35;
   fldData._y = crosshairs._y - 15;
   crosshairs._xscale = crosshairs._yscale = 250;
   crossshairs._alpha = 0;
   fldData.text = "";
}
letters = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", " ", " ", " ", " ", " ", " ", " ", " ", " "];
onEnterFrame = function()
{
   if(Math.random() < 0.5)
   {
      fldData.text += letters[Math.floor(Math.random() * letters.length)];
      fldData.scroll = fldData.maxscroll;
   }
   if(Math.random() * 180 < 1)
   {
      choosePos();
   }
   crosshairs._xscale = crosshairs._yscale += (100 - crosshairs._xscale) / 8;
   crosshairs._alpha += (100 - crosshairs._alpha) / 4;
};
