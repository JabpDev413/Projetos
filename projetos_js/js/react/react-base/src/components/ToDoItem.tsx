interface ToDoItemProps {
  onClickRemove(index: number): void;
  list: string[];
}
export const ToDoItem = ({ onClickRemove, list }: ToDoItemProps) => {
  return (
    <ol style={{ fontSize: "20px", fontWeight: "bold" }}>
      {list.map((item, index) => (
        <div
          style={{
            display: "flex",
            flexDirection: "row",
            alignItems: "center",
          }}
          key={index}
        >
          <li key={index}>{item}</li>
          <button onClick={() => onClickRemove(index)}>rem</button>
        </div>
      ))}
    </ol>
  );
};
