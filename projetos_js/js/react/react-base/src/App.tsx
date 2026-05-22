import { useState } from "react";
import { InputAdd } from "./components/inputAdd";
import { ToDoItem } from "./components/ToDoItem";

//!parametros para passar para o componente Card
interface CardProps {
  title: string;
  context: string;
  footer: string;
  children?: React.ReactNode;
}

const Card = (props: CardProps) => {
  return (
    <div
      style={{
        border: "1px solid black",
        borderRadius: "18px",
        padding: "10px",
        width: "200px",
        display: "flex",
        flexDirection: "column",
        alignItems: "start",
      }}
    >
      <span>{props.title}</span>
      <div>{props.children}</div>
      <div>{props.context}</div>
      <div>{props.footer}</div>
    </div>
  );
};

export function App() {
  const [count, setCount] = useState(0);
  const [hide, setHide] = useState(false);
  const [list, setList] = useState<string[]>([]);

  const onClickAdd = (value: string) => {
    setList([...list, value]);
  };

  const onClickRemove = (index: number) => {
    setList(list.filter((_, i) => i !== index));
  };

  return (
    <div>
      <Card title="${count}" context="Card Context" footer="Card Footer">
        <p>This is the content of the card.</p>
      </Card>
      <br />
      <div>Teste do "SET"</div>
      <br />
      <div
        style={{
          flexDirection: "row",
          display: "flex",
          alignItems: "center",
        }}
      >
        <button
          style={{
            border: "1px solid black",
            borderRadius: "16px",
            backgroundColor: "green",
            color: "white",
            width: "100px",
            height: "40px",
            textAlign: "center",
            fontFamily: "Arial, sans-serif",
            fontSize: "16px",
            fontWeight: "bold",
            cursor: "pointer",
          }}
          onClick={() => setCount(count + 1)}
        >
          Increment
        </button>
        <div style={{ paddingLeft: "10px", paddingRight: "10px" }}>
          <p style={{ fontSize: "20px", fontWeight: "bold" }}>
            Contador: {count}
          </p>
        </div>
        <button
          style={{
            border: "1px solid black",
            borderRadius: "16px",
            backgroundColor: "red",
            color: "white",
            width: "100px",
            height: "40px",
            textAlign: "center",
            fontFamily: "Arial, sans-serif",
            fontSize: "16px",
            fontWeight: "bold",
            cursor: "pointer",
          }}
          onClick={() => setCount(count - 1)}
        >
          Decrement
        </button>
      </div>
      {/* //?teste de hide ---------------------------------------------------------------------------------------------------------- */}
      <div
        style={{
          flexDirection: "row",
          display: "flex",
          alignItems: "center",
        }}
      >
        <div style={{ paddingRight: "10px" }}>
          {hide && (
            <p style={{ fontSize: "20px", fontWeight: "bold" }}>Hide false</p>
          )}
          {!hide && (
            <p style={{ fontSize: "20px", fontWeight: "bold" }}>Hide true</p>
          )}
        </div>
        <button
          style={{
            border: "1px solid black",
            borderRadius: "16px",
            backgroundColor: "blue",
            color: "white",
            width: "100px",
            height: "40px",
            textAlign: "center",
            fontFamily: "Arial, sans-serif",
            fontSize: "16px",
            fontWeight: "bold",
            cursor: "pointer",
          }}
          onClick={() => setHide(hide ? false : true)}
        >
          {hide ? "Show" : "Hide"}
        </button>
      </div>
      <br />
      <br />

      {/* //?listas ---------------------------------------------------------------------------------------------------------- */}
      <div>
        <h1>Lista</h1>
        <InputAdd onAdd={onClickAdd} />
        <ToDoItem
          list={list}
          onClickRemove={(index) => {
            onClickRemove(index);
          }}
        />
      </div>
    </div>
  );
}
