package game.scenes.virusHunter.shared.data
{
   import game.util.DataUtils;
   
   public class EnemyWaveParser
   {
      
      public function EnemyWaveParser()
      {
         super();
      }
      
      public function parse(xml:XML) : Vector.<EnemyWaveData>
      {
         var enemyWaveData:EnemyWaveData = null;
         var enemyData:WaveEnemyData = null;
         var enemyGroupData:EnemyGroupData = null;
         var waveXML:XMLList = null;
         var groupXML:XMLList = null;
         var enemyXML:XML = null;
         var i:uint = 0;
         var n:uint = 0;
         var m:uint = 0;
         var waves:Vector.<EnemyWaveData> = new Vector.<EnemyWaveData>();
         var wavesXML:XMLList = xml.children() as XMLList;
         for(i = 0; i < wavesXML.length(); )
         {
            waveXML = wavesXML[i].children() as XMLList;
            enemyWaveData = new EnemyWaveData();
            enemyWaveData.groups = new Vector.<EnemyGroupData>();
            for(n = 0; n < waveXML.length(); )
            {
               groupXML = waveXML[n].children() as XMLList;
               enemyGroupData = new EnemyGroupData();
               enemyGroupData.enemies = new Vector.<WaveEnemyData>();
               enemyGroupData.boss = DataUtils.useBoolean(XML(waveXML[n]).attribute("boss"),false);
               for(m = 0; m < groupXML.length(); )
               {
                  enemyXML = groupXML[m];
                  enemyData = new WaveEnemyData();
                  enemyData.level = DataUtils.getNumber(enemyXML.level);
                  enemyData.type = DataUtils.getString(enemyXML.type);
                  enemyGroupData.enemies.push(enemyData);
                  m++;
               }
               enemyWaveData.groups.push(enemyGroupData);
               n++;
            }
            waves.push(enemyWaveData);
            i++;
         }
         return waves;
      }
   }
}

