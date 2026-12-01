Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF8F606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 07:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YB23jgaP;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mMtGCGnI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/yR59LmvnAgDw61ioNLSD5zWHqQVfQwHaDhTKQwuyME=; b=YB23jgaPCVChW1G9BqGEa0PcPY
	fuVHbuumwRrowDOFiIL/DaVTlrDeKMPL7Zk/fG1lPTUffd/CPZqj37sRTPGEiwTD4KNB3bY5LW44P
	hegwvvAWrwE9dYPIs7CEDuz85i4fDss9+qklboLkv64L61rhZNSTs9hhWG8IArwx3CRKwOQe13hXG
	9LmXGnHdy4tS4PwNVMj/hHdKh45P1EM2c5ldRcK57e/2jcbYY/ll//ktVKTU36u1ZY7WbyAhkM0xd
	4+cJCFn+cx9M4VkAxUjPUDfBmXABjUXiBuEqWX/F0GcLmVeTWRMWI6hKI5iWM3LJnx2o66PKYsS+A
	1R0JF3Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIcH-00000006wOu-0ddG;
	Tue, 01 Dec 2026 07:49:33 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIcE-00000006wMt-3bne
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 07:49:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796111364; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/yR59LmvnAgDw61ioNLSD5zWHqQVfQwHaDhTKQwuyME=;
	b=mMtGCGnIG7e7/1yuDNFFFzZWzs6k5N4adcyVYjV6nHy4RqDwKVn5pE703ogv13ngoAd4/P5Yr2dLc+hq9AQIxvr8U1r0EsPr0+cX6aauudQCsxKQGTLOQ3Nuj9Rou9Gct2QKwaW/fR8+aKvLq5Q5GBRbJg8LKDu+vybdiixsu3I=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R901e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFwgys3_1796111363;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XFwgys3_1796111363 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 15:49:24 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v3] nvme-multipath: serialize ana_log_buf lifecycle with ana_lock
Date: Tue,  1 Dec 2026 15:49:19 +0800
Message-ID: <20261201074919.1051448-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_234931_509155_16609ACD 
X-CRM114-Status: GOOD (  19.26  )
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_parse_ana_log() reads ctrl->ana_log_buf and ctrl->ana_log_size
under ctrl->ana_lock, but the buffer lifecycle is not fully serialized
against it:

 - nvme_mpath_uninit() frees the buffer without ana_lock, so a
   concurrent parser in nvme_mpath_add_disk() can use freed memory.
 - nvme_mpath_init_identify() reallocates the buffer and updates
   ana_log_size outside ana_lock. nvme_mpath_add_disk() tests
   nvme_ctrl_use_ana() before taking the lock, so it can pass the check
   and then dereference a NULL buffer after nvme_mpath_uninit() cleared
   it; and the freshly allocated buffer can be parsed before
   nvme_read_ana_log() populates it, reading uninitialized memory.
 - The shrink path leaves the old log in place while shrinking
   ana_log_size, and anagrpmax is updated outside ana_lock, so a
   concurrent parser validates stale descriptors against the new
   limits and trips WARN_ON_ONCE().
 - After nvme_mpath_uninit() clears the buffer, nvme_mpath_add_disk()
   can still queue ana_work; nvme_read_ana_log() then calls
   nvme_get_log() with a NULL buffer and size 0, and
   nvme_bytes_to_numd(0) underflows to 0xffffffff.

Take ana_lock around the buffer release in nvme_mpath_uninit() and
around the reallocation in nvme_mpath_init_identify(), updating
ana_log_buf, ana_log_size and anagrpmax together so a parser never
observes a freed or NULL buffer or stale limits. Allocate the new
buffer outside the lock and zero it, and clear ngrps on the shrink
path, so a parser running before nvme_read_ana_log() populates the log
sees ngrps == 0. nvme_parse_ana_log() and nvme_read_ana_log() bail out
when the buffer is NULL. Keep the ana_work drain outside the lock:
ana_work itself takes ana_lock, so cancelling it under the lock would
deadlock.

Fixes: 0d0b660f214d ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
Reported by Sashiko AI review as a pre-existing issue. Confirmed by
source analysis and reproduced in a KASAN guest with nvmet-tcp loopback
and ANA enabled (test-only delays + forced ANA-log size changes).

The buffer lifecycle is not serialized against nvme_parse_ana_log(),
which reads ana_log_buf/ana_log_size under ana_lock: the free in
nvme_mpath_uninit() and the reallocation in nvme_mpath_init_identify()
run outside the lock, so a concurrent nvme_mpath_add_disk() parser can
use freed memory, dereference a NULL buffer, or read uninitialized or
stale descriptors. The FROZEN guard does not close the window: a tcp
reset runs nvme_init_identify() before nvme_start_freeze() and does not
flush scan_work.

With the fix the buffer pointer, ana_log_size and anagrpmax are updated
atomically under ana_lock, the new buffer is zeroed (and ngrps cleared
on the shrink path) so a parser before nvme_read_ana_log() populates the
log sees ngrps == 0, and both nvme_parse_ana_log() and
nvme_read_ana_log() bail out on a NULL buffer. ANA change/optimized
transitions and multipath I/O remain unaffected.

Changes since v2:
 - bail out of nvme_read_ana_log() when ana_log_buf is NULL: after
   nvme_mpath_uninit() clears the buffer, nvme_mpath_add_disk() can
   still queue ana_work, and nvme_read_ana_log() otherwise calls
   nvme_get_log() with a NULL buffer and size 0, where
   nvme_bytes_to_numd(0) underflows to 0xffffffff (Sashiko AI review)
 - update anagrpmax under ana_lock and clear ngrps on the shrink path,
   so a concurrent parser does not validate stale pre-reset descriptors
   against the shrunk ana_log_size/anagrpmax and trip WARN_ON_ONCE()
   (Sashiko AI review)

Changes since v1:
 - serialize the reallocation swap (buffer pointer and ana_log_size)
   under ana_lock, allocating the new buffer outside the lock; bail out
   of nvme_parse_ana_log() when ana_log_buf is NULL and zero the
   reallocated buffer. v1 only serialized the free, leaving a NULL
   dereference window and an uninitialized-memory read (Sashiko AI
   review)

v2: https://lore.kernel.org/all/20261125122446.1122253-1-kanie@linux.alibaba.com/
v1: https://lore.kernel.org/all/20261125060153.206699-1-kanie@linux.alibaba.com/

 drivers/nvme/host/multipath.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 3685c792181b..899be8305792 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -889,6 +889,9 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
 
 	lockdep_assert_held(&ctrl->ana_lock);
 
+	if (!ctrl->ana_log_buf)
+		return 0;
+
 	for (i = 0; i < le16_to_cpu(ctrl->ana_log_buf->ngrps); i++) {
 		struct nvme_ana_group_desc *desc = base + offset;
 		u32 nr_nsids;
@@ -1008,6 +1011,10 @@ static int nvme_read_ana_log(struct nvme_ctrl *ctrl)
 	int error;
 
 	mutex_lock(&ctrl->ana_lock);
+	if (!ctrl->ana_log_buf) {
+		error = 0;
+		goto out_unlock;
+	}
 	error = nvme_get_log(ctrl, NVME_NSID_ALL, NVME_LOG_ANA, 0, NVME_CSI_NVM,
 			ctrl->ana_log_buf, ctrl->ana_log_size, 0);
 	if (error) {
@@ -1609,7 +1616,6 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 	ctrl->anacap = id->anacap;
 	ctrl->anatt = id->anatt;
 	ctrl->nanagrpid = le32_to_cpu(id->nanagrpid);
-	ctrl->anagrpmax = le32_to_cpu(id->anagrpmax);
 
 	ana_log_size = sizeof(struct nvme_ana_rsp_hdr) +
 		ctrl->nanagrpid * sizeof(struct nvme_ana_group_desc) +
@@ -1622,13 +1628,26 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 		goto out_uninit;
 	}
 	if (ana_log_size > ctrl->ana_log_size) {
+		void *buf;
+
 		nvme_mpath_stop(ctrl);
-		nvme_mpath_uninit(ctrl);
-		ctrl->ana_log_buf = kvmalloc(ana_log_size, GFP_KERNEL);
-		if (!ctrl->ana_log_buf)
+		buf = kvzalloc(ana_log_size, GFP_KERNEL);
+		if (!buf)
 			return -ENOMEM;
+		mutex_lock(&ctrl->ana_lock);
+		kvfree(ctrl->ana_log_buf);
+		ctrl->ana_log_buf = buf;
+		ctrl->ana_log_size = ana_log_size;
+		ctrl->anagrpmax = le32_to_cpu(id->anagrpmax);
+		mutex_unlock(&ctrl->ana_lock);
+	} else {
+		mutex_lock(&ctrl->ana_lock);
+		ctrl->ana_log_size = ana_log_size;
+		ctrl->anagrpmax = le32_to_cpu(id->anagrpmax);
+		if (ctrl->ana_log_buf)
+			ctrl->ana_log_buf->ngrps = 0;
+		mutex_unlock(&ctrl->ana_lock);
 	}
-	ctrl->ana_log_size = ana_log_size;
 	error = nvme_read_ana_log(ctrl);
 	if (error)
 		goto out_uninit;
@@ -1648,7 +1667,9 @@ void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 	 */
 	cancel_work_sync(&ctrl->ana_work);
 
+	mutex_lock(&ctrl->ana_lock);
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
 	ctrl->ana_log_size = 0;
+	mutex_unlock(&ctrl->ana_lock);
 }
-- 
2.43.7


