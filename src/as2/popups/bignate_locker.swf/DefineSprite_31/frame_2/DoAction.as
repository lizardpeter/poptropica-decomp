stop();
for(i = 0; i < digits.length; i++)
{
   digits[i] += 1;
   if(digits[i] > 9)
   {
      digits[i] = 0;
   }
   d = this["d" + (i + 1)];
   d.fldNum.text = digits[i];
}
_parent.checkDials();
