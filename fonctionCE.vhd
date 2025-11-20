----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/10/2025 08:18:56 AM
-- Design Name: 
-- Module Name: fonctionCE - Behavioral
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

entity fonctionCE is
    Port ( horloge : in STD_LOGIC;
           raz : in STD_LOGIC;
           CE1 : out STD_LOGIC;
           CE2 : out STD_LOGIC;
           CE3 : out STD_LOGIC);
end fonctionCE;

architecture Behavioral of fonctionCE is
signal cpt1 : unsigned(1 downto 0) := (others => '0');
signal cpt2 : unsigned(14 downto 0) := (others => '0');
signal cpt3 : unsigned(26 downto 0) := (others => '0');
begin

Process(horloge,raz)
Begin
    if (raz = '1') then
        cpt1 <= to_unsigned(0,2);
    elsif horloge = '1' and horloge'event then
        cpt1 <= cpt1 + to_unsigned(1,2);
    end if;
end Process;

Process(cpt1)
Begin
    if cpt1=to_unsigned(3,2) then
        CE1 <= '1';
    else
        CE1 <= '0';
    end if;
 end Process;

Process(horloge,raz)
Begin
    if (raz = '1') then
        cpt2 <= to_unsigned(0,15);
    elsif horloge = '1' and horloge'event then
        cpt2 <= cpt2 + to_unsigned(1,15);
    end if;
end Process;

Process(cpt2)
Begin
    if cpt2=to_unsigned(32767,15) then
        CE2 <= '1';
    else
        CE2 <= '0';
    end if;
 end Process;
 

Process(horloge,raz)
Begin
    if (raz = '1') then
        cpt3 <= to_unsigned(0,27);
    elsif horloge = '1' and horloge'event then
        cpt3 <= cpt3 + to_unsigned(0,27);
    end if;
end Process;

Process(cpt3)
Begin
    if cpt3=to_unsigned(134217727,27) then
        CE3 <= '1';
    else
        CE3 <= '0';
    end if;
 end Process;
 
  
end Behavioral;
