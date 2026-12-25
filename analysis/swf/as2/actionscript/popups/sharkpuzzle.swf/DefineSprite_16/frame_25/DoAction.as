i = 1;
while(i <= 7)
{
   tooth = _parent["t" + i];
   if(tooth._currentframe > 1)
   {
      tooth.gotoAndPlay("reset");
   }
   i++;
}
