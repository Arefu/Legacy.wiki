push {r4-r11,lr}                 
mov r5, #0x8                           
mov r10, #0x0                          
mov r12, #0x1                          
b $03000064       
mov r8, r3
bl $0300028c       
add r7, r7, r4                         
strb r7, [r0], #0x1                    
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcs $03000054       
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcs $0300017c                          
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcc $03000130
mov r8, #0x4
bl $0300028c       
subs r7, r7, #0x1                      
beq $03000060
bpl $03000128      
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcc $030000f8                          
mov r9, #0x100                         
mov r8, #0x8
bl $0300028c
strb r7, [r0], #0x1
subs r9, r9, #0x1
bne $030000cc
subs r10, r10, #0x1
ldrmi r6, [r1], #0x4
movmi r10, #0x1f
adds r6, r6, r6
bcs $030000c8
b $03000064
mov r4, #0x0                           
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
adc r3, r4, #0x7                       
cmps r3, #0x8                          
beq $03000064                          
mov r8, #0x8
bl $0300028c       
mov r4, r7                             
b $03000064          
ldrb r7, [r0, -r7]                     
b $03000060                
mov r8, #0x7
bl $0300028c       
cmps r7, #0x0                          
beq $0300015c                          
mov r12, r7
mov r8, #0x2
bl $0300028c        
add r9, r7, #0x2
cmps r12, #0x1                         
bne $03000264
b $03000278
mov r8, #0x2
bl $0300028c       
cmps r7, #0x0                          
beq $030002d4
add r8, r7, #0x03
bl $0300028c       
mov r5, r7                             
b $03000064                                                                      
mov r9, #0x1                           
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
adc r9, r9, r9                         
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcs $03000180                          
cmps r9, #0x2                          
bne $030001e8                          
mov r9, #0x1                           
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
adc r9, r9, r9                         
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcs $030001b4                          
cmps r12, #0x1                         
bne $03000264                          
b $03000278        
sub r9, r9, #0x3                       
mov r8, r5
bl $0300028c        
add r12, r7, r9, lsl r5                
mov r9, #0x1                           
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
adc r9, r9, r9                         
subs r10, r10, #0x1                    
ldrmi r6, [r1], #0x4                   
movmi r10, #0x1f                       
adds r6, r6, r6                        
bcs $030001fc                          
cmps r12, #0x10000
addcs r9, r9, #0x3                     
bcs $03000264                          
ldr r8, [$03000328] (=$000037ff)       
cmps r12, r8                           
addcs r9, r9, #0x2                     
bcs $03000264                          
ldr r8, [$0300032c] (=$0000027f)       
cmps r12, r8                           
addcs r9, r9, #0x1                     
bcs $03000264                          
cmps r12, #0x7f                        
bhi $03000264                          
add r9, r9, #0x4                       
cmps r12, #0x1                         
beq $03000278
ldrb r8, [r0, -r12]                    
strb r8, [r0], #0x1                    
subs r9, r9, #0x1                      
bne $03000264                          
b $03000064
ldrb r8, [r0, -r12]                    
strb r8, [r0], #0x1                    
subs r9, r9, #0x1                      
bne $0300027c                          
b $03000064                          
cmps r10, #0x0                         
ldreq r6, [r1], #0x4                   
moveq r10, #0x20                       
mov r11, r8                            
cmps r11, r10                          
movhi r11, r10                         
rsb r7, r11, #0x20                     
mov r7, r6, lsr r7                     
mov r6, r6, lsl r11                    
sub r10, r10, r11                      
subs r8, r8, r11                       
bxeq lr                  
ldr r6, [r1], #0x4                     
rsb r10, r8, #0x20                     
mov r11, r6, lsr r10                   
add r7, r11, r7, lsl r8                
mov r6, r6, lsl r8                     
bx lr
ldmfd sp!, {r4-r11,lr}                 
bx lr                         