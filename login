usuario = "admin"
contraseña = "1234"
intentos = 0
acceso = False

while intentos  < 3:
    usuario = input("ingrese su usuario: ")
    contraseña = input("ingrese su contraseña: ")
    
    if usuario == usuario and contraseña == contraseña:
        print("bienvenido")
        acceso = True
        break
    else:
        intentos + 1
        print("error: usuario o contraseña incorrectos")
        print("intentos restantes:", 3 - intentos)


if acceso:
    acceso = False
    print ("acceso fallido")
    

# Menu

if acceso == True:
    tareas = []
    salir = False
    
    while salir == False:
        
        print("\n===== MENU PRINCIPAL =====")
        print("1. Registrar tarea")
        print("2. Actualizar tarea")
        print("3. Consultar tareas")
        print("4. Reportes")
        print("5. Salir")
        
        opcion = input("seleccione una opcion: ")
        
        # registro tarea
        
        if opcion == "1":
            tarea = input("ingrese el nombre de la tarea: ")
            tareas.append([tarea, "pendiente"])
            print("tarea registrada con exito")
            
        # actualizar tarea
        
        elif opcion == "2":
            if len(tarea)  > 0:
                
                print("\nlista de tareas:")
                
                for i in range(len(tareas)):
                    print(i + 1, "-", tareas[i][0],
                          "-", tareas[i][1])
                
                numero = int(input("ingrese el numero de tarea: "))
                
                if numero >=1 and numero <= len(tareas):
                    
                    print("1. Pendiente")
                    print("2. En progreso")
                    print("3. Terminada")
                    
                    estado = input("ingrese el nuevo estado: ")
                    
                    if estado == "1":
                        tareas[numero - 1][1] = "pendiente"
                        print("tarea actualizada")
                        
                    elif estado == "2":
                        tareas[numero - 1][1] = "en progreso"
                        print("tarea actualizada")
                        
                    elif estado == "2":
                        tareas[numero - 1][1] = "terminada"
                        print("tarea actualizada")
                    
                    else:
                        print("error: estado invalido")
                        
                else:
                    print("error: numero de tarea invalido")
                    
            else:
                print("error: sin tareas disponibles")
        
        # consulta de tareas
        
        elif opcion == "3":
            if len(tareas) > 0:
                
                print("\nlista de tareas")
                
                for i in range(len(tareas)):
                    print("Tarea:", i + 1)
                    print("Nombre:", tareas[i][0])
                    print("Estado:", tareas[i][1])
                    
            else:
                print("no hay tareas registradas")
        
        # reportes
        
        elif opcion == "4":
            
            pendientes = 0
            progreso = 0
            terminadas = 0
            
            for i in range(len(tareas)):
                
                if tareas[i[1]] == "pendientes":
                    pendientes = pendientes + 1
                    
                elif tareas[i[1]] == "pendientes":
                    progreso = progreso + 1
                                    
                elif tareas[i[1]] == "pendientes":
                    terminadas = terminadas + 1
                    
            print("\n reporte de tareas")
            print("total de tareas", len(tareas))
            print("pendientes", pendientes)
            print(" en progreso", progreso)
            print("terminadas", terminadas)
        
        # salir
        
        elif opcion == "5": 
            
            print("Gracias por utilizar el sistema")
            salir = True
            
        else:
            print("error: opcion invalida")
