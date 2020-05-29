#!/bin/sh
cd ..
marked Home.md -o Home.html
marked Introduction.md -o Introduction.html
marked Entity.md -o Entity.html
marked Controller.md -o Controller.html
marked Functionalities.md -o Functionalities.html
marked Implementation.md -o Implementation.html
marked Conclusion.md -o Conclusion.html
wkhtmltopdf Home.html Introduction.html Entity.html Controller.html Functionalities.html Implementation.html Conclusion.html pdf/Entity-Oriented-Programming.pdf
rm Home.html Introduction.html Entity.html Controller.html Functionalities.html Implementation.html Conclusion.html