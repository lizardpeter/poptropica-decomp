stop();
i = 0;
while(i < digits.length)
{
   digits[i] += 1;
   if(digits[i] > 9)
   {
      digits[i] = 0;
   }
   d = this["d" + (i + 1)];
   d.fldNum.text = digits[i];
   i++;
}
_parent.checkDials();
