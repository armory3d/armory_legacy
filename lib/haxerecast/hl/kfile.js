const project = new Project('recast');
project.kore = false;

await project.addProject('..');

project.addIncludeDir('../../armory_tools/hashlink/include');
project.addLib('../../armory_tools/hashlink/windows_x64/libhl');
project.flatten();

resolve(project);
