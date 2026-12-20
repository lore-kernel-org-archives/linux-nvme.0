Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F69A606A325
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 02:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WdT/vlMh;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FHWsuZ++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7DyHkJ8zqK9Q2Y0i7azXRNFp0cTeHaAY32msEoBJfLM=; b=WdT/vlMhwQnrPd
	xSHkr6p+QjAAllpu2JUFA1Kxt92pLLi/UjxpHbMTH5X/ixM4IcJs1/39elq6OVsK64eWukv5L9qQs
	csPtCWzjE/dUJGoidGw9YPKwwGeypK5gASy/JPjx9unmxQDH6uwNhB138oVMlMjSZZ2lJCdqr3+7N
	zKWIrZS01UZ67h4RdNvLiySGqWc5qNH1aqddXLhUhJJQeuTJQg66ChugX2WWCTIha/gtvOT3x/aSp
	nr6bsyHFZYSBuX6ieO9VAkQmQRjnZtZSkMOL5oynmClUC/061MYtqvQqSFhGzf40ACjrBXgRfIP3C
	iLgHJg7Au3cAeFurAXug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6rn-00000005cx6-3ZWe;
	Sun, 20 Dec 2026 02:41:43 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6rj-00000005cuY-2FVd
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 02:41:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797734499; x=1829270499;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=16KNvYzyYZH1T2BOclEjiq3C9Q65rNA/570RAwOShEc=;
  b=FHWsuZ++/JRJoVuyjiB/fBOHkFnK3ZUF2SccskCS+Sb24sQBSyiWprrI
   Gej34Nyw22ufUS/juf33SinbViLKNmoJ3RRAMy1TYoeQeuE2qCcvc0O13
   4+qjmFeeJzsOwVdamCi7TZopTCY5Ab5v1+5RHcK5v/XhPkohe3mil010G
   hx9Bvzoa698FZsvFnGaJjD7x2xoggboUdhtlDgQuxhc+RMKTUZP7Nyhq2
   TuKnhRlBDD1ygQyGadLVGponGei6rSLqEgWv2Pve/jSUx132BPQFdtC4L
   8VqBa+3FDY2guD0LurqpzehANJKtzNj0kOEXawez9rkasr9cgRqqBV4pU
   w==;
X-CSE-ConnectionGUID: 8DgKQtaVR42+Q70ZmlYkLQ==
X-CSE-MsgGUID: RxnA4E00QYG01t4L7V0MBA==
X-IronPort-AV: E=Sophos;i="6.29,116,1794844800"; 
   d="scan'208";a="162805871"
Received: from uls-op-cesaip02.wdc.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 20 Dec 2026 10:41:37 +0800
X-CSE-ConnectionGUID: M7DEqS86TYmxN/9u6P+nPw==
X-CSE-MsgGUID: lSQYM0NBQ3C8lc/ZkIV9jA==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 19 Dec 2026 18:41:38 -0800
X-CSE-ConnectionGUID: 3gkhfBsBROutKCBQXkXC0A==
X-CSE-MsgGUID: y/0u0C2YTiycu0Ap019hVA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 19 Dec 2026 18:41:37 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v5 2/3] nvmet-rdma: repost SRQ receive buffers of dropped commands
Date: Sun, 20 Dec 2026 11:41:32 +0900
Message-ID: <20261220024133.2776223-3-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261220024133.2776223-1-shinichiro.kawasaki@wdc.com>
References: <20261220024133.2776223-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_184139_595827_00B4EEB7 
X-CRM114-Status: GOOD (  19.60  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet-rdma drops commands without executing them in two places.
nvmet_rdma_recv_not_live() drops a command received after the queue
started disconnecting, and __nvmet_rdma_queue_disconnect() drops the
commands on the wait list of the disconnecting queue. Both just release
the responses, so the receive buffers of the commands are not posted
back to the receive queue. This is fine when the queue does not use SRQ,
because the buffers are freed together with the queue. However, when the
queue uses SRQ, the buffers belong to the SRQ shared by all queues of
the device and are not freed with the queue. Then each dropped command
leaks one receive buffer out of the SRQ until all queues using the
device are freed. While other queues keep using the device, a host that
connects and disconnects repeatedly can drain the SRQ, which can stall
all queues using it.

To avoid the buffer leak, add nvmet_rdma_drop_rsp() which posts the
receive buffer back to the SRQ, so that the device can use it again,
before it releases the response. Use the function in both places.
Call it after releasing the state lock. The state lock is held with
IRQs disabled, and reposting the buffers can take long.

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 drivers/nvme/target/rdma.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index e7dd5903bdfd..80cb686fade9 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -510,6 +510,18 @@ static int nvmet_rdma_post_recv(struct nvmet_rdma_device *ndev,
 	return ret;
 }
 
+/*
+ * Release a response whose command capsule is not executed. The receive buffer
+ * of a queue is freed with the queue, but the one of an SRQ is shared by all
+ * queues of the device, so post it again.
+ */
+static void nvmet_rdma_drop_rsp(struct nvmet_rdma_rsp *rsp)
+{
+	if (rsp->cmd->nsrq)
+		nvmet_rdma_post_recv(rsp->queue->dev, rsp->cmd);
+	nvmet_rdma_put_rsp(rsp);
+}
+
 static void nvmet_rdma_process_wr_wait_list(struct nvmet_rdma_queue *queue)
 {
 	unsigned long flags;
@@ -1014,7 +1026,7 @@ static bool nvmet_rdma_recv_not_live(struct nvmet_rdma_queue *queue,
 		struct nvmet_rdma_rsp *rsp)
 {
 	unsigned long flags;
-	bool ret = true;
+	bool ret = true, drop = false;
 
 	spin_lock_irqsave(&queue->state_lock, flags);
 	/*
@@ -1026,8 +1038,10 @@ static bool nvmet_rdma_recv_not_live(struct nvmet_rdma_queue *queue,
 	else if (queue->state == NVMET_RDMA_Q_CONNECTING)
 		list_add_tail(&rsp->wait_list, &queue->rsp_wait_list);
 	else
-		nvmet_rdma_put_rsp(rsp);
+		drop = true;
 	spin_unlock_irqrestore(&queue->state_lock, flags);
+	if (drop)
+		nvmet_rdma_drop_rsp(rsp);
 	return ret;
 }
 
@@ -1698,23 +1712,17 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
 
 static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 {
+	struct nvmet_rdma_rsp *rsp, *tmp;
 	bool disconnect = false, live = false;
 	unsigned long flags;
+	LIST_HEAD(wait_list);
 
 	pr_debug("cm_id= %p queue->state= %d\n", queue->cm_id, queue->state);
 
 	spin_lock_irqsave(&queue->state_lock, flags);
 	switch (queue->state) {
 	case NVMET_RDMA_Q_CONNECTING:
-		while (!list_empty(&queue->rsp_wait_list)) {
-			struct nvmet_rdma_rsp *rsp;
-
-			rsp = list_first_entry(&queue->rsp_wait_list,
-					       struct nvmet_rdma_rsp,
-					       wait_list);
-			list_del(&rsp->wait_list);
-			nvmet_rdma_put_rsp(rsp);
-		}
+		list_splice_init(&queue->rsp_wait_list, &wait_list);
 		fallthrough;
 	case NVMET_RDMA_Q_LIVE:
 		live = queue->state == NVMET_RDMA_Q_LIVE;
@@ -1726,6 +1734,11 @@ static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 	}
 	spin_unlock_irqrestore(&queue->state_lock, flags);
 
+	list_for_each_entry_safe(rsp, tmp, &wait_list, wait_list) {
+		list_del(&rsp->wait_list);
+		nvmet_rdma_drop_rsp(rsp);
+	}
+
 	if (disconnect) {
 		/*
 		 * Over iWARP rdma_disconnect() sleeps until the CM has handled
-- 
2.56.0


