$test_image_name = 'gmldsa:1'

desc "Generate a self signed cert"
task :gencert do 
  sh "./gen-ss-cert.sh"
end

task :clean do 
  sh "rm -rf certificate"
  sh "rm -f *.pem"
end

task :t1 do 
  sh "docker compose -f pairing-1.yaml up"
end

task :s1_build do 
  sh "docker build ./server-1 -t #{$test_image_name}"
end

task :s1_try => [:s1_build] do 
  sh "docker run -p 6443:443 -it #{$test_image_name}"
end


