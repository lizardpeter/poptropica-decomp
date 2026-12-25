if(_parent.revs == 0)
{
   stop();
}
if(_parent.revs >= 3)
{
   stop();
   _parent.LeaveGyro();
}
else if(_parents.revs != 0)
{
   _parent.revs++;
}
