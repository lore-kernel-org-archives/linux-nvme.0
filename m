Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB17606A31D
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 02:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a7GGJbxx;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rIpTM5Fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n87sZ6U0rEp7TC0hZSCZWhwm1sC1FcWp7b+WqAp5nlA=; b=a7GGJbxxSbedpOrNCyuUYeCd70
	MfqeOBFr79vO/F0SNsnzgsWYJARkZCfZEfTCmHIa+Rk08/WS+3bBkoxTzyfwC50dhtwuFmmArcaLb
	VM1j13+0ITqKVdEa58HdO3PGOWv1AHo/OYe9BRRuNIk3fboLj5CK5jxqfd8+eK9ApJRPwHNOTjBE0
	cDz6x6Z1We86EprAzR8Hhx67Gfcxg1usyclGi7SyPFDeeMClP+boU1lxrerh+ZIUvwY5c5Le/zbMy
	cj8d0tW8o35APWeXY+WGeRG/poEcWH11EiqMPohm3anEHaeUdUK8KubtkNJ4oA3lKH62IW737STzx
	OQjNnUGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIMR-00000009RqL-0YVc;
	Tue, 15 Dec 2026 02:33:51 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIMN-00000009RnM-0EyW
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 02:33:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797302024; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=n87sZ6U0rEp7TC0hZSCZWhwm1sC1FcWp7b+WqAp5nlA=;
	b=rIpTM5Fi3FTbwPyklXM5FekstFcVyxu/0ioqMzVoUoseoLyW71sPGzl6VEO+5yhGUeNkgTK5GQTf+45V8oy9XWa2797tiDOVODsRj9zKcUFjTPdycI5xaXoB3nW1mUQqgmcgWywgQhBUXIM8cknA1wqdmgG5UlZPZEOsYp+Nvgc=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHLxYPV_1797302023;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHLxYPV_1797302023 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:33:43 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v4] nvmet: Synchronize the TLS key debugfs read with admin queue teardown
Date: Tue, 15 Dec 2026 10:33:39 +0800
Message-ID: <20261215023339.1547944-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_183347_284110_07B589F0 
X-CRM114-Status: GOOD (  14.79  )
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
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_ctrl_tls_key_show() dereferences ctrl->sqs[0] and its tls_key
without any synchronization.  The admin queue may not be installed
yet or be destroyed concurrently, and nvmet_sq_put_tls_key() can drop
the key reference while a reader is looking at it, leading to NULL or
use-after-free dereferences.

Take the admin queue's percpu reference for the duration of the read
so the queue cannot be torn down, and use ctrl->lock to serialize with
nvmet_sq_put_tls_key() so the key cannot be dropped mid-read.

Fixes: 316dabe6089fe ("nvmet: add tls_concat and tls_key debugfs entries")
Cc: stable@vger.kernel.org
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Changes since v3:
- Collect the Reviewed-by tags from Hannes Reinecke and Christoph
  Hellwig, thanks.
Link: https://lore.kernel.org/all/20261116075447.1713255-1-kanie@linux.alibaba.com/

Changes since v2:
- Take the admin queue's percpu reference during the read and use
  ctrl->lock to serialize with nvmet_sq_put_tls_key(), so the queue
  and its key cannot go away mid-read (Christoph Hellwig)
Link: https://lore.kernel.org/all/20261029034306.3626274-1-kanie@linux.alibaba.com/

Changes since v1:
- Simply return 0 when the admin queue is absent in
  nvmet_queue_tls_keyid() instead of dereferencing it, covering the
  not-yet-created and already-destroyed windows (Hannes Reinecke)
Link: https://lore.kernel.org/all/20261028064417.548948-1-kanie@linux.alibaba.com/
---
 drivers/nvme/target/debugfs.c | 15 +++++++++++++--
 drivers/nvme/target/nvmet.h   |  4 ++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
index e85fe1d4c9f8..cc451e25ea1d 100644
--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -136,8 +136,19 @@ NVMET_DEBUGFS_ATTR(nvmet_ctrl_host_traddr);
 static int nvmet_ctrl_tls_key_show(struct seq_file *m, void *p)
 {
 	struct nvmet_ctrl *ctrl = m->private;
-	key_serial_t keyid = nvmet_queue_tls_keyid(ctrl->sqs[0]);
-
+	struct nvmet_sq *sq = ctrl->sqs[0];
+	key_serial_t keyid = 0;
+
+	/*
+	 * Pin the admin queue against teardown, and serialize with
+	 * nvmet_sq_put_tls_key() so the key cannot be dropped mid-read.
+	 */
+	if (sq && percpu_ref_tryget_live(&sq->ref)) {
+		mutex_lock(&ctrl->lock);
+		keyid = nvmet_queue_tls_keyid(sq);
+		mutex_unlock(&ctrl->lock);
+		percpu_ref_put(&sq->ref);
+	}
 	seq_printf(m, "%08x\n", keyid);
 	return 0;
 }
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index e315f1c24e73..24df9e4a1e1c 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -957,13 +957,17 @@ static inline void nvmet_req_bio_put(struct nvmet_req *req, struct bio *bio)
 #ifdef CONFIG_NVME_TARGET_TCP_TLS
 static inline key_serial_t nvmet_queue_tls_keyid(struct nvmet_sq *sq)
 {
+	if (!sq)
+		return 0;
 	return sq->tls_key ? key_serial(sq->tls_key) : 0;
 }
 static inline void nvmet_sq_put_tls_key(struct nvmet_sq *sq)
 {
 	if (sq->tls_key) {
+		mutex_lock(&sq->ctrl->lock);
 		key_put(sq->tls_key);
 		sq->tls_key = NULL;
+		mutex_unlock(&sq->ctrl->lock);
 	}
 }
 #else
-- 
2.43.7


