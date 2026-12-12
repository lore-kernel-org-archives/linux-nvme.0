Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF873606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9VZRhzA;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=mpyyakaq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C9lXxbf19+TnAL+QBQ92E2H766RrFpgFkYa9zay4/nA=; b=u9VZRhzA/Q7K0B
	BSUbG2E2RDBtAqWApbIsgYkA7hD9VBh42Hs/PWn1/cKjOaf4kMPNWeuZV2zH/LMTqnMHvLTi3TER5
	LZP3KYfpPSh7JrwSrAxaNiPcNfp64WYlTwy6mPRJRKTfhkcFFezf4Gv4VNODO6pJlAdqeDcDU2JS6
	WuyDglyLMdqmMcnQkhrvvHBYJw6prYHa9v7Gk+XzAH+/Zsem8PisaNKW24lznQyLpYpdfUx9N2bwG
	wD9iOmJwwMDzzFABySADA0g+tYaUyh8vM/qFbietHPHdU6QMPt10+HgA5fLoLnqkm00PYmClfy9UF
	wPzIJisOQCffgZ/SC1ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLyD-000000030gM-1QVZ;
	Sat, 12 Dec 2026 12:12:58 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxZ-000000030Vx-2SJx
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:12:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077547; x=1828613547;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=C0T1P+uTvcpXdsl48lrejFZM8bVs33RqY3WUERXwNWo=;
  b=mpyyakaqaAIrR93fZJMFM0w5/zzWI9LriVFHB0belkZ1AXjFJvpAlJSi
   izbnJb6tBbiBoIhBS90YK5WskhuQ1wIMfPfLAzUFQjCPIvvnYp2CUkAfS
   F9xTQ/8FQtqh9fBSVyuJBxB7hlhPuU4ZuV2N5L+AwF6J+PACWOzVYYFnX
   bAZdMPpcwWjvUPasxzfKbugpoWZxGlFndPugHraWZah32ow0majZcBOOo
   I/1yvW6W9et1rUMThobaZdxFg/bTpCLxIOmhSJ5ctXkQe//Gh8Uml1JNQ
   xR4QvmiYsg22PjUq4jJ7CCkGapAQzPIVj7qlxhRJtW0igvx+sdPlGkb+f
   Q==;
X-CSE-ConnectionGUID: acR+qYTJQqS8T9PDSVVb0A==
X-CSE-MsgGUID: hdDRGyjfTlqUgGBBFrA5mg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="163142993"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 12 Dec 2026 20:12:17 +0800
X-CSE-ConnectionGUID: lj4UObQNSlm4rs8vs3667g==
X-CSE-MsgGUID: bPjO7WwOSiqZXqDmBWfgeg==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 04:12:08 -0800
X-CSE-ConnectionGUID: Xp1WOHuyRlmH4I6KO0aqCw==
X-CSE-MsgGUID: zxkcRXK8QDqx6wIBUHrqLQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 12 Dec 2026 04:12:07 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 3/5] nvmet-rdma: drop waiting commands on connect failure
Date: Sat, 12 Dec 2026 21:11:59 +0900
Message-ID: <20261212121201.1189846-4-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041217_750030_E05635D3 
X-CRM114-Status: GOOD (  19.20  )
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

When a connect failure event such as RDMA_CM_EVENT_REJECTED arrives,
nvmet_rdma_queue_connect_fail() queues the release work to free the
queue, but it neither drops the commands kept on &queue->rsp_wait_list
nor changes the queue state. This is fine for an event that arrives
after the ESTABLISHED event in the current implementation:
nvmet_rdma_queue_established() executes all the commands on the list
before it returns, so the list is already empty.

However, the following patch is going to defer the command execution to
a work item, so the queue stays CONNECTING with commands on the list
after the ESTABLISHED event. A connect failure event that arrives later
would then leave those commands on the list when the queue is freed.
With an SRQ, their receive buffers would be lost.

To prepare for the following patch, drop the commands on the wait list
in nvmet_rdma_queue_connect_fail(). For this purpose, factor out the
code that drops them in __nvmet_rdma_queue_disconnect() into the new
function nvmet_rdma_drop_wait_cmds(). Also move the queue to the
DISCONNECTING state in nvmet_rdma_queue_connect_fail(), as
__nvmet_rdma_queue_disconnect() does, so that no command of the failed
connection is executed.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 drivers/nvme/target/rdma.c | 39 +++++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index 9fd0ed43fc01..b8a1c70edb28 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -1682,6 +1682,23 @@ static int nvmet_rdma_queue_connect(struct rdma_cm_id *cm_id,
 	return ret;
 }
 
+/*
+ * Drop the commands kept on rsp_wait_list. The caller holds the state lock
+ * and moves the queue out of the CONNECTING state, so that no more commands
+ * are added to the list.
+ */
+static void nvmet_rdma_drop_wait_cmds(struct nvmet_rdma_queue *queue)
+{
+	struct nvmet_rdma_rsp *rsp, *tmp;
+
+	lockdep_assert_held(&queue->state_lock);
+
+	list_for_each_entry_safe(rsp, tmp, &queue->rsp_wait_list, wait_list) {
+		list_del(&rsp->wait_list);
+		nvmet_rdma_drop_rsp(rsp);
+	}
+}
+
 static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
 {
 	unsigned long flags;
@@ -1720,15 +1737,7 @@ static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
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
-			nvmet_rdma_drop_rsp(rsp);
-		}
+		nvmet_rdma_drop_wait_cmds(queue);
 		fallthrough;
 	case NVMET_RDMA_Q_LIVE:
 		established = queue->established;
@@ -1774,8 +1783,20 @@ static void nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
 		struct nvmet_rdma_queue *queue)
 {
+	unsigned long flags;
+
 	WARN_ON_ONCE(queue->state != NVMET_RDMA_Q_CONNECTING);
 
+	/*
+	 * Drop the commands kept on rsp_wait_list, and move the queue to
+	 * DISCONNECTING so that no command of the failed connection is
+	 * executed.
+	 */
+	spin_lock_irqsave(&queue->state_lock, flags);
+	nvmet_rdma_drop_wait_cmds(queue);
+	queue->state = NVMET_RDMA_Q_DISCONNECTING;
+	spin_unlock_irqrestore(&queue->state_lock, flags);
+
 	mutex_lock(&nvmet_rdma_queue_mutex);
 	if (!list_empty(&queue->queue_list))
 		list_del_init(&queue->queue_list);
-- 
2.56.0


