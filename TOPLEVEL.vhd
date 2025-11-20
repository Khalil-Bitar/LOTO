----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 11:05:20 AM
-- Design Name: 
-- Module Name: TOPLEVEL - Behavioral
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


entity TOPLEVEL is
    Port ( bouton : in STD_LOGIC;
           raz : in STD_LOGIC;
           horloge : in STD_LOGIC;
           anode : out STD_LOGIC_VECTOR (7 downto 0);
           led_OK : out STD_LOGIC;
           led_recommence : out STD_LOGIC;
           septsegments : out STD_LOGIC_VECTOR (6 downto 0));
end TOPLEVEL;

architecture Behavioral of TOPLEVEL is
component fonctionCE is
    Port ( horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           CE1 : out STD_LOGIC;
           CE2 : out STD_LOGIC;
           CE3 : out STD_LOGIC);
end component;
component mod6 is
    Port ( bouton : in STD_LOGIC;
           CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           val_cpt6_tirage : in STD_LOGIC_VECTOR (2 downto 0);
           sortie_7segments : out STD_LOGIC_VECTOR (6 downto 0);
           sortie_mod6 : out STD_LOGIC_VECTOR (2 downto 0));
end component;
component mux6 is
    Port ( commande : in STD_LOGIC_VECTOR (2 downto 0);
           R1 : in STD_LOGIC_VECTOR (5 downto 0);
           R2 : in STD_LOGIC_VECTOR (5 downto 0);
           R3 : in STD_LOGIC_VECTOR (5 downto 0);
           R4 : in STD_LOGIC_VECTOR (5 downto 0);
           R5 : in STD_LOGIC_VECTOR (5 downto 0);
           R6 : in STD_LOGIC_VECTOR (5 downto 0);
           S : out STD_LOGIC_VECTOR (5 downto 0));
end component;
component mod4 is
    Port ( CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           raz : in STD_LOGIC ;
           an0 : out STD_LOGIC:='1';
           an1 : out STD_LOGIC:='1';
           an2 : out STD_LOGIC:='1';
           an3 : out STD_LOGIC:='1';
           an4 : out STD_LOGIC:='1';
           an5 : out STD_LOGIC:='1';
           an6 : out STD_LOGIC:='1';
           an7 : out STD_LOGIC:='1';
           sortie : out STD_LOGIC_VECTOR (1 downto 0));
end component;
component trans is
    Port ( nbre_binaire : in STD_LOGIC_VECTOR (5 downto 0);
           S_diz : out STD_LOGIC_VECTOR (6 downto 0);
           S_uni : out STD_LOGIC_VECTOR (6 downto 0));
end component;
component mux4 is
    Port ( commande : in STD_LOGIC_VECTOR (1 downto 0);
           E0 : in STD_LOGIC_VECTOR (6 downto 0);
           E1 : in STD_LOGIC_VECTOR (6 downto 0);
           E2 : in STD_LOGIC_VECTOR (6 downto 0);
           E3 : in STD_LOGIC_VECTOR (6 downto 0);
           S : out STD_LOGIC_VECTOR (6 downto 0));
end component;

signal s_CE1 : std_logic;
signal s_CE2 : std_logic;
signal s_CE3 : std_logic;
signal s_sortiemod6 : std_logic_vector(2 downto 0);
signal s_sortieseptsegmentsmod6 : std_logic_vector(6 downto 0);
signal s_sortiemux6 : std_logic_vector(5 downto 0);
signal s_transcodeurdiz : std_logic_vector(6 downto 0);
signal s_transcodeuruni : std_logic_vector(6 downto 0);
signal s_sortiemod4 : std_logic_vector (1 downto 0);
signal s_val_cpt6_tirage : std_logic_vector(2 downto 0) := "101";
signal s_E1 : std_logic_vector(6 downto 0) := "1111110";
signal s_val1 : std_logic_vector(5 downto 0) := "110101";
signal s_val2 : std_logic_vector(5 downto 0) := "000110";
signal s_val3 : std_logic_vector(5 downto 0) := "001101";
signal s_val4 : std_logic_vector(5 downto 0) := "100111";
signal s_val5 : std_logic_vector(5 downto 0) := "010101";
signal s_val6 : std_logic_vector(5 downto 0) := "101101";
begin
T1 : fonctionCE
port map(horloge => horloge, raz=>raz, CE1=>s_CE1, CE2=>s_CE2, CE3=>s_CE3);
T2 : mod6
port map(bouton => bouton, horloge => horloge, raz => raz, CE => s_CE1, val_cpt6_tirage=> s_val_cpt6_tirage,sortie_mod6=>s_sortiemod6, 
sortie_7segments=>s_sortieseptsegmentsmod6);
T3 : mux6
port map(commande => s_sortiemod6, R1 => s_val1, R2 => s_val2, R3 => s_val3, R4 => s_val4, R5 => s_val5, R6 => s_val6, S=>s_sortiemux6);
T4 : mod4
port map(CE =>s_CE2, horloge => horloge, raz => raz,an0 => anode(0),an1 => anode(1),an2 => anode(2),an3 => anode(3), an4 => anode(4),an5 => anode(5),an6 => anode(6),an7 => anode(7), sortie=> s_sortiemod4);
T5 : trans
port map(nbre_binaire=>s_sortiemux6,S_diz=>s_transcodeurdiz,S_uni=>s_transcodeuruni);
T6 : mux4
port map(commande=>s_sortiemod4,E0=>s_sortieseptsegmentsmod6,E1=>s_E1,E2=>s_transcodeurdiz,E3=>s_transcodeuruni,S=>septsegments);

end Behavioral;
