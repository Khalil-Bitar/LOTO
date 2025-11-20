----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/04/2025 05:45:39 PM
-- Design Name: 
-- Module Name: mod6 - Behavioral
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
use IEEE.Numeric_Std.all;


entity mod6 is
    Port ( bouton : in STD_LOGIC;
           CE : in STD_LOGIC;
           horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           val_cpt6_tirage : in STD_LOGIC_VECTOR (2 downto 0);
           sortie_7segments : out STD_LOGIC_VECTOR (6 downto 0);
           sortie_mod6 : out STD_LOGIC_VECTOR (2 downto 0));
end mod6;

architecture Behavioral of mod6 is

signal counter_mod6 : unsigned(2 downto 0) := (others => '0');
signal counter_7seg : unsigned(6 downto 0) := (others => '0');
begin
process (horloge, raz)
begin
   if raz = '1' then
      counter_mod6 <= (others => '0');
      counter_7seg <= to_unsigned(127,7);
   elsif horloge='1' and horloge'event then
    if (CE = '1') then
        if (bouton='1') then
            counter_mod6 <= counter_mod6;
			counter_7seg <= to_unsigned(127,7);
        else
            if counter_mod6 = to_unsigned(5,3) then
                counter_mod6 <= to_unsigned(0,3);
				counter_7seg  <= to_unsigned(32,7);				
            elsif counter_mod6 = to_unsigned(4,3) then
                counter_7seg  <= to_unsigned(36,7);
                counter_mod6 <= counter_mod6 + to_unsigned(1,3);
			elsif counter_mod6 = to_unsigned(3,3) then
                counter_7seg  <= to_unsigned(76,7);
                counter_mod6 <= counter_mod6 + to_unsigned(1,3);
			elsif counter_mod6 = to_unsigned(2,3) then
                counter_7seg  <= to_unsigned(6,7);
                counter_mod6 <= counter_mod6 + to_unsigned(1,3);
			elsif counter_mod6 = to_unsigned(1,3) then
                counter_7seg  <= to_unsigned(18,7);
                counter_mod6 <= counter_mod6 + to_unsigned(1,3);
			else
				counter_7seg  <= to_unsigned(79,7);
				counter_mod6 <= counter_mod6 + to_unsigned(1,3);
            end if;
        end if;
    end if; 
   end if;

end process;


sortie_mod6 <= std_logic_vector(counter_mod6) ;     
sortie_7segments <= std_logic_vector(counter_7seg);      
end Behavioral;
