Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F57606A695
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 02:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSAFC/to;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sT+W/P8z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uwz1r+kxnzOiXAPGIi8ILLFhxkgjeKZVYIQYwFdnLFQ=; b=SSAFC/to+fVuAb
	rUyW8BiE04sV9ophYwHtnEr66IcqApkT4khSUY1VnftAb1ygrvkW0eEk9A+BMMNleF6mvUZuZegab
	jyKjpy95bJfziz0v4XfROq2zrfwWLQSbTzxksm2sSf3LSoRKn5AU932PJlgIcR3V80RMV44RaHrAN
	YjEjFDxgH5iLCY+bY/FUXMU1y0YFD3zg1RYvEXQGMHQo95i0cFjDoibR3TEJ7CHn1zwQYjbVCtY8J
	3BnnHZ5z0YqF0oq4kssbICFM1F2wC9wA0WDUjvDohMFfSUbr7R5kdEqYXifXu+DvFLTM538K6Fcac
	YL1bJmQPf25+LfOZoABA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIEU-00000009QxC-3e83;
	Tue, 15 Dec 2026 02:25:38 +0000
Received: from out30-124.freemail.mail.aliyun.com ([115.124.30.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIEM-00000009QtB-281H
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 02:25:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797301524; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=uwz1r+kxnzOiXAPGIi8ILLFhxkgjeKZVYIQYwFdnLFQ=;
	b=sT+W/P8zXg94pPUmiz7CorxZiDId9Ffn9Otv1L2EPJ0tz5pc3k152KqPWwR7Z66O/lHgbMCyMVUgd4/dhivB5NBJiXi8/rLok+w9vWN3hnuz11/bcZ/9+8VinStZM1WacoYAqDzh/Tr8mONK5JnQFD7sd7FjGqoObPPPmN/7KTg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHMDdfX_1797301523;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHMDdfX_1797301523 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:25:23 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 2/3] nvme: add a tracepoint for path failover
Date: Tue, 15 Dec 2026 10:25:16 +0800
Message-ID: <20261215022517.1518639-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261215022517.1518639-1-kanie@linux.alibaba.com>
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_182530_731939_B251229A 
X-CRM114-Status: GOOD (  15.49  )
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

When a command fails, nvme_decide_disposition() picks what happens to
the request next: complete it with an error, retry it on the same
controller, or requeue it on another path.  The nvme_complete_rq event
records the status of the failed command, but not which of these was
chosen.  A failover therefore looks the same as a retry in the trace,
and the controller and path that gave up have to be looked up
elsewhere.

Add a nvme_failover event to nvme_failover_req().  It is emitted before
the request status is cleared, so it records the status that triggered
the failover along with the failing path, the namespace id and the
command.

A request can also fail over before its command was set up, for
example while its controller is being deleted.  The event is still
emitted for those and then carries whatever command fields the request
holds from an earlier submission.  The nvme_setup_cmd event shows
whether the command was set up.

Example output:

  nvme_failover: nvme0: disk=nvme0c0n1, qid=26, cmdid=4212, nsid=1,
    cmd=nvme_cmd_write, retries=0, flags=0x4, status=0x2303

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/multipath.c |  3 +++
 drivers/nvme/host/trace.h     | 43 +++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index ae8059366b57d..cab93fbb903d6 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -8,6 +8,7 @@
 #include <linux/vmalloc.h>
 #include <trace/events/block.h>
 #include "nvme.h"
+#include "trace.h"
 
 bool multipath = true;
 static bool multipath_always_on;
@@ -151,6 +152,8 @@ void nvme_failover_req(struct request *req)
 	unsigned long flags;
 	struct bio *bio;
 
+	trace_nvme_failover(req);
+
 	nvme_mpath_clear_current_path(ns);
 	atomic_long_inc(&ns->failover);
 
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index 51914956185a0..25ebcad36c8a1 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -177,6 +177,49 @@ TRACE_EVENT(nvme_ctrl_state,
 		show_ctrl_state(__entry->new_state))
 );
 
+#ifdef CONFIG_NVME_MULTIPATH
+TRACE_EVENT(nvme_failover,
+	TP_PROTO(struct request *req),
+	TP_ARGS(req),
+	TP_STRUCT__entry(
+		__array(char, disk, DISK_NAME_LEN)
+		__field(int, ctrl_id)
+		__field(int, qid)
+		__field(u32, nsid)
+		__field(u16, cid)
+		__field(u8, opcode)
+		__field(u8, flags)
+		__field(u8, retries)
+		__field(u16, status)
+	),
+	TP_fast_assign(
+		struct nvme_ctrl *ctrl = nvme_req(req)->ctrl;
+
+		__entry->ctrl_id = ctrl->instance;
+		__entry->qid = nvme_req_qid(req);
+		__entry->nsid = le32_to_cpu(nvme_req(req)->cmd->common.nsid);
+		__entry->cid = nvme_req(req)->cmd->common.command_id;
+		__entry->opcode = nvme_req(req)->cmd->common.opcode;
+		__entry->flags = nvme_req(req)->flags;
+		__entry->retries = nvme_req(req)->retries;
+		__entry->status = nvme_req(req)->status;
+		__assign_disk_name(__entry->disk, req->q->disk);
+	),
+	TP_printk("nvme%d: %sqid=%d, cmdid=%u, nsid=%u, cmd=%s, retries=%u, flags=0x%x, status=%#x",
+		__entry->ctrl_id, __print_disk_name(__entry->disk),
+		__entry->qid, __entry->cid, __entry->nsid,
+		show_opcode_name(__entry->qid, __entry->opcode, 0),
+		__entry->retries, __entry->flags, __entry->status)
+);
+
+TRACE_DEFINE_ENUM(NVME_ANA_OPTIMIZED);
+TRACE_DEFINE_ENUM(NVME_ANA_NONOPTIMIZED);
+TRACE_DEFINE_ENUM(NVME_ANA_INACCESSIBLE);
+TRACE_DEFINE_ENUM(NVME_ANA_PERSISTENT_LOSS);
+TRACE_DEFINE_ENUM(NVME_ANA_CHANGE);
+
+#endif /* CONFIG_NVME_MULTIPATH */
+
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


