Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C35F606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Az+Y7/gD;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wu0Q527Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7RYw071txC4Htzopp39fbM2MUYR2N+Pc6zcCS/b18EI=; b=Az+Y7/gDJZIJhf
	ukJ4KT+A0ust27P+m20OpcYwjfPJ6uYDKJccBsSEnf21cx0nPU5dwODJRa8KuTzAiCobJlS2ZWKzU
	2UKvvLZWok0qxyiZ74+XCJ5o0yC4yydKmzKQFf+UX/WD2lc+2duzbo7t14XKe4dHM4tSQTdYkOzbi
	1bYACa0526+dRW74bSkLVV7PiVbgZOPUmHsSrx4oPFZGffVp+T4LjV2Ak1bIetGubPgeXoGyz4jRd
	4Y7P1GgJh+tB30g4AlpOnBnBjnuPBDk8b6EW9m7GY5sLGde2J7OIUXI5NKmGkLbNWT1QmnxacsAT/
	XabBNMwl8SlzEsq2m/OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe856-0000000GGtP-0VcP;
	Thu, 17 Dec 2026 09:47:24 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe852-0000000GGpI-25Aq
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:47:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797500836; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=7RYw071txC4Htzopp39fbM2MUYR2N+Pc6zcCS/b18EI=;
	b=wu0Q527QoeuSEksj5Viw2dwMhGniZAL9dT6dPZxyewcR8U3adpMmMDC0bZWpK8DR+QmvOW/4+29w+rU93/x3UomuR3xxqu2P2CtMPmWE+O7ZZhTwJ8NwR0GFn5KJ9SPHuTdrlgMKQV8Xuh7E/5Nl1zHcbH4/rEkPL5uORVxDxf4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R631e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHbNacc_1797500835;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHbNacc_1797500835 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:47:15 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v4 1/5] nvme: add a tracepoint for controller state changes
Date: Thu, 17 Dec 2026 17:47:05 +0800
Message-ID: <20261217094709.2815517-2-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217094709.2815517-1-kanie@linux.alibaba.com>
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014721_333250_06B4CCD6 
X-CRM114-Status: GOOD (  10.85  )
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
 drivers/nvme/host/trace.h | 42 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)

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
index 4fb5922ffdac5..3c88ed790d703 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -138,6 +138,48 @@ TRACE_EVENT(nvme_async_event,
 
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
+#undef ctrl_state_name
+#undef show_ctrl_state
+
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


