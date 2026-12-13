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

task :s1 do 
  sh "docker build ./server-1 -t #{$test_image_name}"
end


