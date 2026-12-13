Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F9D606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 10:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACht7/kp;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=jzwWpPx4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Hy2vIMeArX28BHbgZXvLZYIB3ssQW1hjGS+pLpwNLgg=; b=ACht7/kpMwSox9
	IJwUqSYq8GzY7te0LTRXxWeRWLuOxgCV96u6XhsWkFDHuaQJXh97dyBhrGOYIsRsCE/r8/SKTwc+W
	fsFfM83NetdJX1zgjhXhM7gRJOT1waRxI3bWOoMCxRVQtzbop0ZGybDjZytvzaV0pj7/Klqgp0nJX
	IujQVzOibpt+JQxk35t2zzUVw0XH6O0my94QBcK2lnVvGCoTzqDc3p2sQlLbb+O1mCifbfWp4O21R
	4K5BOjzxGb8pKM01UC/wij9WrJNaATeZlJgCJ4929xm3KVgT24VzgVvD5zZDNIzOKn3E+oplXOdhW
	uiDMbBJ7zMI4bN3cpFtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI5-00000004e9K-0WeJ;
	Sun, 13 Dec 2026 10:58:53 +0000
Received: from esa5.hgst.iphmx.com ([216.71.153.144])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchI3-00000004e87-1txx
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 10:58:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797159531; x=1828695531;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SaUJGq9iS9sN4w0CoBBqNIjsV1U4Uz+KKXTrJ9Nt9rs=;
  b=jzwWpPx4Em1DDVOuND2txLe/9cIVNycgfcZ5R6erulgH3VKWeX3sSnbv
   4pZxtN2Fbx/3QnOwUuw5SjH7iAVMH11AhaVqPePFZe2B9sejBKWHD0ovC
   XXKuB/qvNv8sJCXRbdhg2KbYWGG3mIcEd5hdRmwjAAmCSDtacJMSooNq/
   JHhTIJBkukeXNv5pNoBQGkXsroe+woyeSEbkpgxE/23qSeNgnKzpqgd4z
   P86l6aCNKWaC0ujy92th8de1G7jgUwbLEsjvE+v8CX+SuHQGizoww5AGW
   5PYdlgTsxAqFXu4afvQf7Yni6QsH1IdR5rRrtb6SMw6Dg1azCWQkEoSQl
   w==;
X-CSE-ConnectionGUID: ffuQvc87TFObv6r7jIVT/A==
X-CSE-MsgGUID: a2Ez46iiRWG5syqyEu7YgQ==
X-IronPort-AV: E=Sophos;i="6.29,97,1794844800"; 
   d="scan'208";a="162214932"
Received: from h199-255-45-14.hgst.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 13 Dec 2026 18:58:49 +0800
X-CSE-ConnectionGUID: jTh3KgmFRqWsy8S0N6W4Vw==
X-CSE-MsgGUID: 6odHm0/pTKCfC5T3Aae1aw==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 13 Dec 2026 02:58:49 -0800
X-CSE-ConnectionGUID: OEk0GuFYQDWkNEyBygqPJQ==
X-CSE-MsgGUID: XnDqvizxSF6q5jaVT0Qg5Q==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai2-o.wdc.com with ESMTP; 13 Dec 2026 02:58:49 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v3 1/4] nvmet-rdma: queue the release work under the mutex on connect failure
Date: Sun, 13 Dec 2026 19:58:43 +0900
Message-ID: <20261213105846.1389508-2-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
References: <20261213105846.1389508-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_025851_494331_E4869243 
X-CRM114-Status: GOOD (  15.92  )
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


