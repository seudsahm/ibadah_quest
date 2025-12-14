allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

subprojects {
    plugins.withId("com.android.library") {
        try {
            val android = extensions.getByType(com.android.build.gradle.LibraryExtension::class.java)
            if (android.namespace == null) {
                android.namespace = project.group.toString().replace("-", "_")
                println("Injected namespace '${android.namespace}' for project '${project.name}'")
            }
        } catch (e: Exception) {
             // Fallback for when class is not available or other errors
             try {
                val android = extensions.getByName("android")
                val namespaceMethod = android.javaClass.getMethod("getNamespace")
                val currentNamespace = namespaceMethod.invoke(android)
                if (currentNamespace == null) {
                    val newNamespace = group.toString().replace("-", "_")
                    android.javaClass.getMethod("setNamespace", String::class.java).invoke(android, newNamespace)
                }
             } catch (e2: Exception) {
                 // Ignore
             }
        }
    }
}
