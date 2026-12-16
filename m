Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB0A606A331
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 02:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S5cfXoPV;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=hHA3ylZU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5S5Ypf4RyMmwLYKS6VQ+59fvERTxQ9K6QyeVeRtxQY8=; b=S5cfXoPVs7j596
	JnZSAOWQHlPK/HG0iDolY+7JzOWYDfKDFLWrANA93uvZWycA7WXz8+P5REvmOa92iFxiCaNkRzF2/
	un34Ml3XMHf0TYK8AttebUj0H9QxvdjLjPIkV/nLWkc3iF+fgyXDiOpizXs67nTA+bN9FPiSwO0Rf
	+zNZvn1kzOzC6TrkfCKXf7iYB/yyZrRgIhoCO34tZWYoxx2TxKnt7T3wy0h1oZ5LEkhok2QjGXEpo
	Y5ftRgKIF48cH7+ypDd03kDG15V4V1nHDDiKFXgWBShCObdK3GbNh7MK0Z9pnvHqtOF6KZPWQdndm
	O0nqUNwenGcq0bviZxyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdej9-0000000C69v-1oLx;
	Wed, 16 Dec 2026 02:26:47 +0000
Received: from esa1.hgst.iphmx.com ([68.232.141.245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdej5-0000000C68O-22p8
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 02:26:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797388003; x=1828924003;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2yUVung2VJsm+EbSBrLxIiNaT6BNP3UY7tZrpJgmU/U=;
  b=hHA3ylZU2GtNSDI5x8qrjY2+18k1YW8t4qH4EJeEp/ZMfYql/R/rCf6W
   qJyC3xegPQzXDYLKj/p3sdPCYRwON2mSIf1+4rsrsTNF+n8E3TUACl52j
   vgyiPMz8vQ3draBgVy4haxqvXlJE22l3EAJuRlhdkG+TzRLvPI/7XJmWv
   6Y9Ygeps1aU42wUboVWfxJl93z2jl4+1A+JphqSgiJMmbAo4h6gU2FCte
   tsCzdbzymhBcIW+P5mOHNvAgrHzo979gfCI9Cj2gTxfNozCqFtLEN8qcZ
   RSIJKTFhLo7NVfre4adl1onXDrorfZN9QYwOwD5SZrba8fpCP2V/sRfVA
   A==;
X-CSE-ConnectionGUID: 8n+ojyPkSteTXJbOAP1R/g==
X-CSE-MsgGUID: +N9zBhO2R++22NVrQWAs7g==
X-IronPort-AV: E=Sophos;i="6.29,104,1794844800"; 
   d="scan'208";a="163426855"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 16 Dec 2026 10:26:43 +0800
X-CSE-ConnectionGUID: /pX1cSpuR22kxmS4aN4PRw==
X-CSE-MsgGUID: jpjDuPewS8OALJlkabm4Kw==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 18:26:43 -0800
X-CSE-ConnectionGUID: mBgvZ+C/T3GhOci8bAVSRg==
X-CSE-MsgGUID: 39HSx8PWSoKBK7hhKewonA==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 15 Dec 2026 18:26:42 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v4 1/3] nvmet-rdma: queue the release work under the mutex on connect failure
Date: Wed, 16 Dec 2026 11:26:37 +0900
Message-ID: <20261216022639.1927754-2-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
References: <20261216022639.1927754-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_182643_532899_C668C13B 
X-CRM114-Status: GOOD (  16.67  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 80095787f776 ("nvmet-rdma: queue the release work under the
mutex") fixed the problem of queuing release work without the
nvmet_rdma_queue_mutex. The same problem is left in the path of queue
connection failure. nvmet_rdma_queue_connect_fail() unlinks the queue
from nvmet_rdma_queue_list under nvmet_rdma_queue_mutex. However, it
queues the release work without holding the mutex. In this window,
nvmet_rdma_remove_one() can run. It does not find the queue on the list,
and its flush_workqueue(nvmet_wq) does not wait for the release work,
which is not queued yet. The release work then runs after the device
removal, and destroys the QP and the CQ of the removed device.

Also, nvmet_rdma_queue_connect_fail() queues the release work even when
the queue is no longer on the list. In that case, another context such
as nvmet_rdma_remove_one() has already unlinked the queue and queued the
release work. In this case, the release work runs twice, and the second
run accesses the queue that the first run freed.

To fix them, call nvmet_rdma_queue_disconnect() from
nvmet_rdma_queue_connect_fail(). It queues the release work under the
mutex, and only when it unlinks the queue. For a CONNECTING queue,
__nvmet_rdma_queue_disconnect() also drops the commands kept on
&queue->rsp_wait_list and moves the queue to the DISCONNECTING state, so
that no command of the failed connection is executed.

Fixes: f1d4ef7d8883 ("nvmet-rdma: register ib_client to not deadlock in device removal")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 drivers/nvme/target/rdma.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index f386c388da18..e7dd5903bdfd 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -1762,13 +1762,8 @@ static void nvmet_rdma_queue_connect_fail(struct rdma_cm_id *cm_id,
 {
 	WARN_ON_ONCE(queue->state != NVMET_RDMA_Q_CONNECTING);
 
-	mutex_lock(&nvmet_rdma_queue_mutex);
-	if (!list_empty(&queue->queue_list))
-		list_del_init(&queue->queue_list);
-	mutex_unlock(&nvmet_rdma_queue_mutex);
-
 	pr_err("failed to connect queue %d\n", queue->idx);
-	queue_work(nvmet_wq, &queue->release_work);
+	nvmet_rdma_queue_disconnect(queue);
 }
 
 /**
-- 
2.56.0


