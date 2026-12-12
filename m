Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A31606A31D
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=evxJ6bJB;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ZJZwjizm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6ATDm+N3Mfs0OP4QvWHHgmubzHHmkAzvxC5FWWfN1LM=; b=evxJ6bJBc/uARK
	Kf4R1hcKa2QR3vp28A8wYuMnP9SzK8UNV8xNqHRCIvUdEZVTs6N6CE6N61cXv5leP1JDnMkQErQkT
	i+ydtfkYue0El8XzI0/gFZhI9W2fLYbCCL6ISbY6ZlQcn76Mqf0cjQKlfG4RKgEpUipxIhq+xZmaM
	OXSRiZ1ef7TFKVMddu7Ayt1XgBpBvV7k7BSQBTFHC8Q/WLrGrq0q4uCHpHDvhIaBFZDQaRyXl+wED
	hbNE7fUbcm2XJW/nN6ouLt3D1nusQegBsIAV1PsDvpPwLEvmqLmkuffo6Xdw+ZCaOEJQSkAejmmcP
	QWuOlwlelvDy2ekLAJFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLyV-000000030n4-2dSi;
	Sat, 12 Dec 2026 12:13:15 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxZ-000000030Vs-2SHe
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:12:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077547; x=1828613547;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7Vw2brA1b78I/KLMFQrAfR1AT0OgBPlyR3WU1CbXez4=;
  b=ZJZwjizm31zcJiHG+5o4szp8QeE6FQ0YgyW8LGLU5bKYgzWqS6M0xbjG
   6EGfl7+Taclo0TvU3N76W6ITmAynfDF9SzZbbH8R6//5K3f+RCzQLtpVg
   TVLvpKxvd8pEcWxuw2F32XF3V0VuPAOiZoy5S4LM5VE8yrT/gRziNMlF4
   M8H2F67J7sTrvlEHBbUhsUHsa0wYNWBfI7/rDU1jM/G5i1U3WLWX+cwni
   hJZsdD74vMcjD/xuCnEgXkhogZF6NdCitgGSZO4ooT1IKDvi4L8bA/d9P
   QI+1xWHqlDn/mW2T8Vc1LvrFr5AupD5NQMEABqm2NlMV0lA07+OJ9h+pj
   Q==;
X-CSE-ConnectionGUID: d7vFm/rMR4Kimbj9h79PVw==
X-CSE-MsgGUID: PH8z/neYQIalE/HSgbiz1g==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="163142994"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 12 Dec 2026 20:12:19 +0800
X-CSE-ConnectionGUID: mBuDeeVNTM6TlSs8aFC08Q==
X-CSE-MsgGUID: Ap03ZHAjQRimTrOCzH2V7w==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 04:12:09 -0800
X-CSE-ConnectionGUID: 93XU1GkvTCmywVbutTp3nQ==
X-CSE-MsgGUID: k+VGT63fTIq4fJMvaR8bvg==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 12 Dec 2026 04:12:08 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 4/5] nvmet-rdma: handle commands of established queue outside the CM handler
Date: Sat, 12 Dec 2026 21:12:00 +0900
Message-ID: <20261212121201.1189846-5-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041217_731866_F575D6CC 
X-CRM114-Status: GOOD (  25.73  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RDMA target keeps the command capsules received before a queue
becomes LIVE in &queue->rsp_wait_list, and nvmet_rdma_queue_established()
executes them when the rdma_cm ESTABLISHED event arrives. The rdma_cm
calls the event handler with id_priv->handler_mutex held, and the
command execution takes nvmet locks: for example, the Fabrics Connect
command takes nvmet_config_sem in nvmet_find_get_subsys(). On the other
hand, nvmet_port_subsys_drop_link() holds nvmet_config_sem and calls
rdma_destroy_id(), which takes handler_mutex, through
nvmet_disable_port(). This inverts the lock order and results in the
lockdep WARN below:

    WARNING: possible circular locking dependency detected
    rm/7346 is trying to acquire lock:
     (&id_priv->handler_mutex){+.+.}-{4:4}, at: rdma_destroy_id+0x17/0x20 [rdma_cm]
    but task is already holding lock:
     (nvmet_config_sem){++++}-{4:4}, at: nvmet_port_subsys_drop_link+0x52/0x340 [nvmet]

    -> #1 (nvmet_config_sem){++++}-{4:4}:
           down_read+0xa6/0x530
           nvmet_find_get_subsys+0x1f4/0x630 [nvmet]
           nvmet_ctrl_find_get+0xaa/0x320 [nvmet]
           nvmet_execute_io_connect+0x1e0/0x480 [nvmet]
           nvmet_rdma_execute_command+0x18e/0x480 [nvmet_rdma]
           nvmet_rdma_handle_command+0x428/0xb30 [nvmet_rdma]
           nvmet_rdma_cm_handler+0x8a8/0x30f0 [nvmet_rdma]
           cma_cm_event_handler+0xb0/0x3c0 [rdma_cm]
           cma_ib_handler+0x28a/0x9b0 [rdma_cm]
           cm_process_work+0x4b/0x3e0 [ib_cm]
           cm_work_handler+0x2485/0xac10 [ib_cm]

    -> #0 (&id_priv->handler_mutex){+.+.}-{4:4}:
           rdma_destroy_id+0x17/0x20 [rdma_cm]
           nvmet_rdma_disable_port+0x44/0x300 [nvmet_rdma]
           nvmet_rdma_remove_port+0x42/0x60 [nvmet_rdma]
           nvmet_disable_port+0x120/0x1f0 [nvmet]
           nvmet_port_subsys_drop_link+0x261/0x340 [nvmet]
           configfs_unlink+0x36d/0x790
           vfs_unlink+0x278/0xb40
           filename_unlinkat+0x31d/0x670
           __x64_sys_unlinkat+0xae/0x100

    other info that might help us debug this:

     Possible unsafe locking scenario:

           CPU0                    CPU1
           ----                    ----
      lock(nvmet_config_sem);
                                   lock(&id_priv->handler_mutex);
                                   lock(nvmet_config_sem);
      lock(&id_priv->handler_mutex);

     *** DEADLOCK ***

The inversion has existed since the driver was introduced. It became
easy to trigger after the commit 2a8513091d2f ("nvme-rdma: parallelize
I/O queue allocation and startup") changed the timing of the host's I/O
queue setup, so that the capsules reach the target before the
ESTABLISHED event more often. The WARN can be recreated by repeating the
blktests test case nvme/004 or nvme/031 for the rdma transport with the
rxe driver. The deadlock itself can be recreated by adding delays to the
siw, nvme-rdma and nvmet-rdma drivers [1]. This shows that the deadlock
can happen in real use cases, although it is rare.

To avoid the deadlock, execute the commands outside the CM handler. Add
the work item establish_work, and queue it on nvmet_wq from
nvmet_rdma_queue_established(). The work moves the queue to LIVE and
executes the commands on rsp_wait_list, as
nvmet_rdma_queue_established() did. If the queue is disconnected before
the work runs, __nvmet_rdma_queue_disconnect() or
nvmet_rdma_queue_connect_fail() has already dropped the commands and
moved the queue out of the CONNECTING state, so the work does nothing.
nvmet_rdma_free_queue() cancels the work before it destroys the queue.

Since the queue now stays CONNECTING after the ESTABLISHED event until
the work runs, the queue state alone no longer tells whether the event
has arrived. The previous two patches prepared for this change:
__nvmet_rdma_queue_disconnect() checks the 'established' flag instead of
the LIVE state, and nvmet_rdma_queue_connect_fail() drops the commands
kept on the list. Also check the flag in nvmet_rdma_queue_established()
to keep warning when the ESTABLISHED event arrives more than once.

Link: https://lore.kernel.org/linux-rdma/av-vJXx2CZppcnAW@shinmob/ [1]
Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 drivers/nvme/target/rdma.c | 52 ++++++++++++++++++++++++++++++--------
 1 file changed, 42 insertions(+), 10 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index b8a1c70edb28..bcd442274a29 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -104,6 +104,7 @@ struct nvmet_rdma_queue {
 	struct nvmet_rdma_cmd	*cmds;
 
 	struct work_struct	release_work;
+	struct work_struct	establish_work;
 	struct list_head	rsp_wait_list;
 	struct list_head	rsp_wr_wait_list;
 	spinlock_t		rsp_wr_wait_lock;
@@ -170,6 +171,7 @@ static void nvmet_rdma_read_data_done(struct ib_cq *cq, struct ib_wc *wc);
 static void nvmet_rdma_write_data_done(struct ib_cq *cq, struct ib_wc *wc);
 static void nvmet_rdma_qp_event(struct ib_event *event, void *priv);
 static void nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue);
+static void nvmet_rdma_establish_queue_work(struct work_struct *work);
 static void nvmet_rdma_free_rsp(struct nvmet_rdma_device *ndev,
 				struct nvmet_rdma_rsp *r);
 static int nvmet_rdma_alloc_rsp(struct nvmet_rdma_device *ndev,
@@ -1031,8 +1033,9 @@ static bool nvmet_rdma_recv_not_live(struct nvmet_rdma_queue *queue,
 
 	spin_lock_irqsave(&queue->state_lock, flags);
 	/*
-	 * recheck queue state is not live to prevent a race condition
-	 * with RDMA_CM_EVENT_ESTABLISHED handler.
+	 * Recheck the queue state under the state lock to prevent a race
+	 * with nvmet_rdma_establish_queue_work(), which moves the queue to
+	 * the LIVE state.
 	 */
 	if (queue->state == NVMET_RDMA_Q_LIVE)
 		ret = false;
@@ -1404,6 +1407,7 @@ static void nvmet_rdma_free_queue(struct nvmet_rdma_queue *queue)
 {
 	pr_debug("freeing queue %d\n", queue->idx);
 
+	cancel_work_sync(&queue->establish_work);
 	nvmet_sq_destroy(&queue->nvme_sq);
 	nvmet_cq_put(&queue->nvme_cq);
 
@@ -1512,6 +1516,7 @@ nvmet_rdma_alloc_queue(struct nvmet_rdma_device *ndev,
 	spin_lock_init(&queue->state_lock);
 	queue->state = NVMET_RDMA_Q_CONNECTING;
 	INIT_LIST_HEAD(&queue->rsp_wait_list);
+	INIT_WORK(&queue->establish_work, nvmet_rdma_establish_queue_work);
 	INIT_LIST_HEAD(&queue->rsp_wr_wait_list);
 	spin_lock_init(&queue->rsp_wr_wait_lock);
 	INIT_LIST_HEAD(&queue->queue_list);
@@ -1699,17 +1704,20 @@ static void nvmet_rdma_drop_wait_cmds(struct nvmet_rdma_queue *queue)
 	}
 }
 
-static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
+/*
+ * Move the queue to the LIVE state and execute the commands which were
+ * received before the queue became LIVE.
+ */
+static void nvmet_rdma_establish_queue_work(struct work_struct *work)
 {
+	struct nvmet_rdma_queue *queue =
+		container_of(work, struct nvmet_rdma_queue, establish_work);
 	unsigned long flags;
 
 	spin_lock_irqsave(&queue->state_lock, flags);
-	if (queue->state != NVMET_RDMA_Q_CONNECTING) {
-		pr_warn("trying to establish a connected queue\n");
+	if (queue->state != NVMET_RDMA_Q_CONNECTING)
 		goto out_unlock;
-	}
 	queue->state = NVMET_RDMA_Q_LIVE;
-	queue->established = true;
 
 	while (!list_empty(&queue->rsp_wait_list)) {
 		struct nvmet_rdma_rsp *cmd;
@@ -1727,6 +1735,29 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
 	spin_unlock_irqrestore(&queue->state_lock, flags);
 }
 
+static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&queue->state_lock, flags);
+	if (queue->state != NVMET_RDMA_Q_CONNECTING || queue->established) {
+		pr_warn("trying to establish a connected queue\n");
+		goto out_unlock;
+	}
+
+	/*
+	 * Defer the command execution and the transition to the LIVE state to
+	 * nvmet_wq. This avoids acquiring nvmet locks here. The queue stays
+	 * CONNECTING until the work runs, so record the event separately for
+	 * __nvmet_rdma_queue_disconnect().
+	 */
+	queue->established = true;
+	queue_work(nvmet_wq, &queue->establish_work);
+
+out_unlock:
+	spin_unlock_irqrestore(&queue->state_lock, flags);
+}
+
 static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 {
 	bool disconnect = false, established = false;
@@ -1788,9 +1819,10 @@ static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
 	WARN_ON_ONCE(queue->state != NVMET_RDMA_Q_CONNECTING);
 
 	/*
-	 * Drop the commands kept on rsp_wait_list, and move the queue to
-	 * DISCONNECTING so that no command of the failed connection is
-	 * executed.
+	 * The ESTABLISHED event may have queued establish_work, which leaves
+	 * the queue CONNECTING with commands on rsp_wait_list. Drop them, and
+	 * move the queue to DISCONNECTING so that neither the work nor
+	 * nvmet_rdma_recv_done() executes commands of the failed connection.
 	 */
 	spin_lock_irqsave(&queue->state_lock, flags);
 	nvmet_rdma_drop_wait_cmds(queue);
-- 
2.56.0


