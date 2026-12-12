Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387CE606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QGlvyZL2;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iWoMn1CT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MW7FQIlJ1HJmiD0BFAeYCqCfUPmOpdzM0QLiS9EpzCc=; b=QGlvyZL2PDFMke
	iI/IuvDX5c3hWbAuVLNvqC2GQXQf4K1o0oJRoMh478dletWlTTv9/mmjAcPl/cSE9AP10EhxRmRND
	uVv0ZPqK8jqw+Og1gjZjY+4bM80OUc1p83mFh6x09v2i8s1V3YI5nLgblKoIWC9a5SfJ5/qulcKZy
	K69d9TXuyQx/k2iU80xX7kg5uEfmCDfIeiffSBpaWtx9H6ofJMtk55/qE7VhBNuhkHj3mALvRDylr
	odbBcZUIqEHmvcErkDrbSrUcwyYu2j13R2kvHDAcAsMHomLYVy1gHP9SQhfAzF552ZmgCa6ABL7X/
	7bOL/Qiw4G2XvpMc/sAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxv-000000030Ya-3JkN;
	Sat, 12 Dec 2026 12:12:41 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxT-000000030Vx-49pW
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:12:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077541; x=1828613541;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UgNBKFhEVPvftNeegjDBTfdv34B+p8wy2wkbL4lTWBI=;
  b=iWoMn1CTvWIuaMf2s38RoJqQVKGxT+Y4G1DXZPCe48sn/ISctML8AVbj
   Oc0G6QetndtRtkG/VAxz/zPdKd8+x7LeeoFWm/2rPie3YG7HkIHATr8EV
   H+5eGmJQ7irM7/fimOIQ/Ft5lBUydU81NLJ+FGpp2tlb1rL9mvz7SdYfH
   z56uDD5o6QHruY4vmYmUE998eAxwaSd15LSmbNkS5h55vs3TrGBP4FB3Z
   czau6zScyFx1ui1EnR3H0CuRMqVHk1nXVDTviJgy2bZO7YIN+dznQpbyn
   lnCGvs0UFygtxZ0mLr+SbJQXW42PBtrvcJx2ICGnaLMuWPg1PCt2Cr7cc
   w==;
X-CSE-ConnectionGUID: lAJeIGI1Q1G0bMLY1bSp+Q==
X-CSE-MsgGUID: BzKCdMmGQRK5/IpPxsahKQ==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="163142991"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 12 Dec 2026 20:12:16 +0800
X-CSE-ConnectionGUID: EG+HgwQFQRm77aZKBiAf7A==
X-CSE-MsgGUID: DYqKP+niRSqcIiHkJTwWsw==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 04:12:06 -0800
X-CSE-ConnectionGUID: 2o6XhHRcT5Czg3C8GhY6Ig==
X-CSE-MsgGUID: ZMMVqfqcRjedWH9LHsGesw==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 12 Dec 2026 04:12:05 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 2/5] nvmet-rdma: track the ESTABLISHED event with a separate flag
Date: Sat, 12 Dec 2026 21:11:58 +0900
Message-ID: <20261212121201.1189846-3-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041212_904978_11E51D64 
X-CRM114-Status: GOOD (  16.80  )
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

However, the following patches are going to defer the transition to the
LIVE state to a work item, and keep the queue CONNECTING while the work
executes the first commands. So the LIVE state will no longer tell
whether the event was handled. This means that a queue disconnected
while the work executes its commands would skip rdma_disconnect(). Then
the teardown could wait for the RDMA operations started by the work
until the transport retry timeout.

To prepare for deferring the transition to the LIVE state, add the flag
'established'. Set the flag in nvmet_rdma_queue_established(), and check
it instead of the LIVE state. No functional change.

Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 drivers/nvme/target/rdma.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index 86efc63885e1..9fd0ed43fc01 100644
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


