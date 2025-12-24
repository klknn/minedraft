import bindbc.glfw;
import bindbc.opengl;
import core.stdc.stdio;

@nogc nothrow extern (C):

// https://www.glfw.org/docs/latest/quick_guide.html
void errorCallback(int error, const char* description) {
  fprintf(stderr, "Error: %s\n", description);
}

int main() {
  /*
    This version attempts to load the GLFW shared library using well-known variations of the library name for the host
    system.
  */
  GLFWSupport ret = loadGLFW();
  if (ret != glfwSupport) {

    /*
      Handle error. For most use cases, it's reasonable to use the the error handling API in bindbc-loader to retrieve
      error messages for logging and then abort. If necessary, it's possible to determine the root cause via the return
      value:
    */

    if (ret == GLFWSupport.noLibrary) {
      // The GLFW shared library failed to load
    }
    else if (GLFWSupport.badLibrary) {
      /*
        One or more symbols failed to load. The likely cause is that the shared library is for a lower version than bindbc-glfw was configured to load (via GLFW_31, GLFW_32 etc.)
      */
    }
  }
  /*
    This version attempts to load the GLFW library using a user-supplied file name. Usually, the name and/or path used
    will be platform specific, as in this example which attempts to load `glfw3.dll` from the `libs` subdirectory,
    relative to the executable, only on Windows.
  */
  version (Windows) // loadGLFW("libs/glfw3.dll");
    // loadGLFW("libs/lib-static-ucrt/glfw3.dll");
    loadGLFW("libs/lib-mingw-w64/glfw3.dll");

  scope (exit)
    glfwTerminate();
  if (!glfwInit()) {
    puts("Failed glfwInit.");
    return 1;
  }

  glfwSetErrorCallback(&errorCallback);

  GLFWwindow* window = glfwCreateWindow(640, 480, "Hello!", null, null);

  if (!window) {
    puts("Can't create GLFW window.");
    return 1;
  }

  glfwMakeContextCurrent(window);
  glfwSwapInterval(1);

  glClearColor(1.0f, 1.0f, 1.0f, 0.0f);
  while (!glfwWindowShouldClose(window)) {
    glClear(GL_COLOR_BUFFER_BIT);

    glfwSwapBuffers(window);
    glfwPollEvents();
  }

  return 0;
}
