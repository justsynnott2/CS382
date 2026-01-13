#include <stdio.h>

/*
    Justin Synnott
    "I pledge my honor that I have abided by the Stevens Honor System"
    State the sorting algorithm you chose in task 3
    State if you want to be considered for bonus points in task 3
*/

void copy_str(char* src, char* dst) {
    /* Your code here */
    int i = 0;
str:dst[i] = src[i]; //Set the value of dst at index i to the value of src at i
    i++;    //increment index
    if(src[i] != 0) //if null terminator is found, iterate again
        goto str;
    else dst[i] = src[i]; //otherwise set dst index i equal to the null terminator
}

int dot_prod(char* vec_a, char* vec_b, int length, int size_elem) {
    /* Your code here
    Do not cast the vectors directly, such as
    int* va = (int*)vec_a;
    */
    int i = 0;
    int product = 0;
    if(length == 0) //if length of vectors equal 0 skip to end
        goto end;
dot:int* a = (int*)vec_a + i; //creates pointers to integers of equal index in the vectors 
    int* b = (int*)vec_b + i;
    product += *a * *b; //dereferences the pointers to multiply values together
    i++; //increase index
    if(length != i) //if index is not equal to the length iterate again
        goto dot;
end:return product;
}

void sort_nib(int* arr, int length) {
    /* Your code here */
    //initializes a char array filled with 0s
    if(length == 0){
        return;
    }
    char nibs[length * 8];
    int ni = 0;
zer:nibs[ni] = 0;
    ni++;
    if(ni != length * 8)
        goto zer;
    
    //fills nibs array with digits of arr
    ni = 0;
    int ai = 0; //Current index in arr
nxt:int curr = arr[ai]; //Current int in arr
fll:nibs[ni] = (curr >> 28) & 0xF; //Puts first digit in nibs
    curr = curr << 4; //Updates first digit of curr
    ni++;

    if(ni != 0 && ni % 8 != 0) //If current int not done, grab next digit
        goto fll;
    ai++;

    if(ai < length) //If not at end of arr, move to next int
        goto nxt;

    //Insertion Sort
    int start = 0, next = 1, copy;
cmp:if(nibs[start] > nibs[next]){
        copy = nibs[next];
        nibs[next] = nibs[start];
        nibs[start] = copy;
    }
    else{
        goto inc;
    }
    if(start > 0){
        start--;
        next--;
        goto cmp;
    }
    else{
inc:    start++;
        next++;
    }
    if(next < length * 8){
        goto cmp;
    }
    
    //Regroup into integers
    int place = 7;
    ni = 0;
    ai = 0;
    curr = 0;
mrg:curr = curr | (nibs[ni] << (place * 4)); //reconstructs int by merging the chars in the array based on their place in the array 
    ni++;
    place--;
    if(ni % 8 != 0) //handles when to move to next int
        goto mrg;
    arr[ai] = curr;
    curr = 0;
    ai++;
    place = 7;
    if(ai < length) //if more integers, repeat process
        goto mrg;

}

int main(int argc, char** argv) {
    /**
    * Task 1
    */
    char str1[] = "382 is the best!";
    char str2[100] = {0};
    copy_str(str1,str2);
    puts(str1);
    puts(str2);
    /**
    * Task 2
    */
    int vec_a[3] = {12, 34, 10};
    int vec_b[3] = {10, 20, 30};
    int dot = dot_prod((char*)vec_a, (char*)vec_b, 3, sizeof(int));
    printf("%d\n",dot);
    /**
    * Task 3
    */
    int arr[3] = {0x12BFDA09, 0x9089CDBA, 0x56788910};
    sort_nib(arr, 3);
    for(int i = 0; i<3; i++) {
        printf("0x%08x ", arr[i]);
    }
    puts(" ");
    return 0;
}