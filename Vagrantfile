# Definição das máquinas virtuais
machines = {
  "master" => {"ip" => "192.168.56.10", "memory" => "1024", "cpu" => "1", "image" => "bento/ubuntu-22.04"},  
  "node01" => {"ip" => "192.168.56.11", "memory" => "1024", "cpu" => "1", "image" => "bento/ubuntu-22.04"},
  "node02" => {"ip" => "192.168.56.12", "memory" => "1024", "cpu" => "1", "image" => "bento/ubuntu-22.04"},
  "node03" => {"ip" => "192.168.56.13", "memory" => "1024", "cpu" => "1", "image" => "bento/ubuntu-22.04"}
}

Vagrant.configure("2") do |config|
  machines.each do |name, conf|
    config.vm.define "#{name}" do |machine|
      machine.vm.box = conf["image"]
      machine.vm.hostname = name

      # IP fixo privado
      machine.vm.network "private_network", ip: conf["ip"]

      # Configuração de hardware
      machine.vm.provider "virtualbox" do |vb|
        vb.name = name
        vb.memory = conf["memory"]
        vb.cpus = conf["cpu"]
      end

      # Instalação do Docker
      machine.vm.provision "shell", path: "instalar-docker.sh"

      # Inicializa o cluster no master
      if name == "master"
        machine.vm.provision "shell", inline: <<-SHELL
          echo "🚀 Inicializando Docker Swarm no master..."
          docker swarm init --advertise-addr #{conf['ip']}
          docker swarm join-token worker -q > /vagrant/worker_token.txt
        SHELL
      else
        machine.vm.provision "shell", inline: <<-SHELL
          echo "🔗 Adicionando #{name} ao cluster Swarm..."
          TOKEN=$(cat /vagrant/worker_token.txt)
          docker swarm join --token $TOKEN 192.168.56.10:2377
        SHELL
      end
    end
  end
end
