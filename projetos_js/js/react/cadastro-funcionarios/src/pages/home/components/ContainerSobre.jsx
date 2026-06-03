import "../../home/Home.css";

export function ContainerSobre({ sobre, className }) {
  return (
    <>
      <div className="overlay-sobre" onClick={sobre}>
        <div className="container-sobre">
          <div className={className}>
            <p>Desenvolvido por: </p>
            <p id="p">Jorge Angel Bravo Prado</p>
          </div>
          <div className={className}>
            <p>Curso: </p>
            <p id="p">Análise e Desenvolvimento de Sistemas</p>
          </div>
          <div className={className}>
            <p>Materia: </p>
            <p id="p">Programação Orientada a Objetos</p>
          </div>
          <div className={className}>
            <p>Versão: </p>
            <p id="p">1.0</p>
          </div>
        </div>
      </div>
    </>
  );
}
