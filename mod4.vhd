----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 09:45:01 AM
-- Design Name: 
-- Module Name: mod4 - Behavioral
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
entity mod4 is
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
end mod4;

architecture Behavioral of mod4 is
signal s_sortie : unsigned (1 downto 0) := (others => '0');
begin
process(horloge, raz)
begin
    if raz = '1' then
		an0 <= '1';
        an1 <= '1';
        an2 <= '1';
        an3 <= '1';
        an4 <= '1';
        an5 <= '1';
        an6 <= '1';
        an7 <= '1';
        s_sortie <= to_unsigned(0,2);
    elsif horloge='1' and horloge'event then
        if CE = '1' then
            if s_sortie = to_unsigned(3,2) then
				an0 <= '1';
                an1 <= '1';
                an2 <= '1';
                an3 <= '0';  
                s_sortie <= to_unsigned(0,2);
            elsif s_sortie = to_unsigned(2,2) then
				an0 <= '1';
                an1 <= '1';
                an2 <= '0';
                an3 <= '1';
                s_sortie <= s_sortie + to_unsigned(1,2);
			elsif s_sortie = to_unsigned(1,2) then
				an0 <= '1';
                an1 <= '0';
                an2 <= '1';
                an3 <= '1';
				s_sortie <= s_sortie + to_unsigned(1,2);
			else
				an0 <= '0';
                an1 <= '1';
                an2 <= '1';
                an3 <= '1';
				s_sortie <= s_sortie + to_unsigned(1,2);
            end if;
        end if;
    end if;
sortie <= std_logic_vector(s_sortie);    
end process;

end Behavioral;
