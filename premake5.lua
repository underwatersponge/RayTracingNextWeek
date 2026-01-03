workspace "RayTracingNextWeek"
    architecture "x64"
    configurations {"Debug", "Release"}
    startproject "RayTracingNextWeek"

outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"

project "RayTracingNextWeek"
    location "RayTracingNextWeek"
    kind "ConsoleApp"
    language "C++"

    targetdir ("bin/" .. outputdir .. "/%{prj.name}")
    objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

    files
    {
        "%{prj.name}/src/**.h",
        "%{prj.name}/src/**.cpp",
        "%{prj.nmae}/src/**.hpp"
    }

    filter "system:windows"
        cppdialect "C++17"
        systemversion "latest"
    filter "configurations:Debug"
        symbols "On"
    filter "configurations:Release"
        optimize "On"