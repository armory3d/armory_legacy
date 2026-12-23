const project = new Project('recast');
project.kore = false;

await project.addProject('..');

project.addIncludeDir('../../../Kha/Tools/windows_x64/hl/include');
project.addLib('../../../Kha/Tools/windows_x64/hl/libhl');
project.flatten();

resolve(project);
