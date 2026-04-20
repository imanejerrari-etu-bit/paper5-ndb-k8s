Windows PowerShell
Copyright (C) Microsoft Corporation. Tous droits réservés.

Installez la dernière version de PowerShell pour de nouvelles fonctionnalités et améliorations ! https://aka.ms/PSWindows

PS C:\WINDOWS\system32> kind get clusters
iaha-mongodb
iaha-mysql
iaha-postgres
PS C:\WINDOWS\system32> free -h
free : Le terme «free» n'est pas reconnu comme nom d'applet de commande, fonction, fichier de script ou programme
exécutable. Vérifiez l'orthographe du nom, ou si un chemin d'accès existe, vérifiez que le chemin d'accès est correct
et réessayez.
Au caractère Ligne:1 : 1
+ free -h
+ ~~~~
    + CategoryInfo          : ObjectNotFound: (free:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException

PS C:\WINDOWS\system32> wsl
Welcome to Ubuntu 24.04.3 LTS (GNU/Linux 6.6.87.2-microsoft-standard-WSL2 x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Sun Jan  4 19:51:45 CET 2026

  System load:  7.65                Processes:             22
  Usage of /:   0.6% of 1006.85GB   Users logged in:       0
  Memory usage: 62%                 IPv4 address for eth0: 172.19.219.223
  Swap usage:   100%

 * Strictly confined Kubernetes makes edge and IoT secure. Learn how MicroK8s
   just raised the bar for easy, resilient and secure K8s cluster deployment.

   https://ubuntu.com/engage/secure-kubernetes-at-the-edge

This message is shown once a day. To disable it please create the
/home/emino/.hushlogin file.
emino@DESKTOP-09JN2ML:/mnt/c/WINDOWS/system32$ free -h
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       4.2Gi       149Mi        76Mi       3.6Gi       3.5Gi
Swap:          2.0Gi       242Mi       1.8Gi
emino@DESKTOP-09JN2ML:/mnt/c/WINDOWS/system32$ exit
logout
PS C:\WINDOWS\system32> cd C:\Users\HP\Documents\DataMemory
PS C:\Users\HP\Documents\DataMemory> WSL
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ free -h
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       4.2Gi       161Mi        76Mi       3.6Gi       3.5Gi
Swap:          2.0Gi       250Mi       1.8Gi
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl config current-context
kind-iaha-postgres
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get nodes -o wide
NAME                          STATUS   ROLES           AGE    VERSION   INTERNAL-IP   EXTERNAL-IP   OS-IMAGE                         KERNEL-VERSION                     CONTAINER-RUNTIME
iaha-postgres-control-plane   Ready    control-plane   2d4h   v1.27.3   172.18.0.12   <none>        Debian GNU/Linux 11 (bullseye)   6.6.87.2-microsoft-standard-WSL2   containerd://1.7.1
iaha-postgres-worker          Ready    <none>          2d4h   v1.27.3   172.18.0.3    <none>        Debian GNU/Linux 11 (bullseye)   6.6.87.2-microsoft-standard-WSL2   containerd://1.7.1
iaha-postgres-worker2         Ready    <none>          2d4h   v1.27.3   172.18.0.11   <none>        Debian GNU/Linux 11 (bullseye)   6.6.87.2-microsoft-standard-WSL2   containerd://1.7.1
iaha-postgres-worker3         Ready    <none>          2d4h   v1.27.3   172.18.0.5    <none>        Debian GNU/Linux 11 (bullseye)   6.6.87.2-microsoft-standard-WSL2   containerd://1.7.1
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kind delete cluster --name iaha-mongodb
Command 'kind' not found, did you mean:
  command 'kfind' from snap kfind (25.08.0)
  command 'find' from deb findutils (4.9.0-5)
  command 'king' from deb king (2.24+dfsg2-2)
  command 'kfind' from deb kfind (4:23.08.4-0ubuntu1)
See 'snap info <snapname>' for additional versions.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ exit
logout
PS C:\Users\HP\Documents\DataMemory> kind delete cluster --name iaha-mongodb
Deleting cluster "iaha-mongodb" ...
PS C:\Users\HP\Documents\DataMemory> kind delete cluster --name iaha-mongodb
Deleting cluster "iaha-mongodb" ...
PS C:\Users\HP\Documents\DataMemory> kind delete cluster --name iaha-mysql
Deleting cluster "iaha-mysql" ...
Deleted nodes: ["iaha-mysql-control-plane" "iaha-mysql-worker3" "iaha-mysql-worker" "iaha-mysql-worker2"]
PS C:\Users\HP\Documents\DataMemory> free -h
free : Le terme «free» n'est pas reconnu comme nom d'applet de commande, fonction, fichier de script ou programme
exécutable. Vérifiez l'orthographe du nom, ou si un chemin d'accès existe, vérifiez que le chemin d'accès est correct
et réessayez.
Au caractère Ligne:1 : 1
+ free -h
+ ~~~~
    + CategoryInfo          : ObjectNotFound: (free:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException

PS C:\Users\HP\Documents\DataMemory> wsl
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ free -h
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       2.3Gi       2.8Gi        29Mi       2.8Gi       5.4Gi
Swap:          2.0Gi       124Mi       1.9Gi
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl create namespace paper5
namespace/paper5 created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get namespaces
NAME                 STATUS   AGE
default              Active   2d12h
kube-node-lease      Active   2d12h
kube-public          Active   2d12h
kube-system          Active   2d12h
local-path-storage   Active   2d12h
paper5               Active   10s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-configmap.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=512M
    IndexMemory=128M
    MaxNoOfConcurrentOperations=100000
    MaxNoOfConcurrentTransactions=4096

    [ndb_mgmd]
    NodeId=1
    HostName=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

    [ndbd]
    NodeId=2
    HostName=ndb-data-0.ndb-data.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

    [ndbd]
    NodeId=3
    HostName=ndb-data-1.ndb-data.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

EOF NodeId=5
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-configmap.yaml
configmap/ndb-config created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get configmap ndb-config -n paper5
NAME         DATA   AGE
ndb-config   1      30s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-mgmd.yaml
apiVersion: v1
kind: Service
metadata:
  name: ndb-mgmd
  namespace: paper5
spec:
  selector:
    app: ndb-mgmd
  clusterIP: None
  ports:
  - port: 1186
    name: mgmd
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-mgmd
  namespace: paper5
spec:
  serviceName: ndb-mgmd
  replicas: 1
  selector:
    matchLabels:
      app: ndb-mgmd
  template:
    metadata:
      labels:
        app: ndb-mgmd
    spec:
EOF       storage: 1GieadWriteOnce"]clusterconfig.ini
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-mgmd.yaml
service/ndb-mgmd created
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS              RESTARTS   AGE
ndb-mgmd-0   0/1     ContainerCreating   0          16s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS              RESTARTS   AGE
ndb-mgmd-0   0/1     ContainerCreating   0          92s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS              RESTARTS   AGE
ndb-mgmd-0   0/1     ContainerCreating   0          3m18s
ndb-mgmd-0   1/1     Running             0          3m27s
ndb-mgmd-0   0/1     Error               0          3m32s
ndb-mgmd-0   1/1     Running             1 (4s ago)   3m32s
ndb-mgmd-0   0/1     Error               1 (5s ago)   3m33s
ndb-mgmd-0   0/1     CrashLoopBackOff    1 (13s ago)   3m46s
ndb-mgmd-0   1/1     Running             2 (15s ago)   3m48s
ndb-mgmd-0   0/1     Error               2 (16s ago)   3m49s
ndb-mgmd-0   0/1     CrashLoopBackOff    2 (13s ago)   4m
ndb-mgmd-0   1/1     Running             3 (29s ago)   4m16s
ndb-mgmd-0   0/1     Error               3 (30s ago)   4m17s
ndb-mgmd-0   0/1     CrashLoopBackOff    3 (12s ago)   4m28s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:22:09 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
2026-04-17 19:22:09 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:22:10 [MgmtSrvr] WARNING  -- at line 4: [DB] IndexMemory is deprecated, will use Number bytes on each ndbd(DB) node allocated for storing indexes instead
2026-04-17 19:22:10 [MgmtSrvr] ERROR    -- Could not resolve hostname [node 2]: ndb-data-0.ndb-data.paper5.svc.cluster.local
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl describe pod ndb-mgmd-0 -n paper5 | tail -30
  PodScheduled      True
Volumes:
  mgmd-data:
    Type:       PersistentVolumeClaim (a reference to a PersistentVolumeClaim in the same namespace)
    ClaimName:  mgmd-data-ndb-mgmd-0
    ReadOnly:   false
  ndb-config:
    Type:      ConfigMap (a volume populated by a ConfigMap)
    Name:      ndb-config
    Optional:  false
  kube-api-access-m6vr9:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    ConfigMapOptional:       <nil>
    DownwardAPI:             true
QoS Class:                   Burstable
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type     Reason     Age                 From               Message
  ----     ------     ----                ----               -------
  Normal   Scheduled  5m19s               default-scheduler  Successfully assigned paper5/ndb-mgmd-0 to iaha-postgres-worker
  Normal   Pulling    5m18s               kubelet            Pulling image "mysql/mysql-cluster:8.0"
  Normal   Pulled     2m                  kubelet            Successfully pulled image "mysql/mysql-cluster:8.0" in 3m17.774747487s (3m17.775199537s including waiting)
  Normal   Created    18s (x5 over 2m)    kubelet            Created container ndb-mgmd
  Normal   Pulled     18s (x4 over 116s)  kubelet            Container image "mysql/mysql-cluster:8.0" already present on machine
  Normal   Started    17s (x5 over 2m)    kubelet            Started container ndb-mgmd
  Warning  BackOff    2s (x9 over 114s)   kubelet            Back-off restarting failed container ndb-mgmd in pod ndb-mgmd-0_paper5(9d27c8a2-dad9-49a5-8f95-05f9c89c9a4a)
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-data-svc.yaml
apiVersion: v1
kind: Service
metadata:
  name: ndb-data
  namespace: paper5
spec:
  selector:
    app: ndb-data
  clusterIP: None
  ports:
  - port: 2202
    name: ndb
EOF
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-data-svc.yaml
service/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl rollout restart statefulset ndb-mgmd -n paper5
statefulset.apps/ndb-mgmd restarted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS        RESTARTS      AGE
ndb-mgmd-0   1/1     Terminating   5 (93s ago)   6m43s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS             RESTARTS     AGE
ndb-mgmd-0   0/1     CrashLoopBackOff   1 (2s ago)   6s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS             RESTARTS     AGE
ndb-mgmd-0   0/1     CrashLoopBackOff   1 (8s ago)   12s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS   RESTARTS      AGE
ndb-mgmd-0   0/1     Error    2 (23s ago)   27s
ndb-mgmd-0   0/1     CrashLoopBackOff   2 (13s ago)   32s
ndb-mgmd-0   1/1     Running            3 (26s ago)   45s
ndb-mgmd-0   0/1     Error              3 (27s ago)   46s
ndb-mgmd-0   0/1     CrashLoopBackOff   3 (15s ago)   60s
ndb-mgmd-0   1/1     Running            4 (45s ago)   90s
ndb-mgmd-0   0/1     Error              4 (46s ago)   91s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete configmap ndb-config -n paper5
configmap "ndb-config" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-configmap-v2.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=512M
    MaxNoOfConcurrentOperations=100000
    MaxNoOfConcurrentTransactions=4096

    [ndb_mgmd]
    NodeId=1
    HostName=0.0.0.0
    DataDir=/var/lib/mysql-cluster
    PortNumber=1186

    [ndbd]
    NodeId=2
    DataDir=/var/lib/mysql-cluster

    [ndbd]
    NodeId=3
    DataDir=/var/lib/mysql-cluster

    [mysqld]
EOF NodeId=5
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-configmap-v2.yaml
configmap/ndb-config created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl rollout restart statefulset ndb-mgmd -n paper5
statefulset.apps/ndb-mgmd restarted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS             RESTARTS      AGE
ndb-mgmd-0   0/1     CrashLoopBackOff   4 (69s ago)   2m38s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete configmap ndb-config -n paper5
                                                                    get pods -n paper5 -w
NAME         READY   STATUS             RESTARTS      AGE
ndb-mgmd-0   0/1     CrashLoopBackOff   4 (80s ago)   2m49s
ndb-mgmd-0   1/1     Running            5 (85s ago)   2m54s
ndb-mgmd-0   1/1     Terminating        5 (85s ago)   2m54s
ndb-mgmd-0   0/1     Terminating        5 (86s ago)   2m55s
ndb-mgmd-0   0/1     Terminating        5             2m56s
ndb-mgmd-0   0/1     Terminating        5             2m56s
ndb-mgmd-0   0/1     Terminating        5             2m56s
ndb-mgmd-0   0/1     Terminating        5             2m56s
ndb-mgmd-0   0/1     Pending            0             0s
ndb-mgmd-0   0/1     Pending            0             0s
ndb-mgmd-0   0/1     ContainerCreating   0             0s
ndb-mgmd-0   1/1     Running             0             2s
ndb-mgmd-0   0/1     Error               0             3s
ndb-mgmd-0   1/1     Running             1 (2s ago)    4s
ndb-mgmd-0   0/1     Error               1 (3s ago)    5s
ndb-mgmd-0   0/1     CrashLoopBackOff    1 (13s ago)   18s
ndb-mgmd-0   1/1     Running             2 (14s ago)   19s
ndb-mgmd-0   0/1     Error               2 (15s ago)   20s
ndb-mgmd-0   0/1     CrashLoopBackOff    2 (17s ago)   36s
ndb-mgmd-0   1/1     Running             3 (30s ago)   49s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5 --previous
unable to retrieve container logs for containerd://9107f2ca2fc322c0d714949c97267ff0de48bd2d62b432935363092ed5d228f4emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:28:22 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
2026-04-17 19:28:22 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:28:22 [MgmtSrvr] ERROR    -- at line 17: Mixing of localhost (default for [NDBD]HostName) with other hostname(0.0.0.0) is illegal
2026-04-17 19:28:22 [MgmtSrvr] ERROR    -- at line 17: Could not store previous section of configuration file.
2026-04-17 19:28:22 [MgmtSrvr] ERROR    -- Could not load configuration from '/etc/mysql-cluster/config.ini'
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete configmap ndb-config -n paper5
configmap "ndb-config" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-configmap-v3.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=512M
    MaxNoOfConcurrentOperations=100000
    MaxNoOfConcurrentTransactions=4096

    [ndb_mgmd]
    NodeId=1
    DataDir=/var/lib/mysql-cluster
    PortNumber=1186

    [ndbd]
    NodeId=2
    DataDir=/var/lib/mysql-cluster

    [ndbd]
    NodeId=3
    DataDir=/var/lib/mysql-cluster

    [mysqld]
    NodeId=4

EOF NodeId=5
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-configmap-v3.yaml
configmap/ndb-config created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl rollout restart statefulset ndb-mgmd -n paper5
statefulset.apps/ndb-mgmd restarted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5 --previous 2>/dev/null || kubectl logs ndb-mgmd-0 -n paper5
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:29:14 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
2026-04-17 19:29:14 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:29:15 [MgmtSrvr] ERROR    -- at line 17: Mixing of localhost (default for [NDBD]HostName) with other hostname(0.0.0.0) is illegal
2026-04-17 19:29:15 [MgmtSrvr] ERROR    -- at line 17: Could not store previous section of configuration file.
2026-04-17 19:29:15 [MgmtSrvr] ERROR    -- Could not load configuration from '/etc/mysql-cluster/config.ini'
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete pod ndb-mgmd-0 -n paper5 --grace-period=0 --force
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
pod "ndb-mgmd-0" force deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:33:37 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
2026-04-17 19:33:37 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:33:37 [MgmtSrvr] ERROR    -- at line 24: Hostname required on nodeid 1 since it will act as server.
2026-04-17 19:33:37 [MgmtSrvr] ERROR    -- Could not load configuration from '/etc/mysql-cluster/config.ini'
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:34:00 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
2026-04-17 19:34:00 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:34:01 [MgmtSrvr] ERROR    -- at line 24: Hostname required on nodeid 1 since it will act as server.
2026-04-17 19:34:01 [MgmtSrvr] ERROR    -- Could not load configuration from '/etc/mysql-cluster/config.ini'
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:34:00 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
2026-04-17 19:34:00 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:34:01 [MgmtSrvr] ERROR    -- at line 24: Hostname required on nodeid 1 since it will act as server.
2026-04-17 19:34:01 [MgmtSrvr] ERROR    -- Could not load configuration from '/etc/mysql-cluster/config.ini'
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete configmap ndb-config -n paper5
configmap "ndb-config" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-configmap-v4.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=512M
    MaxNoOfConcurrentOperations=100000
    MaxNoOfConcurrentTransactions=4096

    [ndb_mgmd]
    NodeId=1
    HostName=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster
    PortNumber=1186

    [ndbd]
    NodeId=2

    [ndbd]
    NodeId=3

    [mysqld]
    NodeId=4

    [mysqld]
EOF NodeId=5
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-configmap-v4.yaml
configmap/ndb-config created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete pod ndb-mgmd-0 -n paper5 --grace-period=0 --force
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
pod "ndb-mgmd-0" force deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:35:41 [MgmtSrvr] INFO     -- The default config directory '/usr/mysql-cluster' does not exist. Trying to create it...
2026-04-17 19:35:41 [MgmtSrvr] INFO     -- Sucessfully created config directory
2026-04-17 19:35:41 [MgmtSrvr] ERROR    -- at line 16: Mixing of localhost (default for [NDBD]HostName) with other hostname(ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local) is illegal
2026-04-17 19:35:41 [MgmtSrvr] ERROR    -- at line 16: Could not store previous section of configuration file.
2026-04-17 19:35:41 [MgmtSrvr] ERROR    -- Could not load configuration from '/etc/mysql-cluster/config.ini'
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete configmap ndb-config -n paper5
configmap "ndb-config" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-configmap-v5.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=512M
    MaxNoOfConcurrentOperations=100000
    MaxNoOfConcurrentTransactions=4096

    [ndb_mgmd]
    NodeId=1
    HostName=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster
    PortNumber=1186

    [ndbd]
    NodeId=2
    HostName=ndb-data-0.ndb-data.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

    [ndbd]
    NodeId=3
    HostName=ndb-data-1.ndb-data.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

kubectl apply -f /tmp/ndb-configmap-v5.yaml
configmap/ndb-config created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-mgmd -n paper5
statefulset.apps "ndb-mgmd" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-mgmd-v2.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-mgmd
  namespace: paper5
spec:
  serviceName: ndb-mgmd
  replicas: 1
  selector:
    matchLabels:
      app: ndb-mgmd
  template:
    metadata:
      labels:
        app: ndb-mgmd
    spec:
      containers:
      - name: ndb-mgmd
        image: mysql/mysql-cluster:8.0
        command:
        - ndb_mgmd
        - --config-file=/etc/mysql-cluster/config.ini
        - --nodaemon
        - --ndb-nodeid=1
        - --config-cache=false
        ports:
        - containerPort: 1186
        volumeMounts:
        - name: ndb-config
kubectl apply -f /tmp/ndb-mgmd-v2.yamluster
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:38:06 [MgmtSrvr] INFO     -- Skipping check of config directory since config cache is disabled.
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
2026-04-17 19:38:07 [MgmtSrvr] ERROR    -- Could not resolve hostname [node 2]: ndb-data-0.ndb-data.paper5.svc.cluster.local
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:38:06 [MgmtSrvr] INFO     -- Skipping check of config directory since config cache is disabled.
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
2026-04-17 19:38:07 [MgmtSrvr] ERROR    -- Could not resolve hostname [node 2]: ndb-data-0.ndb-data.paper5.svc.cluster.local
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-data.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-data
  namespace: paper5
spec:
  serviceName: ndb-data
  replicas: 2
  selector:
    matchLabels:
      app: ndb-data
  template:
    metadata:
      labels:
        app: ndb-data
    spec:
      containers:
      - name: ndb-data
        image: mysql/mysql-cluster:8.0
        command:
        - ndbd
        - --ndb-connectstring=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
        - --nodaemon
        - --ndb-nodeid=0
        resources:
          requests:
            memory: "768Mi"
            cpu: "250m"
          limits:
kubectl apply -f /tmp/ndb-data.yaml]cluster
statefulset.apps/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS              RESTARTS      AGE
ndb-data-0   0/1     ContainerCreating   0             9s
ndb-mgmd-0   0/1     CrashLoopBackOff    3 (37s ago)   87s
ndb-mgmd-0   1/1     Running             4 (43s ago)   93s
ndb-mgmd-0   0/1     Error               4 (44s ago)   94s
ndb-mgmd-0   0/1     CrashLoopBackOff    4 (14s ago)   107s
ndb-mgmd-0   1/1     Running             5 (82s ago)   2m55s
ndb-mgmd-0   0/1     Error               5 (83s ago)   2m56s
ndb-mgmd-0   0/1     CrashLoopBackOff    5 (14s ago)   3m9s
^C^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS              RESTARTS      AGE
ndb-data-0   0/1     ContainerCreating   0             3m3s
ndb-mgmd-0   0/1     CrashLoopBackOff    5 (86s ago)   4m21s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS              RESTARTS       AGE
ndb-data-0   0/1     ContainerCreating   0              3m17s
ndb-mgmd-0   0/1     CrashLoopBackOff    5 (100s ago)   4m35s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -l app=ndb-data
NAME         READY   STATUS              RESTARTS   AGE
ndb-data-0   0/1     ContainerCreating   0          3m38s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete pod ndb-mgmd-0 -n paper5 --grace-period=0 --force
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
pod "ndb-mgmd-0" force deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS              RESTARTS      AGE
ndb-data-0   0/1     ContainerCreating   0             4m51s
ndb-mgmd-0   0/1     CrashLoopBackOff    2 (25s ago)   44s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:44:02 [MgmtSrvr] INFO     -- Skipping check of config directory since config cache is disabled.
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
2026-04-17 19:44:02 [MgmtSrvr] ERROR    -- Could not resolve hostname [node 2]: ndb-data-0.ndb-data.paper5.svc.cluster.local
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS              RESTARTS      AGE
ndb-data-0   0/1     CrashLoopBackOff    2 (13s ago)   5m24s
ndb-data-1   0/1     ContainerCreating   0             30s
ndb-mgmd-0   0/1     CrashLoopBackOff    3 (25s ago)   77s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 19:44:02 [MgmtSrvr] INFO     -- Skipping check of config directory since config cache is disabled.
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
2026-04-17 19:44:02 [MgmtSrvr] ERROR    -- Could not resolve hostname [node 2]: ndb-data-0.ndb-data.paper5.svc.cluster.local
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-mgmd ndb-data -n paper5 --grace-period=0 --force
kubectl delete pvc --all -n paper5
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
statefulset.apps "ndb-mgmd" force deleted
statefulset.apps "ndb-data" force deleted
persistentvolumeclaim "data-storage-ndb-data-0" deleted
persistentvolumeclaim "data-storage-ndb-data-1" deleted
persistentvolumeclaim "mgmd-data-ndb-mgmd-0" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-mgmd-v3.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-mgmd
  namespace: paper5
spec:
  serviceName: ndb-mgmd
  replicas: 1
  selector:
    matchLabels:
      app: ndb-mgmd
  template:
    metadata:
      labels:
        app: ndb-mgmd
    spec:
      initContainers:
      - name: wait-dns
        image: busybox
        command:
        - sh
        - -c
        - |
          echo "Waiting for ndb-data DNS..."
          until nslookup ndb-data-0.ndb-data.paper5.svc.cluster.local; do
            echo "ndb-data-0 not ready, waiting 5s..."
            sleep 5
          done
          until nslookup ndb-data-1.ndb-data.paper5.svc.cluster.local; do
kubectl apply -f /tmp/ndb-mgmd-v3.yamlusterconfig.ini"
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-data-v2.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-data
  namespace: paper5
spec:
  serviceName: ndb-data
  replicas: 2
  selector:
    matchLabels:
      app: ndb-data
  template:
    metadata:
      labels:
        app: ndb-data
    spec:
      initContainers:
      - name: wait-mgmd
        image: busybox
        command:
        - sh
        - -c
        - |
          echo "Waiting for mgmd DNS..."
          until nslookup ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local; do
            echo "mgmd not ready, waiting 5s..."
            sleep 5
          done
          echo "mgmd DNS ready"
kubectl apply -f /tmp/ndb-data-v2.yamlusterb-mgmd.paper5.svc.cluster.local:1186
statefulset.apps/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS     RESTARTS   AGE
ndb-data-0   0/1     Init:0/1   0          11s
ndb-mgmd-0   0/1     Init:0/1   0          26s
ndb-data-0   0/1     Init:0/1   0          15s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS     RESTARTS   AGE
ndb-data-0   0/1     Init:0/1   0          5m48s
ndb-mgmd-0   0/1     Init:0/1   0          6m3s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-mgmd ndb-data -n paper5 --grace-period=0 --forcece
kubectl delete pvc --all -n paper5
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
statefulset.apps "ndb-mgmd" force deleted
statefulset.apps "ndb-data" force deleted
persistentvolumeclaim "data-storage-ndb-data-0" deleted
persistentvolumeclaim "mgmd-data-ndb-mgmd-0" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-data.yaml
statefulset.apps/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -l app=ndb-data
NAME         READY   STATUS   RESTARTS      AGE
ndb-data-0   0/1     Error    2 (19s ago)   27s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -l app=ndb-data
NAME         READY   STATUS             RESTARTS      AGE
ndb-data-0   0/1     CrashLoopBackOff   2 (23s ago)   44s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-mgmd-v3.yaml
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS     RESTARTS      AGE
ndb-data-0   0/1     Error      3 (41s ago)   62s
ndb-mgmd-0   0/1     Init:0/1   0             12s
ndb-data-0   0/1     CrashLoopBackOff   3 (12s ago)   64s
ndb-mgmd-0   0/1     Init:0/1           0             18s
ndb-data-0   1/1     Running            4 (41s ago)   93s
ndb-data-1   0/1     Pending            0             0s
ndb-data-0   0/1     Error              4 (42s ago)   94s
ndb-data-1   0/1     Pending            0             5s
ndb-data-1   0/1     ContainerCreating   0             5s
ndb-data-1   1/1     Running             0             6s
ndb-data-1   0/1     Error               0             7s
ndb-data-1   0/1     Error               1 (3s ago)    9s
ndb-data-0   0/1     CrashLoopBackOff    4 (16s ago)   109s
ndb-data-1   0/1     CrashLoopBackOff    1 (15s ago)   24s
ndb-data-1   0/1     Error               2 (17s ago)   26s
ndb-data-1   0/1     CrashLoopBackOff    2 (14s ago)   39s
ndb-data-1   0/1     Error               3 (26s ago)   51s
ndb-data-1   0/1     CrashLoopBackOff    3 (14s ago)   64s
ndb-data-0   0/1     Error               5 (82s ago)   2m55s
ndb-data-1   0/1     Error               4 (42s ago)   92s
ndb-data-0   0/1     CrashLoopBackOff    5 (15s ago)   3m10s
ndb-data-1   0/1     CrashLoopBackOff    4 (14s ago)   106s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS             RESTARTS      AGE
ndb-data-0   0/1     CrashLoopBackOff   5 (57s ago)   3m52s
ndb-data-1   0/1     CrashLoopBackOff   4 (47s ago)   2m19s
ndb-mgmd-0   0/1     Init:0/1           0             3m2s
ndb-data-1   1/1     Running            5 (86s ago)   2m58s
ndb-data-1   0/1     Error              5 (86s ago)   2m58s
ndb-data-1   0/1     CrashLoopBackOff   5 (16s ago)   3m14s
ndb-data-0   0/1     Error              6 (2m48s ago)   5m43s
ndb-data-0   0/1     CrashLoopBackOff   6 (14s ago)     5m57s
ndb-data-1   1/1     Running            6 (2m50s ago)   5m48s
ndb-data-1   0/1     Error              6 (2m51s ago)   5m49s
ndb-data-1   0/1     CrashLoopBackOff   6 (14s ago)     6m1s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5
NAME         READY   STATUS             RESTARTS        AGE
ndb-data-0   0/1     CrashLoopBackOff   6 (2m44s ago)   8m27s
ndb-data-1   0/1     CrashLoopBackOff   6 (67s ago)     6m54s
ndb-mgmd-0   0/1     Init:0/1           0               7m37s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5 -c wait-dns
Waiting for ndb-data DNS...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
Server:         10.96.0.10
Address:        10.96.0.10:53

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

** server can't find ndb-data-0.ndb-data.paper5.svc.cluster.local: NXDOMAIN

ndb-data-0 not ready, waiting 5s...
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-mgmd ndb-data -n paper5 --grace-period=0 --force
kubectl delete service ndb-mgmd ndb-data -n paper5
kubectl delete pvc --all -n paper5
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
statefulset.apps "ndb-mgmd" force deleted
statefulset.apps "ndb-data" force deleted
service "ndb-mgmd" deleted
service "ndb-data" deleted
persistentvolumeclaim "data-storage-ndb-data-0" deleted
persistentvolumeclaim "data-storage-ndb-data-1" deleted
persistentvolumeclaim "mgmd-data-ndb-mgmd-0" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-services.yaml
apiVersion: v1
kind: Service
metadata:
  name: ndb-mgmd
  namespace: paper5
spec:
  selector:
    app: ndb-mgmd
  clusterIP: None
  publishNotReadyAddresses: true
  ports:
  - port: 1186
    name: mgmd
---
apiVersion: v1
kind: Service
metadata:
  name: ndb-data
  namespace: paper5
spec:
  selector:
    app: ndb-data
  clusterIP: None
  publishNotReadyAddresses: true
  ports:
  - port: 2202
    name: ndb
EOF
kubectl apply -f /tmp/ndb-services.yaml
service/ndb-mgmd created
service/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-data.yaml
statefulset.apps/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl apply -f /tmp/ndb-mgmd-v3.yaml
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS             RESTARTS      AGE
ndb-data-0   0/1     CrashLoopBackOff   1 (13s ago)   22s
ndb-mgmd-0   0/1     Init:0/1           0             12s
ndb-data-0   0/1     Error              2 (17s ago)   26s
ndb-data-0   0/1     CrashLoopBackOff   2 (15s ago)   40s
ndb-data-0   1/1     Running            3 (28s ago)   53s
ndb-data-1   0/1     Pending            0             0s
ndb-data-1   0/1     Pending            0             4s
ndb-data-1   0/1     ContainerCreating   0             4s
ndb-data-1   1/1     Running             0             7s
ndb-mgmd-0   0/1     PodInitializing     0             64s
ndb-mgmd-0   1/1     Running             0             65s
ndb-mgmd-0   0/1     Error               0             66s
ndb-mgmd-0   1/1     Running             1 (1s ago)    67s
ndb-data-0   0/1     Error               3 (55s ago)   80s
ndb-data-0   0/1     CrashLoopBackOff    3 (16s ago)   94s
ndb-data-0   1/1     Running             4 (46s ago)   2m4s
ndb-data-1   0/1     OOMKilled           0             103s
ndb-data-1   1/1     Running             1 (3s ago)    105s
ndb-data-0   0/1     OOMKilled           4 (83s ago)   2m41s
ndb-data-1   0/1     OOMKilled           1 (11s ago)   113s
ndb-data-0   0/1     CrashLoopBackOff    4 (15s ago)   2m56s
ndb-data-1   0/1     CrashLoopBackOff    1 (13s ago)   2m6s
ndb-data-1   1/1     Running             2 (15s ago)   2m8s
ndb-data-1   0/1     OOMKilled           2             2m16s
ndb-data-1   0/1     CrashLoopBackOff    2 (16s ago)   2m31s
ndb-data-1   1/1     Running             3 (30s ago)   2m45s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS             RESTARTS        AGE
ndb-data-0   0/1     CrashLoopBackOff   4 (67s ago)     3m48s
ndb-data-1   0/1     OOMKilled          3 (40s ago)     2m55s
ndb-mgmd-0   1/1     Running            1 (2m32s ago)   3m38s
ndb-data-1   0/1     CrashLoopBackOff   3 (13s ago)     3m7s
ndb-data-0   1/1     Running            5 (83s ago)     4m4s
ndb-data-0   0/1     OOMKilled          5 (90s ago)     4m11s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mgmd-0 -n paper5 --previous
Defaulted container "ndb-mgmd" out of: ndb-mgmd, wait-dns (init)
MySQL Cluster Management Server mysql-8.0.32 ndb-8.0.32
2026-04-17 20:13:09 [MgmtSrvr] INFO     -- Skipping check of config directory since config cache is disabled.
WARNING: --ndb-connectstring is ignored when mgmd is started with -f or config-file.
2026-04-17 20:13:10 [MgmtSrvr] ERROR    -- Could not resolve hostname [node 3]: ndb-data-1.ndb-data.paper5.svc.cluster.local
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-data-0 -n paper5 --previous
2026-04-17 20:15:57 [ndbd] INFO     -- Angel connected to 'ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186'
2026-04-17 20:15:58 [ndbd] INFO     -- Angel allocated nodeid: 2
2026-04-17 20:15:58 [ndbd] INFO     -- Angel pid: 1 started child: 10
2026-04-17 20:15:58 [ndbd] INFO     -- Normal start of data node using checkpoint and log info if existing
2026-04-17 20:15:58 [ndbd] INFO     -- Configuration fetched from 'ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186', generation: 0
2026-04-17 20:15:58 [ndbd] INFO     -- Changing directory to '/var/lib/mysql-cluster'
2026-04-17 20:15:58 [ndbd] INFO     -- SchedulerSpinTimer = 0
2026-04-17 20:15:58 [ndbd] INFO     -- AutomaticThreadConfig = 0, NumCPUs = 0
2026-04-17 20:15:58 [ndbd] INFO     -- MaxNoOfTriggers set to 1400
2026-04-17 20:15:58 [ndbd] INFO     -- NDBMT: non-mt
2026-04-17 20:15:58 [ndbd] INFO     -- NDB Cluster -- DB node 2
2026-04-17 20:15:58 [ndbd] INFO     -- mysql-8.0.32 ndb-8.0.32 --
2026-04-17 20:15:58 [ndbd] INFO     -- Memory Allocation for global memory pools Starting
2026-04-17 20:15:58 [ndbd] INFO     -- numa_set_interleave_mask(numa_all_nodes) : no numa support
2026-04-17 20:15:58 [ndbd] INFO     -- SharedGlobalMemory set to 128 MB
2026-04-17 20:15:58 [ndbd] INFO     -- DataMemory set to 512 MB
2026-04-17 20:15:58 [ndbd] INFO     -- RedoLogBuffer uses 132 MB
2026-04-17 20:15:58 [ndbd] INFO     -- DiskPageBuffer uses 70 MB
2026-04-17 20:15:58 [ndbd] INFO     -- SchemaTransactionMemory uses 2 MB
2026-04-17 20:15:58 [ndbd] INFO     -- TransactionMemory calculated to 225 MB
2026-04-17 20:15:58 [ndbd] INFO     -- Reserved part of TransactionMemory is 69 MB
2026-04-17 20:15:58 [ndbd] INFO     -- No Undo log buffer used, will be allocated from TransactionMemory if later defined by command
2026-04-17 20:15:58 [ndbd] INFO     -- TransactionMemory can expand and use SharedGlobalMemory if required
2026-04-17 20:15:58 [ndbd] INFO     -- QueryMemory can use memory from SharedGlobalMemory until 90% used
2026-04-17 20:15:58 [ndbd] INFO     -- Ndbd_mem_manager::init(1) min: 941Mb initial: 1070Mb
2026-04-17 20:15:58 [ndbd] INFO     -- Touch Memory Starting, 4224 pages, page size = 32768
2026-04-17 20:15:59 [ndbd] INFO     -- Touch Memory Completed
2026-04-17 20:15:59 [ndbd] INFO     -- Adding 132Mb to ZONE_19 (1, 4223)
2026-04-17 20:15:59 [ndbd] INFO     -- Memory Allocation for global memory pools Completed
2026-04-17 20:15:59 [ndbd] INFO     -- Started thread, index = 0, id = 11, type = NdbfsThread
2026-04-17 20:15:59 [ndbd] INFO     -- Loading blocks for data node run-time environment
2026-04-17 20:15:59 [ndbd] INFO     -- Starting Sending and Receiving services
2026-04-17 20:15:59 [ndbd] INFO     -- Started thread, index = 1, id = 21, type = SocketClientThread
2026-04-17 20:15:59 [ndbd] INFO     -- Started thread, index = 2, id = 12, type = WatchDogThread
2026-04-17 20:15:59 [ndbd] INFO     -- Started thread, index = 3, id = 22, type = SocketServerThread
2026-04-17 20:15:59 [ndbd] INFO     -- Starting the data node run-time environment
2026-04-17 20:15:59 [ndbd] INFO     -- First START_ORD executed to connect MGM servers
2026-04-17 20:15:59 [ndbd] INFO     -- Received second START_ORD as part of normal start
2026-04-17 20:15:59 [ndbd] INFO     -- Disconnect all non-MGM servers
2026-04-17 20:15:59 [ndbd] INFO     -- Start excuting the start phases
2026-04-17 20:15:59 [ndbd] INFO     -- Sending READ_CONFIG_REQ to index = 0, name = CMVMI
2026-04-17 20:15:59 [ndbd] INFO     -- Start initiated (mysql-8.0.32 ndb-8.0.32)
2026-04-17 20:15:59 [ndbd] INFO     -- Started thread, index = 5, id = 23, type = NdbfsThread
2026-04-17 20:15:59 [ndbd] INFO     -- Touch Memory Starting, 30018 pages, page size = 32768
2026-04-17 20:16:00 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 200 (ms), exec_time 35 us, sys_time 141 us
2026-04-17 20:16:01 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 168 (ms), exec_time 12 us, sys_time 49 us
2026-04-17 20:16:01 [ndbd] WARNING  -- Ndb kernel thread 0 is stuck in: Polling for Receive elapsed=200
2026-04-17 20:16:01 [ndbd] INFO     -- Watchdog: User time: 30  System time: 143
2026-04-17 20:16:01 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 211 (ms), exec_time 146 us, sys_time 585 us
2026-04-17 20:16:01 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 188 (ms), exec_time 186 us, sys_time 741 us
2026-04-17 20:16:02 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 199 (ms), exec_time 0 us, sys_time 626 us
2026-04-17 20:16:02 [ndbd] WARNING  -- Ndb kernel thread 0 is stuck in: Polling for Receive elapsed=100
2026-04-17 20:16:02 [ndbd] INFO     -- Watchdog: User time: 37  System time: 185
2026-04-17 20:16:02 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 200 (ms), exec_time 0 us, sys_time 347 us
2026-04-17 20:16:02 [ndbd] WARNING  -- Ndb kernel thread 0 is stuck in: Polling for Receive elapsed=100
2026-04-17 20:16:02 [ndbd] INFO     -- Watchdog: User time: 41  System time: 192
2026-04-17 20:16:03 [ndbd] WARNING  -- Ndb kernel thread 0 is stuck in: Performing Send elapsed=100
2026-04-17 20:16:03 [ndbd] INFO     -- Watchdog: User time: 44  System time: 208
2026-04-17 20:16:03 [ndbd] WARNING  -- Ndb kernel thread 0 is stuck in: Performing Send elapsed=203
2026-04-17 20:16:03 [ndbd] INFO     -- Watchdog: User time: 45  System time: 213
2026-04-17 20:16:03 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 400 (ms), exec_time 2369 us, sys_time 13598 us
2026-04-17 20:16:05 [ndbd] INFO     -- Child process terminated by signal 9
2026-04-17 20:16:05 [ndbd] ALERT    -- Node 2: Forced node shutdown completed. Occurred during startphase 0. Initiated by signal 9.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete configmap ndb-config -n paper5
configmap "ndb-config" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-configmap-v6.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=128M
    SharedGlobalMemory=32M
    RedoBuffer=32M
    MaxNoOfConcurrentOperations=10000
    MaxNoOfConcurrentTransactions=1024

    [ndb_mgmd]
    NodeId=1
    HostName=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster
    PortNumber=1186

    [ndbd]
    NodeId=2
    HostName=ndb-data-0.ndb-data.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

    [ndbd]
    NodeId=3
    HostName=ndb-data-1.ndb-data.paper5.svc.cluster.local
kubectl apply -f /tmp/ndb-configmap-v6.yaml
configmap/ndb-config created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-data ndb-mgmd -n paper5 --grace-period=0 --force
kubectl delete pvc --all -n paper5
sleep 10
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
statefulset.apps "ndb-data" force deleted
statefulset.apps "ndb-mgmd" force deleted
persistentvolumeclaim "data-storage-ndb-data-0" deleted
persistentvolumeclaim "data-storage-ndb-data-1" deleted
persistentvolumeclaim "mgmd-data-ndb-mgmd-0" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-data-v3.yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-data
  namespace: paper5
spec:
  serviceName: ndb-data
  replicas: 2
  selector:
    matchLabels:
      app: ndb-data
  template:
    metadata:
      labels:
        app: ndb-data
    spec:
      containers:
      - name: ndb-data
        image: mysql/mysql-cluster:8.0
        command:
        - ndbd
        - --ndb-connectstring=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
        - --nodaemon
        - --ndb-nodeid=0
        resources:
          requests:
            memory: "400Mi"
            cpu: "250m"
          limits:
kubectl apply -f /tmp/ndb-data-v3.yaml
statefulset.apps/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ sleep 15 && kubectl apply -f /tmp/ndb-mgmd-v3.yaml
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS             RESTARTS      AGE
ndb-data-0   1/1     Running            3 (31s ago)   54s
ndb-data-1   0/1     CrashLoopBackOff   2 (23s ago)   47s
ndb-mgmd-0   1/1     Running            0             26s
ndb-data-0   0/1     OOMKilled          3 (33s ago)   56s
ndb-data-1   1/1     Running            3 (31s ago)   55s
ndb-data-1   0/1     OOMKilled          3 (36s ago)   60s
ndb-data-0   0/1     CrashLoopBackOff   3 (13s ago)   68s
ndb-data-1   0/1     CrashLoopBackOff   3 (12s ago)   71s
ndb-data-0   1/1     Running            4 (55s ago)   110s
ndb-data-0   0/1     OOMKilled          4 (61s ago)   116s
ndb-data-1   1/1     Running            4 (52s ago)   111s
ndb-data-1   0/1     OOMKilled          4 (57s ago)   116s
ndb-data-0   0/1     CrashLoopBackOff   4 (12s ago)   2m7s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
The connection to the server 127.0.0.1:52973 was refused - did you specify the right host or port?
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/kind-ndb.yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
name: iaha-ndb
nodes:
- role: control-plane
- role: worker
  kubeadmConfigPatches:
  - |
    kind: JoinConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        system-reserved: memory=512Mi
- role: worker
  kubeadmConfigPatches:
  - |
    kind: JoinConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        system-reserved: memory=512Mi
- role: worker
  kubeadmConfigPatches:
  - |
    kind: JoinConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        system-reserved: memory=512Mi
EOF
kind create cluster --config /tmp/kind-ndb.yaml
Command 'kind' not found, did you mean:
  command 'kfind' from snap kfind (25.08.0)
  command 'find' from deb findutils (4.9.0-5)
  command 'kfind' from deb kfind (4:23.08.4-0ubuntu1)
  command 'king' from deb king (2.24+dfsg2-2)
See 'snap info <snapname>' for additional versions.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ # Installer kind
curl -Lo /usr/local/bin/kind https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64
chmod +x /usr/local/bin/kind
kind version
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    97  100    97    0     0     53      0  0:00:01  0:00:01 --:--:--    53
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
Warning: Failed to open the file /usr/local/bin/kind: Permission denied
  0 6304k    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
curl: (23) Failure writing output to destination
chmod: cannot access '/usr/local/bin/kind': No such file or directory
Command 'kind' not found, did you mean:
  command 'kfind' from snap kfind (25.08.0)
  command 'find' from deb findutils (4.9.0-5)
  command 'king' from deb king (2.24+dfsg2-2)
  command 'kfind' from deb kfind (4:23.08.4-0ubuntu1)
See 'snap info <snapname>' for additional versions.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ # Vérifier kubectl (probablement encore là)
kubectl version --client --short 2>/dev/null || \
curl -Lo /usr/local/bin/kubectl \
  "https://dl.k8s.io/release/v1.27.3/bin/linux/amd64/kubectl" && \
chmod +x /usr/local/bin/kubectl
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0Warning: Failed to open the file /usr/local/bin/kubectl: Read-only file system
  0 46.9M    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (23) Failure writing output to destination
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kind version && kubectl version --client --short
Command 'kind' not found, did you mean:
  command 'kfind' from snap kfind (25.08.0)
  command 'find' from deb findutils (4.9.0-5)
  command 'kfind' from deb kfind (4:23.08.4-0ubuntu1)
  command 'king' from deb king (2.24+dfsg2-2)
See 'snap info <snapname>' for additional versions.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ sudo curl -Lo /usr/local/bin/kind https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64
sudo chmod +x /usr/local/bin/kind
kind version
[sudo] password for emino:
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100    97  100    97    0     0    212      0 --:--:-- --:--:-- --:--:--   212
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 6304k  100 6304k    0     0   767k      0  0:00:08  0:00:08 --:--:--  965k
kind v0.20.0 go1.20.4 linux/amd64
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl version --client --short 2>/dev/null || echo "kubectl manquant"
kubectl manquant
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ sudo curl -Lo /usr/local/bin/kubectl \
  "https://dl.k8s.io/release/v1.27.3/bin/linux/amd64/kubectl"
sudo chmod +x /usr/local/bin/kubectl
kubectl version --client --short
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0Warning: Failed to open the file /usr/local/bin/kubectl: Read-only file system
  0 46.9M    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (23) Failure writing output to destination
chmod: changing permissions of '/usr/local/bin/kubectl': Read-only file system
error: unknown flag: --short
See 'kubectl version --help' for usage.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ curl -Lo ~/kubectl \
  "https://dl.k8s.io/release/v1.27.3/bin/linux/amd64/kubectl"
chmod +x ~/kubectl
sudo mv ~/kubectl /usr/bin/kubectl
kubectl version --client
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 46.9M  100 46.9M    0     0   462k      0  0:01:44  0:01:44 --:--:--  721k
Client Version: v1.32.2
Kustomize Version: v5.5.0
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ docker ps | head -3
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/kind-ndb.yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
name: iaha-ndb
nodes:
- role: control-plane
- role: worker
- role: worker
- role: worker
EOF
kind create cluster --config /tmp/kind-ndb.yaml
Creating cluster "iaha-ndb" ...
 ✓ Ensuring node image (kindest/node:v1.27.3) 🖼
 ✓ Preparing nodes 📦 📦 📦 📦
 ✓ Writing configuration 📜
 ✓ Starting control-plane 🕹️
 ✓ Installing CNI 🔌
 ✓ Installing StorageClass 💾
 ✓ Joining worker nodes 🚜
Set kubectl context to "kind-iaha-ndb"
You can now use your cluster with:

kubectl cluster-info --context kind-iaha-ndb

Have a question, bug, or feature request? Let us know! https://kind.sigs.k8s.io/#community 🙂
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get nodes
NAME                     STATUS   ROLES           AGE   VERSION
iaha-ndb-control-plane   Ready    control-plane   89s   v1.27.3
iaha-ndb-worker          Ready    <none>          61s   v1.27.3
iaha-ndb-worker2         Ready    <none>          61s   v1.27.3
iaha-ndb-worker3         Ready    <none>          62s   v1.27.3
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ free -h
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       2.3Gi       125Mi        40Mi       5.5Gi       5.4Gi
Swap:          2.0Gi        85Mi       1.9Gi
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl create namespace paper5
namespace/paper5 created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > /tmp/ndb-full.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: ndb-config
  namespace: paper5
data:
  config.ini: |
    [ndbd default]
    NoOfReplicas=2
    DataMemory=64M
    SharedGlobalMemory=16M
    DiskPageBufferMemory=8M
    RedoBuffer=8M
    MaxNoOfConcurrentOperations=1000
    MaxNoOfConcurrentTransactions=256
    MaxNoOfAttributes=100
    MaxNoOfTables=20

    [ndb_mgmd]
    NodeId=1
    HostName=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster
    PortNumber=1186

    [ndbd]
    NodeId=2
    HostName=ndb-data-0.ndb-data.paper5.svc.cluster.local
    DataDir=/var/lib/mysql-cluster

kubectl apply -f /tmp/ndb-full.yaml]clusterconfig.inivc.cluster.local; dol:1186
configmap/ndb-config created
service/ndb-mgmd created
service/ndb-data created
statefulset.apps/ndb-data created
statefulset.apps/ndb-mgmd created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS              RESTARTS   AGE
ndb-data-0   0/1     ContainerCreating   0          11s
ndb-mgmd-0   0/1     Init:0/1            0          11s
ndb-mgmd-0   0/1     Init:0/1            0          58s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS              RESTARTS   AGE
ndb-data-0   0/1     ContainerCreating   0          5m26s
ndb-mgmd-0   0/1     Init:0/1            0          5m26s
ndb-data-0   0/1     ErrImagePull        0          12m
ndb-data-0   0/1     ImagePullBackOff    0          12m
ndb-data-0   0/1     ErrImagePull        0          14m
ndb-data-0   0/1     ImagePullBackOff    0          14m
ndb-data-0   0/1     ErrImagePull        0          14m
ndb-data-0   0/1     ImagePullBackOff    0          14m
ndb-data-0   0/1     ErrImagePull        0          15m
ndb-data-0   0/1     ImagePullBackOff    0          15m
ndb-data-0   0/1     ErrImagePull        0          17m
ndb-data-0   0/1     ImagePullBackOff    0          17m
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ docker pull mysql/mysql-cluster:8.0
8.0: Pulling from mysql/mysql-cluster
14512391bd1a: Download complete
f45794478ecf: Download complete
ed452d159ffe: Download complete
c1f303dd79fd: Downloading [=================>                                 ]  51.74MB/146MB
c2a8ac45ca01: Download complete
8d5d9330d269: Download complete
47477b9001f1: Download complete
8b09b2ba898a: Download complete
6a4a3ef82cdc: Downloading [=======================================>           ]  38.71MB/48.54MB
short read: expected 145965887 bytes but got 51735616: unexpected EOF
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ docker pull mysql/mysql-cluster:8.0
8.0: Pulling from mysql/mysql-cluster
14512391bd1a: Pull complete
c1f303dd79fd: Pull complete
f45794478ecf: Pull complete
8b09b2ba898a: Pull complete
8d5d9330d269: Pull complete
47477b9001f1: Pull complete
ed452d159ffe: Pull complete
c2a8ac45ca01: Pull complete
6a4a3ef82cdc: Pull complete
Digest: sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d
Status: Downloaded newer image for mysql/mysql-cluster:8.0
docker.io/mysql/mysql-cluster:8.0
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kind load docker-image mysql/mysql-cluster:8.0 --name iaha-ndb
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-worker2", loading...
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-worker3", loading...
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-control-plane", loading...
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-worker", loading...
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete pod ndb-data-0 -n paper5 --grace-period=0 --force
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
pod "ndb-data-0" force deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS    RESTARTS     AGE
ndb-data-0   1/1     Running   0            11s
ndb-data-1   1/1     Running   1 (4s ago)   3m17s
ndb-mgmd-0   1/1     Running   1 (9s ago)   39m
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mgmd-0 -- ndb_mgm -e "show"
Defaulted container "ndb-mgmd" out of: ndb-mgmd, wait-dns (init)
ERROR: Unable to connect with connect string: nodeid=0,192.168.0.2:1186
Retrying every 5 seconds. Attempts left: 11 10 9 8
 7 6 5 4 3 2 1
, failed.
command terminated with exit code 255
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mgmd-0 -- ndb_mgm \
  -c ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186 \
  -e "show"
Defaulted container "ndb-mgmd" out of: ndb-mgmd, wait-dns (init)
Connected to Management Server at: ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
Cluster Configuration
---------------------
[ndbd(NDB)]     2 node(s)
id=2    @10.244.3.4  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0, *)
id=3    @10.244.2.3  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0)

[ndb_mgmd(MGM)] 1 node(s)
id=1    @10.244.1.3  (mysql-8.0.32 ndb-8.0.32)

[mysqld(API)]   2 node(s)
id=4 (not connected, accepting connect from any host)
id=5 (not connected, accepting connect from any host)

emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME         READY   STATUS    RESTARTS        AGE
ndb-data-0   1/1     Running   0               7m38s
ndb-data-1   1/1     Running   1 (7m31s ago)   10m
ndb-mgmd-0   1/1     Running   1 (7m36s ago)   46m
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  name: ndb-mysql
  namespace: paper5
spec:
  selector:
    app: ndb-mysql
  ports:
  - port: 3306
    name: mysql
  type: ClusterIP
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-mysql
  namespace: paper5
spec:
  serviceName: ndb-mysql
  replicas: 1
  selector:
    matchLabels:
      app: ndb-mysql
  template:
    metadata:
      labels:
        app: ndb-mysql
    spec:
EOF       storage: 2GieadWriteOnce"]dbclustermgmd.paper5.svc.cluster.local:1186
service/ndb-mysql created
statefulset.apps/ndb-mysql created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kind load docker-image mysql/mysql-cluster:8.0 --name iaha-ndb
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-worker2", loading...
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-worker3", loading...
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-control-plane", loading...
Image: "mysql/mysql-cluster:8.0" with ID "sha256:dd36f6237384ea8e6aee9e386043f9205b5487b574a2580d59a955e4cae84f9d" not yet present on node "iaha-ndb-worker", loading...
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS        AGE
ndb-data-0    1/1     Running   0               10m
ndb-data-1    1/1     Running   1 (9m57s ago)   13m
ndb-mgmd-0    1/1     Running   1 (10m ago)     49m
ndb-mysql-0   0/1     Error     3 (31s ago)     62s
ndb-mysql-0   0/1     CrashLoopBackOff   3 (12s ago)     72s
ndb-mysql-0   1/1     Running            4 (49s ago)     109s
ndb-mysql-0   0/1     Error              4 (51s ago)     111s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mysql-0 -n paper5 --previous
unable to retrieve container logs for containerd://c1d37e5da229dc72aa528efbbae42be82b6b86dd9a56a43c4c76b1d55dd41498emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-mysql-0 -n paper5
2026-04-17T22:20:59.065936Z 0 [System] [MY-010116] [Server] /usr/sbin/mysqld (mysqld 8.0.32-cluster) starting as process 1
2026-04-17T22:20:59.141990Z 1 [ERROR] [MY-011011] [Server] Failed to find valid data directory.
2026-04-17T22:20:59.142401Z 0 [ERROR] [MY-010020] [Server] Data Dictionary initialization failed.
2026-04-17T22:20:59.142501Z 0 [ERROR] [MY-010119] [Server] Aborting
2026-04-17T22:20:59.144322Z 0 [System] [MY-010910] [Server] /usr/sbin/mysqld: Shutdown complete (mysqld 8.0.32-cluster)  MySQL Cluster Community Server - GPL.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-mysql -n paper5
kubectl delete pvc mysql-data-ndb-mysql-0 -n paper5
statefulset.apps "ndb-mysql" deleted
persistentvolumeclaim "mysql-data-ndb-mysql-0" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-mysql
  namespace: paper5
spec:
  serviceName: ndb-mysql
  replicas: 1
  selector:
    matchLabels:
      app: ndb-mysql
  template:
    metadata:
      labels:
        app: ndb-mysql
    spec:
      initContainers:
      - name: init-mysql
        image: mysql/mysql-cluster:8.0
        command:
        - bash
        - -c
        - |
          if [ ! -d "/var/lib/mysql/mysql" ]; then
            echo "Initializing MySQL data directory..."
            mysqld --initialize-insecure \
              --user=mysql \
              --datadir=/var/lib/mysql
            echo "Initialization complete"
EOF       storage: 2GieadWriteOnce"]dbclustermgmd.paper5.svc.cluster.local:1186
statefulset.apps/ndb-mysql created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS     RESTARTS      AGE
ndb-data-0    1/1     Running    0             16m
ndb-data-1    1/1     Running    1 (16m ago)   19m
ndb-mgmd-0    1/1     Running    1 (16m ago)   55m
ndb-mysql-0   0/1     Init:0/1   0             8s
ndb-mysql-0   0/1     PodInitializing   0             39s
ndb-mysql-0   1/1     Running           0             40s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   0             17m
ndb-data-1    1/1     Running   1 (16m ago)   20m
ndb-mgmd-0    1/1     Running   1 (17m ago)   56m
ndb-mysql-0   1/1     Running   0             50s
ndb-data-1    0/1     OOMKilled   1 (17m ago)   20m
ndb-data-1    1/1     Running     2 (2s ago)    20m
ndb-data-0    0/1     OOMKilled   0             17m
ndb-data-0    1/1     Running     1 (1s ago)    17m
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   1 (20s ago)   17m
ndb-data-1    1/1     Running   2 (22s ago)   20m
ndb-mgmd-0    1/1     Running   1 (17m ago)   56m
ndb-mysql-0   1/1     Running   0             96s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mgmd-0 -- ndb_mgm \ \
  -c ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186 \
  -e "show"
Defaulted container "ndb-mgmd" out of: ndb-mgmd, wait-dns (init)
Connected to Management Server at: ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
Cluster Configuration
---------------------
[ndbd(NDB)]     2 node(s)
id=2    @10.244.3.4  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0, *)
id=3    @10.244.2.3  (mysql-8.0.32 ndb-8.0.32, starting, Nodegroup: 0)

[ndb_mgmd(MGM)] 1 node(s)
id=1    @10.244.1.3  (mysql-8.0.32 ndb-8.0.32)

[mysqld(API)]   2 node(s)
id=4    @10.244.1.8  (mysql-8.0.32 ndb-8.0.32)
id=5 (not connected, accepting connect from any host)

emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mysql-0 -- mysql \
  -u root \
  -paper5root \
  -e "SHOW DATABASES;"
Defaulted container "ndb-mysql" out of: ndb-mysql, init-mysql (init)
mysql: [Warning] Using a password on the command line interface can be insecure.
ERROR 1045 (28000): Access denied for user 'root'@'localhost' (using password: YES)
command terminated with exit code 1
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS        AGE
ndb-data-0    1/1     Running   1 (3m51s ago)   21m
ndb-data-1    1/1     Running   2 (3m53s ago)   24m
ndb-mgmd-0    1/1     Running   1 (21m ago)     60m
ndb-mysql-0   1/1     Running   0               5m7s
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mysql-0 -- mysql \ \
  -u root \
  -paper5root \
  -e "SHOW DATABASES;"
Defaulted container "ndb-mysql" out of: ndb-mysql, init-mysql (init)
mysql: [Warning] Using a password on the command line interface can be insecure.
ERROR 1045 (28000): Access denied for user 'root'@'localhost' (using password: YES)
command terminated with exit code 1
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mysql-0 -- mysql \
  -u root \
  --skip-password \
  -e "SHOW DATABASES;"
Defaulted container "ndb-mysql" out of: ndb-mysql, init-mysql (init)
mysql: [Warning] Using a password on the command line interface can be insecure.
Database
information_schema
mysql
ndbinfo
performance_schema
sys
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mysql-0 -- mysql \
  -u root --skip-password \
  -e "
CREATE DATABASE IF NOT EXISTS benchmark;
USE benchmark;
CREATE TABLE IF NOT EXISTS test_writes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  payload VARCHAR(255) NOT NULL,
  ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=NDBCLUSTER;
INSERT INTO test_writes (payload) VALUES ('hello_datamemory');
SELECT * FROM test_writes;
"
Defaulted container "ndb-mysql" out of: ndb-mysql, init-mysql (init)
mysql: [Warning] Using a password on the command line interface can be insecure.
ERROR 1296 (HY000) at line 4: Got error 4009 'Cluster Failure' from NDBCLUSTER
command terminated with exit code 1
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mgmd-0 -- ndb_mgm \
  -c ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186 \
  -e "show"
Defaulted container "ndb-mgmd" out of: ndb-mgmd, wait-dns (init)
Connected to Management Server at: ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
Cluster Configuration
---------------------
[ndbd(NDB)]     2 node(s)
id=2    @10.244.3.4  (mysql-8.0.32 ndb-8.0.32, starting, Nodegroup: 0)
id=3 (not connected, accepting connect from ndb-data-1.ndb-data.paper5.svc.cluster.local)

[ndb_mgmd(MGM)] 1 node(s)
id=1    @10.244.1.3  (mysql-8.0.32 ndb-8.0.32)

[mysqld(API)]   2 node(s)
id=4 (not connected, accepting connect from any host)
id=5 (not connected, accepting connect from any host)

emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS        AGE
ndb-data-0    1/1     Running   2 (98s ago)     23m
ndb-data-1    1/1     Running   2 (6m18s ago)   26m
ndb-mgmd-0    1/1     Running   1 (23m ago)     62m
ndb-mysql-0   1/1     Running   0               7m32s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS        AGE
ndb-data-0    1/1     Running   2 (2m18s ago)   24m
ndb-data-1    1/1     Running   3 (26s ago)     27m
ndb-mgmd-0    1/1     Running   1 (24m ago)     63m
ndb-mysql-0   1/1     Running   0               8m12s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-data-0 -n paper5 --previous | tail -20
2026-04-17 22:31:51 [ndbd] INFO     -- President restarts arbitration thread [state=1]
2026-04-17 22:32:07 [ndbd] WARNING  -- Ndb kernel thread 0 is stuck in: Polling for Receive elapsed=100
2026-04-17 22:32:07 [ndbd] INFO     -- Watchdog: User time: 207  System time: 869
2026-04-17 22:32:07 [ndbd] INFO     -- timerHandlingLab, expected 10ms sleep, not scheduled for: 172 (ms), exec_time 0 us, sys_time 141 us
2026-04-17 22:32:14 [ndbd] INFO     -- findNeighbours from: 6066 old (left: 3 right: 3) new (65535 65535)
2026-04-17 22:32:14 [ndbd] INFO     -- Node 3 disconnected in state: 0
2026-04-17 22:32:14 [ndbd] ALERT    -- Arbitration check won - all node groups and more than 1/2 nodes left
2026-04-17 22:32:14 [ndbd] INFO     -- President restarts arbitration thread [state=1]
2026-04-17 22:32:14 [ndbd] INFO     -- NR Status: node=3,OLD=Initial state,NEW=Node failed, fail handling ongoing
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Started failure handling for node 3
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Starting take over of node 3
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Step NF_BLOCK_HANDLE completed, failure handling for node 3 waiting for NF_TAKEOVER, NF_CHECK_SCAN, NF_CHECK_TRANSACTION.
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: GCP completion 492/0 waiting for node failure handling (1) to complete. Seizing record for GCP.
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Step NF_CHECK_SCAN completed, failure handling for node 3 waiting for NF_TAKEOVER, NF_CHECK_TRANSACTION.
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Completed take over of failed node 3
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Step NF_TAKEOVER completed, failure handling for node 3 waiting for NF_CHECK_TRANSACTION.
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Completing GCP 492/0 on node failure takeover completion.
2026-04-17 22:32:14 [ndbd] INFO     -- DBTC 0: Step NF_CHECK_TRANSACTION completed, failure handling for node 3 complete.
2026-04-17 22:32:15 [ndbd] INFO     -- Child process terminated by signal 9
2026-04-17 22:32:15 [ndbd] ALERT    -- Node 2: Forced node shutdown completed. Occurred during startphase 0. Initiated by signal 9.
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl top pods -n paper5 2>/dev/null || \
kubectl exec -n paper5 ndb-data-0 -- cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable"
MemTotal:        8050908 kB
MemFree:          514316 kB
MemAvailable:    4493264 kB
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ free -h
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       3.1Gi       798Mi        35Mi       4.0Gi       4.6Gi
Swap:          2.0Gi       111Mi       1.9Gi
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl delete statefulset ndb-data -n paper5 --grace-period=0 --force
kubectl delete pvc data-storage-ndb-data-0 data-storage-ndb-data-1 -n paper5
sleep 10
Warning: Immediate deletion does not wait for confirmation that the running resource has been terminated. The resource may continue to run on the cluster indefinitely.
statefulset.apps "ndb-data" force deleted
persistentvolumeclaim "data-storage-ndb-data-0" deleted
persistentvolumeclaim "data-storage-ndb-data-1" deleted
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ndb-data
  namespace: paper5
spec:
  serviceName: ndb-data
  replicas: 2
  selector:
    matchLabels:
      app: ndb-data
  template:
    metadata:
      labels:
        app: ndb-data
    spec:
      containers:
      - name: ndb-data
        image: mysql/mysql-cluster:8.0
        command:
        - ndbd
        - --ndb-connectstring=ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
        - --nodaemon
        - --ndb-nodeid=0
        resources:
          requests:
            memory: "600Mi"
            cpu: "250m"
          limits:
EOF       storage: 1GieadWriteOnce"]cluster
statefulset.apps/ndb-data created
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   0             8s
ndb-data-1    0/1     Pending   0             0s
ndb-mgmd-0    1/1     Running   1 (28m ago)   67m
ndb-mysql-0   1/1     Running   0             11m
ndb-data-1    0/1     Pending   0             5s
ndb-data-1    0/1     ContainerCreating   0             5s
ndb-data-1    1/1     Running             0             7s
ndb-data-1    0/1     Error               0             10s
ndb-data-1    1/1     Running             1 (1s ago)    11s
^Cemino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   0             69s
ndb-data-1    1/1     Running   1 (51s ago)   61s
ndb-mgmd-0    1/1     Running   1 (29m ago)   68m
ndb-mysql-0   1/1     Running   0             12m
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mgmd-0 -- ndb_mgm \ \
  -c ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186 \
  -e "show"
Defaulted container "ndb-mgmd" out of: ndb-mgmd, wait-dns (init)
Connected to Management Server at: ndb-mgmd-0.ndb-mgmd.paper5.svc.cluster.local:1186
Cluster Configuration
---------------------
[ndbd(NDB)]     2 node(s)
id=2    @10.244.2.6  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0, *)
id=3    @10.244.3.7  (mysql-8.0.32 ndb-8.0.32, Nodegroup: 0)

[ndb_mgmd(MGM)] 1 node(s)
id=1    @10.244.1.3  (mysql-8.0.32 ndb-8.0.32)

[mysqld(API)]   2 node(s)
id=4    @10.244.1.8  (mysql-8.0.32 ndb-8.0.32)
id=5 (not connected, accepting connect from any host)

emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1                                         sleep 10
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl logs ndb-data-0 -n paper5 --previous | tail -20
Error from server (BadRequest): previous terminated container "ndb-data" in pod "ndb-data-0" not found
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl get pods -n paper5 -w
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   0             111s
ndb-data-1    1/1     Running   1 (93s ago)   103s
ndb-mgmd-0    1/1     Running   1 (29m ago)   68m
ndb-mysql-0   1/1     Running   0             13m
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl exec -n paper5 ndb-mysql-0 -- mysql \ \
  -u root --skip-password \
  -e "
CREATE DATABASE IF NOT EXISTS benchmark;
USE benchmark;
CREATE TABLE IF NOT EXISTS test_writes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  payload VARCHAR(255) NOT NULL,
  ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=NDBCLUSTER;
INSERT INTO test_writes (payload) VALUES ('hello_datamemory');
SELECT * FROM test_writes;
"
Defaulted container "ndb-mysql" out of: ndb-mysql, init-mysql (init)
mysql: [Warning] Using a password on the command line interface can be insecure.
id      payload ts
1       hello_datamemory        2026-04-17 22:43:54
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ mkdir -p ~/paper5-manifests
kubectl get all -n paper5 -o yaml > ~/paper5-manifests/paper5-full-state.yaml
kubectl get configmap ndb-config -n paper5 -o yaml > ~/paper5-manifests/ndb-config.yaml
echo "Sauvegarde terminée"
Sauvegarde terminée
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ python3 --version && pip3 --version
Python 3.12.3
pip 24.0 from /usr/lib/python3/dist-packages/pip (python 3.12)
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ pip3 install mysql-connector-python --break-system-packages 2>/dev/null || \
pip3 install mysql-connector-python
Defaulting to user installation because normal site-packages is not writeable
Collecting mysql-connector-python
  Downloading mysql_connector_python-9.6.0-cp312-cp312-manylinux_2_28_x86_64.whl.metadata (11 kB)
Downloading mysql_connector_python-9.6.0-cp312-cp312-manylinux_2_28_x86_64.whl (34.5 MB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 34.5/34.5 MB 361.3 kB/s eta 0:00:00
Installing collected packages: mysql-connector-python
Successfully installed mysql-connector-python-9.6.0
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ kubectl port-forward -n paper5 svc/ndb-mysql 3306:3306 &
[1] 3940
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ Forwarding from 127.0.0.1:3306 -> 3306
Forwarding from [::1]:3306 -> 3306
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ python3 -c "
import mysql.connector
conn = mysql.connector.connect(
    host='127.0.0.1',
    port=3306,
    user='root',
    password='',
    database='benchmark'
)
print('Connexion OK:', conn.is_connected())
conn.close()
"
Handling connection for 3306
Connexion OK: True
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cat <<'EOF' > ~/paper5-manifests/benchmark_latency_ndb.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark Latency NDB DataMemory
Reproduces exact Paper 4 protocol: 5000 writes, warmup 50
Measures mean, P95, P99, StdDev, CV
"""

import mysql.connector
import time
import statistics
import json
import csv
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 5000
N_WARMUP    = 50
PAYLOAD_LEN = 64
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
echo "Script créé"main__":miné ✓")s)ST}:{PORT}") %H:%M:%S')}") (payload,)
Script créé
emino@DESKTOP-09JN2ML:/mnt/c/Users/HP/Documents/DataMemory$ cd ~/paper5-manifests && python3 benchmark_latency_ndb.py
=======================================================
  Paper 5 — NDB DataMemory Latency Benchmark
  2026-04-17 23:54:25
=======================================================
Handling connection for 3306
Connected to NDB via 127.0.0.1:3306
Table bench_latency créée (ENGINE=NDBCLUSTER)
Warmup (50 writes)...
Benchmark (5000 writes)...
  500/5000 writes done...
  1000/5000 writes done...
  1500/5000 writes done...
  2000/5000 writes done...
  2500/5000 writes done...
  3000/5000 writes done...
  3500/5000 writes done...
  4000/5000 writes done...
  4500/5000 writes done...
  5000/5000 writes done...

=======================================================
  NDB DataMemory — Write Latency Results
=======================================================
  N writes   : 5000
  Mean       : 3.8173 ms
  StdDev     : 1.0365 ms
  CV         : 27.15 %
  P95        : 5.3175 ms
  P99        : 8.1938 ms
  Min        : 2.5387 ms
  Max        : 17.4542 ms
=======================================================

  Paper 4 reference (for comparison):
  ┌─────────────────┬──────────┬──────────┐
  │ System          │ Direct   │ Redis WB │
  ├─────────────────┼──────────┼──────────┤
  │ PostgreSQL      │  3.350ms │  0.759ms │
  │ MongoDB         │  0.563ms │  4.166ms │
  │ MySQL GR        │ 23.965ms │  5.392ms │
  │ CockroachDB     │ 25.644ms │  6.377ms │
  │ TiDB            │ 16.246ms │  5.553ms │
  │ NDB DataMemory  │  ???     │    ---   │
  └─────────────────┴──────────┴──────────┘
Raw data  → ndb_latency_raw_20260417_235445.csv
Stats     → ndb_latency_stats_20260417_235445.json

Benchmark terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$
emino@DESKTOP-09JN2ML:~/paper5-manifests$ # Vérifiez que tout est encore stable
kubectl get pods -n paper5
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   0             17m
ndb-data-1    1/1     Running   1 (17m ago)   17m
ndb-mgmd-0    1/1     Running   1 (45m ago)   84m
ndb-mysql-0   1/1     Running   0             29m
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_rto_ndb.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark RTO NDB DataMemory
Protocol: n=50 pod-deletion tests (same as Paper 4)
RTO = time from pod deletion to first successful write
"""

import mysql.connector
import subprocess
import time
import statistics
import json
import csv
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_TESTS     = 50
RECOVERY_INTERVAL = 8    # seconds between tests (same as Paper 4)
MAX_WAIT    = 60         # max seconds to wait for recovery
POD_NAME    = 'ndb-data-0'
NAMESPACE   = 'paper5'
# ────────────────────────────────────────────────────────

def connect():
echo "Script créé ✓"in__": terminé ✓")ements for statistics")t} timeouts")ow']},{stats['ci_high']}]│")
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_rto_ndb.py
=======================================================
  Paper 5 — NDB DataMemory RTO Benchmark
  Protocol: n=50 pod-deletion tests
  2026-04-17 23:56:53
=======================================================
Handling connection for 3306
Table bench_rto créée (ENGINE=NDBCLUSTER)

[01/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4608 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[02/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4751 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[03/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4746 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[04/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6338 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[05/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4477 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[06/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5226 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[07/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4592 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[08/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.3564 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[09/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.7308 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[10/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.3705 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[11/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4191 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[12/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4067 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[13/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4089 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[14/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4688 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[15/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4878 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[16/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.3996 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[17/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5031 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[18/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4332 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[19/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5613 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[20/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.3624 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[21/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.3982 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[22/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6378 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[23/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.9355 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[24/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5084 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[25/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4571 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[26/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6760 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[27/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6850 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[28/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5072 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[29/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.7205 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[30/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4490 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[31/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.3810 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[32/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 1.1269 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[33/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.7451 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[34/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6412 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[35/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6147 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[36/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5644 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[37/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4338 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[38/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4207 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[39/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5436 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[40/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4914 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[41/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4390 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[42/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.5142 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[43/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.8407 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[44/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.6662 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[45/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 1.0616 s ✓
    Waiting for ndb-data-0 to restart..... Ready ✓

[46/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.4429 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[47/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.8777 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[48/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.7144 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[49/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.8259 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

[50/50] Deleting ndb-data-0...
Handling connection for 3306
  RTO = 0.7226 s ✓
    Waiting for ndb-data-0 to restart.... Ready ✓

Completed: 50/50 valid, 0 timeouts

=======================================================
  NDB DataMemory — RTO Results (n=50)
=======================================================
  Mean       : 0.5685 s
  StdDev     : 0.1812 s
  CV         : 31.87 %
  95% CI     : [0.5225, 0.6204] s
  P95        : 0.9355 s
  Min        : 0.3564 s
  Max        : 1.1269 s
=======================================================

  Paper 4 reference (DB direct RTO):
  ┌─────────────────┬───────────┬──────────────┐
  │ System          │ Mean (s)  │ 95% CI       │
  ├─────────────────┼───────────┼──────────────┤
  │ PostgreSQL      │  11.269   │ [10.17,12.25]│
  │ MongoDB         │   2.918   │ [2.85, 2.98] │
  │ MySQL GR        │   6.355   │ [6.30, 6.41] │
  │ CockroachDB     │   2.553   │ [2.47, 2.62] │
  │ TiDB            │   3.206   │ [3.06, 3.35] │
  │ NDB DataMemory  │    0.569   │ [0.5225,0.6204]│
  └─────────────────┴───────────┴──────────────┘
Raw data → ndb_rto_raw_20260418_000550.csv
Stats    → ndb_rto_stats_20260418_000550.json

Benchmark RTO terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$
emino@DESKTOP-09JN2ML:~/paper5-manifests$ kubectl get pods -n paper5
NAME          READY   STATUS    RESTARTS       AGE
ndb-data-0    1/1     Running   2 (66m ago)    66m
ndb-data-1    1/1     Running   1 (93m ago)    93m
ndb-mgmd-0    1/1     Running   1 (121m ago)   160m
ndb-mysql-0   1/1     Running   0              105m
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_rpo_ndb.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory
Protocol: 500 writes at 100 writes/s, pod deletion at end
RPO = % of writes lost after failover (same as Paper 4)
"""

import mysql.connector
import subprocess
import time
import json
import csv
import threading
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 500
WRITE_RATE  = 100   # writes/s (same as Paper 4)
POD_NAME    = 'ndb-data-0'
NAMESPACE   = 'paper5'
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
echo "Script créé ✓"in__": terminé ✓") RPO tests")..")ion))}")tion")])> 0 else 0
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_rpo_ndb.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory
Protocol: 500 writes at 100 writes/s, pod deletion at end
RPO = % of writes lost after failover (same as Paper 4)
"""

import mysql.connector
import subprocess
import time
import json
import csv
import threading
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 500
WRITE_RATE  = 100   # writes/s (same as Paper 4)
POD_NAME    = 'ndb-data-0'
NAMESPACE   = 'paper5'
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
echo "Script créé ✓"in__": terminé ✓") RPO tests")..")ion))}")tion")])> 0 else 0
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_rpo_ndb.py
=======================================================
  Paper 5 — NDB DataMemory RPO Benchmark
  Protocol: 500 writes at 100/s, pod-deletion
  2026-04-18 01:13:43
=======================================================
Handling connection for 3306
Table bench_rpo créée (ENGINE=NDBCLUSTER)

[Test 1/3]
Handling connection for 3306
  Writing 500 records at 100/s...
  500 writes completed → deleting pod now...
  Pod ndb-data-0 deleted ✓
  Waiting for ndb-data-0 to restart... Ready ✓
Handling connection for 3306
  Written=500, Persisted=500, Lost=0, RPO=0.0%
Handling connection for 3306
  Waiting 10s before next test...

[Test 2/3]
Handling connection for 3306
  Writing 500 records at 100/s...
  500 writes completed → deleting pod now...
  Pod ndb-data-0 deleted ✓
  Waiting for ndb-data-0 to restart... Ready ✓
Handling connection for 3306
  Written=500, Persisted=500, Lost=0, RPO=0.0%
Handling connection for 3306
  Waiting 10s before next test...

[Test 3/3]
Handling connection for 3306
  Writing 500 records at 100/s...
  500 writes completed → deleting pod now...
  Pod ndb-data-0 deleted ✓
  Waiting for ndb-data-0 to restart... Ready ✓
Handling connection for 3306
  Written=500, Persisted=500, Lost=0, RPO=0.0%
Handling connection for 3306

Completed 3 RPO tests

=======================================================
  NDB DataMemory — RPO Results
=======================================================
  N tests    : 3
  Mean RPO   : 0.00 %
  Min RPO    : 0.00 %
  Max RPO    : 0.00 %
=======================================================

  Paper 4 reference (WB=100ms):
  ┌──────────────────────┬──────────┐
  │ System               │ RPO      │
  ├──────────────────────┼──────────┤
  │ PostgreSQL           │  24.4%   │
  │ MongoDB              │   2.4%   │
  │ MySQL GR             │  52.2%   │
  │ CockroachDB          │  40.2%   │
  │ Redis+PG+tmpfs       │   2.6%   │
  │ NDB DataMemory       │    0.0%   │
  └──────────────────────┴──────────┘
Raw data → ndb_rpo_raw_20260418_011446.csv
Stats    → ndb_rpo_stats_20260418_011446.json

Benchmark RPO terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_throughput_ndb.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark Throughput NDB DataMemory
Protocol: 1,5,10,20,50 concurrent clients x 1000 writes each
Same as Paper 4 stress test protocol
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
WRITES_PER_CLIENT = 1000
CLIENT_COUNTS     = [1, 5, 10, 20, 50]
N_RUNS            = 3   # runs per client count for stability
# ────────────────────────────────────────────────────────

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
echo "Script créé ✓"in__":oughput terminé ✓")v(wps_list) if len(wps_list)>1 else 0, 2),(114)+chr(111)+chr(114)+chr(115)]
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_throughput_ndb.py
=================================================================
  Paper 5 — NDB DataMemory Throughput Benchmark
  Protocol: [1, 5, 10, 20, 50] clients x 1000 writes x 3 runs
  2026-04-18 01:16:25
=================================================================
Handling connection for 3306
Table bench_throughput créée (ENGINE=NDBCLUSTER)


[1 concurrent clients]
  Run 1/3...Handling connection for 3306
 186 w/s (✓)
  Run 2/3...Handling connection for 3306
 177 w/s (✓)
  Run 3/3...Handling connection for 3306
 180 w/s (✓)

[5 concurrent clients]
  Run 1/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 435 w/s (✓)
  Run 2/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 408 w/s (✓)
  Run 3/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 465 w/s (✓)

[10 concurrent clients]
  Run 1/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 530 w/s (✓)
  Run 2/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 552 w/s (✓)
  Run 3/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 578 w/s (✓)

[20 concurrent clients]
  Run 1/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 698 w/s (✓)
  Run 2/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 691 w/s (✓)
  Run 3/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 679 w/s (✓)

[50 concurrent clients]
  Run 1/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 756 w/s (✓)
  Run 2/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 772 w/s (✓)
  Run 3/3...Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
 769 w/s (✓)

=================================================================
  NDB DataMemory — Throughput Results
=================================================================
   Clients │   Mean (w/s) │       SD │  Speedup vs PG
  ─────────┼──────────────┼──────────┼───────────────
         1 │        180.9 │      4.8 │          0.72×
         5 │        436.1 │     28.1 │          1.73×
        10 │        553.4 │     23.7 │          2.20×
        20 │        689.3 │      9.8 │          2.74×
        50 │        765.8 │      8.6 │          3.04×
=================================================================

  Paper 4 reference (in-cluster):
  ┌─────────┬────────────┬────────────┬──────────────┐
  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │
  ├─────────┼────────────┼────────────┼──────────────┤
  │       1 │       1215 │        181 │        180.9 │
  │       5 │       1203 │        410 │        436.1 │
  │      10 │       1556 │        579 │        553.4 │
  │      20 │       1069 │       1700 │        689.3 │
  │      50 │        996 │        540 │        765.8 │
  └─────────┴────────────┴────────────┴──────────────┘

Raw data → ndb_throughput_raw_20260418_012324.csv
Stats    → ndb_throughput_stats_20260418_012324.json

Benchmark Throughput terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && \
ls -la *.csv *.json && \
echo "Tous les fichiers sauvegardés ✓"
-rw-r--r-- 1 emino emino 73434 Apr 17 23:54 ndb_latency_raw_20260417_235445.csv
-rw-r--r-- 1 emino emino   140 Apr 17 23:54 ndb_latency_stats_20260417_235445.json
-rw-r--r-- 1 emino emino    91 Apr 18 01:14 ndb_rpo_raw_20260418_011446.csv
-rw-r--r-- 1 emino emino   403 Apr 18 01:14 ndb_rpo_stats_20260418_011446.json
-rw-r--r-- 1 emino emino   552 Apr 18 00:05 ndb_rto_raw_20260418_000550.csv
-rw-r--r-- 1 emino emino   161 Apr 18 00:05 ndb_rto_stats_20260418_000550.json
-rw-r--r-- 1 emino emino   470 Apr 18 01:23 ndb_throughput_raw_20260418_012324.csv
-rw-r--r-- 1 emino emino  2090 Apr 18 01:23 ndb_throughput_stats_20260418_012324.json
Tous les fichiers sauvegardés ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_rpo_ndb_v2.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory v2
Protocol: 10 tests x 500 writes at 100 writes/s
+ Shapiro-Wilk normality test
+ Bootstrap CI 95%
"""

import mysql.connector
import subprocess
import time
import json
import csv
import statistics
import random
import math
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 500
WRITE_RATE  = 100
N_TESTS     = 10
POD_NAME    = 'ndb-data-0'
NAMESPACE   = 'paper5'
echo "Script créé ✓"in__": v2 terminé ✓")_TESTS} tests")S')}") {WRITE_RATE}/s"))")
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_rpo_ndb_v2.py
============================================================
  Paper 5 — NDB DataMemory RPO Benchmark v2
  Protocol: 10 tests x 500 writes at 100/s
  + Shapiro-Wilk + Bootstrap CI 95%
  2026-04-18 01:26:36
============================================================
Handling connection for 3306
Table bench_rpo créée (ENGINE=NDBCLUSTER)

[Test 1/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 2/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 3/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 4/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 5/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 6/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 7/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 8/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 9/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306
  Waiting 10s...

[Test 10/10]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

Completed 10/10 tests

============================================================
  NDB DataMemory — RPO Results (n=10, Paper 5)
============================================================
  N tests      : 10
  Mean RPO     : 0.0000 %
  StdDev       : 0.0000 %
  CV           : 0.00 %
  95% CI       : [0.0, 0.0] %
  Shapiro-Wilk : W=1.0, p=0.0 (non-normal)
  Values       : [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
============================================================

  Paper 4 reference (WB=100ms):
  ┌──────────────────────┬────────┬──────────────┐
  │ System               │ RPO    │ Protocol     │
  ├──────────────────────┼────────┼──────────────┤
  │ PostgreSQL           │ 24.4%  │ Redis WB     │
  │ MongoDB              │  2.4%  │ Redis WB     │
  │ MySQL GR             │ 52.2%  │ Redis WB     │
  │ CockroachDB          │ 40.2%  │ Redis WB     │
  │ Redis+PG+tmpfs       │  2.6%  │ Redis WB     │
  │ NDB DataMemory       │   0.0% │ Native sync  │
  └──────────────────────┴────────┴──────────────┘
Raw data → ndb_rpo_v2_raw_20260418_013026.csv
Stats    → ndb_rpo_v2_stats_20260418_013026.json

Benchmark RPO v2 terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ # Vérifiez d'abord que vos données sont bien sauvegardées
ls ~/paper5-manifests/*.csv ~/paper5-manifests/*.json
/home/emino/paper5-manifests/ndb_latency_raw_20260417_235445.csv
/home/emino/paper5-manifests/ndb_latency_stats_20260417_235445.json
/home/emino/paper5-manifests/ndb_rpo_raw_20260418_011446.csv
/home/emino/paper5-manifests/ndb_rpo_stats_20260418_011446.json
/home/emino/paper5-manifests/ndb_rpo_v2_raw_20260418_013026.csv
/home/emino/paper5-manifests/ndb_rpo_v2_stats_20260418_013026.json
/home/emino/paper5-manifests/ndb_rto_raw_20260418_000550.csv
/home/emino/paper5-manifests/ndb_rto_stats_20260418_000550.json
/home/emino/paper5-manifests/ndb_throughput_raw_20260418_012324.csv
/home/emino/paper5-manifests/ndb_throughput_stats_20260418_012324.json
emino@DESKTOP-09JN2ML:~/paper5-manifests$ kubectl get pods -n paper5
NAME          READY   STATUS    RESTARTS      AGE
ndb-data-0    1/1     Running   1 (8h ago)    8h
ndb-data-1    1/1     Running   1 (10h ago)   10h
ndb-mgmd-0    1/1     Running   1 (11h ago)   11h
ndb-mysql-0   1/1     Running   0             10h
emino@DESKTOP-09JN2ML:~/paper5-manifests$ kubectl port-forward -n paper5 svc/ndb-mysql 3306:3306 &
[2] 6123
emino@DESKTOP-09JN2ML:~/paper5-manifests$ Unable to listen on port 3306: Listeners failed to create with the following errors: [unable to create listener: Error listen tcp4 127.0.0.1:3306: bind: address already in use unable to create listener: Error listen tcp6 [::1]:3306: bind: address already in use]
error: unable to listen on any of the requested ports: [{3306 3306}]
^C
[2]+  Exit 1                  kubectl port-forward -n paper5 svc/ndb-mysql 3306:3306
emino@DESKTOP-09JN2ML:~/paper5-manifests$ python3 -c "
import mysql.connector
conn = mysql.connector.connect(
    host='127.0.0.1', port=3306,
    user='root', password='',
    database='benchmark'
)
print('Connexion OK:', conn.is_connected())
conn.close()
"
Handling connection for 3306
Connexion OK: True
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_rpo_n30.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark RPO NDB DataMemory n=30
Protocol: 30 tests x 500 writes at 100 writes/s
JSS-grade statistical validation
"""

import mysql.connector
import subprocess
import time
import json
import csv
import statistics
import random
import math
from datetime import datetime

# ── Config ──────────────────────────────────────────────
HOST        = '127.0.0.1'
PORT        = 3306
USER        = 'root'
PASSWORD    = ''
DATABASE    = 'benchmark'
N_WRITES    = 500
WRITE_RATE  = 100
N_TESTS     = 30
POD_NAME    = 'ndb-data-0'
NAMESPACE   = 'paper5'
echo "Script créé ✓"in__": n=30 terminé ✓")ESTS} tests")}% ──\n")en(results)")
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_rpo_n30.py
============================================================
  Paper 5 — NDB DataMemory RPO Benchmark (n=30)
  Protocol: 30 tests x 500 writes @ 100/s
  Target: JSS-grade n>=30 validation
  2026-04-18 10:16:36
============================================================
Handling connection for 3306
Table bench_rpo30 créée (ENGINE=NDBCLUSTER)

[Test 01/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 02/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 03/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 04/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 05/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 06/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 07/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 08/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 09/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 10/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

  ── Progress: 10/30 | Mean RPO so far: 0.00% ──


[Test 11/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 12/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 13/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 14/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 15/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 16/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 17/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 18/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 19/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 20/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

  ── Progress: 20/30 | Mean RPO so far: 0.00% ──


[Test 21/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 22/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 23/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 24/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 25/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 26/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 27/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 28/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 29/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

[Test 30/30]
Handling connection for 3306
  Writing 500 records... 500 written → deleting pod...
  Waiting for ndb-data-0... Ready ✓
Handling connection for 3306
  Written=500 Persisted=500 Lost=0 RPO=0.0%
Handling connection for 3306

  ── Progress: 30/30 | Mean RPO so far: 0.00% ──


Completed 30/30 tests

============================================================
  NDB DataMemory — RPO Results (n=30, JSS-grade)
============================================================
  N tests      : 30
  Mean RPO     : 0.0000 %
  StdDev       : 0.0000 %
  CV           : 0.00 %
  95% CI       : [0.0, 0.0] %
  Zero RPO     : 30/30 (100.0% of tests)
  All values   : [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
============================================================

  Paper 4 reference (WB=100ms):
  ┌──────────────────────┬────────┬─────────────┐
  │ System               │ RPO    │ n tests     │
  ├──────────────────────┼────────┼─────────────┤
  │ PostgreSQL  (P4)     │ 24.4%  │ n=500 writes│
  │ MongoDB     (P4)     │  2.4%  │ n=500 writes│
  │ MySQL GR    (P4)     │ 52.2%  │ n=500 writes│
  │ CockroachDB (P4)     │ 40.2%  │ n=500 writes│
  │ Redis+PG+tmpfs (P4)  │  2.6%  │ n=500 writes│
  │ NDB DataMemory       │   0.0% │ n=30 tests  │
  └──────────────────────┴────────┴─────────────┘

Raw data → ndb_rpo_n30_raw_20260418_102932.csv
Stats    → ndb_rpo_n30_stats_20260418_102932.json

Benchmark RPO n=30 terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_throughput_n10.py
#!/usr/bin/env python3
"""
Paper 5 — Benchmark Throughput NDB DataMemory n=10 runs
JSS-grade: 10 runs per concurrency level
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
from datetime import datetime

HOST              = '127.0.0.1'
PORT              = 3306
USER              = 'root'
PASSWORD          = ''
DATABASE          = 'benchmark'
WRITES_PER_CLIENT = 1000
CLIENT_COUNTS     = [1, 5, 10, 20, 50]
N_RUNS            = 10

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
        database=DATABASE,
        autocommit=True,
echo "Script créé ✓"in__":oughput n=10 terminé ✓")cv:.1f}%"ndom())]atus}")-'
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_throughput_n10.py
======================================================================
  Paper 5 — NDB Throughput Benchmark (n=10 runs, JSS-grade)
  Protocol: [1, 5, 10, 20, 50] clients × 1000 writes × 10 runs
  2026-04-18 10:31:57
======================================================================
Handling connection for 3306
Table bench_tp10 créée


[1 concurrent clients — 10 runs]
Handling connection for 3306
  Run 01/10:    120.0 w/s ✓
Handling connection for 3306
  Run 02/10:    118.7 w/s ✓
Handling connection for 3306
  Run 03/10:    116.6 w/s ✓
Handling connection for 3306
  Run 04/10:    121.5 w/s ✓
Handling connection for 3306
  Run 05/10:    125.2 w/s ✓
Handling connection for 3306
  Run 06/10:    125.1 w/s ✓
Handling connection for 3306
  Run 07/10:    119.2 w/s ✓
Handling connection for 3306
  Run 08/10:    114.3 w/s ✓
Handling connection for 3306
  Run 09/10:    120.5 w/s ✓
Handling connection for 3306
  Run 10/10:    107.2 w/s ✓
  → Mean=118.8 SD=5.3 CV=4.4% CI=[115.6,121.8]

[5 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:    293.7 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:    289.3 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:    303.7 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:    315.7 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:    315.9 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:    261.8 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:    301.1 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:    272.6 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:    287.6 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10/10:    201.9 w/s ✓
  → Mean=284.3 SD=33.7 CV=11.8% CI=[262.6,300.7]

[10 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:    290.6 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:    311.4 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:    323.9 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:    294.4 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:    306.0 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:    312.9 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:    298.7 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:    308.3 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:    321.1 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10/10:    305.0 w/s ✓
  → Mean=307.2 SD=10.8 CV=3.5% CI=[301.1,313.6]

[20 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:   2640.6 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:  15640.4 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:  15112.9 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:    693.0 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:  14623.1 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:  15287.0 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:  15812.2 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:  17674.4 w/s ⚠ 20 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:    335.9 w/s ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10/10:    336.4 w/s ✓
  → Mean=9815.6 SD=7653.5 CV=78.0% CI=[5278.2,14219.3]

[50 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:    923.7 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:  16129.5 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:  13767.8 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:  15636.2 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:   4712.6 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:  17200.7 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:  16255.4 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:  12947.2 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:  12470.3 w/s ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10/10:   5439.8 w/s ⚠ 50 errors
  → Mean=11548.3 SD=5739.4 CV=49.7% CI=[8106.2,14739.2]

======================================================================
  NDB DataMemory — Throughput (n=10 runs, JSS-grade)
======================================================================
   Clients │  Mean(w/s) │       SD │    CV% │              95%CI │    vs PG
  ─────────┼────────────┼──────────┼────────┼────────────────────┼─────────
         1 │      118.8 │      5.3 │    4.4 │ [  115.6,  121.8] │    0.66×
         5 │      284.3 │     33.7 │   11.8 │ [  262.6,  300.7] │    0.69×
        10 │      307.2 │     10.8 │    3.5 │ [  301.1,  313.6] │    0.53×
        20 │     9815.6 │   7653.5 │   78.0 │ [ 5278.2,14219.3] │    5.77×
        50 │    11548.3 │   5739.4 │   49.7 │ [ 8106.2,14739.2] │   21.39×
======================================================================

  Paper 4 reference:
  ┌─────────┬────────────┬────────────┬──────────────┐
  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │
  ├─────────┼────────────┼────────────┼──────────────┤
  │       1 │       1215 │        181 │        118.8 │
  │       5 │       1203 │        410 │        284.3 │
  │      10 │       1556 │        579 │        307.2 │
  │      20 │       1069 │       1700 │       9815.6 │
  │      50 │        996 │        540 │      11548.3 │
  └─────────┴────────────┴────────────┴──────────────┘
Raw data → ndb_throughput_n10_raw_20260418_104658.csv
Stats    → ndb_throughput_n10_stats_20260418_104658.json

Benchmark Throughput n=10 terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ python3 -c "
import mysql.connector, threading, time

HOST='127.0.0.1'; PORT=3306

def worker(cid, results):
    conn = mysql.connector.connect(
        host=HOST, port=PORT,
        user='root', password='',
        database='benchmark', autocommit=True
    )
    cur = conn.cursor()
    t0  = time.perf_counter()
    for i in range(1000):
        cur.execute(
            'INSERT INTO bench_tp10 (payload) VALUES (%s)',
            (f'test_{cid}_{i}',)
        )
    elapsed = time.perf_counter() - t0
    results[cid] = (1000, elapsed, round(1000/elapsed, 2))
    cur.close(); conn.close()

results = {}
threads = [threading.Thread(target=worker, args=(i, results)) for i in range(20)]
t_wall_start = time.perf_counter()
for t in threads: t.start()
for t in threads: t.join()
t_wall = time.perf_counter() - t_wall_start

total_writes = 20 * 1000
"   print(f'  Thread {cid:2d}: {el:.3f}s -> {wps:.0f} w/s')
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Exception in thread Thread-1 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Exception in thread Thread-10 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Exception in thread Thread-8 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
Exception in thread Thread-18 (worker):

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Exception in thread Thread-6 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
    self._cmysql.query(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Exception in thread Thread-5 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Exception in thread Thread-20 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
Exception in thread Thread-16 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
Exception in thread Thread-19 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Exception in thread Thread-2 (worker):
Exception in thread Thread-7 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:
Exception in thread Thread-9 (worker):
Exception in thread Thread-11 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query

Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

Exception in thread Thread-17 (worker):
Exception in thread Thread-12 (worker):
Traceback (most recent call last):
The above exception was the direct cause of the following exception:

  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
Traceback (most recent call last):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
Exception in thread Thread-13 (worker):
Traceback (most recent call last):
    self._cmysql.query(
Traceback (most recent call last):
    self._cmysql.query(
Exception in thread Thread-15 (worker):
Traceback (most recent call last):
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
    self.run()
    self._cmysql.query(
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

  File "/usr/lib/python3.12/threading.py", line 1010, in run
Exception in thread Thread-4 (worker):
Traceback (most recent call last):
Exception in thread Thread-14 (worker):
Traceback (most recent call last):
    self._cmysql.query(
    self.run()
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
The above exception was the direct cause of the following exception:
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
  File "/usr/lib/python3.12/threading.py", line 1010, in run

The above exception was the direct cause of the following exception:
Exception in thread Thread-3 (worker):

_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full

    self._target(*self._args, **self._kwargs)


Traceback (most recent call last):
Traceback (most recent call last):
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._cmysql.query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 772, in cmd_query
    self.run()
The above exception was the direct cause of the following exception:
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
Traceback (most recent call last):
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
  File "<string>", line 15, in worker

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner

  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute

  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/usr/lib/python3.12/threading.py", line 1010, in run
The above exception was the direct cause of the following exception:
The above exception was the direct cause of the following exception:
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
    self._cmysql.query(
_mysql_connector.MySQLInterfaceError: The table 'bench_tp10' is full
    return method(cnx, *args, **kwargs)

The above exception was the direct cause of the following exception:

The above exception was the direct cause of the following exception:

    self.run()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query

Traceback (most recent call last):
    self.run()

    self._connection.cmd_query(
    self._target(*self._args, **self._kwargs)
The above exception was the direct cause of the following exception:

Traceback (most recent call last):
Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/usr/lib/python3.12/threading.py", line 1010, in run
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper

Traceback (most recent call last):
  File "/usr/lib/python3.12/threading.py", line 1010, in run
  File "<string>", line 15, in worker
    raise get_mysql_exception(
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
    return method(cnx, *args, **kwargs)
    self.run()
    self.run()
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self.run()
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self.run()
    self._target(*self._args, **self._kwargs)
    self._target(*self._args, **self._kwargs)
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
Traceback (most recent call last):
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
  File "/usr/lib/python3.12/threading.py", line 1073, in _bootstrap_inner
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
  File "<string>", line 15, in worker
  File "/usr/lib/python3.12/threading.py", line 1010, in run
  File "/usr/lib/python3.12/threading.py", line 1010, in run
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self.run()
  File "/usr/lib/python3.12/threading.py", line 1010, in run
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    self._target(*self._args, **self._kwargs)
    return method(cnx, *args, **kwargs)
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    return method(cnx, *args, **kwargs)
    self._target(*self._args, **self._kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    self._target(*self._args, **self._kwargs)
  File "<string>", line 15, in worker
    self._connection.cmd_query(
    self._target(*self._args, **self._kwargs)
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
  File "<string>", line 15, in worker
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    return method(cnx, *args, **kwargs)
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
  File "<string>", line 15, in worker
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    return method(cnx, *args, **kwargs)
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    self._connection.cmd_query(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/cursor_cext.py", line 353, in execute
    raise get_mysql_exception(
    return method(cnx, *args, **kwargs)
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    self._connection.cmd_query(
    return method(cnx, *args, **kwargs)
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/opentelemetry/context_propagation.py", line 97, in wrapper
    raise get_mysql_exception(
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
    return method(cnx, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
  File "/home/emino/.local/lib/python3.12/site-packages/mysql/connector/connection_cext.py", line 781, in cmd_query
    raise get_mysql_exception(
mysql.connector.errors.DatabaseError: 1114 (HY000): The table 'bench_tp10' is full
Wall time    : 1.420 s
Total writes : 20000
Total w/s    : 14085.8
Per-thread elapsed times:
emino@DESKTOP-09JN2ML:~/paper5-manifests$ python3 -c "
import mysql.connector
conn = mysql.connector.connect(
    host='127.0.0.1', port=3306,
    user='root', password='',
    database='benchmark', autocommit=True
)
cur = conn.cursor()
cur.execute('SELECT COUNT(*) FROM bench_tp10')
count = cur.fetchone()[0]
print(f'Rows in bench_tp10: {count}')

# Test 1 write et mesure réelle
import time
t0 = time.perf_counter()
cur.execute(\"INSERT INTO bench_tp10 (payload) VALUES ('timing_test')\")
t1 = time.perf_counter()
print(f'Single write latency: {(t1-t0)*1000:.3f} ms')
cur.close()
conn.close()
"
Handling connection for 3306
Rows in bench_tp10: 240821
Single write latency: 8.091 ms
emino@DESKTOP-09JN2ML:~/paper5-manifests$ python3 -c "
import mysql.connector
conn = mysql.connector.connect(
    host='127.0.0.1', port=3306,
    user='root', password='',
    database='benchmark', autocommit=True
)
cur = conn.cursor()
cur.execute('TRUNCATE TABLE bench_tp10')
cur.execute('SELECT COUNT(*) FROM bench_tp10')
print(f'Rows after truncate: {cur.fetchone()[0]}')
cur.close()
conn.close()
print('Table nettoyée ✓')
"
Handling connection for 3306
Rows after truncate: 0
Table nettoyée ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_throughput_n10_v2.py
#!/usr/bin/env python3
"""
Paper 5 — Throughput NDB DataMemory n=10 runs CORRECTED
Fix: threading.Barrier pour synchronisation réelle
Fix: mesure wall-clock time correcte
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
import random
from datetime import datetime

HOST              = '127.0.0.1'
PORT              = 3306
USER              = 'root'
PASSWORD          = ''
DATABASE          = 'benchmark'
WRITES_PER_CLIENT = 500
CLIENT_COUNTS     = [1, 5, 10, 20, 50]
N_RUNS            = 10

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
        user=USER, password=PASSWORD,
echo "Script créé ✓"in__":oughput v2 terminé ✓")_hi:.1f}]")st) > 1 else 0"))
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_throughput_n10_v2.py
========================================================================
  Paper 5 — NDB Throughput Benchmark v2 (barrier-synchronized)
  Protocol: [1, 5, 10, 20, 50] clients × 500 writes × 10 runs
  2026-04-18 10:52:21
========================================================================
Handling connection for 3306
Table bench_tp_v2 créée ✓


[1 concurrent clients — 10 runs]
Handling connection for 3306
  Run 01/10:    130.6 w/s  wall=3.83s  ✓
Handling connection for 3306
  Run 02/10:    119.6 w/s  wall=4.18s  ✓
Handling connection for 3306
  Run 03/10:    115.5 w/s  wall=4.33s  ✓
Handling connection for 3306
  Run 04/10:    134.1 w/s  wall=3.73s  ✓
Handling connection for 3306
  Run 05/10:    126.8 w/s  wall=3.94s  ✓
Handling connection for 3306
  Run 06/10:    138.2 w/s  wall=3.62s  ✓
Handling connection for 3306
  Run 07/10:    111.1 w/s  wall=4.50s  ✓
Handling connection for 3306
  Run 08/10:    121.8 w/s  wall=4.11s  ✓
Handling connection for 3306
  Run 09/10:    122.5 w/s  wall=4.08s  ✓
Handling connection for 3306
  Run 10/10:    113.2 w/s  wall=4.42s  ✓
  → Mean=123.3 SD=9.0 CV=7.3% CI=[118.3,128.8]

[5 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:    312.4 w/s  wall=8.00s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:    305.6 w/s  wall=8.18s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:    306.8 w/s  wall=8.15s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:    274.7 w/s  wall=9.10s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:    281.6 w/s  wall=8.88s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:    307.2 w/s  wall=8.14s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:    290.9 w/s  wall=8.60s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:    337.0 w/s  wall=7.42s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:    306.1 w/s  wall=8.17s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10/10:    309.7 w/s  wall=8.07s  ✓
  → Mean=303.2 SD=17.5 CV=5.8% CI=[293.4,314.0]

[10 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:    323.2 w/s  wall=15.47s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:    347.5 w/s  wall=14.39s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:    325.0 w/s  wall=15.38s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:    417.3 w/s  wall=11.98s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:    397.7 w/s  wall=12.57s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:    395.0 w/s  wall=12.66s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:    425.1 w/s  wall=11.76s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:    371.4 w/s  wall=13.46s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:    416.2 w/s  wall=12.01s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10/10:    363.7 w/s  wall=13.75s  ✓
  → Mean=378.2 SD=37.8 CV=10.0% CI=[355.3,399.6]

[20 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01/10:    373.1 w/s  wall=26.80s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02/10:    496.9 w/s  wall=20.12s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03/10:    765.4 w/s  wall=13.06s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04/10:    714.6 w/s  wall=13.99s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05/10:    732.6 w/s  wall=13.65s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06/10:    693.2 w/s  wall=14.43s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07/10:    672.8 w/s  wall=14.86s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08/10:    708.8 w/s  wall=14.11s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09/10:    709.2 w/s  wall=14.10s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 10/10:      0.0 w/s  wall=7.78s  ⚠ 20 errors
  → Mean=586.7 SD=239.5 CV=40.8% CI=[430.3,703.9]

[50 concurrent clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 01/10:      0.0 w/s  wall=0.80s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 02/10:      0.0 w/s  wall=0.37s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 03/10:      0.0 w/s  wall=8.95s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 04/10:      0.0 w/s  wall=0.48s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 05/10:      0.0 w/s  wall=0.27s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 06/10:      0.0 w/s  wall=5.08s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 07/10:      0.0 w/s  wall=0.43s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 08/10:      0.0 w/s  wall=0.38s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 09/10:      0.0 w/s  wall=3.38s  ⚠ 50 errors
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Thread 31 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 14 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 34 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 1 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 44 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 12 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 10 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 18 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 47 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 13 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 38 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 46 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 16 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 5 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 2 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 8 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 43 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 19 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 15 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 9 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 33 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 37 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 25 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 42 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 39 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 3 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 48 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 7 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 35 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 29 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 22 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 27 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 26 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 41 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 32 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 40 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 24 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 21 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 17 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 49 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 36 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 28 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 11 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 4 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 20 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 45 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 23 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 6 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 30 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Thread 0 error: 1114 (HY000): The table 'bench_tp_v2' is full
  Run 10/10:      0.0 w/s  wall=0.18s  ⚠ 50 errors
  → Mean=0.0 SD=0.0 CV=0.0% CI=[0.0,0.0]

========================================================================
  NDB DataMemory — Throughput (n=10 runs, barrier-synchronized)
========================================================================
   Clients │  Mean(w/s) │      SD │   CV% │               95% CI
  ─────────┼────────────┼─────────┼───────┼─────────────────────
         1 │      123.3 │     9.0 │   7.3 │ [   118.3,    128.8]
         5 │      303.2 │    17.5 │   5.8 │ [   293.4,    314.0]
        10 │      378.2 │    37.8 │  10.0 │ [   355.3,    399.6]
        20 │      586.7 │   239.5 │  40.8 │ [   430.3,    703.9]
        50 │        0.0 │     0.0 │   0.0 │ [     0.0,      0.0]
========================================================================

  Comparison with Paper 4:
  ┌─────────┬────────────┬────────────┬──────────────┐
  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │
  ├─────────┼────────────┼────────────┼──────────────┤
  │       1 │       1215 │        181 │        123.3 │
  │       5 │       1203 │        410 │        303.2 │
  │      10 │       1556 │        579 │        378.2 │
  │      20 │       1069 │       1700 │        586.7 │
  │      50 │        996 │        540 │          0.0 │
  └─────────┴────────────┴────────────┴──────────────┘

Raw data → ndb_tp_v2_raw_20260418_110146.csv
Stats    → ndb_tp_v2_stats_20260418_110146.json

Benchmark Throughput v2 terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cat <<'EOF' > ~/paper5-manifests/benchmark_throughput_final.py
#!/usr/bin/env python3
"""
Paper 5 — Throughput NDB DataMemory FINAL
Clients: 1,5,10,20 (50 excluded: NDB config limit)
Writes: 200 per client (NDB concurrent ops limit)
n=10 runs, barrier-synchronized
"""

import mysql.connector
import threading
import time
import json
import csv
import statistics
import random
from datetime import datetime

HOST              = '127.0.0.1'
PORT              = 3306
USER              = 'root'
PASSWORD          = ''
DATABASE          = 'benchmark'
WRITES_PER_CLIENT = 200
CLIENT_COUNTS     = [1, 5, 10, 20]
N_RUNS            = 10

def connect():
    return mysql.connector.connect(
        host=HOST, port=PORT,
echo "Script créé ✓"in__":oughput FINAL terminé ✓")v:.1f}%")_list)>1 else 0S} runs")
Script créé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-manifests && python3 benchmark_throughput_final.py
====================================================================
  Paper 5 — NDB Throughput FINAL
  [1, 5, 10, 20] clients × 200 writes × 10 runs
  2026-04-18 11:04:07
====================================================================
Handling connection for 3306
Table bench_tp_final créée ✓


[1 clients — 10 runs]
Handling connection for 3306
  Run 01:     0.0 w/s  wall=0.02s  ⚠ 1 err
Handling connection for 3306
  Run 02:     0.0 w/s  wall=0.01s  ⚠ 1 err
Handling connection for 3306
  Run 03:     0.0 w/s  wall=0.01s  ⚠ 1 err
Handling connection for 3306
  Run 04:     0.0 w/s  wall=0.01s  ⚠ 1 err
Handling connection for 3306
  Run 05:     0.0 w/s  wall=0.01s  ⚠ 1 err
Handling connection for 3306
  Run 06:     0.0 w/s  wall=0.01s  ⚠ 1 err
Handling connection for 3306
  Run 07:    92.3 w/s  wall=2.17s  ✓
Handling connection for 3306
  Run 08:   137.7 w/s  wall=1.45s  ✓
Handling connection for 3306
  Run 09:   159.2 w/s  wall=1.26s  ✓
Handling connection for 3306
  Run 10:   313.3 w/s  wall=0.64s  ✓
  → Mean=70.3 SD=106.3 CV=151.3%

[5 clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01:     0.0 w/s  wall=1.45s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02:     0.0 w/s  wall=0.04s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03:   499.6 w/s  wall=2.00s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04:     0.0 w/s  wall=1.51s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05:     0.0 w/s  wall=0.01s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06:     0.0 w/s  wall=0.01s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07:     0.0 w/s  wall=0.04s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08:     0.0 w/s  wall=0.03s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09:     0.0 w/s  wall=0.03s  ⚠ 5 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10:     0.0 w/s  wall=0.01s  ⚠ 5 err
  → Mean=50.0 SD=158.0 CV=316.2%

[10 clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01:   641.8 w/s  wall=3.12s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02:     0.0 w/s  wall=2.13s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03:     0.0 w/s  wall=0.03s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04:     0.0 w/s  wall=0.07s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05:     0.0 w/s  wall=0.07s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06:     0.0 w/s  wall=0.03s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07:     0.0 w/s  wall=0.07s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08:   619.2 w/s  wall=3.23s  ✓
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09:     0.0 w/s  wall=0.23s  ⚠ 10 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10:     0.0 w/s  wall=0.03s  ⚠ 10 err
  → Mean=126.1 SD=265.9 CV=210.9%

[20 clients — 10 runs]
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 01:     0.0 w/s  wall=0.15s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 02:     0.0 w/s  wall=0.10s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 03:     0.0 w/s  wall=0.06s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 04:     0.0 w/s  wall=0.12s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 05:     0.0 w/s  wall=3.17s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 06:     0.0 w/s  wall=0.14s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 07:     0.0 w/s  wall=0.12s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 08:     0.0 w/s  wall=0.17s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 09:     0.0 w/s  wall=0.08s  ⚠ 20 err
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
Handling connection for 3306
  Run 10:     0.0 w/s  wall=0.14s  ⚠ 20 err
  → Mean=0.0 SD=0.0 CV=0.0%

====================================================================
  NDB DataMemory — Throughput FINAL (n=10, barrier-sync)
====================================================================
   Clients │  Mean(w/s) │      SD │   CV% │               95% CI
  ─────────┼────────────┼─────────┼───────┼─────────────────────
         1 │       70.3 │   106.3 │ 151.3 │ [    13.8,    140.5]
         5 │       50.0 │   158.0 │ 316.2 │ [     0.0,    149.9]
        10 │      126.1 │   265.9 │ 210.9 │ [     0.0,    311.9]
        20 │        0.0 │     0.0 │   0.0 │ [     0.0,      0.0]
====================================================================

  Comparison Paper 4 (in-cluster):
  ┌─────────┬────────────┬────────────┬──────────────┐
  │ Clients │ Redis (w/s)│ PG (w/s)   │ NDB (w/s)    │
  ├─────────┼────────────┼────────────┼──────────────┤
  │       1 │       1215 │        181 │         70.3 │
  │       5 │       1203 │        410 │         50.0 │
  │      10 │       1556 │        579 │        126.1 │
  │      20 │       1069 │       1700 │          0.0 │
  └─────────┴────────────┴────────────┴──────────────┘

  Note: 50-client test excluded — NDB config limit
  (MaxNoOfConcurrentOperations=10000, DataMemory=128MB)
Raw data → ndb_tp_final_raw_20260418_110523.csv
Stats    → ndb_tp_final_stats_20260418_110523.json

Benchmark Throughput FINAL terminé ✓
emino@DESKTOP-09JN2ML:~/paper5-manifests$ # Voir tous les fichiers CSV et JSON générés
ls ~/paper5-manifests/*.csv ~/paper5-manifests/*.json 2>/dev/null
/home/emino/paper5-manifests/ndb_latency_raw_20260417_235445.csv
/home/emino/paper5-manifests/ndb_latency_stats_20260417_235445.json
/home/emino/paper5-manifests/ndb_rpo_n30_raw_20260418_102932.csv
/home/emino/paper5-manifests/ndb_rpo_n30_stats_20260418_102932.json
/home/emino/paper5-manifests/ndb_rpo_raw_20260418_011446.csv
/home/emino/paper5-manifests/ndb_rpo_stats_20260418_011446.json
/home/emino/paper5-manifests/ndb_rpo_v2_raw_20260418_013026.csv
/home/emino/paper5-manifests/ndb_rpo_v2_stats_20260418_013026.json
/home/emino/paper5-manifests/ndb_rto_raw_20260418_000550.csv
/home/emino/paper5-manifests/ndb_rto_stats_20260418_000550.json
/home/emino/paper5-manifests/ndb_throughput_n10_raw_20260418_104658.csv
/home/emino/paper5-manifests/ndb_throughput_n10_stats_20260418_104658.json
/home/emino/paper5-manifests/ndb_throughput_raw_20260418_012324.csv
/home/emino/paper5-manifests/ndb_throughput_stats_20260418_012324.json
/home/emino/paper5-manifests/ndb_tp_final_raw_20260418_110523.csv
/home/emino/paper5-manifests/ndb_tp_final_stats_20260418_110523.json
/home/emino/paper5-manifests/ndb_tp_v2_raw_20260418_110146.csv
/home/emino/paper5-manifests/ndb_tp_v2_stats_20260418_110146.json
emino@DESKTOP-09JN2ML:~/paper5-manifests$ # Voir aussi les manifests Kubernetes
ls ~/paper5-manifests/*.yaml ~/paper5-manifests/*.py 2>/dev/null
/home/emino/paper5-manifests/benchmark_latency_ndb.py       /home/emino/paper5-manifests/benchmark_throughput_n10.py
/home/emino/paper5-manifests/benchmark_rpo_n30.py           /home/emino/paper5-manifests/benchmark_throughput_n10_v2.py
/home/emino/paper5-manifests/benchmark_rpo_ndb.py           /home/emino/paper5-manifests/benchmark_throughput_ndb.py
/home/emino/paper5-manifests/benchmark_rpo_ndb_v2.py        /home/emino/paper5-manifests/ndb-config.yaml
/home/emino/paper5-manifests/benchmark_rto_ndb.py           /home/emino/paper5-manifests/paper5-full-state.yaml
/home/emino/paper5-manifests/benchmark_throughput_final.py
emino@DESKTOP-09JN2ML:~/paper5-manifests$ # Taille totale
du -sh ~/paper5-manifests/
264K    /home/emino/paper5-manifests/
emino@DESKTOP-09JN2ML:~/paper5-manifests$ exlorer.exe
exlorer.exe: command not found
emino@DESKTOP-09JN2ML:~/paper5-manifests$ explorer.exe .
<3>WSL (8852 - ) ERROR: UtilAcceptVsock:271: accept4 failed 110
                                                               emino@DESKTOP-09JN2ML:~/paper5-manifests$ cd ~/paper5-mancd ~/paper5-manifests && explorer.exe .
<3>WSL (8853 - ) ERROR: UtilAcceptVsock:271: accept4 failed 110
                                                               emino@DESKTOP-09JN2ML:~/paper5-manifests$
emino@DESKTOP-09JN2ML:~/paper5-manifests$ cp -r ~/paper5-manifests /mnt/c/Users/HP/Documents/Paper5-Data
emino@DESKTOP-09JN2ML:~/paper5-manifests$