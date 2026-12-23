Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8283606A31A
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 02:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ooYjrvCp;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SwiNs2fb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TnMTqrFQHrTVI7dwwHmfFrZbVV5XXuDFWv5hKMM9eKg=; b=ooYjrvCpiZQyx8LmSJngqEPUSC
	QWfytpXOeEK05xx3iehYHuI6jh6RmHmUM1G9hu5DdjfHMQ27fwm7m5xvbTK9Ua5tPuk/5fPFD/Vu5
	ML39v/rP4+yoV/kHmDCrf17KTF3eDBvgkBZLkdAw4pE0QQ0rYnISaTIYQYpyH4D0GX4KB901MwRWn
	/Lf+l2Ze3UTa27vseDUsCVZVSSlXcECQ1wPkefo3zkaZBIFr+3lRmhZaCgVCTNNJfb2dp1el3sEFn
	WKHv1EMmSnAc71VMFwMBWMQbSENql14j2tVCPVcrcuuPndfjSzIClROshibpnFy864xGXNPaF7seG
	X0hYEVYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCO1-0000000BzQS-2bdz;
	Wed, 23 Dec 2026 02:47:29 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCNz-0000000BzPt-1iny
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 02:47:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797994044; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=TnMTqrFQHrTVI7dwwHmfFrZbVV5XXuDFWv5hKMM9eKg=;
	b=SwiNs2fbmDULmurCVJrxOKQdNlSKKZ+EQfoTajCjAA4ofmSeJvfv8H/faqnu2inIvbBZtY80Z42NAzqB/pph4tRwbD4Sv/j7ObOljZ1vz2cRZ9adtD15P/iUKCv2MbKrBhTj1DRT4800aU/qE3NA+pdGKuIL1PKqoELXKt7w08s=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037045043;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XICCFL5_1797994041;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XICCFL5_1797994041 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 10:47:22 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v4] nvme: multipath: serialize the ANA state update of a namespace path
Date: Wed, 23 Dec 2026 10:47:17 +0800
Message-ID: <20261223024717.2059863-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_184727_607503_6BB6CEE4 
X-CRM114-Status: GOOD (  37.26  )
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
applies it after releasing the lock.  A namespace is linked into its
controller before nvme_mpath_add_disk() is reached, so an ANA log
update can assign the state of the new path in between.
nvme_mpath_add_disk() then overwrites that state with the one from its
earlier lookup, which also relies on the group id from Identify and is
stale once the namespace has moved to another group.  And it clears
NVME_NS_ANA_PENDING, which nvme_failover_req() may have set in the
meantime for I/O that already failed on the path.

Until the next ANA log update I/O is sent to the path although it is
inaccessible, and every command fails with an ANA status and has to be
retried on another path.

Store the state under ctrl->ana_lock in nvme_mpath_add_disk() as well,
and only if the path has no state yet.  A state assigned by the log
update is kept together with the pending flag, which
nvme_mpath_add_disk() no longer clears.  The part that can issue I/O
to the path stays outside the lock: calling nvme_mpath_set_live() with
ctrl->ana_lock held deadlocks scan_work against the ANA log update.

Fixes: 489dd102a2c7 ("nvme-multipath: fix deadlock between ana_work and scan_work")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
Split out of the nvme tracepoint series, where it was sent as [PATCH
v4 3/5]:

Link: https://lore.kernel.org/all/20261217094709.2815517-1-kanie@linux.alibaba.com/

Differences from [PATCH v4 3/5]:
- Pass struct nvme_ctrl *ctrl to the function that stores the state
  and annotate it with __must_hold(&ctrl->ana_lock).  v4 required the
  lock through ns->ctrl, and the thread safety analysis of Clang 23
  cannot prove that this is the mutex nvme_update_ana_state() holds,
  so the build failed there (Nilay Shroff, Sashiko)
- Store the state in nvme_mpath_add_disk() only while the path has no
  state yet.  v4 cleared NVME_NS_ANA_PENDING there, before the ANA log
  was read again, and restored the group id from Identify after the
  namespace had moved to another group.  Only the ANA log update
  clears the pending flag now, and both cases are reproduced below
  (Sashiko)
- The __guarded_by annotations for the ANA fields are not added: the
  path selection and the ana_state sysfs attribute read ns->ana_state
  without ctrl->ana_lock (Nilay Shroff)

Changes since v3:
- Leave setting up the path to the ANA log update when the pending flag
  is kept.  v3 called nvme_finish_ns_ana_state() with the flag still
  set, which for a zoned namespace fails the zone revalidation that
  nvme_mpath_set_live() triggers, because the pending path is skipped
  when a path for Report Zones is selected (Sashiko)

Link: https://lore.kernel.org/all/20261222092755.3950316-1-kanie@linux.alibaba.com/

Changes since v2:
- Look the group up again before keeping the state that the ANA log
  update has assigned.  v2 skipped the lookup for a path with a state,
  so a lookup that fails with -ENOENT because the ANA log buffer is
  gone was not seen any more and the fallback to non-ANA was bypassed
  (Sashiko)
- Call nvme_mpath_set_live() directly on the -ENOENT fallback again,
  as before the patch.  v2 routed it through nvme_finish_ns_ana_state(),
  which only activates the path while the controller is live; with the
  log buffer gone nothing else would activate it later (Sashiko)
- Queue the ANA log update whenever nvme_mpath_add_disk() keeps the
  NVME_NS_ANA_PENDING flag, not only when the group is not found.  v2
  left a path pending that had assigned its state itself from the log
  buffer after a failed command had set the flag, and nothing asked for
  a re-read (Sashiko)
- Set NVME_NS_ANA_PENDING and queue the ANA log update when the group
  lookup finds no descriptor, as before the patch, also for a path that
  already has a state.  v2 skipped both in that case, so a path whose
  state came from an older log than the lookup was used without a
  re-read (Sashiko)

Link: https://lore.kernel.org/all/20261222055026.2888214-1-kanie@linux.alibaba.com/

Changes since v1:
- Rebased onto nvme-7.5-staging, on top of "nvme-multipath: serialize
  ana_log_buf lifecycle with ana_lock" (Nilay Shroff).  nvme-7.5-staging
  falls back to NVME_ANA_OPTIMIZED when the ANA log buffer is gone;
  this fallback now stores the state and clears the pending flag under
  ctrl->ana_lock as well
- Set NVME_NS_ANA_PENDING under ctrl->ana_lock in the group-not-found
  case as well.  An ANA log update between the unlock and the
  set_bit() could assign a state to the path and make it live, and
  the flag set afterwards disabled it again until the next log update
  (Sashiko)
- The __guarded_by annotations are still left out and are sent
  separately (Nilay Shroff)

Link: https://lore.kernel.org/all/20261218100034.1682986-1-kanie@linux.alibaba.com/

Found by code inspection.  Keeping a state that the ANA log update
has assigned, instead of updating it under the lock, was suggested by
Sashiko.

The window is too short to hit without help, so the reproduction adds
test-only sleeps to nvme_mpath_add_disk() and to nvme_ana_work().

Reproduced in a QEMU guest against an nvmet-tcp target with one
subsystem exported on two TCP ports and connected twice (nvme0 through
port 1, nvme1 through port 2), on nvme-7.5-staging with and without
this patch.  With iopolicy set to round-robin and fio writing to the
multipath device, namespace 3 was added to the subsystem and both
controllers were rescanned; nvme_mpath_add_disk() on nvme0 slept for
3 s.  Three cases were run:

- Port 1 switched to inaccessible 1.5 s after the rescan.  The ANA
  log update set the nvme0 path of nsid 3 to NVME_ANA_INACCESSIBLE,
  nvme_mpath_add_disk() restored NVME_ANA_OPTIMIZED from its earlier
  lookup: one failover with status 0x2302 on nvme0c0n3 before the
  next log update, none with the fix.
- I/O on the nvme0 path of nsid 3 failed with 0x2302 and set
  NVME_NS_ANA_PENDING while the ANA log update of nvme0 was delayed.
  nvme_mpath_add_disk() then cleared the flag: one more failover on
  nvme0c0n3, none with the fix.
- Namespace 3 moved to ANA group 2, which is inaccessible through
  port 1: nvme_mpath_add_disk() restored the group id and the
  NVME_ANA_OPTIMIZED state from Identify: 8 failovers on nvme0c0n3,
  none with the fix.

fio completed without errors in the first and the third case on both
versions.

The -ENOENT fallback was exercised separately, with a test-only hook
that makes the group lookup fail for every path: both paths of the new
namespace came up as optimized in group 1 and I/O completed without
errors, as on the unfixed code.  The controller not being live when
the fallback runs is not covered by a test.  The fallback needs
ctrl->ana_log_buf to be NULL, which only nvme_mpath_uninit() arranges,
from nvme_free_ctrl() or the error path of nvme_mpath_init(), and a
scan_work that starts after the controller stopped being live returns
at once.
---
 drivers/nvme/host/multipath.c | 60 +++++++++++++++++++++++++++--------
 1 file changed, 47 insertions(+), 13 deletions(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index e2ded689323e..08d191ebef81 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -927,12 +927,23 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
 	return 0;
 }
 
-static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
-		struct nvme_ns *ns)
+/*
+ * Called with ctrl->ana_lock held: nvme_mpath_add_disk() takes the same
+ * lock to decide whether the state of the path has been assigned.
+ */
+static void nvme_set_ns_ana_state(struct nvme_ctrl *ctrl,
+				  struct nvme_ana_group_desc *desc,
+				  struct nvme_ns *ns)
+	__must_hold(&ctrl->ana_lock)
 {
+	lockdep_assert_held(&ctrl->ana_lock);
+
 	ns->ana_grpid = le32_to_cpu(desc->grpid);
 	ns->ana_state = desc->state;
-	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
+}
+
+static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
+{
 	/*
 	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
 	 * and in turn to this path device.  However we cannot accept this I/O
@@ -970,6 +981,7 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
 
 static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
 		struct nvme_ana_group_desc *desc, void *data)
+	__must_hold(&ctrl->ana_lock)
 {
 	u32 nr_nsids = le32_to_cpu(desc->nnsids), n = 0;
 	unsigned *nr_change_groups = data;
@@ -994,8 +1006,11 @@ static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
 		nsid = le32_to_cpu(desc->nsids[n]);
 		if (ns->head->ns_id < nsid)
 			continue;
-		if (ns->head->ns_id == nsid)
-			nvme_update_ns_ana_state(desc, ns);
+		if (ns->head->ns_id == nsid) {
+			nvme_set_ns_ana_state(ctrl, desc, ns);
+			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
+			nvme_finish_ns_ana_state(ns);
+		}
 		if (++n == nr_nsids)
 			break;
 		if (ns->head->ns_id > nsid)
@@ -1518,24 +1533,43 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
 			.state = 0,
 		};
 		int ret;
+		bool assigned, pending;
 
 		mutex_lock(&ns->ctrl->ana_lock);
-		ns->ana_grpid = le32_to_cpu(anagrpid);
 		ret = nvme_parse_ana_log(ns->ctrl, &desc,
 					 nvme_lookup_ana_group_desc);
-		mutex_unlock(&ns->ctrl->ana_lock);
 		if (ret == -ENOENT) {
 			/* ANA log buffer gone: fall back to non-ANA */
-			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
+			ns->ana_grpid = le32_to_cpu(anagrpid);
 			ns->ana_state = NVME_ANA_OPTIMIZED;
-			nvme_mpath_set_live(ns);
-		} else if (desc.state) {
-			/* found the group desc: update */
-			nvme_update_ns_ana_state(&desc, ns);
-		} else {
+			clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
+		} else if (!ns->ana_state) {
+			/*
+			 * The path is linked into the controller before we get
+			 * here, so an ANA log update may have assigned its state
+			 * already, from a log newer than anagrpid.  Keep that
+			 * state and the NVME_NS_ANA_PENDING flag; only the log
+			 * update clears it.
+			 */
+			ns->ana_grpid = le32_to_cpu(anagrpid);
+			if (desc.state)
+				nvme_set_ns_ana_state(ns->ctrl, &desc, ns);
+		}
+		assigned = ns->ana_state != 0;
+		if (ret != -ENOENT && !desc.state) {
 			/* group desc not found: trigger a re-read */
 			set_bit(NVME_NS_ANA_PENDING, &ns->flags);
+		}
+		pending = test_bit(NVME_NS_ANA_PENDING, &ns->flags);
+		mutex_unlock(&ns->ctrl->ana_lock);
+		if (ret == -ENOENT) {
+			nvme_mpath_set_live(ns);
+		} else if (pending) {
+			/* the log update clears the flag and sets up the path */
 			queue_work(nvme_wq, &ns->ctrl->ana_work);
+		} else if (assigned) {
+			/* state assigned: finish setting up the path */
+			nvme_finish_ns_ana_state(ns);
 		}
 	} else {
 		ns->ana_state = NVME_ANA_OPTIMIZED;
-- 
2.43.7


