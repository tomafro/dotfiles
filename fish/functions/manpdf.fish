function manpdf
	command mandoc -T pdf "$(/usr/bin/man -w $argv[1])" | open -fa Preview
end
