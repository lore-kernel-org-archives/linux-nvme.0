Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92791606A321
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 03:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J9E8N0Z6;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=JI5l1deJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xQJM1cUy28mXEwr38/UEDgw73FEqsKJRVQEHrKGs3WQ=; b=J9E8N0Z6SMYpJf
	GFs4dulyB3TrbcUQ/6Atz9V9cy5L2Y9PxIrZz/mG2B9wsYSyGs0tic3Z/lnF2m0vh4GDmDha7a2KP
	jtCxpFgo9vwd97RY5KocbQ3wzgdRXtNTIlicDA3DSynSOT7No1DJmoaAQyV1O5NqrsWcl4bUqS9Eb
	6Epyys3GJ267xiq/kW09SbNTr8luBTqEp1j7ngoFeMCknW+uQyKXl6YWBG460aunlnGJISJgLCfWX
	6stBIw0s5OxkL6HBZGs3a29CJAZNfnNphKq5NEkpZfeM/yUvph5JavNvpvVqJlJml6+NfyhgHNgK3
	elUpHG13EZJSz0brfYBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB3-0000000CKq1-0nd4;
	Wed, 16 Dec 2026 03:59:41 +0000
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB1-0000000CKnP-0H9X
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 03:59:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797393575; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xQJM1cUy28mXEwr38/UEDgw73FEqsKJRVQEHrKGs3WQ=;
	b=JI5l1deJYE0QlACQbvMXrFc7JW71FbliwOXILAoL1++Fdu03L8IwVKOuzzXqyjBDaXbAYUJQyCGat6zMBayRHvdhy1IoTDt5LKx4KTIO5/dmpS/J+W1lcvZx0dsLjTmFRtb47T2gwzKorGNhvuJ4doBh6Kh4AQwJLUM6flmbi8E=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHWZm7V_1797393573;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHWZm7V_1797393573 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:59:34 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v3 4/5] nvme: multipath: update the ANA state of a namespace path under ana_lock
Date: Wed, 16 Dec 2026 11:59:24 +0800
Message-ID: <20261216035925.3972285-5-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261216035925.3972285-1-kanie@linux.alibaba.com>
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_195939_270327_6AFC8B1F 
X-CRM114-Status: GOOD (  19.46  )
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
the newer state with the one from its earlier lookup, and the
nvme_ana_state event then reports the state from before that update as
the old state.

Apply the state under ctrl->ana_lock in nvme_mpath_add_disk() too.
Only the state itself is written there: nvme_mpath_set_live() can
issue I/O to the namespace, so the path is activated for the new state
after the lock is released.

Fixes: 0d0b660f214d ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
Found by code inspection and reported by Sashiko AI review.  The race
was not reproduced.

Tested in a QEMU guest against an nvmet-tcp target with one subsystem
exported on two TCP ports and connected twice.  A namespace was added
to the subsystem while one port switched between the optimized and
change states and fio wrote to the multipath device.  The namespace
appeared once its path on the other port was live, I/O to it passed,
and every state change of its paths was recorded as a nvme_ana_state
event.
---
 drivers/nvme/host/multipath.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 29b659177c251..a907036610b3c 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -905,7 +905,11 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
 	return 0;
 }
 
-static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
+/*
+ * Must be called with ctrl->ana_lock held: the old state read here has to be
+ * the one this update replaces, even when another ANA log update is in flight.
+ */
+static void nvme_set_ns_ana_state(struct nvme_ana_group_desc *desc,
 		struct nvme_ns *ns)
 {
 	enum nvme_ana_state old_state = ns->ana_state;
@@ -916,6 +920,10 @@ static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
 	ns->ana_state = new_state;
 	if (old_state && old_state != new_state)
 		trace_nvme_ana_state(ns, grpid, old_state, new_state);
+}
+
+static void nvme_finish_ns_ana_state(struct nvme_ns *ns)
+{
 	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
 	/*
 	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
@@ -978,8 +986,10 @@ static int nvme_update_ana_state(struct nvme_ctrl *ctrl,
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
@@ -1490,10 +1500,12 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32 anagrpid)
 		mutex_lock(&ns->ctrl->ana_lock);
 		ns->ana_grpid = le32_to_cpu(anagrpid);
 		nvme_parse_ana_log(ns->ctrl, &desc, nvme_lookup_ana_group_desc);
+		if (desc.state)
+			/* found the group desc: update */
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


