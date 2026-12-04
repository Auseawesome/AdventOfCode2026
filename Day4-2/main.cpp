#include <fstream>
#include <iostream>
#include <string>
#include <vector>

using namespace std;

int main(int, char**){
    ifstream file("data.txt");

    string line;
    string barcode;

    if (file.is_open()) {
        while (getline(file, line)) {
            barcode += line;
        }
    }

    int size = -1;

    vector<char> tArray;
    for (int i = 1; size == -1; i++) {
        tArray.resize(i);
        for (int j = 0; j < i; j++)
        {
            tArray.at(j) = '?';
        }


        int tIndex = -1;
        bool success = true;
        for (char letter : barcode) {
            tIndex = (tIndex + 1) % i;

            if (letter == '?')
            {
                continue;
            }
            if (tArray.at(tIndex) == '?')
            {
                tArray.at(tIndex) = letter;
                continue;
            }
            if (tArray.at(tIndex) == letter)
            {
                continue;
            }
            success = false;
            break;
        }

        if (success) {
            size = i;
        }
    }

    cout << size << '\n';
}
