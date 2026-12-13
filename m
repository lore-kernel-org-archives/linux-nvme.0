Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E36606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 10:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NcIhMmzA;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fssIEvjC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hKS8w+/vs5+MDzN4eGWWhTZEW/wKTJroHoOZLQszYMo=; b=NcIhMmzACQTov4
	kavLnp/EeKxSH7ICce5vxHeVzK30oQIP60zfYvdllcOYDH+qnzNPDgD5+9YLVMLpx9DMdK5JFSuUp
	yrh3XWrFPob77zbkfIORZyrRV+MbJSk5jiVPeXtZymfJFu52o4fmbUgAo2IdRd8uY4PJEDkcc70t2
	wSrKwpf84brmAsrKvUu4D5u3d8tOLR/Z04ADdt+sAzj3lXxoQajk2IVKI5pvh4sVG4+D7+Ppd5ZSr
	2vyLGm5Fyzb7gnNJig9hUaznf9qkCFy2AjfphNccBvkjDeYFT/YpfoC4nxjYU+YTBplkhO30OQso5
	t2a1TEtxWUt4DZoQgO0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI8-00000004eBU-1yOx;
	Sun, 13 Dec 2026 10:58:56 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI4-00000004e87-3tpf
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 10:58:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797159532; x=1828695532;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=odjl3W6sjUihTgTTb4osvptll1THyT22OoufIMQ5dig=;
  b=fssIEvjCNLBa+wSxoRuUx2gW9MLLXi4pa8XDBLwZYbZtfi/eUWl8ImSS
   GhbaJlmNqIl7txJ7r8kScMnQH5pYRpKqe6eslFxAPYNzFz53TuZtMjqDo
   Xq1omI4FkjGN1FaUAn7NCFebiiv4sUqN5Rqz2df8NfE6HLHBAshDnROR1
   pMVKt/B+YcWaDPr0rPlc4M7rCDy0WU4mLkwmov1LDcNFtYFc9Tpte5eTq
   imV0BPYs6/vtdgwfjyMKlP5t1hDvY1utkNEuZGF710MS6P7mZDvRyIBiY
   F+0IWCzEkg9Z+iUfgJGw/rg62lxY7eQbjJ34wN3qzsWL78m/ue5iPDeJ5
   Q==;
X-CSE-ConnectionGUID: RYMg3sjpTpqg8kAoeuwOHA==
X-CSE-MsgGUID: iuoO1hEqSU2S+bUAxSf9gw==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="162214936"
Received: from h199-255-45-14.hgst.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 13 Dec 2026 18:58:52 +0800
X-CSE-ConnectionGUID: OOweZmyxQ9CvdYNYbD74Gw==
X-CSE-MsgGUID: 5g6yqTIDT3OR6A5AnW4mwQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 02:58:52 -0800
X-CSE-ConnectionGUID: WWA0tjadQsOfnP/XM7ZCPQ==
X-CSE-MsgGUID: QwbK4XMtRTiE2+AUJ8Nv6A==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 13 Dec 2026 02:58:52 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v3 3/4] nvmet-rdma: track the ESTABLISHED event with a separate flag
Date: Sun, 13 Dec 2026 19:58:45 +0900
Message-ID: <20261213105846.1389508-4-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_025852_984817_3913AE08 
X-CRM114-Status: GOOD (  17.05  )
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

Since the commit 000a9f4492ab ("nvmet-rdma: disconnect only established
queues"), __nvmet_rdma_queue_disconnect() calls rdma_disconnect() only
for a queue in the LIVE state. The LIVE state tells that the rdma_cm
ESTABLISHED event was handled, because nvmet_rdma_queue_established()
moves the queue to LIVE.

However, the following patch is going to defer the transition to the
LIVE state to a work item. So the LIVE state will no longer tell whether
the event was handled. If the queue is disconnected after the
ESTABLISHED event but before the work moves it to LIVE,
rdma_disconnect() would be skipped, and the established connection would
be torn down without being disconnected.

To prepare for deferring the transition to the LIVE state, add the flag
'established'. Set the flag in nvmet_rdma_queue_established(), and check
it instead of the LIVE state. No functional change yet.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 drivers/nvme/target/rdma.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index 4fcbe50a224d..4cf027998112 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -95,6 +95,7 @@ struct nvmet_rdma_queue {
 	struct nvmet_rdma_srq   *nsrq;
 	spinlock_t		state_lock;
 	enum nvmet_rdma_queue_state state;
+	bool			established;
 	struct nvmet_cq		nvme_cq;
 	struct nvmet_sq		nvme_sq;
 
@@ -1691,6 +1692,7 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
 		goto out_unlock;
 	}
 	queue->state = NVMET_RDMA_Q_LIVE;
+	queue->established = true;
 
 	while (!list_empty(&queue->rsp_wait_list)) {
 		struct nvmet_rdma_rsp *cmd;
@@ -1710,7 +1712,7 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
 
 static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 {
-	bool disconnect = false, live = false;
+	bool disconnect = false, established = false;
 	unsigned long flags;
 
 	pr_debug("cm_id= %p queue->state= %d\n", queue->cm_id, queue->state);
@@ -1729,7 +1731,7 @@ static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 		}
 		fallthrough;
 	case NVMET_RDMA_Q_LIVE:
-		live = queue->state == NVMET_RDMA_Q_LIVE;
+		established = queue->established;
 		queue->state = NVMET_RDMA_Q_DISCONNECTING;
 		disconnect = true;
 		break;
@@ -1748,7 +1750,7 @@ static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 		 * release work: ib_drain_qp() moves the queue pair to the error
 		 * state, which ends the connection.
 		 */
-		if (live)
+		if (established)
 			rdma_disconnect(queue->cm_id);
 		queue_work(nvmet_wq, &queue->release_work);
 	}
-- 
2.56.0


