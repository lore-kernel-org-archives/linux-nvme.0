Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D0C606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 11:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=01Eq3pVo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fvWFUF5A;
	dkim=pass (2048-bit key, unprotected) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=dO+bm1OM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YfErAbeoH4Sr3f16HoNxDAXNqYhvhk7OEJrj88Z4CVA=; b=01Eq3pVon+Wvr22KmxYBE1/3g6
	ewx1//z5/OPFlkH/9j9WSX2yCeB3wuKCZM7M7cob4WTTiZ+IYTpHOJ4T1vTgBAH/Wy5gAVnxFlmuU
	7mQ9PTPlDtu8Ptp+oy5edZ9TfEXae3PjGu3XrGKAT/PA2h4O6BXpDOLo9dUPb/cmvKGqqJB5xBn8H
	goKqskFk9VviwWZ88QW5YcN93o+mmBO4LEdCj+5Ilg5hGugIfyP+yVmU6vNuZzLwPZT1H4Jc2txNT
	4S5T5j1koiQsXgT2V2r3GKp3ty7DVh77s+3SZYN2Ja2Kap5zF/B2MTe67tNNBqOlMHAtPp3h6ahAl
	2Hyy+gUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDzl-000000002CB-486m;
	Thu, 31 Dec 2026 11:06:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDzj-000000002BY-48YN
	for linux-nvme@bombadil.infradead.org;
	Thu, 31 Dec 2026 11:06:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=YfErAbeoH4Sr3f16HoNxDAXNqYhvhk7OEJrj88Z4CVA=; b=fvWFUF5Az4LOmjNaKaxl/02Kmf
	pqAO/YyP3JUA7cdpFcmDdBcWCI9qpJJlTgf5qaJHjbMpYez+dmCwNHH5h+2at6tbyFf8i4XJGD3L3
	bZw72Ot27yo1FyNY/8Xgai/AzSv0PhUCnZrw6Z2HC/mDf6OZLTvGzM0en2huIMyz4eiQcdD7Le1B5
	uLVQTw6Zd0Ih87adDXGll4nwev78m+f7V0K8GKeKstSjNaAOCPN0b4H4Mr9YKjrfA8wAV0fX4WzVe
	fgxvouYnAxEgvJuXZvwo056RmBUjmHpvRyyWcpoXk56iUoOTfqvTsYRfJRTki7Re/ykga7S9hsGTk
	83R0mKRQ==;
Received: from out28-62.mail.aliyun.com ([115.124.28.62])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCZx-0000000GoUA-4Au6
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 09:36:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798709761; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=YfErAbeoH4Sr3f16HoNxDAXNqYhvhk7OEJrj88Z4CVA=;
	b=dO+bm1OMwjtojmz3h3uu5jlux3BIqI1/PgkeNe+Px8dUmfwuz3Tot4RDXG2abFChnV4Su1HlPAt7SD8mrZ2x65dwKEAMwES1tM2Tkp79nAGmivXbI27RWXBYzaeO628eh0HLfVdFbGXL8r3ozQUjeAFt989ahTp27NQeHlG1ZwotyxxR0GVyAG6pOC8fx/+bWzDxPjiQOov2jHNe4SpyfJlrz/U3jQoQHPqBcNOJlYPYGthwXjtsrHCwtQU4ZTRrr3yl6wgjnfG5HUvBtwBWacVBEWFInMaCawxJdtQEZg3yBIPtw2Ns3uUhrCoxEI+5/HMvh56g8wyx7BmNu6hemA==
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.9243615|0.1023465;CH=green;DM=|AD|false|;DS=CONTINUE|ham_system_inform|0.0072821-0.00146907-0.991249;FP=13642596911951971510|2|1|1|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=ck@hitmux.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kaNclB3_1798709757;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaNclB3_1798709757 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 17:36:00 +0800
From: Cao Kai <ck@hitmux.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH] nvme: use XArray for namespace lookup in nvme_find_get_ns()
Date: Thu, 31 Dec 2026 17:35:54 +0800
Message-ID: <20261231093555.468837-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_093615_125424_9E0E8064 
X-CRM114-Status: GOOD (  21.99  )
X-Spam-Score: -0.2 (/)
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_find_get_ns() performs a linear SRCU walk of ctrl->namespaces on
every call.  Since NVMe-oF target passthrough
(drivers/nvme/target/passthru.c) invokes nvme_find_get_ns() on every
non-admin I/O command, controllers with many namespaces pay an avoidable
O(N) linked-list traversal per I/O, and nvme_scan_ns() incurs O(N^2)
lookup cost during rescans.

In 2020, Chaitanya Kulkarni proposed replacing ctrl->namespaces outright
with an XArray [1][2].  That conversion stalled over deletion-time
allocation complexity and the broad synchronization churn of rewriting
all list iterators across freeze, multipath, sysfs, and ioctl paths.

Take a minimal-risk incremental approach: keep ctrl->namespaces intact
for the existing SRCU list iterators and list_splice_init_srcu() bulk
detachment, and add an auxiliary struct xarray namespaces_xa to struct
nvme_ctrl for bounded-depth logarithmic radix-tree lookups (depth <= 6
for 32-bit NSIDs) in nvme_find_get_ns():

- Place namespaces_xa immediately before srcu in struct nvme_ctrl so
  nvme_find_get_ns() touches both in the same cacheline on 64-bit
  non-debug builds (growing struct nvme_ctrl by 16 bytes, from 3136 to
  3152 bytes).
- Lookup uses xa_load() under srcu_read_lock(&ctrl->srcu) followed by
  nvme_get_ns(), preserving struct nvme_ns lifetime guarantees against
  synchronize_srcu() before kfree(ns).
- Insertion uses xa_insert(..., GFP_KERNEL) under ctrl->namespaces_lock
  in nvme_ns_add_to_ctrl_list(), rolling back cleanly with a warning on
  error.
- Deletion uses non-allocating xa_cmpxchg(..., ns, NULL, 0) in
  nvme_ns_del_from_ctrl_list() (idempotent across double-removal paths
  from nvme_remove_nsid_range() / nvme_remove_namespaces() without
  clobbering a newer ns reusing the same nsid) and xa_destroy() before
  list_splice_init_srcu() in nvme_remove_namespaces() and in
  nvme_free_ctrl().

Verified on linux-next (next-20261221) with W=1, sparse (C=2), blktests
nvme suite (004-006, 008, 010, 014, 021-022, 026-028, 031-038, 040,
051, 053, 055, 058), and concurrent passthru I/O + rescan/disconnect/
PCI unbind-rebind stress on both non-debug SMP and LOCKDEP+PROVE_RCU+
KASAN+DEBUG_ATOMIC_SLEEP kernels (0 warnings/splats).  All runtime tests
were run in QEMU/KVM VMs (emulated NVMe PCI + nvme-loop/nvmet passthru);
physical NVMe hardware has not been tested.

In a 4-vCPU non-debug KVM VM with a 256-namespace QEMU NVMe controller
exposed via nvmet passthrough over nvme-loop (4 symmetric AB/BA rounds;
46k-84k calls/run via ftrace function_profiler; untraced 4k randread
fio io_uring QD=32, 4 jobs):

  nsid | nvme_find_get_ns() avg (base -> patch) | fio IOPS (base->patch)
  -----+----------------------------------------+-----------------------
     1 |  243.2 -> 374.1 ns (+53.9%,  0.65x)    | 36.3k -> 35.1k ( -3.2%)
    32 |  775.2 -> 317.4 ns (-59.1%,  2.44x)    | 39.8k -> 40.9k ( +2.8%)
    64 | 1319.1 -> 336.4 ns (-74.5%,  3.92x)    | 38.1k -> 38.3k ( +0.4%)
   128 | 2696.6 -> 287.2 ns (-89.4%,  9.39x)    | 37.3k -> 40.0k ( +7.2%)
   256 | 6826.7 -> 319.4 ns (-95.3%, 21.38x)    | 33.9k -> 41.2k (+21.6%)

[1] https://lore.kernel.org/linux-nvme/20200720133454.GA2837@lst.de/
[2] https://lore.kernel.org/linux-nvme/20200814065711.GA2070@lst.de/

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 drivers/nvme/host/core.c | 73 +++++++++++++++++++++++++++++-----------
 drivers/nvme/host/nvme.h |  2 ++
 2 files changed, 55 insertions(+), 20 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773..d12b7b2c8 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4321,40 +4321,60 @@ static int nvme_init_ns_head(struct nvme_ns *ns, struct nvme_ns_info *info)
 
 struct nvme_ns *nvme_find_get_ns(struct nvme_ctrl *ctrl, unsigned nsid)
 {
-	struct nvme_ns *ns, *ret = NULL;
+	struct nvme_ns *ns;
 	int srcu_idx;
 
+	/*
+	 * xa_load() acquires regular RCU internally for xa_node traversal,
+	 * while ctrl->srcu protects struct nvme_ns lifetime up through
+	 * nvme_get_ns() against synchronize_srcu() before kfree(ns).
+	 */
 	srcu_idx = srcu_read_lock(&ctrl->srcu);
-	list_for_each_entry_srcu(ns, &ctrl->namespaces, list,
-				 srcu_read_lock_held(&ctrl->srcu)) {
-		if (ns->head->ns_id == nsid) {
-			if (!nvme_get_ns(ns))
-				continue;
-			ret = ns;
-			break;
-		}
-		if (ns->head->ns_id > nsid)
-			break;
-	}
+	ns = xa_load(&ctrl->namespaces_xa, nsid);
+	if (ns && !nvme_get_ns(ns))
+		ns = NULL;
 	srcu_read_unlock(&ctrl->srcu, srcu_idx);
-	return ret;
+	return ns;
 }
 EXPORT_SYMBOL_NS_GPL(nvme_find_get_ns, "NVME_TARGET_PASSTHRU");
 
 /*
- * Add the namespace to the controller list while keeping the list ordered.
+ * Add the namespace to the controller XArray and ordered list.
  */
-static void nvme_ns_add_to_ctrl_list(struct nvme_ns *ns)
+static int nvme_ns_add_to_ctrl_list(struct nvme_ns *ns)
 {
 	struct nvme_ns *tmp;
+	int ret;
+
+	lockdep_assert_held(&ns->ctrl->namespaces_lock);
+
+	ret = xa_insert(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns,
+			GFP_KERNEL);
+	if (ret)
+		return ret;
 
 	list_for_each_entry_reverse(tmp, &ns->ctrl->namespaces, list) {
 		if (tmp->head->ns_id < ns->head->ns_id) {
 			list_add_rcu(&ns->list, &tmp->list);
-			return;
+			return 0;
 		}
 	}
 	list_add_rcu(&ns->list, &ns->ctrl->namespaces);
+	return 0;
+}
+
+static void nvme_ns_del_from_ctrl_list(struct nvme_ns *ns)
+{
+	lockdep_assert_held(&ns->ctrl->namespaces_lock);
+
+	/*
+	 * Use pointer-matched xa_cmpxchg() with gfp=0: storing NULL never
+	 * allocates, and double removal from nvme_ns_remove() after
+	 * nvme_remove_nsid_range() / nvme_remove_namespaces() is a safe no-op
+	 * that cannot erase a newer ns reusing the same nsid.
+	 */
+	xa_cmpxchg(&ns->ctrl->namespaces_xa, ns->head->ns_id, ns, NULL, 0);
+	list_del_rcu(&ns->list);
 }
 
 static void nvme_alloc_ns(struct nvme_ctrl *ctrl, struct nvme_ns_info *info)
@@ -4364,6 +4384,7 @@ static void nvme_alloc_ns(struct nvme_ctrl *ctrl, struct nvme_ns_info *info)
 	struct gendisk *disk;
 	int node = ctrl->numa_node;
 	bool last_path = false;
+	int ret;
 
 	ns = kzalloc_node(sizeof(*ns), GFP_KERNEL, node);
 	if (!ns)
@@ -4425,7 +4446,14 @@ static void nvme_alloc_ns(struct nvme_ctrl *ctrl, struct nvme_ns_info *info)
 		goto out_unlink_ns;
 	}
 	blk_queue_rq_timeout(ns->queue, ctrl->io_timeout);
-	nvme_ns_add_to_ctrl_list(ns);
+	ret = nvme_ns_add_to_ctrl_list(ns);
+	if (ret) {
+		mutex_unlock(&ctrl->namespaces_lock);
+		dev_warn(ctrl->device,
+			 "failed to add nsid %u to controller namespaces: %d\n",
+			 ns->head->ns_id, ret);
+		goto out_unlink_ns;
+	}
 	mutex_unlock(&ctrl->namespaces_lock);
 	synchronize_srcu(&ctrl->srcu);
 	nvme_get_ctrl(ctrl);
@@ -4444,7 +4472,7 @@ static void nvme_alloc_ns(struct nvme_ctrl *ctrl, struct nvme_ns_info *info)
  out_cleanup_ns_from_list:
 	nvme_put_ctrl(ctrl);
 	mutex_lock(&ctrl->namespaces_lock);
-	list_del_rcu(&ns->list);
+	nvme_ns_del_from_ctrl_list(ns);
 	mutex_unlock(&ctrl->namespaces_lock);
 	synchronize_srcu(&ctrl->srcu);
  out_unlink_ns:
@@ -4511,7 +4539,7 @@ static void nvme_ns_remove(struct nvme_ns *ns)
 	del_gendisk(ns->disk);
 
 	mutex_lock(&ns->ctrl->namespaces_lock);
-	list_del_rcu(&ns->list);
+	nvme_ns_del_from_ctrl_list(ns);
 	mutex_unlock(&ns->ctrl->namespaces_lock);
 	synchronize_srcu(&ns->ctrl->srcu);
 
@@ -4637,7 +4665,7 @@ static void nvme_remove_nsid_range(struct nvme_ctrl *ctrl, u32 start, u32 end)
 		if (ns->head->ns_id >= end)
 			break;
 		if (ns->head->ns_id > start) {
-			list_del_rcu(&ns->list);
+			nvme_ns_del_from_ctrl_list(ns);
 			synchronize_srcu(&ctrl->srcu);
 			list_add_tail_rcu(&ns->list, &rm_list);
 		}
@@ -4840,6 +4868,8 @@ void nvme_remove_namespaces(struct nvme_ctrl *ctrl)
 	nvme_change_ctrl_state(ctrl, NVME_CTRL_DELETING_NOIO);
 
 	mutex_lock(&ctrl->namespaces_lock);
+	/* Destroy before list_splice_init_srcu() so its SRCU GP covers xa. */
+	xa_destroy(&ctrl->namespaces_xa);
 	list_splice_init_srcu(&ctrl->namespaces, &ns_list, &ctrl->srcu);
 	mutex_unlock(&ctrl->namespaces_lock);
 
@@ -5309,6 +5339,8 @@ static void nvme_free_ctrl(struct device *dev)
 	if (!subsys || ctrl->instance != subsys->instance)
 		ida_free(&nvme_instance_ida, ctrl->instance);
 	nvme_mpath_uninit(ctrl);
+	WARN_ON_ONCE(!xa_empty(&ctrl->namespaces_xa));
+	xa_destroy(&ctrl->namespaces_xa);
 	cleanup_srcu_struct(&ctrl->srcu);
 	nvme_auth_stop(ctrl);
 	nvme_auth_free(ctrl);
@@ -5353,6 +5385,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 
 	mutex_init(&ctrl->scan_lock);
 	INIT_LIST_HEAD(&ctrl->namespaces);
+	xa_init(&ctrl->namespaces_xa);
 	ctrl->dev = dev;
 	ctrl->ops = ops;
 	ctrl->quirks = quirks;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 18c8c3cbf..b3e7c117b 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -17,6 +17,7 @@
 #include <linux/wait.h>
 #include <linux/t10-pi.h>
 #include <linux/ratelimit_types.h>
+#include <linux/xarray.h>
 
 #include <trace/events/block.h>
 
@@ -409,6 +410,7 @@ struct nvme_ctrl {
 	struct blk_mq_tag_set *admin_tagset;
 	struct list_head namespaces;
 	struct mutex namespaces_lock;
+	struct xarray namespaces_xa;
 	struct srcu_struct srcu;
 	struct device ctrl_device;
 	struct device *device;	/* char device */

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.47.3


