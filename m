Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D26606A320
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W6qfAGb9;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rmb0SF/g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xJOjWHAIzUkyI49HnOCLxjUfEUmYVy3FX0mnC1E0GnE=; b=W6qfAGb9r7t35E
	6vJl00oWDk+u9TvzzNAqA3clWlyvRQykveIKACPP7Wv0nxV4/6irH2Qx3KGYRzAdaac+mryVeYuWa
	37XIYsPY5AxWt7Qv/jpX4YyRu3Yapjk8ICG2sXGXVGjnlMYMq7mxay3PVOr4pTJvN0/lcMFzR9Yke
	ZuaU/LqriR1TcsWFFB98oh4MSg8AZMVDAiTkoWxGN3n8FBDg/LvCy9nt/H3t1k5w8C1enKbRCJig+
	see/DxnwO5RaMybQwajTfhI+efJB00WgTdy0eHzQuYagg5V6u6vozgcewmGlZfrIuYAltpzKfODgC
	0vz2DDYO/P6vypxDc0Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQq-00000007fIH-3GCj;
	Tue, 01 Dec 2026 11:54:00 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMQo-00000007fEl-1j5m
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:53:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796126034; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xJOjWHAIzUkyI49HnOCLxjUfEUmYVy3FX0mnC1E0GnE=;
	b=rmb0SF/gKXcV2TThLiumEWnj2FKvzqgAajs6K9IHC6jAnsgANmjlUN8efTI2Mu9CAMxt7O2c1Lc7a0NfHVPv0ARQcQOXrmlub/G/t7iV8f1FGaV46N77uoSpDu/2f+oJ48287GKJvdwrr1zT4VyQHfds7oHEpSQ0EE0lhucIeS0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XG-M2B1_1796126033;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XG-M2B1_1796126033 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 19:53:53 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 4/4] nvme-fcloop: initialize port structures before publishing them
Date: Tue,  1 Dec 2026 19:53:45 +0800
Message-ID: <20261201115345.2349875-5-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261201115345.2349875-1-kanie@linux.alibaba.com>
References: <20261201115345.2349875-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_035358_631705_61535BAD 
X-CRM114-Status: GOOD (  12.01  )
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

fcloop_create_remote_port() and fcloop_create_target_port() publish the
new port in nport before initializing its flags, lock, LS work and LS
list, and do so without fcloop_lock. A concurrent del_remote_port or
del_target_port write can pick up the half-initialized port and call
flush_work() on an uninitialized work_struct and list_empty() on an
uninitialized list head. The private area comes from kmalloc(), so
these fields contain heap garbage.

Initialize everything before publishing, and publish under fcloop_lock
so the unlink side sees either NULL or a fully initialized port.

Fixes: 38803fcffb5b ("nvme-fcloop: fix deallocation of working context")
Fixes: 437c0b824dbd ("nvme-fcloop: add target to host LS request support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---

Reproduced in a QEMU/KVM guest with nvme-fcloop. A TEST-ONLY
msleep(2000) in the test tree (not part of this patch) widens the
window between publishing nport->rport / nport->tport and initializing
the port fields; a concurrent del_remote_port / del_target_port write
0.5s into the window picks up the half-initialized port.

Unpatched: every iteration hits "WARNING: __flush_work" (workqueue.c)
and "WARNING: fcloop_targetport_delete" (list_empty on a garbage list
head; LIST_POISON values observed). The private area is kmalloc'd, not
zeroed. Patched, same recipe with the sleep moved before the locked
publish: the in-window delete finds no port (-ENOENT), 16 iterations
produce no warnings, and the normal add/delete sequence still works.

A separate KASAN use-after-free in nvmet_fc_rcv_ls_req() showed up when
udev auto-connect (70-nvmf-autoconnect.rules) raced the port deletion;
it is a pre-existing tgtport/LS lifetime issue unrelated to this patch
and does not occur with auto-connect disabled.

Regression without the injection: add/delete and fcloop IO pass.
 drivers/nvme/target/fcloop.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index a9cde536c33ba..e0ce7c5d5ed5a 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1445,6 +1445,7 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1467,19 +1468,22 @@ fcloop_create_remote_port(struct device *dev, struct device_attribute *attr,
 	/* success */
 	rport = remoteport->private;
 	rport->remoteport = remoteport;
-	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
-	if (nport->tport) {
-		nport->tport->remoteport = remoteport;
-		nport->tport->lport = nport->lport;
-	}
 	rport->nport = nport;
 	rport->lport = nport->lport;
-	nport->rport = rport;
 	rport->flags = 0;
 	spin_lock_init(&rport->lock);
 	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
 	INIT_LIST_HEAD(&rport->ls_list);
 
+	spin_lock_irqsave(&fcloop_lock, flags);
+	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
+	if (nport->tport) {
+		nport->tport->remoteport = remoteport;
+		nport->tport->lport = nport->lport;
+	}
+	nport->rport = rport;
+	spin_unlock_irqrestore(&fcloop_lock, flags);
+
 	return count;
 }
 
@@ -1547,6 +1551,7 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1567,17 +1572,20 @@ fcloop_create_target_port(struct device *dev, struct device_attribute *attr,
 	/* success */
 	tport = targetport->private;
 	tport->targetport = targetport;
-	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
-	if (nport->rport)
-		nport->rport->targetport = targetport;
 	tport->nport = nport;
 	tport->lport = nport->lport;
-	nport->tport = tport;
 	tport->flags = 0;
 	spin_lock_init(&tport->lock);
 	INIT_WORK(&tport->ls_work, fcloop_tport_lsrqst_work);
 	INIT_LIST_HEAD(&tport->ls_list);
 
+	spin_lock_irqsave(&fcloop_lock, flags);
+	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
+	if (nport->rport)
+		nport->rport->targetport = targetport;
+	nport->tport = tport;
+	spin_unlock_irqrestore(&fcloop_lock, flags);
+
 	return count;
 }
 
-- 
2.43.7


