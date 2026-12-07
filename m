Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3705B606A680
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSJ5E3hQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBvLWXDH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9iwqH2Anuu933Y9yBKu1dTsvByLWh5zcXfvBDjr4W7w=; b=aSJ5E3hQThOFLp
	2WjpKpu7/CEMxl1iv3V8+fScTYj097a3G6bug9gNO0x/eBv3UvvT+GIcrTfcnSMTDqmqjE7hk8ogk
	PxdWc7PRPq8Du3gO/3E1t8t+8eDM2Ejy+um6uWWIlLVbvfJQpy9pfFQ4UMjWqaoVzhvhBNb8P5Im4
	l079ejv8JoyFgfyZksei5jwrfdYny3kPxJ57iqgD0fgdiPidX0EgakwX/Emyuax5M5bF+7od6tq6z
	2KRAG5c6tj+5UP2AJ5dN2fRkDiiVGzVmG7SKDPOILwnNsUZZ9fb5mLdzYKrCk4biatsuKSrL9txMh
	QSAutKvWpBw5pPih0a1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa78-000000064Vy-3M8i;
	Mon, 07 Dec 2026 14:54:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa77-000000064Um-3pH5
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:54:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8C634023B;
	Mon,  7 Dec 2026 14:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936AF1F00936;
	Mon,  7 Dec 2026 14:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655289;
	bh=9iwqH2Anuu933Y9yBKu1dTsvByLWh5zcXfvBDjr4W7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBvLWXDH5RGaVuG6Km/u7c++KA/F5ogSjbXjtBT2L7Y6xPsnvIchzClZ9rT5twiv8
	 Jq6YphuCZgqG6I8ms1NQmiP3i9+2U5kD7xC2B9PWxGi2Nux1HV9D5WqYk+6g3zM8AM
	 YsEk6gfp/oUVLVrEPhpRGA4rHjwlGs1C3alFNY6SkA/raZhd6fvRyYUk+xhMmgbD2O
	 QkLKzDvKRFMXl1H5TtWY/iP3InQ/zLSf5sxFxGtUhBiCD8/Ry4tjJyOOBeFtWbUeV0
	 R36e+x3frk2Z2mt+U2Zs+Q8w+usoCkEx2g9K5ts2Yq10Tyov61SwhNnpBz42e7QgwI
	 /eeYsDxdIvo2w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart2021@gmail.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] nvmet-fc: Fix use-after-free in nvmet_fc_delete_ctrl()
Date: Mon,  7 Dec 2026 14:53:24 +0000
Message-ID: <20261207145416.3697979-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_fc_delete_ctrl() iterates nvmet_fc_target_list with
list_for_each_entry_safe() while dropping nvmet_fc_tgtlock on every
iteration.  A concurrent nvmet_fc_unregister_targetport() can remove and
free the cached next entry while the lock is dropped, causing a
use-after-free on the next iteration.

Since assoc_list traversal now runs under rcu_read_lock() and
nvmet_fc_schedule_delete_assoc() does not sleep or acquire
tgtport->lock, hold nvmet_fc_tgtlock across the entire list traversal.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Closes: https://sashiko.dev/#/bug/linux-65b46c2d-ac67-49bb-8262-b05ddf6f6dd6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/fc.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 8530c18054f4..4ccd4a2af8e5 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -1549,20 +1549,13 @@ EXPORT_SYMBOL_GPL(nvmet_fc_invalidate_host);
 static void
 nvmet_fc_delete_ctrl(struct nvmet_ctrl *ctrl)
 {
-	struct nvmet_fc_tgtport *tgtport, *next;
+	struct nvmet_fc_tgtport *tgtport;
 	struct nvmet_fc_tgt_assoc *assoc;
 	struct nvmet_fc_tgt_queue *queue;
 	unsigned long flags;
-	bool found_ctrl = false;
 
-	/* this is a bit ugly, but don't want to make locks layered */
 	spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
-	list_for_each_entry_safe(tgtport, next, &nvmet_fc_target_list,
-			tgt_list) {
-		if (!nvmet_fc_tgtport_get(tgtport))
-			continue;
-		spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
-
+	list_for_each_entry(tgtport, &nvmet_fc_target_list, tgt_list) {
 		rcu_read_lock();
 		list_for_each_entry_rcu(assoc, &tgtport->assoc_list, a_list) {
 			queue = assoc->queues[0];
@@ -1574,19 +1567,13 @@ nvmet_fc_delete_ctrl(struct nvmet_ctrl *ctrl)
 				 * RCU keeps the assoc alive until unlock.
 				 */
 				nvmet_fc_schedule_delete_assoc(assoc);
-				found_ctrl = true;
-				break;
+				rcu_read_unlock();
+				goto out_unlock;
 			}
 		}
 		rcu_read_unlock();
-
-		nvmet_fc_tgtport_put(tgtport);
-
-		if (found_ctrl)
-			return;
-
-		spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
 	}
+out_unlock:
 	spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
 }
 
-- 
2.56.1.915.g69d5ec7298-goog


