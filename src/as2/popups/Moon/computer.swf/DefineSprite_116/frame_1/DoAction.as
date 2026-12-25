function MoveContent($p)
{
   if(emailMC._height > MAX_HEIGHT)
   {
      emailMC._y = 0 - (emailMC._height - MAX_HEIGHT) * $p;
   }
}
emailMC.gotoAndStop(_parent.emailNUM);
var MAX_HEIGHT = 260;
