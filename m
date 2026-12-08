Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538D6606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzklxrud;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NegFvGs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SYC0vtdCNqSp9Tfx1n9CtPL2AyNi0/B2cOy9Oqs4QFE=; b=hzklxrud/WJTOH
	b/laxErIV+LM/0gfMmKNWEmBV1MMyUKMM/nYw6bReA1xuAR2Am0VyPi/KmXh2H2zpBbD/TIy0WZ/h
	3cHojHMCxmnry/8iuxP/XA4bmRdq8bUSaholBKRhVpW/zmy6T7DXdvf9rBNUpfrSRPEKbkqdaj0BL
	j/GNQ5lvbBg+ixY+OL1kJSCAbsqHbLXQRjsHFpfb2ODzwHpavgrwgNLWWDhvOox23cxCTt7vhvwjY
	w2RdJb4Qz6M3w/gknYsDRJ97Z9eA3D7hqm+/q4+aTcS/HE1anxupWoBKWsmh1VuJV8s8sp4GP9Xmx
	zBmZ2GQUfun10FQF1GdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaufI-000000090WN-0Anl;
	Tue, 08 Dec 2026 12:51:28 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauf7-000000090T1-2TcV
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:51:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796734259; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=SYC0vtdCNqSp9Tfx1n9CtPL2AyNi0/B2cOy9Oqs4QFE=;
	b=NegFvGs79C700c4Vc2qtumUb5i2cs759Od4O+6DXPEMqpo/+h+Q+Ksb/TBgbjIZlW5HmaklqPHaOhFBiqAz4XAcXHXuDHji8NtMXklyRdCfJw/Smo9ZW1Ne67OyRbMq8Egif+Ldali9jnaMYhfegArlEa5uRHUd0pi5sbQngJc4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGjwpcn_1796734258;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGjwpcn_1796734258 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 20:50:59 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 1/3] nvme: add a tracepoint for controller state changes
Date: Tue,  8 Dec 2026 20:50:51 +0800
Message-ID: <20261208125053.1211945-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208125053.1211945-1-kanie@linux.alibaba.com>
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045124_697542_9E728748 
X-CRM114-Status: GOOD (  10.27  )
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
X-Spam-Status: No, score=-26.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Controller state changes leave no record in the trace buffer: a reset
or a reconnect only shows up in the kernel log, which is hard to
correlate with the I/O events when debugging stalled or requeued I/O.

Emit a nvme_ctrl_state event from nvme_change_ctrl_state() for every
successful transition.  Transitions that are rejected because the
controller is not in the expected state are not recorded.

Example output:

  nvme_ctrl_state: nvme0: NVME_CTRL_LIVE -> NVME_CTRL_RESETTING
  nvme_ctrl_state: nvme0: NVME_CTRL_RESETTING -> NVME_CTRL_CONNECTING
  nvme_ctrl_state: nvme0: NVME_CTRL_CONNECTING -> NVME_CTRL_LIVE

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/core.c  |  2 ++
 drivers/nvme/host/trace.h | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 436e87ba41d6c..b0b2b87b4e2c9 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -660,6 +660,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 	if (!changed)
 		return false;
 
+	trace_nvme_ctrl_state(ctrl, old_state, new_state);
+
 	if (new_state == NVME_CTRL_LIVE) {
 		if (old_state == NVME_CTRL_CONNECTING)
 			nvme_stop_failfast_work(ctrl);
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index 4fb5922ffdac5..3679140392c07 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -138,6 +138,45 @@ TRACE_EVENT(nvme_async_event,
 
 #undef aer_name
 
+#define ctrl_state_name(state) { state, #state }
+
+TRACE_EVENT(nvme_ctrl_state,
+	TP_PROTO(struct nvme_ctrl *ctrl, enum nvme_ctrl_state old_state,
+		 enum nvme_ctrl_state new_state),
+	TP_ARGS(ctrl, old_state, new_state),
+	TP_STRUCT__entry(
+		__field(int, ctrl_id)
+		__field(enum nvme_ctrl_state, old_state)
+		__field(enum nvme_ctrl_state, new_state)
+	),
+	TP_fast_assign(
+		__entry->ctrl_id = ctrl->instance;
+		__entry->old_state = old_state;
+		__entry->new_state = new_state;
+	),
+	TP_printk("nvme%d: %s -> %s",
+		__entry->ctrl_id,
+		__print_symbolic(__entry->old_state,
+				 ctrl_state_name(NVME_CTRL_NEW),
+				 ctrl_state_name(NVME_CTRL_LIVE),
+				 ctrl_state_name(NVME_CTRL_RESETTING),
+				 ctrl_state_name(NVME_CTRL_CONNECTING),
+				 ctrl_state_name(NVME_CTRL_DELETING),
+				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
+				 ctrl_state_name(NVME_CTRL_DEAD)),
+		__print_symbolic(__entry->new_state,
+				 ctrl_state_name(NVME_CTRL_NEW),
+				 ctrl_state_name(NVME_CTRL_LIVE),
+				 ctrl_state_name(NVME_CTRL_RESETTING),
+				 ctrl_state_name(NVME_CTRL_CONNECTING),
+				 ctrl_state_name(NVME_CTRL_DELETING),
+				 ctrl_state_name(NVME_CTRL_DELETING_NOIO),
+				 ctrl_state_name(NVME_CTRL_DEAD))
+	)
+);
+
+#undef ctrl_state_name
+
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


