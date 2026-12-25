for(i = 1; i <= 7; i++)
{
   tooth = _parent["t" + i];
   if(tooth._currentframe > 1)
   {
      tooth.gotoAndPlay("reset");
   }
}
