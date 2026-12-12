Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8A4606A325
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dylQ4U3V;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=FUk8SdIQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vj97obG2AwsJNWE2/wfB4KjSYxYcKvjLxb2520SS1Pg=; b=dylQ4U3VcylE9F
	zfeQHEeczkSBW/Ks6TbEQUiS7RLFWRqYRgAa4uI7dRHrdegiNJxq5IMGLAwhf+dGLxGEZ/HWFlh5F
	4rbgQa+BKCGo/PSE4u/+focTPjxgeaN5icFT8MeRlSvj5z6wPcdVxDWdHbd9KikRNXn/YkF+wyCdO
	Wsmm+PQLbJcvzmmRCxK1j92vJlikoaVGYxyJaQphM2NDyNs28xt8ZQ6s8nrrs1uMzVug7dkkzj6bY
	vD5Zc8cEofCxchAMUAl6+n5YTTq93Jfw0g4BdBoU2bilmEBY7werCYRecAMnH+zLhf7vuvhlqj4x7
	s2GOppaxMksv6hGj79Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLyC-000000030fM-0eQe;
	Sat, 12 Dec 2026 12:12:56 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxT-000000030Vv-49fC
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:12:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077541; x=1828613541;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=C4gUFPid7+QHZtthtsV2+56SlB5kZhetrbgHobjMHWA=;
  b=FUk8SdIQscqZe3g4Ng43l4rjs4gubDK7C6f/bk1fYSpWCICfi4VhrVm2
   em03uqRg6a0odNm4pMqkLu3YPd3ob+hhQrhjLsZZ6tS+SHAalDrzHt005
   RxpvDN8a2G/19mz/11rVM0r7c9Zq45HzbrTh4Fg4IZq5HSsAf1/hX3oET
   sVGHTu+6Hbwi8ImdEo3P6JY0zjaqxVq+QFK1wEK7XVLsyxWygiCxuwKfJ
   AeODbhZmy4rZK7BOPeq3kOFfbGWeUT3/NALjN17pLQJRrgx1scR/cZnle
   RnAmPd0ByAkutX7KlEkDRDwi2kzo7PwXvwqjORr2L0Vx8qs9OuX2S4Onj
   Q==;
X-CSE-ConnectionGUID: UGntEHyWSpOg0RU3CsVK3g==
X-CSE-MsgGUID: b1TjGewzRUGgPZwyJrIOZQ==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="163142988"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 12 Dec 2026 20:12:14 +0800
X-CSE-ConnectionGUID: V53fwL2RTaW7ZSfj8suaRg==
X-CSE-MsgGUID: 3g0VqI3dRzeoJVBQogRmgg==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 04:12:05 -0800
X-CSE-ConnectionGUID: TlKWy6JHTMO7DZBicTRiFg==
X-CSE-MsgGUID: Br8ZhnivSROkIJaJu9c6hQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 12 Dec 2026 04:12:04 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 1/5] nvmet-rdma: repost SRQ receive buffers of dropped commands
Date: Sat, 12 Dec 2026 21:11:57 +0900
Message-ID: <20261212121201.1189846-2-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041212_892867_AF70166E 
X-CRM114-Status: GOOD (  16.89  )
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

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 drivers/nvme/target/rdma.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c388da18..86efc63885e1 100644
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
@@ -1026,7 +1038,7 @@ static bool nvmet_rdma_recv_not_live(struct nvmet_rdma_queue *queue,
 	else if (queue->state == NVMET_RDMA_Q_CONNECTING)
 		list_add_tail(&rsp->wait_list, &queue->rsp_wait_list);
 	else
-		nvmet_rdma_put_rsp(rsp);
+		nvmet_rdma_drop_rsp(rsp);
 	spin_unlock_irqrestore(&queue->state_lock, flags);
 	return ret;
 }
@@ -1713,7 +1725,7 @@ static void __nvmet_rdma_queue_disconnect(struct nvmet_rdma_queue *queue)
 					       struct nvmet_rdma_rsp,
 					       wait_list);
 			list_del(&rsp->wait_list);
-			nvmet_rdma_put_rsp(rsp);
+			nvmet_rdma_drop_rsp(rsp);
 		}
 		fallthrough;
 	case NVMET_RDMA_Q_LIVE:
-- 
2.56.0


