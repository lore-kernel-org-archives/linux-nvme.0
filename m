Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93687606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 03:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RSI1QlM7;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EFV/N6Md
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4wWzw7sO/gBCFMVQt/TMpWaNkkcJG9VAsdAxopIkPws=; b=RSI1QlM7EiG9D2
	4BCJGo8ZztPdJYSSwaec0SJcSZyu+jOmBEd1bnAFznJFVn3thlNQ3n5NiN42htn2RgsMZdbc4xv/c
	M3CpGQ5xv2mu/916tmLUL9mcFH/6CaoleBUUx1ngv9c1MDDnRy3RQGFCi4hlUUGLBs9ux86gdruX3
	2PAiwN/emcbIUwDAATM31hSVZn2bcaT730edYYh17rJtGBZ4005R96G7g+kpE9tsFAfyc95oZzGf4
	yo82epkjwiwybDBuIHFETOre0fqOjvopC20+dxGNqdgybnHM17pIG8PM6keHg8RCIbCdyK7T4YpZy
	QuHAI/CpJp+zw/qN3o8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB2-0000000CKpj-45YQ;
	Wed, 16 Dec 2026 03:59:40 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB0-0000000CKnM-1n8m
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 03:59:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797393572; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4wWzw7sO/gBCFMVQt/TMpWaNkkcJG9VAsdAxopIkPws=;
	b=EFV/N6Mdq0+X6EKyA060lRYaKLWAw50tQLfMyIn6it6PL1I7o/F8S8gQ7DhT9fkHIT0w08OLAjVwgHIWhs57RhDTU7Q8etIgs3Ln92u/ueTurxW4/1k8QWAsTv5GL5B1lw9jDn8ybNm40Q0MlCLij3AHdyZ7G1T4SgU37ECreO0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHWPdj-_1797393571;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHWPdj-_1797393571 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:59:31 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v3 1/5] nvme: add a tracepoint for controller state changes
Date: Wed, 16 Dec 2026 11:59:21 +0800
Message-ID: <20261216035925.3972285-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261216035925.3972285-1-kanie@linux.alibaba.com>
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_195938_663375_15878DB9 
X-CRM114-Status: GOOD (  11.29  )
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

Controller state changes leave no record in the trace buffer: a reset
or a reconnect only shows up in the kernel log, which is hard to
correlate with the I/O events when debugging stalled or requeued I/O.

Emit a nvme_ctrl_state event from nvme_change_ctrl_state() for every
successful transition.  The event is recorded while ctrl->lock is held,
together with the state change itself, so that events of concurrent
transitions are not reordered.  Transitions that are rejected because
the controller is not in the expected state are not recorded.

The states are exported with TRACE_DEFINE_ENUM() so that user space
tools such as trace-cmd can decode them.

Example output:

  nvme_ctrl_state: nvme0: NVME_CTRL_LIVE -> NVME_CTRL_RESETTING
  nvme_ctrl_state: nvme0: NVME_CTRL_RESETTING -> NVME_CTRL_CONNECTING
  nvme_ctrl_state: nvme0: NVME_CTRL_CONNECTING -> NVME_CTRL_LIVE

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/core.c  |  1 +
 drivers/nvme/host/trace.h | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 436e87ba41d6c..6b717758c3e7d 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -653,6 +653,7 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 
 	if (changed) {
 		WRITE_ONCE(ctrl->state, new_state);
+		trace_nvme_ctrl_state(ctrl, old_state, new_state);
 		wake_up_all(&ctrl->state_wq);
 	}
 
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index 4fb5922ffdac5..51914956185a0 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -138,6 +138,45 @@ TRACE_EVENT(nvme_async_event,
 
 #undef aer_name
 
+TRACE_DEFINE_ENUM(NVME_CTRL_NEW);
+TRACE_DEFINE_ENUM(NVME_CTRL_LIVE);
+TRACE_DEFINE_ENUM(NVME_CTRL_RESETTING);
+TRACE_DEFINE_ENUM(NVME_CTRL_CONNECTING);
+TRACE_DEFINE_ENUM(NVME_CTRL_DELETING);
+TRACE_DEFINE_ENUM(NVME_CTRL_DELETING_NOIO);
+TRACE_DEFINE_ENUM(NVME_CTRL_DEAD);
+
+#define ctrl_state_name(state) { state, #state }
+#define show_ctrl_state(state)						\
+	__print_symbolic(state,						\
+			 ctrl_state_name(NVME_CTRL_NEW),		\
+			 ctrl_state_name(NVME_CTRL_LIVE),		\
+			 ctrl_state_name(NVME_CTRL_RESETTING),		\
+			 ctrl_state_name(NVME_CTRL_CONNECTING),	\
+			 ctrl_state_name(NVME_CTRL_DELETING),		\
+			 ctrl_state_name(NVME_CTRL_DELETING_NOIO),	\
+			 ctrl_state_name(NVME_CTRL_DEAD))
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
+		show_ctrl_state(__entry->old_state),
+		show_ctrl_state(__entry->new_state))
+);
+
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


