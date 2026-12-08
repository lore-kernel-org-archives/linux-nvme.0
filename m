Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2BE606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fTRR54k;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=TQOk2iF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/YcB23bTcSGCC/Lj5KFpTvry6TUa1cdeFEeV+OwH+iU=; b=3fTRR54kSCrKEG
	l4xWrRmRajIpkg0Dre69AxprRFruSjTFWUiT7aqAZ2cUPHShED4qMBIPbegZFRuYkbpJz7kvuhcjW
	qnkEr4f/SKtXWT8mS3Bs4tFZgBdOpk2rMjAXkaovvfKGnqRRdcDKOffKesVC4atEBaXpAx0MCfo2r
	dGrPd8pc5Dl7s2q/lzPETbhztgL2hIbiXth2vt3tOxbefAFqWfcNzjABHTRYaMLL0wmu8WwzLHElv
	l5N+dIL49hm7Cc2BmcO1He2xtTR94B5z5DixGr9GxCm7PYscXe8ienzCJ8tVRdsSpTvs2+W05bZ4/
	7gKWTTxNn9lCyWiumZ2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaufJ-000000090Xj-1C9B;
	Tue, 08 Dec 2026 12:51:29 +0000
Received: from out30-97.freemail.mail.aliyun.com ([115.124.30.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauf7-000000090T3-2Qcq
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:51:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796734261; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/YcB23bTcSGCC/Lj5KFpTvry6TUa1cdeFEeV+OwH+iU=;
	b=TQOk2iF2BX9Mz+K0gGxAlWkCvdbrVk0K2IqwhD0CCrFGACIzUAhS8NzQQSXg1PdK6blyT7XiGPfvL7cf6ktMfqtgmVkxCuJmchX0qWP78/HvF9Vuzt/nHBx3b6YSGJM8/GBDCckkYDadHpMp57nVaHf6it2AQ9PxvNYCWNMVfXU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGja7tm_1796734259;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGja7tm_1796734259 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 20:51:00 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 2/3] nvme: add a tracepoint for path failover
Date: Tue,  8 Dec 2026 20:50:52 +0800
Message-ID: <20261208125053.1211945-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208125053.1211945-1-kanie@linux.alibaba.com>
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045117_989410_9D80B2CB 
X-CRM114-Status: GOOD (  13.25  )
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

Example output:

  nvme_failover: nvme0: disk=nvme0c0n1, qid=26, cmdid=4212, nsid=1,
    cmd=nvme_cmd_write, retries=0, flags=0x4, status=0x2303

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/multipath.c |  3 +++
 drivers/nvme/host/trace.h     | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)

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
index 3679140392c07..e4f2620808a8f 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -177,6 +177,40 @@ TRACE_EVENT(nvme_ctrl_state,
 
 #undef ctrl_state_name
 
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
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


