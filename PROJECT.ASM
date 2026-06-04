.model small
.stack 100h

.data

menu db 13,10,'===== STUDENT RESULT SYSTEM =====$'
menu1 db 13,10,'1. Add Student Record$'
menu2 db 13,10,'2. View Student Result$'
menu3 db 13,10,'3. Exit$'

choice db 13,10,'Enter Choice: $'

nameMsg db 13,10,'Enter Student Name: $'
idMsg db 13,10,'Enter Student ID: $'

s1 db 13,10,'Subject 1: $'
s2 db 13,10,'Subject 2: $'
s3 db 13,10,'Subject 3: $'
s4 db 13,10,'Subject 4: $'
s5 db 13,10,'Subject 5: $'

totalMsg db 13,10,'Total Marks: $'
perMsg db 13,10,'Percentage: $'
gradeMsg db 13,10,'Grade: $'
statusMsg db 13,10,'Status: $'

pass db 'PASS$'
fail db 'FAIL$'

studentName db 30 dup('$')
studentID db 20 dup('$')

sub1 dw ?
sub2 dw ?
sub3 dw ?
sub4 dw ?
sub5 dw ?

total dw ?
percent dw ?

storedTotal dw 0
storedPercent dw 0
storedGrade db '?'
storedStatus db '?'

.code

main proc

mov ax,@data
mov ds,ax

menu_loop:

lea dx,menu
mov ah,09h
int 21h

lea dx,menu1
mov ah,09h
int 21h

lea dx,menu2
mov ah,09h
int 21h

lea dx,menu3
mov ah,09h
int 21h

lea dx,choice
mov ah,09h
int 21h

mov ah,01h
int 21h

cmp al,'1'
jne check2
jmp add_student

check2:

cmp al,'2'
jne check3
jmp view_result

check3:

cmp al,'3'
jne invalid_choice
jmp exit_program

invalid_choice:

jmp menu_loop

add_student:

lea dx,nameMsg
mov ah,09h
int 21h

lea di,studentName
call read_string

lea dx,idMsg
mov ah,09h
int 21h

lea di,studentID
call read_string

lea dx,s1
mov ah,09h
int 21h
call read_num
mov sub1,ax

lea dx,s2
mov ah,09h
int 21h
call read_num
mov sub2,ax

lea dx,s3
mov ah,09h
int 21h
call read_num
mov sub3,ax

lea dx,s4
mov ah,09h
int 21h
call read_num
mov sub4,ax

lea dx,s5
mov ah,09h
int 21h
call read_num
mov sub5,ax

mov ax,sub1
add ax,sub2
add ax,sub3
add ax,sub4
add ax,sub5

mov total,ax

mov ax,total
xor dx,dx
mov bx,5
div bx

mov percent,ax

mov ax,total
mov storedTotal,ax

mov ax,percent
mov storedPercent,ax

lea dx,totalMsg
mov ah,09h
int 21h

mov ax,total
call print_num

lea dx,perMsg
mov ah,09h
int 21h

mov ax,percent
call print_num

lea dx,gradeMsg
mov ah,09h
int 21h

mov ax,percent

cmp ax,80
jae gradeA

cmp ax,70
jae gradeB

cmp ax,60
jae gradeC

cmp ax,50
jae gradeD

mov dl,'F'
mov storedGrade,'F'
jmp show_grade

gradeA:

mov dl,'A'
mov storedGrade,'A'
jmp show_grade

gradeB:

mov dl,'B'
mov storedGrade,'B'
jmp show_grade

gradeC:

mov dl,'C'
mov storedGrade,'C'
jmp show_grade

gradeD:

mov dl,'D'
mov storedGrade,'D'

show_grade:

mov ah,02h
int 21h

lea dx,statusMsg
mov ah,09h
int 21h

mov ax,percent

cmp ax,50
jae passed

mov storedStatus,'F'

lea dx,fail
mov ah,09h
int 21h

jmp menu_loop

passed:

mov storedStatus,'P'

lea dx,pass
mov ah,09h
int 21h

jmp menu_loop

view_result:

lea dx,totalMsg
mov ah,09h
int 21h

mov ax,storedTotal
call print_num

lea dx,perMsg
mov ah,09h
int 21h

mov ax,storedPercent
call print_num

lea dx,gradeMsg
mov ah,09h
int 21h

mov dl,storedGrade
mov ah,02h
int 21h

lea dx,statusMsg
mov ah,09h
int 21h

cmp storedStatus,'P'
je show_pass

lea dx,fail
mov ah,09h
int 21h

jmp menu_loop

show_pass:

lea dx,pass
mov ah,09h
int 21h

jmp menu_loop

exit_program:

mov ah,4Ch
int 21h

main endp


read_string proc

strloop:

mov ah,01h
int 21h

cmp al,13
je strdone

mov [di],al
inc di

jmp strloop

strdone:

mov byte ptr [di],'$'

ret

read_string endp


read_num proc

xor bx,bx

input_digit:

mov ah,01h
int 21h

cmp al,13
je finish_num

sub al,'0'

mov ah,0

push ax

mov ax,bx
mov cx,10
mul cx

mov bx,ax

pop ax

add bx,ax

jmp input_digit

finish_num:

mov ax,bx

ret

read_num endp


print_num proc

mov bx,10
xor cx,cx

convert:

xor dx,dx
div bx

push dx
inc cx

cmp ax,0
je display

jmp convert

display:

pop dx

add dl,'0'

mov ah,02h
int 21h

dec cx

cmp cx,0
je finish

jmp display

finish:

ret

print_num endp

end main