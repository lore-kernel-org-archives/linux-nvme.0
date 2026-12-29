Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B42D606A686
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gjk6oKAl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XwFYp2Kz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wNG/kH4TN57UdqV0KY1QFdEtPavyyHgQwlUoj/5SLtI=; b=Gjk6oKAlqOPPTP
	THdOPSkDh8NIyvKjdg3192bjCHqEkeEybTqxOZjfRNS6f6tGWRwJb7Vk9IcJa8c3E12IAfi893Hou
	/2L0jylL1q/FkC0aFyO7hvOshIGrSdEu2dk6Uomkj6rf/Nv3ydkUOLshwwO6+dbs9IbT8Sgrmhi5N
	AmQfr0nMOg18MQyGw5QNeq8UmiDoI1dkUrF3RaWQ9BX0Q69ESJmZjrU439DmrJB4s819KSQxexI6h
	gTn6IH1q5bS83fBJoM/S8iN2nZ6gM6nwduz5vcG4FuBtqdIbkw7oQ37UYwex1tUHM5f398hcRw+8K
	WGQ+lbYrOpRBmlKLlGvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcL-00000003rx1-1DcI;
	Tue, 29 Dec 2026 11:43:49 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcI-00000003rtW-0CeP
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:43:47 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2345313b3a.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544625; x=1799149425; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNG/kH4TN57UdqV0KY1QFdEtPavyyHgQwlUoj/5SLtI=;
        b=XwFYp2Kz9DomU/1Tgrfe/z8I5tlpmwoiPe4KSEUkQU15tDUA9cfQUN9RYk1LZh5mQ/
         Nzth+UqK1XMcUn4CWVwxEl8aSI7fQ48iLbWC5w622bNYQme1tytrV/kEYicBeH4CAqMp
         DrK1nkHTvQi4AQOCYKVJjcIypQlBd460STcYK2H93dBTmiNEz7CjaieYR7PqklvwwVlC
         vipHwzjhS9SvMATud9hTDlnM0O/vKIEkOLnMewayPHdpsvKJjAyy6WxUpQEdf9k+XVvy
         hY8MG/qJGcrbW8hDnJqJwonphRQQT0Hf6FGecprpkyHSpeJtNiZrOnRZjOEx5bBuKBcy
         ywsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544625; x=1799149425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNG/kH4TN57UdqV0KY1QFdEtPavyyHgQwlUoj/5SLtI=;
        b=rpnJyNk1M6r0wAeiO/Tly2I4PevJQr3nIRSwCnA2EmvnM1z/I5rnnFeCuVdnZigVDk
         uIMU8bbZwpKQjFv40TovmutP98Xo9E7ZIE9UsYZoPYT1Dji/JkzJupJkUbYlj/IVku5N
         wBGWa9qhybkckaDON7Pgw2nDH2kjI1Y9MFCFu4p8qIz7g2DXICVCbkfDCnRWmxZ9ETtf
         ejRtbxUUHNiKNAx53zbJML1FovDBFwyQ3aiDd5RbsvkQVdRMCorvk/0HCkQPyOGKf+uX
         qCjdM5ypDbuFzKgx2VcpxPiFB5YYDsq4K62fJh/4xyAOeMGahCEmonewqXh3cGLwobu2
         4rfA==
X-Forwarded-Encrypted: i=1; AL+hErE1OWMns2WXbsipHvihtkhbE4cCvlV84O30LFUBvt+QQVFA89f+GPK9KcTJP1tqHr3UX3GCOzitlOPS@lists.infradead.org
X-Gm-Message-State: AB4q+uFR8ejxXFV5ryl5c+FtTR/jGT6ZrQ+pilNHquLRnPc7YCc9VxDT
	4Whxqn3ei15hgNCAr0XT0JLOhHtN4qBYz4R1GSSo+Kmjp96LiqCq9y0E
X-Gm-Gg: AZFdTZfLU13hh7BNEeW8HSFPzFQeLSfgoZaLBy7pqkLrml+S5o6vptjvizB0by8ujQf
	p3QO/oJ9b3ymcVszG9lLmzdMw3E9alaV4AztnW9iH4mx51U8ovj+8Cj2pRbGzdPdd6oA8FWHAm7
	G2h6UzmonzGq5szMEYDpWVJuKQsFpQh+dqZdJXScOv24qCixUxgXrvkmZAUOerQCLaRYB3RPz//
	Mzg0YicsqzuEa0I+jnVnk9by602UAHeymFDRDLyzOXB79Uhfli45tz+zI69m0DmoSE+r3w9zsxl
	MGyEnM/VYLiHHeYXVYjd+qxQasJAhYuX7SgiIDXfqvMuBvD3OegTrggonJq3Z6wxZI6AxxZzqTJ
	Nu8DlucGIgrk9n8AuYWO2QOeOmZG/2gZN98NNMTdKu8Z10EPahv4JTxLzlaUe0Lg1vcVeR8hnrb
	ivrqk1pLTVqM6T3dTCCRBSHNWU1q+q20O02eWV0hQ7fvp58ulev1tZjzEBLbof6SA2GzayKfwRi
	ZCJjciT7oXuqpYpCmza2M4A7K/2pfIFeLySGwPyyb1x5n+uDnGbXnTukn2duubU+PHg9MWVOIlm
	XfHgK+90XETmqs1e8o1vOxSi1+UUq1QCtAl24t/IC0A+CVd8hKP1BBGDOwDMWqDVuA2seY8gNxI
	=
X-Received: by 2002:a05:6a00:2e92:b0:8e0:5b4b:309c with SMTP id d2e1a72fcca58-8f274e22c8bmr17810145b3a.44.1798544624837;
        Tue, 29 Dec 2026 03:43:44 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm22386063b3a.16.2026.12.29.03.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:44 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] nvme: emit capacity and read-only uevents after unfreezing queue
Date: Tue, 29 Dec 2026 19:43:31 +0800
Message-ID: <20261229114331.694765-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261229114331.694765-1-zong.carry@gmail.com>
References: <20261229114331.694765-1-zong.carry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034346_093040_EB1CC6E8 
X-CRM114-Status: GOOD (  18.50  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_update_ns_info_generic(), nvme_update_ns_info_block(), and
nvme_update_ns_info() (for the multipath head disk) call
set_capacity_and_notify() and/or set_disk_ro() while holding the
request queue frozen via blk_mq_freeze_queue().  Both helpers call
kobject_uevent_env() -> kobject_uevent_net_broadcast(), which takes
uevent_sock_mutex.  Any other task holding uevent_sock_mutex can enter
fs_reclaim (for example in alloc_uevent_skb()) and trigger writeback
against the frozen NVMe disk, creating a circular locking dependency:

  uevent_sock_mutex -> fs_reclaim -> q_usage_counter(io) ->
  uevent_sock_mutex

Observed during fuzzing on Linux v7.4-rc5+ (d14d00a5fea1, Not tainted):

  [   55.111481] WARNING: possible circular locking dependency detected
  [   55.112757] 7.4.0-rc5-gd14d00a5fea1 #1 Not tainted
  [   55.115053] kworker/u8:0/13 is trying to acquire lock:
  [   55.116110] ffffffff886b77c0 (uevent_sock_mutex){+.+.}-{4:4}, at: kobject_uevent_net_broadcast+0x2cc/0x5d0
  [   55.118068] but task is already holding lock:
  [   55.119267] ff11000014468060 (&q->q_usage_counter(io)#16){++++}-{0:0}, at: blk_mq_freeze_queue_nomemsave+0x1a/0x30
  [   55.124488] -> #2 (&q->q_usage_counter(io)#16){++++}-{0:0}:
  [   55.126927]        blk_alloc_queue+0x544/0x680
  [   55.127949]        __blk_mq_alloc_disk+0x161/0x340
  [   55.129024]        nvme_scan_ns+0x156a/0x5ae0
  [   55.136923] -> #1 (fs_reclaim){+.+.}-{0:0}:
  [   55.138960]        fs_reclaim_acquire+0x7f/0x120
  [   55.141970]        alloc_uevent_skb+0x7d/0x230
  [   55.142961]        kobject_uevent_net_broadcast+0x35f/0x5d0
  [   55.152894] -> #0 (uevent_sock_mutex){+.+.}-{4:4}:
  [   55.157867]        kobject_uevent_net_broadcast+0x2cc/0x5d0
  [   55.159045]        kobject_uevent_env+0x51e/0x5e0
  [   55.160055]        set_capacity_and_notify+0x22c/0x300
  [   55.161157]        nvme_update_ns_info+0x2498/0x3780
  [   55.162217]        nvme_scan_ns+0x138a/0x5ae0

Keep set_capacity() inside the frozen section so geometry changes,
zero-capacity gating for unsupported metadata, and
nvme_mpath_revalidate_paths() remain atomic with respect to I/O, and
emit the resize notification via disk_notify_capacity_change() along
with set_disk_ro() after blk_mq_unfreeze_queue() at all three sites.

Fixes: cb224c3af4df ("nvme: Convert to use set_capacity_revalidate_and_notify")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/core.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..126c0271ae3a 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2289,8 +2289,8 @@ static int nvme_update_ns_info_generic(struct nvme_ns *ns,
 
 	memflags = blk_mq_freeze_queue(ns->disk->queue);
 	ret = queue_limits_commit_update(ns->disk->queue, &lim);
-	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
 	blk_mq_unfreeze_queue(ns->disk->queue, memflags);
+	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
 
 	/* Hide the block-interface for these devices */
 	if (!ret)
@@ -2452,6 +2452,7 @@ static int nvme_update_ns_info_block(struct nvme_ns *ns,
 	struct nvme_zone_info zi = {};
 	struct nvme_id_ns *id;
 	unsigned int memflags;
+	sector_t old_capacity;
 	sector_t capacity;
 	unsigned lbaf;
 	int ret;
@@ -2561,11 +2562,14 @@ static int nvme_update_ns_info_block(struct nvme_ns *ns,
 		goto out;
 	}
 
-	set_capacity_and_notify(ns->disk, capacity);
-	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
+	old_capacity = get_capacity(ns->disk);
+	set_capacity(ns->disk, capacity);
 	set_bit(NVME_NS_READY, &ns->flags);
 	blk_mq_unfreeze_queue(ns->disk->queue, memflags);
 
+	disk_notify_capacity_change(ns->disk, old_capacity, capacity);
+	set_disk_ro(ns->disk, nvme_ns_is_readonly(ns, info));
+
 	if (blk_queue_is_zoned(ns->queue)) {
 		ret = blk_revalidate_disk_zones(ns->disk);
 		if (ret && !nvme_first_scan(ns->disk))
@@ -2629,6 +2633,8 @@ static int nvme_update_ns_info(struct nvme_ns *ns, struct nvme_ns_info *info)
 		struct queue_limits *ns_lim = &ns->disk->queue->limits;
 		struct queue_limits lim;
 		unsigned int memflags;
+		sector_t old_capacity = 0;
+		sector_t capacity = 0;
 
 		lim = queue_limits_start_update(ns->head->disk->queue);
 		memflags = blk_mq_freeze_queue(ns->head->disk->queue);
@@ -2665,22 +2671,29 @@ static int nvme_update_ns_info(struct nvme_ns *ns, struct nvme_ns_info *info)
 		if (ret)
 			goto unfreeze_head_queue;
 
-		set_capacity_and_notify(ns->head->disk, get_capacity(ns->disk));
-		set_disk_ro(ns->head->disk, nvme_ns_is_readonly(ns, info));
+		old_capacity = get_capacity(ns->head->disk);
+		capacity = get_capacity(ns->disk);
+		set_capacity(ns->head->disk, capacity);
 		nvme_mpath_revalidate_paths(ns->head);
 
 unfreeze_head_queue:
 		blk_mq_unfreeze_queue(ns->head->disk->queue, memflags);
 
 		/*
-		 * Wait until the head queue is unfrozen before revalidating
-		 * its zones. blk_revalidate_disk_zones() takes the queue limits
-		 * lock and then freezes the queue on its own, so it must not be
-		 * called with the queue already frozen. This is also what
-		 * nvme_update_ns_info_block() does for ns->disk.
+		 * Wait until the head queue is unfrozen before emitting
+		 * uevents or revalidating its zones.  kobject_uevent_env()
+		 * acquires uevent_sock_mutex (which can enter fs_reclaim),
+		 * and blk_revalidate_disk_zones() takes the queue limits lock
+		 * and then freezes the queue on its own, so neither may run
+		 * with the queue already frozen.
 		 */
-		if (!ret)
+		if (!ret) {
+			disk_notify_capacity_change(ns->head->disk,
+						    old_capacity, capacity);
+			set_disk_ro(ns->head->disk,
+				    nvme_ns_is_readonly(ns, info));
 			ret = nvme_mpath_revalidate_zones(ns->head);
+		}
 	}
 
 	return ret;
-- 
2.49.0


