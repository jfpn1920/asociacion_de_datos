 <img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=260&section=header&text=Asociaci%C3%B3n%20de%20datos&desc=Bienvenidos%20usuarios%20a%20mi%20proyecto&fontSize=43&fontColor=ffffff&descSize=18&fontAlignY=38&descAlignY=58&animation=fadeIn"/>

<p align="justify">Este proyecto, llamado <b>asociación de datos</b>, fue desarrollado en <b>pseint</b> como un ejercicio práctico para fortalecer la lógica de programación mediante la creación de un sistema de gestión de asociaciones académicas desde la consola. El programa cuenta con un menú principal de ocho opciones que permite <b>registrar, editar, eliminar, buscar, listar y consultar la información completa</b> de las asociaciones, además de mostrar estadísticas. Cada asociación almacena datos como el nombre del estudiante, la materia, el código de la materia, el profesor, los créditos, el semestre, el horario, el estado y una observación, utilizando diez arreglos con una capacidad máxima de <b>100 asociaciones durante la ejecución</b>. Durante su desarrollo se aplicaron conceptos fundamentales de programación, como variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, además de procesos para buscar, modificar, eliminar y organizar registros. Este proyecto permite poner en práctica los conocimientos adquiridos en PSeInt y sirve como base para desarrollar sistemas de gestión académica más avanzados utilizando otros lenguajes y tecnologías.</p>

<h2 align="center">⚙️ Funcionamiento del menú principal</h2>

### ➕ Registrar asociación

<p align="justify">La opción <b>1) registrar asociación</b> permite almacenar una nueva asociación académica. Antes de realizar el registro, el sistema comprueba que la cantidad de asociaciones almacenadas sea menor a <b>100</b>, utilizando la condición <b>totalAsociaciones &lt; 100</b>, equivalente a comprobar que el total actual no haya alcanzado la capacidad máxima. Si existe espacio disponible, el programa asigna un identificador mediante el arreglo <b>id</b> y la variable <b>siguienteID</b>, que aumenta en uno para preparar el próximo identificador. Después, solicita el <b>nombre del estudiante, nombre de la materia, código de la materia, nombre del profesor, cantidad de créditos, semestre, horario, estado y observación</b>. Los datos se almacenan en la posición correspondiente de sus respectivos arreglos. Finalmente, aumenta la variable <b>totalAsociaciones</b> en uno y muestra el mensaje <b>"asociacion de datos registrada correctamente."</b>. Si se alcanza la capacidad máxima, presenta el mensaje <b>"no se pueden registrar mas asociaciones."</b> e impide agregar otro registro.</p>

### ✏️ Editar asociación

<p align="justify">La opción <b>2) editar asociación</b> permite modificar los datos de una asociación registrada. Primero, el programa comprueba si existen registros mediante la variable <b>totalAsociaciones</b>. Si no hay asociaciones almacenadas, muestra el mensaje <b>"no hay asociaciones registradas."</b>. En caso contrario, presenta una lista con el ID, estudiante, materia, código de la materia, profesor, créditos, semestre, horario, estado y observación de cada asociación. Después, solicita el ID de la asociación que se desea editar e inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b>. Mediante un ciclo <b>para</b>, recorre los registros y compara sus identificadores con el valor introducido. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>verdadero</b> y solicita los nuevos datos del estudiante, materia, código de la materia, profesor, créditos, semestre, horario, estado y observación, actualizando directamente los valores de los arreglos correspondientes. Finalmente, muestra el mensaje <b>"asociacion de datos editada correctamente."</b>. Si termina el recorrido sin encontrar el ID, presenta el mensaje <b>"no se encontro una asociacion con ese id."</b>. El ciclo no se interrumpe inmediatamente al encontrar una coincidencia.</p>

### 🗑️ Eliminar asociación

<p align="justify">La opción <b>3) eliminar asociación</b> permite eliminar una asociación académica mediante su identificador. Antes de comenzar, el programa comprueba si existen asociaciones registradas. Si no hay registros, muestra el mensaje <b>"no hay asociaciones registradas."</b>. Si existen asociaciones, presenta una lista con todos sus datos y solicita el ID que se desea eliminar. A continuación, inicializa la variable <b>encontrado</b> con el valor <b>falso</b> y recorre los identificadores mediante un ciclo <b>para</b>. Cuando encuentra una coincidencia, cambia la variable a <b>verdadero</b>. Si la posición encontrada es anterior a la última ocupada, utiliza otro ciclo <b>para</b>, controlado por la variable <b>j</b>, para desplazar una posición hacia atrás los datos posteriores en los diez arreglos: <b>id, estudiante, materia, codigoMateria, profesor, creditos, semestre, horario, estado y observacion</b>. Después, disminuye la variable <b>totalAsociaciones</b> en uno y muestra el mensaje <b>"asociacion de datos eliminada correctamente."</b>. Si no encuentra el ID, presenta el mensaje <b>"no se encontro una asociacion con ese id."</b>. El código no limpia explícitamente la última posición después del desplazamiento y continúa ejecutando el ciclo de búsqueda tras modificar el total, por lo que la eliminación puede afectar las iteraciones posteriores.</p>

### 🔎 Buscar asociación

<p align="justify">La opción <b>4) buscar asociación</b> permite localizar una asociación académica mediante su ID. Primero, el programa comprueba si existen asociaciones registradas. Si la cantidad almacenada es igual a cero, muestra el mensaje <b>"no hay asociaciones registradas."</b>. En caso contrario, solicita el identificador que se desea buscar e inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b>. Después, utiliza un ciclo <b>para</b> para recorrer los registros y comparar los identificadores mediante la condición <b>id[i] = idBuscar</b>. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>verdadero</b> y muestra el ID, estudiante, materia, código de la materia, profesor, créditos, semestre, horario, estado y observación. Si finaliza el recorrido sin encontrar coincidencias, presenta el mensaje <b>"no se encontro una asociacion con ese id."</b>. La búsqueda utiliza el identificador como criterio de comparación y recorre los registros sin interrumpirse inmediatamente después de encontrar una coincidencia.</p>

### 📋 Listar asociaciones

<p align="justify">La opción <b>5) listar asociaciones</b> permite visualizar todas las asociaciones académicas registradas. Antes de mostrar la información, el programa comprueba si la variable <b>totalAsociaciones</b> es igual a cero. Si no existen registros, presenta el mensaje <b>"no hay asociaciones registradas."</b>. Si hay asociaciones disponibles, muestra el encabezado <b>"datos registrados"</b> y utiliza un ciclo <b>para</b> para recorrer los arreglos desde la primera posición hasta el total actual. Durante el recorrido, muestra el ID, estudiante, materia, código de la materia, profesor, créditos, semestre, horario, estado y observación de cada asociación. Esta función permite consultar todos los registros existentes sin necesidad de buscar individualmente cada asociación.</p>

### 📄 Ver detalles de la asociación

<p align="justify">La opción <b>6) ver detalles de la asociación</b> permite consultar la información completa de una asociación específica. Primero, el programa comprueba si existen asociaciones registradas. Si la cantidad almacenada es igual a cero, muestra el mensaje <b>"no hay asociaciones registradas."</b>. En caso contrario, solicita el ID de la asociación que se desea consultar e inicializa la variable <b>encontrado</b> con el valor <b>falso</b>. Después, utiliza un ciclo <b>para</b> para recorrer los registros y comparar cada identificador con el valor introducido. Si encuentra una coincidencia, cambia la variable a <b>verdadero</b> y muestra todos los datos de la asociación: <b>ID, estudiante, materia, código de la materia, profesor, créditos, semestre, horario, estado y observación</b>. Si finaliza el recorrido sin encontrar el identificador solicitado, presenta el mensaje <b>"no se encontro una asociacion con ese id."</b>. El programa no interrumpe el recorrido al encontrar una coincidencia.</p>

### 📊 Mostrar estadísticas

<p align="justify">La opción <b>7) mostrar estadísticas</b> permite consultar un resumen de las asociaciones académicas registradas. Primero, el programa comprueba si existen asociaciones almacenadas. Si no hay registros, muestra el mensaje <b>"no hay asociaciones registradas."</b>. En caso contrario, inicializa los contadores <b>totalActivos, totalEnCurso, totalFinalizados y totalCancelados</b>, además de <b>totalCreditos</b>, en cero. A continuación, recorre los registros mediante un ciclo <b>para</b>, acumula los créditos de cada asociación y cuenta los estados que coinciden exactamente con <b>"activo", "en curso", "finalizado" y "cancelado"</b>. Al finalizar el recorrido, calcula el promedio de créditos mediante la operación <b>promedioCreditos ← totalCreditos / totalAsociaciones</b>. Finalmente, muestra el total de asociaciones, los créditos acumulados, el promedio de créditos y la cantidad de asociaciones por cada uno de los cuatro estados. Estas estadísticas dependen de los valores almacenados en los arreglos y de que el texto del estado coincida exactamente con las comparaciones definidas en el código.</p>

### 🚪 Salir del menú principal

<p align="justify">La opción <b>8) salir</b> permite finalizar la ejecución del programa. Al seleccionarla, muestra el mensaje <b>"gracias por utilizar asociacion de datos."</b>. El menú principal se encuentra dentro de una estructura repetitiva <b>repetir ... hasta que</b>, cuya condición final es <b>hasta que opcion = 8</b>. Por lo tanto, cuando el usuario selecciona la opción 8, el ciclo termina y el programa finaliza. Si se introduce un número que no corresponde a las opciones del menú, la estructura <b>segun</b> ejecuta el bloque <b>de otro modo</b> y muestra el mensaje <b>"opcion no valida."</b>.</p>

<h2 align="center">🧠 Temas aplicados en el proyecto</h2>

### 📦 Variables

<p align="justify">En este proyecto se utilizan variables para controlar la opción seleccionada en el menú, almacenar la cantidad de asociaciones registradas, recorrer los arreglos, identificar los registros que se desean editar, eliminar o consultar, generar nuevos identificadores y comprobar si una asociación fue encontrada. También se emplean variables para calcular estadísticas, acumular créditos y contar las asociaciones según su estado.</p>

🔢 **Opcion:** Almacena la opción seleccionada por el usuario en el menú principal.

📊 **TotalAsociaciones:** Almacena la cantidad actual de asociaciones registradas.

🔄 **I:** Funciona como contador en los ciclos que recorren los arreglos para mostrar, buscar, editar, eliminar y consultar asociaciones.

🔁 **J:** Controla el recorrido utilizado para desplazar los datos durante la eliminación de una asociación.

🆔 **IdBuscar:** Almacena el identificador introducido por el usuario para localizar una asociación.

🔢 **SiguienteID:** Genera los identificadores de las nuevas asociaciones y aumenta en uno después de cada asignación.

✅ **Encontrado:** Variable lógica que indica si se encontró una asociación con el ID solicitado.

📈 **TotalActivos, TotalEnCurso, TotalFinalizados y TotalCancelados:** Contadores utilizados para calcular la cantidad de asociaciones que coinciden con cada estado.

🧮 **TotalCreditos:** Acumula la cantidad de créditos de las asociaciones registradas.

📊 **PromedioCreditos:** Almacena el resultado de dividir el total de créditos entre la cantidad de asociaciones registradas.

### 🗃️ Arreglos

<p align="justify">En este proyecto se utilizan diez arreglos relacionados entre sí para almacenar los datos de cada asociación académica. Cada arreglo tiene una capacidad de <b>100 posiciones</b> y utiliza el mismo índice para representar la información correspondiente a una misma asociación. Por ejemplo, los datos almacenados en la posición <b>1</b> se encuentran distribuidos entre <b>id[1], estudiante[1], materia[1], codigoMateria[1], profesor[1], creditos[1], semestre[1], horario[1], estado[1] y observacion[1]</b>. Esta organización permite recorrer, buscar, modificar, mostrar y eliminar los registros manteniendo relacionados sus datos.</p>

🆔 **Id[100]:** Almacena los identificadores de las asociaciones.

🎓 **Estudiante[100]:** Almacena los nombres de los estudiantes.

📚 **Materia[100]:** Almacena los nombres de las materias.

🔢 **CodigoMateria[100]:** Almacena los códigos de las materias.

👨‍🏫 **Profesor[100]:** Almacena los nombres de los profesores.

🧮 **Creditos[100]:** Almacena la cantidad de créditos de cada asociación.

📅 **Semestre[100]:** Almacena el semestre correspondiente a cada asociación.

🕒 **Horario[100]:** Almacena los horarios de las materias.

📌 **Estado[100]:** Almacena el estado de cada asociación.

📝 **Observacion[100]:** Almacena las observaciones asociadas a cada registro.

### 🔀 Estructuras condicionales

<p align="justify">En este proyecto se utilizan las estructuras <b>si</b> y <b>sino</b> para comprobar si existen asociaciones registradas antes de ejecutar determinadas operaciones, verificar si se alcanzó la capacidad máxima antes de registrar una nueva asociación y determinar si el identificador introducido coincide con alguno de los registros almacenados. También se emplean para desplazar los datos cuando la asociación eliminada no ocupa la última posición y para contar las asociaciones según su estado durante el cálculo de estadísticas. Estas condiciones permiten que el programa responda de manera diferente según los datos almacenados y los resultados de cada comprobación.</p>

### 🔄 Estructuras repetitivas

<p align="justify">En este proyecto se utilizan los ciclos <b>para</b> y <b>repetir ... hasta que</b>. Los ciclos <b>para</b> permiten recorrer los arreglos para mostrar las asociaciones, buscar identificadores, editar registros y consultar detalles. Durante la eliminación, se utiliza un ciclo adicional para desplazar los datos de las posiciones posteriores una posición hacia atrás. En las estadísticas, otro recorrido permite sumar los créditos y contar las asociaciones según su estado. Por otro lado, el ciclo <b>repetir ... hasta que</b> mantiene activo el menú principal hasta que el usuario selecciona la opción <b>8</b>.</p>

### 🎯 Estructura según

<p align="justify">El programa utiliza la estructura <b>segun</b> para evaluar el valor almacenado en la variable <b>opcion</b> y ejecutar el bloque de instrucciones correspondiente. Las opciones permiten registrar, editar, eliminar, buscar y listar asociaciones, consultar sus detalles, mostrar estadísticas y salir del sistema. También se utiliza el bloque <b>de otro modo</b> para mostrar el mensaje <b>"opcion no valida."</b> cuando el usuario introduce un valor que no coincide con ninguna de las opciones definidas en el menú.</p>

### 🔢 Dimensionamiento de arreglos

<p align="justify">El programa utiliza la instrucción <b>dimension</b> para establecer la capacidad de los diez arreglos que almacenan la información de las asociaciones. Cada arreglo dispone de <b>100 posiciones</b>, lo que permite administrar hasta 100 asociaciones durante la ejecución. La cantidad de registros ocupados se controla mediante la variable <b>totalAsociaciones</b>, mientras que la condición de capacidad máxima impide registrar nuevas asociaciones cuando el total alcanza las 100 posiciones.</p>

### 🔄 Reorganización de registros

<p align="justify">Cuando se elimina una asociación, el programa utiliza un ciclo <b>para</b> controlado por la variable <b>j</b>, que comienza en la posición del registro encontrado y llega hasta <b>totalAsociaciones - 1</b>. En cada repetición, los datos de la posición siguiente se copian sobre la posición actual en los diez arreglos. De esta manera, los registros posteriores avanzan una posición y se mantienen relacionados sus respectivos datos. Finalmente, la variable <b>totalAsociaciones</b> disminuye en uno. El código no limpia explícitamente los valores de la última posición que queda fuera del total activo y no interrumpe el recorrido principal inmediatamente después de encontrar el ID.</p>

<h2 align="center">¿Cómo se implementaron las operaciones crud en el proyecto?</h2>

<p align="justify">Las operaciones <b>crud</b> se implementaron mediante las opciones del menú principal, permitiendo administrar las asociaciones académicas registradas. La operación <b>crear</b> corresponde a <b>registrar asociación</b>, donde se introducen los datos de una nueva asociación; <b>leer</b> se realiza mediante las opciones <b>buscar asociación, listar asociaciones y ver detalles de la asociación</b>; <b>actualizar</b> corresponde a <b>editar asociación</b>, donde se modifican los datos de un registro existente; y <b>eliminar</b> se realiza mediante la opción <b>eliminar asociación</b>, que desplaza los datos posteriores y disminuye el total de registros. Estas operaciones utilizan variables, arreglos, condicionales y ciclos para gestionar la información almacenada temporalmente durante la ejecución del programa.</p>

<h2 align="center">Diagrama de flujo del proyecto</h2>

<img src="./asociacion_de_datos.png" alt="diagrama de flujo de asociacion de datos" width="100%">

<h2 align="center">🛡️ Validaciones del programa</h2>

### 📭 No existen asociaciones registradas

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar, listar, ver detalles y mostrar estadísticas</b>. El programa comprueba si la variable <b>totalAsociaciones</b> es igual a <b>0</b> y, si no existen asociaciones almacenadas, muestra el mensaje <b>"no hay asociaciones registradas."</b>. Esta comprobación evita continuar con las operaciones que necesitan registros cuando la colección está vacía.</p>

### ⚠️ Capacidad máxima de asociaciones

<p align="justify">Esta validación se utiliza durante el registro de nuevas asociaciones para controlar la capacidad de los arreglos. El programa comprueba si <b>totalAsociaciones &gt;= 100</b> antes de permitir un nuevo registro. Si todavía existe espacio disponible, asigna el identificador, solicita los datos y aumenta el total. En caso contrario, muestra el mensaje <b>"no se pueden registrar mas asociaciones."</b>, impidiendo agregar registros por encima de la capacidad establecida.</p>

### ❌ Asociación no encontrada

<p align="justify">Esta comprobación se utiliza durante las operaciones de edición, eliminación, búsqueda y consulta de detalles. El programa inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b> y recorre los identificadores almacenados para compararlos con el valor introducido por el usuario. Cuando encuentra una coincidencia, cambia la variable a <b>verdadero</b> y ejecuta la operación correspondiente. Si al finalizar el recorrido la variable continúa siendo <b>falso</b>, muestra el mensaje <b>"no se encontro una asociacion con ese id."</b>. La búsqueda utiliza el ID como criterio y no interrumpe inmediatamente el ciclo cuando encuentra una coincidencia.</p>

### 🔢 Datos académicos ingresados

<p align="justify">Durante el registro y la edición, el programa solicita los datos académicos de cada asociación, incluidos los créditos, el semestre, el horario y el estado. Sin embargo, el código no contiene comprobaciones que restrinjan los créditos o el semestre a determinados rangos, ni verifica que el estado introducido corresponda a uno de los valores propuestos: <b>"activo", "en curso", "finalizado" o "cancelado"</b>. En consecuencia, las estadísticas solamente cuentan los registros cuyos estados coinciden exactamente con las cadenas comparadas en el programa.</p>

### 📊 Cálculo de estadísticas

<p align="justify">Antes de calcular las estadísticas, el programa comprueba que exista al menos una asociación registrada. Cuando hay registros, inicializa los contadores y el acumulador de créditos en cero, recorre las asociaciones y calcula el promedio mediante la división del total de créditos entre <b>totalAsociaciones</b>. Esta comprobación evita realizar la división cuando no hay asociaciones registradas. No obstante, las variables utilizadas para los contadores y el promedio no aparecen en las declaraciones iniciales del código, por lo que conviene revisar su declaración según las reglas y la configuración de PSeInt empleadas.</p>

### ⚠️ Opción inválida

<p align="justify">La estructura <b>segun</b> incluye el bloque <b>de otro modo</b>, que muestra el mensaje <b>"opcion no valida."</b> cuando el usuario introduce un número que no corresponde a ninguna de las ocho opciones definidas en el menú. La opción <b>8</b> está correctamente relacionada con la condición de salida <b>hasta que opcion = 8</b>, por lo que seleccionar esta opción finaliza el ciclo principal después de mostrar el mensaje de despedida.</p>

<h2 align="center">🎯 Objetivo del proyecto</h2>

<p align="justify">El objetivo principal de este proyecto es fortalecer la <b>lógica de programación</b> mediante el desarrollo de un sistema de gestión de asociaciones académicas en <b>pseint</b>. A través de su construcción se busca aplicar los conocimientos adquiridos sobre variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, integrándolos para resolver un problema de manera organizada. Además, el proyecto permite comprender cómo registrar, consultar, modificar, eliminar y analizar información académica en una aplicación de consola, estableciendo una base para desarrollar sistemas de gestión más completos con otros lenguajes y tecnologías.</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=110&section=footer&text=%C2%A9%202026%20%7C%20L%C3%B3gica%20de%20programaci%C3%B3n%20hecha%20en%20pseint%20%7C%20asociaci%C3%B3n%20de%20datos&fontSize=14&fontColor=FFFFFF&fontAlignY=87.5"/>