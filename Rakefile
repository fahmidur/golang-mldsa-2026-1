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
