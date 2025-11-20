----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/04/2025 02:48:42 PM
-- Design Name: 
-- Module Name: mem - Behavioral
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
use ieee.numeric_std.ALL;

entity mem is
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
end mem;

architecture Behavioral of mem is
signal counter_valeur : unsigned(5 downto 0) := (others => '0');
begin
process (horloge, raz, validation)
begin
   if raz = '1' then
      val1 <= "000000";
      val2 <= "000000";
      val3 <= "000000";
      val4 <= "000000";
      val5 <= "000000";
      val6 <= "000000";
   elsif horloge='0' and horloge'event then
    if (CE = '1') then
        if (enregistre='1') then
            if (unsigned(validation) = "001") then
                val1 <= numero_courant;
            elsif (unsigned(validation) = "010") then
                val2 <= numero_courant;
            elsif (unsigned(validation) = "011") then
                val3 <= numero_courant;
            elsif (unsigned(validation) = "100") then
                val4 <= numero_courant;
            elsif (unsigned(validation) = "101") then
                val5 <= numero_courant;
            elsif (unsigned(validation) = "110") then
                val6 <= numero_courant;
        end if;
    end if; 
   end if;
 end if;

end process;


end Behavioral;
