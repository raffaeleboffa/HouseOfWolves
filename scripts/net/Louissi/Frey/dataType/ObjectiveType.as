package net.Louissi.Frey.dataType
{
   public class ObjectiveType
   {
      
      public static var INTRO:int = 0;
      
      public static var SELECT_SETTLER:int = 1;
      
      public static var MOVE_SETTLER:int = 2;
      
      public static var REPAIR_TOWER:int = 3;
      
      public static var BUILD_HUT:int = 4;
      
      public static var GATHER_5_WOOD:int = 5;
      
      public static var RECRUIT_5_SETTLERS:int = 6;
      
      public static var GATHER_25_FOOD:int = 7;
      
      public static var SLAY_3_DARK:int = 8;
      
      public static var BUILD_BARRACK:int = 9;
      
      public static var SLAY_3_ENEMY_TROOPS:int = 10;
      
      public static var DESTROY_2_ENEMY_BUILDINGS:int = 11;
      
      public static var BUILD_BLACKSMITH:int = 12;
      
      public static var BUILD_CASTLE:int = 13;
      
      public static var KILL_LORD_VILERECK:int = 14;
      
      public static var UNLIMITED_MODE:int = 15;
      
      public static var SURVIVAL:int = 16;
      
      public static const LABELS:Array = ["Read intro","Select the Settler","Move the Settler","Repair the Watch Tower","Build a Hut","Gather 14 Wood","Recruit 5 Settlers","Gather 25 Food","( <-- ) Slay 3 Dark Creatures","Build a Barrack or an Archery","Slay 3 Enemy Troops","Destroy 3 Enemy Buildings","Build a Blacksmith","Build a Castle or a Mage Tower","Slay Lord Vilereck","Have fun"];
      
      public function ObjectiveType()
      {
         super();
      }
   }
}

