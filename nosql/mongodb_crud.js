db = db.getSiblingDB("laboratorio_nosql");

db.estudiantes.drop();

db.estudiantes.insertMany([
  {
    nombre: "Facundo Rodriguez",
    carrera: "Licenciatura en Informatica",
    edad: 19,
    ciudad: "Maldonado",
    tecnologias: ["Linux", "Docker", "Bases de Datos"]
  },
  {
    nombre: "Ana Perez",
    carrera: "Ingenieria en Sistemas",
    edad: 20,
    ciudad: "Montevideo",
    tecnologias: ["Python", "SQL", "MongoDB"]
  },
  {
    nombre: "Juan Lopez",
    carrera: "Tecnologias de la Informacion",
    edad: 21,
    ciudad: "Punta del Este",
    tecnologias: ["Redes", "Linux", "Redis"]
  }
]);

print("DOCUMENTOS INSERTADOS:");
printjson(db.estudiantes.find().toArray());

db.estudiantes.updateOne(
  { nombre: "Juan Lopez" },
  { $set: { ciudad: "San Carlos", estado: "Actualizado" } }
);

print("DOCUMENTOS LUEGO DEL UPDATE:");
printjson(db.estudiantes.find().toArray());

db.estudiantes.deleteOne({ nombre: "Ana Perez" });

print("DOCUMENTOS LUEGO DEL DELETE:");
printjson(db.estudiantes.find().toArray());

print("BUSQUEDA FILTRADA POR TECNOLOGIA LINUX:");
printjson(db.estudiantes.find({ tecnologias: "Linux" }).toArray());
