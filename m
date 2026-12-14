Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31BD606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 14:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HfZgLDI;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Omtfk6xz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MUmxPNmKzyaVTFadUS1CkwU1+JzRezTqPOAfWPZAFYo=; b=2HfZgLDIL6GSSWRaYIACgYBKjH
	JGGcsbAVCB2Rmy03ZXla/AQIEMos3TQ09BqGsQMoRW2bJQrwSHCqbG+Lc9FKmroS6f99RcBLKPZgm
	WjhfveKD4ASLCECp4biAUGYQmwfLAAIJgXsPtbMQ5PCA8pUNbNn/ZmQrA99MbKRBTssFKJ6blxF0O
	NF/xBSXrdR45wb/Wmt5n4bBqP+/54gzencnDG7kTpzGdxB9Ix3oCKcDTbke/3hKv5LXwyBKNZhZzI
	Qd+D27y7yUmx92/zDnPh9jVQpf5Keq8ebjVXCrAqYz5kmYi6pI7fzlUO6Enn+6RMsL4fJB7N4aqPw
	udgBedrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7TD-00000007vje-0Wkn;
	Mon, 14 Dec 2026 14:56:07 +0000
Received: from out-28.mta0.migadu.com ([2001:41d0:1004:224b::1c] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7TA-00000007vhp-3o6u
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 14:56:06 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=QbCKACOlODJoP+gRGkz2UXhVdDtJ7SQU/y4UUHu+19w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797260161; v=1; x=1797864961;
 b=Omtfk6xzmZLMyh8ymcAu8Zonv/P/bPK6rj7mTFXz+pCSmlwxWNPRJ7cIP5/jTJhNkAIUtdzG
 xCWf13N1ZKd2QRCABKsREKedDRVvZ+926SBkTl+XjG6gBNV4NgBMMJl6J86xMnM/qRjQ6yiU3zw
 2yuo4SOwsdZHEqsv6tTSq/0Y=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 696f3ccfcae8250c;
	Mon, 14 Dec 2026 14:55:53 +0000
X-Mizu-Trace-ID: 696f3ccfcae8250c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 09:55:44 -0500
Subject: [PATCH] nvme-loop: overlap the grace periods of the I/O queue
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-nvme-loop-sq-kill-v1-1-c114b0a63f8e@linux.dev>
X-B4-Tracking: v=1; b=H4sIAG8DIGsC/x3MQQqAIBBA0avErBtIEcmuEi2kphoyLY0IpLsnL
 d/i/wyJIlOCrsoQ6ebEwReIuoJxtX4h5KkYZCO1kELhTPZCf++ELoQD04kbO4fWkFFGtEppAyU
 +Is38/ON+eN8PqWpQu2gAAAA=
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065605_394845_4A0C4456 
X-CRM114-Status: GOOD (  14.74  )
X-Spam-Score: -2.1 (--)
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

Deleting an nvme-loop controller tears down its I/O queues one at a
time in nvme_loop_destroy_io_queues().  For each queue,
nvmet_sq_destroy() kills the queue's percpu_ref and waits for the
switch to atomic mode to be confirmed, which takes an RCU grace period.

With one I/O queue per CPU, a disconnect therefore waits for as many
grace periods in a row as there are CPUs.  On a 32-CPU guest this is
most of the time "nvme disconnect" takes.

Split the kill out of nvmet_sq_destroy() into nvmet_sq_kill(), and have
nvme-loop kill all I/O queues before destroying any of them, so that
their grace periods overlap.  nvmet_sq_destroy() still kills a queue
that has not been killed yet, so the other transports are unchanged.

Disconnecting an nvme-loop controller backed by null_blk 15 times on a
32-CPU guest, in three rounds booted alternately, takes (median of the
round medians):

  I/O queues  before (ms)  after (ms)  change
           4        92.27       72.46    -21%
          32       263.58       72.80    -72%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/nvme/target/core.c  | 19 ++++++++++++++++++-
 drivers/nvme/target/loop.c  |  3 +++
 drivers/nvme/target/nvmet.h |  1 +
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c119..5685e91b965d1 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -987,7 +987,15 @@ u16 nvmet_sq_create(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq,
 }
 EXPORT_SYMBOL_GPL(nvmet_sq_create);
 
-void nvmet_sq_destroy(struct nvmet_sq *sq)
+/**
+ * nvmet_sq_kill - start tearing down a submission queue
+ * @sq: queue to tear down
+ *
+ * Stop new requests on @sq without waiting for the grace period that
+ * confirms it.  Callers tearing down many queues kill them all first, so
+ * that the grace periods overlap, and then call nvmet_sq_destroy() on each.
+ */
+void nvmet_sq_kill(struct nvmet_sq *sq)
 {
 	struct nvmet_ctrl *ctrl = sq->ctrl;
 
@@ -998,6 +1006,15 @@ void nvmet_sq_destroy(struct nvmet_sq *sq)
 	if (ctrl && ctrl->sqs && ctrl->sqs[0] == sq)
 		nvmet_async_events_failall(ctrl);
 	percpu_ref_kill_and_confirm(&sq->ref, nvmet_confirm_sq);
+}
+EXPORT_SYMBOL_GPL(nvmet_sq_kill);
+
+void nvmet_sq_destroy(struct nvmet_sq *sq)
+{
+	struct nvmet_ctrl *ctrl;
+
+	if (!percpu_ref_is_dying(&sq->ref))
+		nvmet_sq_kill(sq);
 	wait_for_completion(&sq->confirm_done);
 	wait_for_completion(&sq->free_done);
 	percpu_ref_exit(&sq->ref);
diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index d04be1f41d522..a8d43c298102e 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -300,6 +300,9 @@ static void nvme_loop_destroy_io_queues(struct nvme_loop_ctrl *ctrl)
 
 	for (i = 1; i < ctrl->ctrl.queue_count; i++) {
 		clear_bit(NVME_LOOP_Q_LIVE, &ctrl->queues[i].flags);
+		nvmet_sq_kill(&ctrl->queues[i].nvme_sq);
+	}
+	for (i = 1; i < ctrl->ctrl.queue_count; i++) {
 		nvmet_sq_destroy(&ctrl->queues[i].nvme_sq);
 		nvmet_cq_put(&ctrl->queues[i].nvme_cq);
 	}
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc9..d023e3e4acb6b 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -618,6 +618,7 @@ void nvmet_sq_setup(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, u16 qid,
 		u16 size);
 u16 nvmet_sq_create(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq,
 	struct nvmet_cq *cq, u16 qid, u16 size);
+void nvmet_sq_kill(struct nvmet_sq *sq);
 void nvmet_sq_destroy(struct nvmet_sq *sq);
 int nvmet_sq_init(struct nvmet_sq *sq, struct nvmet_cq *cq);
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-nvme-loop-sq-kill-a9e949184469

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


