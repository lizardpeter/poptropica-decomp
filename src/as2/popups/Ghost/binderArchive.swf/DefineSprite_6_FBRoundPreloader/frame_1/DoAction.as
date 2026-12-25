function setProgress(pt)
{
   if(pt <= 50)
   {
      seg2_mc.mask._rotation = 0;
      seg1_mc.mask._rotation = 180 * (pt / 50);
   }
   else
   {
      seg1_mc.mask._rotation = 180;
      seg2_mc.mask._rotation = 180 * ((pt - 50) / 50);
   }
}
setProgress(0);
