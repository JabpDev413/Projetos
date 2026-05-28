import restClientAxios from "../../services/AxiosClient.js";

export async function novaConversa() {
  try {
    const response = await restClientAxios.post("/conversa/nova");
    return response.data;
  } catch (error) {
    console.error(error.response.data);
    throw error;
  }
}

export async function buscarConversar() {
  try {
    const response = await restClientAxios.get("conversa/buscar");
    return response.data;
  } catch (error) {
    console.error(error.response.data);
    throw error;
  }
}
