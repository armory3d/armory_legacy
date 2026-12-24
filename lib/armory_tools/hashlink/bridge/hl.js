const hl = '../../../../Kha/Backends/Kore-HL/hl/';
const project = new Project('hl');
project.kore = false;
project.cmd = true;

project.addFiles(hl + 'src/code.c', hl + 'src/jit.c', hl + 'src/main.c', hl + 'src/module.c', hl + 'src/debugger.c', hl + 'src/profile.c');
project.addIncludeDirs(hl + 'src');
if (platform === Platform.Windows) {
	project.addLib('../windows_x64/libhl');
	project.addLib('user32');
}
project.cStd = 'c11';

resolve(project);
