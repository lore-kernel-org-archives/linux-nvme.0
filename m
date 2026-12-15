Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B272F606A33A
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 14:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQLyOwGV;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BsWukK5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IPpE/ia8h5fGjXrgT6shxZveyj+LzFcSkhAlo3AsA8g=; b=kQLyOwGVxBxlpSsUqHMn41QqZW
	i5qLwfb1kH7YBy3gDy564J2o9aRewfYdm50umtpaR12O+/w0e9g8FRCRdYB3ZAA0iWVLXm7HJQ2yy
	tI+dtQw+ALS29tUdpQlB/WR8HROzcvha4VhzeoH9UOUz7M1jrGc/yKyYQpWnMadSgIdPM2ZA4tv7r
	9yUOJifiqrITMX948onHa6uffX9YcIBSyAr0UGm39oZOa5qZpnex5BGfdMiHOpFOG2/VLRFPrBnT6
	03+szFzuVfwskt2anBthMaunc22/rK4SGZVk26Iu8aoEsLCuty2YJv0Ztp/YfoOF0rJqtRd9Ja1H6
	r5tUCdDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTy4-0000000Aual-2Kjx;
	Tue, 15 Dec 2026 14:57:28 +0000
Received: from out-103.mta1.migadu.com ([2001:41d0:203:375::67] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTxu-0000000AuWw-09dF
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 14:57:21 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=T9+dtbSikhg1yQc/R4qnGNSzGqWW7hq33Dzbc6lDXpU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797346629; v=1; x=1797951429;
 b=BsWukK5pBXaUQOrGJ51fJGGRWlpUEjHd3As0eSgVx9kWFnnV5fUhaz3MqAG0LB1+u2TsU7cl
 8iAv2mxepKPnMvuD90LcM26zbWCdvkZOH4NN4uKZ7kPVKoUlVM/3D1mJ5vtaB3UfF8x5n6M7CHu
 fw/lQCWupRC9mMHzFWo07rP8=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id da90db37b50b949a;
	Tue, 15 Dec 2026 14:57:07 +0000
X-Mizu-Trace-ID: da90db37b50b949a
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 09:57:03 -0500
Subject: [PATCH v2] nvme-loop: overlap the grace periods of the I/O queue
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat-nvme-loop-sq-kill-v2-1-23e6a209b99a@linux.dev>
X-B4-Tracking: v=1; b=H4sIAD5VIWsC/4WNQQ6CMBBFr0K6dgxTG0JdeQ/DosIgE2uLLTYY0
 rtbuYDL95L//iYiBaYoztUmAiWO7F0BeahEPxl3J+ChsJC1bFCigpHMAi49Caz3M8QXPNhaMJq
 00tgq1WhRxnOgkdc9fO0KTxwXHz77T8Kf/ZtMCAg9orrVpjmNLV0su/d6HCiJLuf8BRePMKi8A
 AAA
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065718_470398_B82BAD71 
X-CRM114-Status: GOOD (  16.49  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Split nvmet_sq_destroy() into nvmet_sq_kill() and
nvmet_sq_destroy_killed(), and have nvme-loop kill all I/O queues
before finishing any of them, so that their grace periods overlap.
nvmet_sq_destroy() calls both, so the other transports are unchanged.

Disconnecting an nvme-loop controller backed by null_blk 15 times on a
32-CPU guest, in three rounds booted alternately, takes (median of the
round medians):

  I/O queues  before (ms)  after (ms)  change
           4        92.27       72.46    -21%
          32       263.58       72.80    -72%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Replace the percpu_ref_is_dying() check in nvmet_sq_destroy() with a
  separate nvmet_sq_destroy_killed(), which does not race with the
  confirmation callback (Sashiko review)

v1: https://lore.kernel.org/r/20261214-feat-nvme-loop-sq-kill-v1-1-c114b0a63f8e@linux.dev
---
 drivers/nvme/target/core.c  | 29 ++++++++++++++++++++++++++++-
 drivers/nvme/target/loop.c  |  5 ++++-
 drivers/nvme/target/nvmet.h |  2 ++
 3 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index e31d65228c119..1c43776adf332 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -987,7 +987,16 @@ u16 nvmet_sq_create(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq,
 }
 EXPORT_SYMBOL_GPL(nvmet_sq_create);
 
-void nvmet_sq_destroy(struct nvmet_sq *sq)
+/**
+ * nvmet_sq_kill - start tearing down a submission queue
+ * @sq: queue to tear down
+ *
+ * Stop new requests on @sq without waiting for the grace period that
+ * confirms it.  Callers tearing down many queues kill them all first, so
+ * that the grace periods overlap, and then call nvmet_sq_destroy_killed()
+ * on each.
+ */
+void nvmet_sq_kill(struct nvmet_sq *sq)
 {
 	struct nvmet_ctrl *ctrl = sq->ctrl;
 
@@ -998,6 +1007,17 @@ void nvmet_sq_destroy(struct nvmet_sq *sq)
 	if (ctrl && ctrl->sqs && ctrl->sqs[0] == sq)
 		nvmet_async_events_failall(ctrl);
 	percpu_ref_kill_and_confirm(&sq->ref, nvmet_confirm_sq);
+}
+EXPORT_SYMBOL_GPL(nvmet_sq_kill);
+
+/**
+ * nvmet_sq_destroy_killed - finish tearing down a submission queue
+ * @sq: queue already passed to nvmet_sq_kill()
+ */
+void nvmet_sq_destroy_killed(struct nvmet_sq *sq)
+{
+	struct nvmet_ctrl *ctrl;
+
 	wait_for_completion(&sq->confirm_done);
 	wait_for_completion(&sq->free_done);
 	percpu_ref_exit(&sq->ref);
@@ -1026,6 +1046,13 @@ void nvmet_sq_destroy(struct nvmet_sq *sq)
 		sq->ctrl = NULL; /* allows reusing the queue later */
 	}
 }
+EXPORT_SYMBOL_GPL(nvmet_sq_destroy_killed);
+
+void nvmet_sq_destroy(struct nvmet_sq *sq)
+{
+	nvmet_sq_kill(sq);
+	nvmet_sq_destroy_killed(sq);
+}
 EXPORT_SYMBOL_GPL(nvmet_sq_destroy);
 
 static void nvmet_sq_free(struct percpu_ref *ref)
diff --git a/drivers/nvme/target/loop.c b/drivers/nvme/target/loop.c
index d04be1f41d522..9f644b3c02b23 100644
--- a/drivers/nvme/target/loop.c
+++ b/drivers/nvme/target/loop.c
@@ -300,7 +300,10 @@ static void nvme_loop_destroy_io_queues(struct nvme_loop_ctrl *ctrl)
 
 	for (i = 1; i < ctrl->ctrl.queue_count; i++) {
 		clear_bit(NVME_LOOP_Q_LIVE, &ctrl->queues[i].flags);
-		nvmet_sq_destroy(&ctrl->queues[i].nvme_sq);
+		nvmet_sq_kill(&ctrl->queues[i].nvme_sq);
+	}
+	for (i = 1; i < ctrl->ctrl.queue_count; i++) {
+		nvmet_sq_destroy_killed(&ctrl->queues[i].nvme_sq);
 		nvmet_cq_put(&ctrl->queues[i].nvme_cq);
 	}
 	ctrl->ctrl.queue_count = 1;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e33884a81efc9..893078e1ccd5e 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -618,6 +618,8 @@ void nvmet_sq_setup(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, u16 qid,
 		u16 size);
 u16 nvmet_sq_create(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq,
 	struct nvmet_cq *cq, u16 qid, u16 size);
+void nvmet_sq_kill(struct nvmet_sq *sq);
+void nvmet_sq_destroy_killed(struct nvmet_sq *sq);
 void nvmet_sq_destroy(struct nvmet_sq *sq);
 int nvmet_sq_init(struct nvmet_sq *sq, struct nvmet_cq *cq);
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-feat-nvme-loop-sq-kill-a9e949184469

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


