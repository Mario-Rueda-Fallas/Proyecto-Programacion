# Proyecto-Programacion
Proyecto Programacion



# Modulo 4

def porcentaje():
    total = cantidad_tareas
    if total == 0:
        return 0
    return cantidad_tareas / total * 100

def cantidad_tareas():
def cantidad_completadas():
def cantidad_pendientes():
    return cantidad_tareas() - cantidad_completadas()
def cantidad_criticas():


print("Submenu")
print("1. Porcentaje de avance")
print("2. Cantidad de tareas")
print("3. Cantidad completadas")
print("4. Cantidad pendientes")
print("5. Cantidad criticas")
print("6. Regresar")

opcion = input("Seleccione una opcion: ")

if opcion == "1":
    print(f"Porcentaje de avance: {porcentaje()}")
if opcion == "2":
    print(f"Cantidad de tareas: {cantidad_tareas()}")
if opcion == "3":
    print(f"Cantidad completadas: {cantidad_completadas()}")
if opcion == "4":
    print(f"Cantidad pendientes {cantidad_pendientes()}")
if opcion == "5":
    print(f"Cantidad criticas: {cantidad_criticas()}")
if opcion <1 or opcion >5:
    print("Opcion no valida. Intente de nuevo")
