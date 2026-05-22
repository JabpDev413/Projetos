import restClientAxios from "../../services/restClient.js";

export async function registerUser(userModel) {
  try {
    const response = await restClientAxios.post("/auth/register", userModel);
    return response.data;
  } catch (error) {
    console.error("Erro ao registrar usuario:", error);
    throw error;
  }
}
