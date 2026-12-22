Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFDE606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 16:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GIWNaH2p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4zItpva
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7AfLH7Tx7w81xBx843CPPo/ybFs9Ki94+r2E99O7JuQ=; b=GIWNaH2p62RrbUJQxCPty/Nynz
	6RwAwGfdD9xbXmX24kVwNoGGerah605FZ2lZCzplyvQ5T3SUSk5B9YxxV+wGMTSKBh+GHwoaYEFWY
	bjzIgfTbo3GXgawJ8iwuvm45ffW1N8nLCsVTHZoZhnDsxP4ywgVWcTemW1ESUYgYpE1wPyzEba1ei
	qqfjq1w46vfmz0pn7DV2+uUtmXSiL3k3BI9ogSA3wxoeSMTuOlT4MsCHVUY/cIG61wLoWG+yZMjq8
	QeS8eGo9l0slYlMTxOtwVgpGxpl1K34I/M/PKANuqb8WCqbXUBUojwFJzdlsmAcuUkvnKWU16XQSo
	LsFMvRPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2UH-0000000B1Iz-08GP;
	Tue, 22 Dec 2026 16:13:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2UF-0000000B1Ic-1Qd6
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 16:13:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D39762291;
	Tue, 22 Dec 2026 16:13:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35EBB1F000D9;
	Tue, 22 Dec 2026 16:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955994;
	bh=7AfLH7Tx7w81xBx843CPPo/ybFs9Ki94+r2E99O7JuQ=;
	h=From:To:Cc:Subject:Date;
	b=V4zItpva3lu0yD6AybS/if3X9hmDOqO4/VHj7UjmZAMX8pMBSY0TdgRiPE20LIZLT
	 gd6mI0SCeNQ8INroSfa+xFnurkOdhu4QhNNZsEn5pWNTz3tF0EMiq4OiM9LoLE1oiY
	 NZglSsjlLralpdHnIeRNwZIX6A7nkuo3vIne2CpL1V0jfgeqtZ1wyDCi+zxWZ0nqGW
	 JqxFERO5qoiJSj3bLsQsBSOpIduTnfCXqswKFvYnkBhjfDzjcXcdGhGN2wMYEi1/WE
	 uo676+7gKqxjg0lEA1LPLni/hvUTVYE+FeNiQxOVC7DweDiv1oAlaSsjO10EJneO8V
	 6CKtuCqODhysQ==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Daniel Wagner <wagi@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet-fcloop: complete host LS requests from their own work item
Date: Tue, 22 Dec 2026 11:13:12 -0500
Message-ID: <20261222161312.3742985-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deleting an nvme-fcloop remote port with an LS in flight can make
fcloop lock freed memory or leave the connecting task in D state.

fcloop_rport_lsrqst_work() locks the rport again after done(), which
for a Disconnect Association LS can drop the last rport reference.
fcloop_h2t_xmt_ls_rsp() queues on the rport tport->remoteport names,
which the LS may not pin, and drops the response if there is none.

Complete each host LS from a work item in its struct fcloop_lsreq that
touches no port, and flush nvmet_wq in fcloop_exit().

Since commit 772042dd38eeb ("nvmet-fcloop: allocate/free fcloop_lsreq
directly") that struct is fcloop's own, so done() can no longer free
the work item it runs from, as it could before commit 38803fcffb5b
("nvme-fcloop: fix deallocation of working context"). Commit
afd299ca99692 ("nvme-fcloop: Fix dropped LS's to removed target port")
kept the drop for a removed remote port, but a synchronous LS waits
for done() with no timeout and fcloop_h2t_ls_abort() is empty.

Found while reviewing a fix for a report from slockdep.

Fixes: 38803fcffb5b ("nvme-fcloop: fix deallocation of working context")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This goes on top of the series "nvmet-fcloop: drop the last nport
reference under fcloop_lock" (1/5 to 5/5):

  https://lore.kernel.org/all/20261221132113.1887818-1-sashal@kernel.org/

blktests nvme over fc: sporadic failures as on mainline, nothing new.

 drivers/nvme/target/fcloop.c | 66 +++++++-----------------------------
 1 file changed, 12 insertions(+), 54 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 18545ea94ba27..28a6d43bfda6e 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -223,9 +223,6 @@ struct fcloop_rport {
 	struct nvmet_fc_target_port	*targetport;
 	struct fcloop_nport		*nport;
 	struct fcloop_lport		*lport;
-	spinlock_t			lock;
-	struct list_head		ls_list;
-	struct work_struct		ls_work;
 	unsigned long			flags;
 };
 
@@ -256,7 +253,8 @@ struct fcloop_lsreq {
 	struct nvmefc_ls_req		*lsreq;
 	struct nvmefc_ls_rsp		ls_rsp;
 	int				status;
-	struct list_head		ls_list; /* fcloop_rport->ls_list */
+	struct list_head		ls_list; /* fcloop_tport->ls_list */
+	struct work_struct		work;
 };
 
 struct fcloop_rscn {
@@ -324,32 +322,13 @@ fcloop_delete_queue(struct nvme_fc_local_port *localport,
 }
 
 static void
-fcloop_rport_lsrqst_work(struct work_struct *work)
+fcloop_h2t_lsrqst_work(struct work_struct *work)
 {
-	struct fcloop_rport *rport =
-		container_of(work, struct fcloop_rport, ls_work);
-	struct fcloop_lsreq *tls_req;
-
-	spin_lock(&rport->lock);
-	for (;;) {
-		tls_req = list_first_entry_or_null(&rport->ls_list,
-				struct fcloop_lsreq, ls_list);
-		if (!tls_req)
-			break;
-
-		list_del(&tls_req->ls_list);
-		spin_unlock(&rport->lock);
+	struct fcloop_lsreq *tls_req =
+		container_of(work, struct fcloop_lsreq, work);
 
-		tls_req->lsreq->done(tls_req->lsreq, tls_req->status);
-		/*
-		 * callee may free memory containing tls_req.
-		 * do not reference lsreq after this.
-		 */
-		kmem_cache_free(lsreq_cache, tls_req);
-
-		spin_lock(&rport->lock);
-	}
-	spin_unlock(&rport->lock);
+	tls_req->lsreq->done(tls_req->lsreq, tls_req->status);
+	kmem_cache_free(lsreq_cache, tls_req);
 }
 
 static int
@@ -365,14 +344,11 @@ fcloop_h2t_ls_req(struct nvme_fc_local_port *localport,
 	if (!tls_req)
 		return -ENOMEM;
 	tls_req->lsreq = lsreq;
-	INIT_LIST_HEAD(&tls_req->ls_list);
+	INIT_WORK(&tls_req->work, fcloop_h2t_lsrqst_work);
 
 	if (!rport->targetport) {
 		tls_req->status = -ECONNREFUSED;
-		spin_lock(&rport->lock);
-		list_add_tail(&tls_req->ls_list, &rport->ls_list);
-		spin_unlock(&rport->lock);
-		queue_work(nvmet_wq, &rport->ls_work);
+		queue_work(nvmet_wq, &tls_req->work);
 		return ret;
 	}
 
@@ -392,9 +368,6 @@ fcloop_h2t_xmt_ls_rsp(struct nvmet_fc_target_port *targetport,
 {
 	struct fcloop_lsreq *tls_req = ls_rsp_to_lsreq(lsrsp);
 	struct nvmefc_ls_req *lsreq = tls_req->lsreq;
-	struct fcloop_tport *tport = targetport->private;
-	struct nvme_fc_remote_port *remoteport = tport->remoteport;
-	struct fcloop_rport *rport;
 
 	memcpy(lsreq->rspaddr, lsrsp->rspbuf,
 		((lsreq->rsplen < lsrsp->rsplen) ?
@@ -402,16 +375,7 @@ fcloop_h2t_xmt_ls_rsp(struct nvmet_fc_target_port *targetport,
 
 	lsrsp->done(lsrsp);
 
-	if (!remoteport) {
-		kmem_cache_free(lsreq_cache, tls_req);
-		return 0;
-	}
-
-	rport = remoteport->private;
-	spin_lock(&rport->lock);
-	list_add_tail(&tls_req->ls_list, &rport->ls_list);
-	spin_unlock(&rport->lock);
-	queue_work(nvmet_wq, &rport->ls_work);
+	queue_work(nvmet_wq, &tls_req->work);
 
 	return 0;
 }
@@ -1111,17 +1075,13 @@ fcloop_remoteport_delete(struct nvme_fc_remote_port *remoteport)
 	bool put_port = false;
 	unsigned long flags;
 
-	flush_work(&rport->ls_work);
-
 	spin_lock_irqsave(&fcloop_lock, flags);
 	if (!test_and_set_bit(PORT_DELETED, &rport->flags))
 		put_port = true;
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 
-	if (put_port) {
-		WARN_ON(!list_empty(&rport->ls_list));
+	if (put_port)
 		fcloop_nport_put(rport->nport);
-	}
 }
 
 static void
@@ -1479,9 +1439,6 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	rport->nport = nport;
 	rport->lport = nport->lport;
 	rport->flags = 0;
-	spin_lock_init(&rport->lock);
-	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
-	INIT_LIST_HEAD(&rport->ls_list);
 
 	spin_lock_irqsave(&fcloop_lock, flags);
 	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
@@ -1826,6 +1783,7 @@ static void __exit fcloop_exit(void)
 
 	device_destroy(&fcloop_class, MKDEV(0, 0));
 	class_unregister(&fcloop_class);
+	flush_workqueue(nvmet_wq);
 	kmem_cache_destroy(lsreq_cache);
 }
 
-- 
2.53.0


