#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>
#include <math.h>
#include <stdbool.h>
#include <ctype.h>
#include <limits.h>
#include <float.h>
int main(){
    int people=4;
    scanf("%d", &people);
    char names[people][35];
    int list[14][4];
    for(int i = 0; i < 14; i++){
        for(int j = 0; j < 4; j++){
            if(i==13 && j>=2){
                list[i][j] = 0; 
                continue;
            }
            list[i][j] = 1; 
        }
    }
    // for(int i = 0; i < 14; i++){
    //     for(int j = 0; j < 4; j++){
    //         printf("%d ", list[i][j]);
    //     }
    //     printf("\n");
    // }
    srand(time(NULL));
    int limit=54;
    int index=rand() % limit;
    
}