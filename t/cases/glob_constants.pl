package Sk; BEGIN { sub CR () { "\015" } *CR = \CR(); *LF = \"\012"; } our ($CR, $LF); sub t { return length($CR . $LF) . ord($LF) }
package main; print Sk::t(), "\n";
