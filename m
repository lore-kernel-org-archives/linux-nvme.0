Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CE4606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F68zdhAM;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tZXWvyCV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W8lcu9O9TlEaXFlYN5jPtCKgnOW9qmQ/mi1Ng++aeUs=; b=F68zdhAMnrZPCl
	LrWY3ScvUX2Y4TSVwwDmkSSO/aIve7ehsiHVdwUdXQM7TZAVlTQw5LZCQt/zLV8tI9uTCAcM4kPqo
	FoEiLw17/7FElcK6ebUr7QF/M+1xjYfQ+JKufvCj6ghRCu8oeJ+EQzHQKBPsSsQkLUZfsQQa/Otwe
	mdyY6BVQLMHZzUkepdKrAk/5SWHxeyJiuxHBBMNEWZoxrlx9kGPBxDpU4C5IGT7NLOYsUmRnkuVAX
	JqWMscUAVlUFGy8q0GBVXGgUzbeW4hk1CRLKZymAK+rgS3WQ71Lp+Kw1aHY/W3EwLrWBxtU9yRH5u
	Mzl5GGMOuecV3RMRYknw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe85B-0000000GGyI-0pQk;
	Thu, 17 Dec 2026 09:47:29 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe852-0000000GGq9-2et2
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:47:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797500838; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=W8lcu9O9TlEaXFlYN5jPtCKgnOW9qmQ/mi1Ng++aeUs=;
	b=tZXWvyCVbbaCujrEkFUrC7Ix3yKJnCQLNnF2CvL7zf8l5VPPd4io+Z5FHb+ZiG7OjHpb1s7zqVQ3CTM3f5kcRNwouS5n50yf8xfutcwtDmc5ENKWGJlBOcZiZ4CsX2LEyhoXH+j7DJ76MHAsNcYSoVU2YW6PgVnkKQP3885csdg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHbL-ki_1797500837;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHbL-ki_1797500837 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:47:17 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v4 3/5] nvme: multipath: serialize the ANA state update of a namespace path
Date: Thu, 17 Dec 2026 17:47:07 +0800
Message-ID: <20261217094709.2815517-4-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217094709.2815517-1-kanie@linux.alibaba.com>
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014721_333208_5FA38F09 
X-CRM114-Status: GOOD (  23.79  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ANA state of a namespace path is written from two places: by the
ANA log update, which runs with ctrl->ana_lock held, and by
nvme_mpath_add_disk(), which looks the state up under the lock but
applies it after releasing the lock.  When a namespace is added while
an ANA log update is in flight, nvme_mpath_add_disk() can overwrite
the newer state with the one from its earlier lookup.  It also clears
the pending flag of the path after the state is visible, so that a
flag set by nvme_failover_req() for I/O that failed on the new state
is cleared again before the ANA log is read.

Write the state and clear the pending flag under ctrl->ana_lock in
nvme_mpath_add_disk() as well.  Only these two are written there:
nvme_mpath_set_live() can issue I/O to the namespace, and holding the
lock across that I/O deadlocks scan_work against the ANA log update,
so the path is activated for the new state after the lock is
released.

Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and scan_work")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
Found by code inspection and reported by Sashiko AI review.  The
window between the lookup and the update in nvme_mpath_add_disk() is
too short to hit without help, so the reproduction below adds a
test-only 500 ms sleep right after the lookup.

Reproduced in a QEMU guest against an nvmet-tcp target with one
subsystem exported on two TCP ports and connected twice.  A namespace
was added to the subsystem, rescan was triggered on both controllers,
and 200 ms later the ANA state of one port was switched to
inaccessible.  Without this patch the ANA log update set the new path
to NVME_ANA_INACCESSIBLE while nvme_mpath_add_disk() slept, and
nvme_mpath_add_disk() then overwrote it with the NVME_ANA_OPTIMIZED
state of its earlier lookup.  The nvme_ana_state event recorded the
overwrite as

  nvme0: disk=nvme0c0n3, nsid=3, grpid=1,
    NVME_ANA_INACCESSIBLE -> NVME_ANA_OPTIMIZED

and the path stayed optimized until the next ANA log update.  With
this patch and the same sleep, placed after the state update, the
event recorded only

  nvme0: disk=nvme0c0n3, nsid=3, grpid=1,
    NVME_ANA_OPTIMIZED -> NVME_ANA_INACCESSIBLE

Both results were the same in two runs.

Tested in a QEMU guest against an nvmet-tcp target with one subsystem
exported on two TCP ports and connected twice.  fio wrote to the
multipath device while a namespace was added to the subsystem and the
ANA state of a port was switched, and while a controller was reset and
deleted.  A namespace added while one port was in the change state
came up once its path on the other port was live and passed reads and
writes, and I/O continued on the other path while a controller was
reset.
---
 drivers/nvme/host/multipath.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index cab93fbb903d6..685363243d002 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -905,12 +905,23 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
 	return 0;
 }
 
-static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
+/*
+ * Must be called with ctrl->ana_lock held, so that the state and the pending
+ * flag are changed together and not interleaved with the ANA log update.
+ */
+static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
 		struct nvme_ns *ns)
+		__must_hold(&ns->ctrl->ana_lock)
 {
+	lockdep_assert_held(&ns->ctrl->ana_lock);
+
 	ns->ana_grpid = le32_to_cpu(desc->grpid);
 	ns->ana_state = desc->state;
 	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
+}
+
+static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
+{
 	/*
 	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
 	 * and in turn to this path device.  However we cannot accept this I/O
@@ -948,12 +959,15 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
 
 static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
 		struct nvme_ana_group_desc *desc, void *data)
+		__must_hold(&ctrl->ana_lock)
 {
 	u32 nr_nsids = le32_to_cpu(desc->nnsids), n = 0;
 	unsigned *nr_change_groups = data;
 	struct nvme_ns *ns;
 	int srcu_idx;
 
+	lockdep_assert_held(&ctrl->ana_lock);
+
 	dev_dbg(ctrl->device, "ANA group %d: %s.\n",
 			le32_to_cpu(desc->grpid),
 			nvme_ana_state_names[desc->state]);
@@ -972,8 +986,10 @@ static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
 		nsid = le32_to_cpu(desc->nsids[n]);
 		if (ns->head->ns_id < nsid)
 			continue;
-		if (ns->head->ns_id == nsid)
-			nvme_update_ns_ana_state(desc, ns);
+		if (ns->head->ns_id == nsid) {
+			nvme_set_ns_ana_state(desc, ns);
+			nvme_finish_ns_ana_state(ns);
+		}
 		if (++n == nr_nsids)
 			break;
 		if (ns->head->ns_id > nsid)
@@ -1484,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
 		mutex_lock(&ns->ctrl->ana_lock);
 		ns->ana_grpid = le32_to_cpu(anagrpid);
 		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
+		/* found the group desc: update */
+		if (desc.state)
+			nvme_set_ns_ana_state(&desc, ns);
 		mutex_unlock(&ns->ctrl->ana_lock);
 		if (desc.state) {
-			/* found the group desc: update */
-			nvme_update_ns_ana_state(&desc, ns);
+			nvme_finish_ns_ana_state(ns);
 		} else {
 			/* group desc not found: trigger a re-read */
 			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
-- 
2.43.7


