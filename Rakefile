$image_base = "gmldsa"
$server1 = "#{$image_base}-s1:1"
$client1 = "#{$image_base}-c1:1"

def image_dirs 
  Dir.open(".").to_a.select do |name|
    name =~ /^(client|server)-\d+/
  end
end

def image_tmp_dirs 
  image_dirs.map {|e| File.join(e, "tmp") }
end

desc "Generate a self signed cert"
task :gencert do 
  sh "./scripts/gencert1"
end

task :clean do 
  sh "podman container prune -f"
  sh "rm -rf certificate"
  sh "rm -f *.pem"
  sh "rm -rf reports"
  sh "rm -rf report"
  image_tmp_dirs.each do |path|
    sh "rm -rf #{path}/*"
  end
end

task :p1 => [:clean] do 
  sh "mkdir -p reports"
  sh "mkdir -p reports/pairing-1"
  # Copy all scripts into ./tmp for each image dir
  image_tmp_dirs.each do |path|
    FileUtils.mkdir_p(path)
    FileUtils.cp_r("./scripts", path)
  end
  sh "podman compose -f pairing-1.yaml up --build"
end

task :s1_build do 
  sh "podman build ./server-1 -t #{$server1}"
end

task :s1_try => [:s1_build] do 
  sh "podman run -p 6443:443 -it #{$server1}"
end

task :c1_build do 
  sh "podman build ./client-1 -t #{$client1}"
end

task :c1_try => [:c1_build] do 
  sh "podman run -it #{$client1} bash"
end


