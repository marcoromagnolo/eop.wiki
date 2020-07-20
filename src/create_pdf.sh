#!/bin/sh
cd ..
echo # EOP (Entity Oriented Programming) | cat - Home.md | marked -o Home.html
echo # Introduction | cat - Introduction.md | marked -o Introduction.html
echo # Entity | cat - Entity.md | marked -o Entity.html
echo # Controller | cat - Controller.md | marked -o Controller.html
echo # Functionalities | cat - Functionalities.md | marked -o Functionalities.html
echo # Implementation | cat - Implementation.md | marked -o Implementation.html
echo # Conclusion | cat - Conclusion.md | marked -o Conclusion.html
wkhtmltopdf Home.html Introduction.html Entity.html Controller.html Functionalities.html Implementation.html Conclusion.html pdf/Entity-Oriented-Programming.pdf
xml2rfc Home.html Introduction.html Entity.html Controller.html Functionalities.html Implementation.html Conclusion.html -o txt/Entity-Oriented-Programming --text
rm Home.html Introduction.html Entity.html Controller.html Functionalities.html Implementation.html Conclusion.html