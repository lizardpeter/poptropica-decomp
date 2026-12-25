interactive = false;
i = 1;
while(i <= 5)
{
   backVector["shard" + i]._visible = false;
   eventToCheck = "woodland_gotShard" + i;
   if(_root.avatar.checkEvent(eventToCheck))
   {
      backVector["shard" + i]._visible = true;
   }
   i++;
}
