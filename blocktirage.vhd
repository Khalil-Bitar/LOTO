----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/04/2025 03:24:59 PM
-- Design Name: 
-- Module Name: blocktirage - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity blocktirage is
    Port ( bouton : in STD_LOGIC;
           CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           tempo : in STD_LOGIC;
           led_OK : out STD_LOGIC;
           led_recommence : out STD_LOGIC;
           val_cpt6_tirage : out STD_LOGIC_VECTOR (2 downto 0);
           valeur1 : out STD_LOGIC_VECTOR (5 downto 0);
           valeur2 : out STD_LOGIC_VECTOR (5 downto 0);
           valeur3 : out STD_LOGIC_VECTOR (5 downto 0);
           valeur4 : out STD_LOGIC_VECTOR (5 downto 0);
           valeur5 : out STD_LOGIC_VECTOR (5 downto 0);
           valeur6 : out STD_LOGIC_VECTOR (5 downto 0));
end blocktirage;

architecture Behavioral of blocktirage is
component cpt_tirage is
port ( CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           valid : in STD_LOGIC;
           sortie : out STD_LOGIC_VECTOR (5 downto 0));
end component;
component cpt_valeurs is
    Port ( CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           increment : in STD_LOGIC;
           raz : in STD_LOGIC;
           sortie : out STD_LOGIC_VECTOR (2 downto 0));
end component;
component FSM is
    Port ( horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           CE : in STD_LOGIC;
           Bouton : in STD_LOGIC;
           Recommence : in STD_LOGIC;
           Val_cpt : in STD_LOGIC_VECTOR (2 downto 0);
           tempo : in STD_LOGIC;
           enable_cpt : out STD_LOGIC;
           load_reg : out STD_LOGIC;
           led_V : out STD_LOGIC;
           led_R : out STD_LOGIC);
end component;
component comp is
    Port ( nombre_courant : in STD_LOGIC_VECTOR (5 downto 0);
           val1 : in STD_LOGIC_VECTOR (5 downto 0);
           val2 : in STD_LOGIC_VECTOR (5 downto 0);
           val3 : in STD_LOGIC_VECTOR (5 downto 0);
           val4 : in STD_LOGIC_VECTOR (5 downto 0);
           val5 : in STD_LOGIC_VECTOR (5 downto 0);
           val6 : in STD_LOGIC_VECTOR (5 downto 0);
           result_comparaison : out STD_LOGIC);
end component;
component mem is
    Port ( CE : in STD_LOGIC;
           enregistre : in STD_LOGIC;
           horloge : in STD_LOGIC;
           numero_courant : in STD_LOGIC_VECTOR (5 downto 0);
           raz : in STD_LOGIC;
           validation : in STD_LOGIC_VECTOR (2 downto 0);
           val1 : out STD_LOGIC_VECTOR (5 downto 0);
           val2 : out STD_LOGIC_VECTOR (5 downto 0);
           val3 : out STD_LOGIC_VECTOR (5 downto 0);
           val4 : out STD_LOGIC_VECTOR (5 downto 0);
           val5 : out STD_LOGIC_VECTOR (5 downto 0);
           val6 : out STD_LOGIC_VECTOR (5 downto 0));
end component;

signal sortie1 : std_logic_vector(5 downto 0);
signal sortie2 : std_logic_vector(2 downto 0);
signal enregistre1 : std_logic;
signal increment1 : std_logic;
signal recommence1 : std_logic;
signal sval1 : std_logic_vector(5 downto 0);
signal sval2 : std_logic_vector(5 downto 0);
signal sval3 : std_logic_vector(5 downto 0);
signal sval4 : std_logic_vector(5 downto 0);
signal sval5 : std_logic_vector(5 downto 0);
signal sval6 : std_logic_vector(5 downto 0);

Begin
T1 : cpt_tirage
port map(valid => bouton, CE => CE, raz => raz, horloge => horloge, sortie => sortie1);
T2 : cpt_valeurs
port map(CE => CE, raz => raz, horloge => horloge, increment => increment1, sortie => sortie2);
T3 : FSM
port map(CE => CE, raz => raz, horloge => horloge, bouton => bouton, recommence => recommence1,tempo => tempo, Val_cpt => sortie2,
enable_cpt => increment1,led_R => led_recommence, led_V => led_OK , load_reg => enregistre1);
T4 : comp
port map(nombre_courant => sortie1, val1 => sval1, val2 => sval2, val3 => sval3, val4 => sval4, val5 => sval5, val6 => sval6,
result_comparaison => recommence1);
T5 : mem
port map(CE => CE, enregistre => enregistre1, horloge => horloge, numero_courant => sortie1, raz => raz, validation => sortie2
, val1 => sval1, val2 => sval2 , val3 => sval3, val4 => sval4, val5 => sval5, val6 => sval6);
valeur1 <= sval1;
valeur2 <= sval2;
valeur3 <= sval3;
valeur4 <= sval4;
valeur5 <= sval5;
valeur6 <= sval6;
val_cpt6_tirage <= sortie2;

end Behavioral;
