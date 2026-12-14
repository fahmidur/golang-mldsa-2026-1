$image_base = "gmldsa"
$server1 = "#{$image_base}-s1:1"
$client1 = "#{$image_base}-c1:1"

desc "Generate a self signed cert"
task :gencert do 
  sh "./scripts/gen-ss-cert.sh"
end

task :clean do 
  sh "rm -rf certificate"
  sh "rm -f *.pem"
end

task :p1 do 
  sh "docker compose -f pairing-1.yaml up --build"
end

task :s1_build do 
  sh "docker build ./server-1 -t #{$server1}"
end

task :s1_try => [:s1_build] do 
  sh "docker run -p 6443:443 -it #{$server1}"
end

task :c1_build do 
  sh "docker build ./client-1 -t #{$client1}"
end

task :c1_try => [:c1_build] do 
  sh "docker run -it #{$client1} bash"
end


