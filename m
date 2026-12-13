Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AC5606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 10:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fimyb9+u;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=NNfRFZfh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWcavqpbRnQLB9OJ8eSwmimyIBIUT/Aziz7lqoGxmSg=; b=fimyb9+uO+vtfH
	gLv+4U1d2ZtPJVQMMWypGc1LqUJHDgHuLjfUXFMBq4nNqq7smjZufPZlmg1BS9Jqm15gBMa0bcdYu
	9yhxVtds3MDzgP8PiVBI29Is9CSiWTrKxTTPTv4YBpbq8JtBUeWO5nd41JYeP//Dl9F5eXaDhZgec
	/LA1Dr3lAYvEci+mXIYz24mHUeOwcapl5BuiexJrBfQtu1jRM0he00p3s6n1tR9D4hXPSsXVnVgY5
	qDHjH96ObHQJV8fEK8jjmKI9EQpbYaUH7ivN0aO3IkfJlilyVf/87Pb+XhS67+KQ1/k7s0p8stK7y
	G22vBy/crF5N69dmjwkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI8-00000004eAs-17rS;
	Sun, 13 Dec 2026 10:58:56 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI3-00000004e7g-3nn8
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 10:58:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797159531; x=1828695531;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LEomGBYCYNe4cQ/W71I5gJ/IdJgX7cIqXVtepsLoAXI=;
  b=NNfRFZfhQ5L5rQaVkyE97YUc8y1NdUZoTLiRHOWmYgA4zXgakHKY0akN
   eZJewIH4Y5HD757e4nr47y3wiSdEAOqqCJkEZw/FjnW1WtG/hkeULEDzG
   iwMpAasXjb8saIQ8LER45AuHvHAj2tCywPlthbWox1IfKY8gMSXdgMRes
   ksgpvaClk+j6Kz6kSnDaoKMKXFt7rmGc7zilXf+psiU/y9TFTlqbBf+VQ
   SU5GCctx7vIdWtI8uIxDuT9d/iIYnp7tU62YcmQA2utRQLfM67UTgQgia
   qlmpc7j4XypvliojEDIhHGdm72Kn8G9JCwagcqW1M9VwMdw53o3NEriTS
   w==;
X-CSE-ConnectionGUID: uk2CGq3UTW6zSRrn+45WgQ==
X-CSE-MsgGUID: UPvhr8ddQAmob6V7t4v4qg==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="162214934"
Received: from h199-255-45-14.hgst.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 13 Dec 2026 18:58:51 +0800
X-CSE-ConnectionGUID: 8l+5ETwdTU6s6tw+UhAmLw==
X-CSE-MsgGUID: YGNWo/AhQqGFpTxjeoG/vQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 02:58:51 -0800
X-CSE-ConnectionGUID: pwiwD1jmT7ubOLBwx3TudQ==
X-CSE-MsgGUID: mPzVcZ7qT7C0A3qTd8psdQ==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 13 Dec 2026 02:58:51 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v3 2/4] nvmet-rdma: repost SRQ receive buffers of dropped commands
Date: Sun, 13 Dec 2026 19:58:44 +0900
Message-ID: <20261213105846.1389508-3-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_025851_951946_7B17BF27 
X-CRM114-Status: GOOD (  16.57  )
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
index e7dd5903bdfd..4fcbe50a224d 100644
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


