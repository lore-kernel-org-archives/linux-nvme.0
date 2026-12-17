Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EFE606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lj8lbFfS;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GrHp332W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ocmBwFqKbnY3JMO2lXXpIlrlTq+8Oz7k7tl0c9N0cqQ=; b=Lj8lbFfSlj9B+p
	uNgPtCCYWzV/VJ5jXYPNQ5suzif2wSy+mYURSgJIRfIxliBsjpGDAlxFwJVqmArXnRNsfEyYHyQhA
	swCgwozR9sdxbkGWihpUCRUDz36WdDPRGUM5NOW5758LI0KiNOqIhZySw36QGl/345/WRkyPmwQKg
	UmA7864devkHvV00Aul6NCHru+QjKcDzGRyM/kAbISWr4Lfmy+9FbscRHOjlQH5rPjX8dxJNb5UFf
	k4j6kSEfrawLiX0X3M64B08Xsb2dGOsnjxONTyuWJJ71b/fm5dY8diT+dvCX8DX+UHUNiRC+H06sv
	nopMTHovxvsHGu+qcNtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe859-0000000GGvG-1j5O;
	Thu, 17 Dec 2026 09:47:27 +0000
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe851-0000000GGpm-42l2
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:47:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797500837; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ocmBwFqKbnY3JMO2lXXpIlrlTq+8Oz7k7tl0c9N0cqQ=;
	b=GrHp332WVkyYLUfmqHVpCMuo53dLOOrdnwq3VoYvPpABOBQDRtIROD1Y/HJfYZnALnx/ocam6w7KRN8O0RbzawdoYSjwb0Ys8TwzSoL8l3SYWNEnTkgm/yO4dNAno79GqlYG5czaP/tf8W7sxzWJxIfu6G4RdXZFHSv0VK9NOwI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHbIPF1_1797500836;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHbIPF1_1797500836 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:47:16 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v4 2/5] nvme: add a tracepoint for path failover
Date: Thu, 17 Dec 2026 17:47:06 +0800
Message-ID: <20261217094709.2815517-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217094709.2815517-1-kanie@linux.alibaba.com>
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014721_331328_A5BEA8AA 
X-CRM114-Status: GOOD (  20.76  )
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

A command is retried on the same controller for errors that may go
away, and it is failed over to another path when a controller fails or
a path becomes unusable.  The existing tracepoints do not tell the two
apart: they record a command that was set up and its completion, but
not that the request was requeued to another path.  When I/O stalls,
the kernel log has to be searched for the path or controller error that
caused it.

Emit a nvme_failover event from nvme_failover_req() with the status
that triggered the failover, the failing path and the command.

A request can fail over before its command is set up, for example
while its controller is being deleted.  The namespace id is therefore
taken from the namespace head, which is always set.  The command id and
opcode are taken from the command only if the request carries one.
nvme_init_request() sets cmd_setup in the request after copying a
passthrough command into it, nvme_setup_cmd() does so once it has set
a command up, and a request without cmd_setup records 0 as the command
id and U8_MAX as the opcode.

Example output:

  nvme_failover: nvme0: disk=nvme0c0n1, qid=7, cmdid=4161, nsid=2,
    cmd=nvme_cmd_write, retries=0, flags=0x15, status=0x371

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/core.c      |  4 +++
 drivers/nvme/host/multipath.c |  3 +++
 drivers/nvme/host/nvme.h      |  1 +
 drivers/nvme/host/trace.h     | 48 +++++++++++++++++++++++++++++++++++
 4 files changed, 56 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 6b717758c3e7d..8838bed2deb52 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -740,6 +740,7 @@ static inline void nvme_clear_nvme_request(struct request *req)
 	nvme_req(req)->status = 0;
 	nvme_req(req)->retries = 0;
 	nvme_req(req)->flags = 0;
+	nvme_req(req)->cmd_setup = false;
 	req->rq_flags |= RQF_DONTPREP;
 }
 
@@ -768,6 +769,7 @@ void nvme_init_request(struct request *req, struct nvme_command *cmd)
 		req->cmd_flags |= REQ_POLLED;
 	nvme_clear_nvme_request(req);
 	memcpy(nr->cmd, cmd, sizeof(*cmd));
+	nr->cmd_setup = true;
 }
 EXPORT_SYMBOL_GPL(nvme_init_request);
 
@@ -1155,6 +1157,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, struct request *req)
 	}
 
 	cmd->common.command_id = nvme_cid(req);
+	if (!ret)
+		nvme_req(req)->cmd_setup = true;
 	trace_nvme_setup_cmd(req, cmd);
 	return ret;
 }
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
 
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 3d24cd4147146..ed540acd345b2 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -260,6 +260,7 @@ struct nvme_request {
 	u8			retries;
 	u8			flags;
 	u16			status;
+	bool			cmd_setup;
 #ifdef CONFIG_NVME_MULTIPATH
 	unsigned long		start_time;
 #endif
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index 3c88ed790d703..9da081d4e577b 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -180,6 +180,54 @@ TRACE_EVENT(nvme_ctrl_state,
 #undef ctrl_state_name
 #undef show_ctrl_state
 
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
+		__field(u16, status)
+		__field(u8, opcode)
+		__field(u8, flags)
+		__field(u8, retries)
+	),
+	TP_fast_assign(
+		struct nvme_request *nr = nvme_req(req);
+		struct nvme_ns *ns = req->q->queuedata;
+
+		__entry->ctrl_id = nr->ctrl->instance;
+		__entry->qid = nvme_req_qid(req);
+		__entry->nsid = ns->head->ns_id;
+		if (nr->cmd_setup) {
+			__entry->cid = nr->cmd->common.command_id;
+			__entry->opcode = nr->cmd->common.opcode;
+		} else {
+			/* the request does not carry a command */
+			__entry->cid = 0;
+			__entry->opcode = U8_MAX;
+		}
+		__entry->flags = nr->flags;
+		__entry->retries = nr->retries;
+		__entry->status = nr->status;
+		__assign_disk_name(__entry->disk, req->q->disk);
+	),
+	TP_printk("nvme%d: %sqid=%d, cmdid=%u, nsid=%u, cmd=%s, retries=%u, flags=0x%x, status=%#x",
+		__entry->ctrl_id, __print_disk_name(__entry->disk),
+		__entry->qid, __entry->cid, __entry->nsid,
+		/*
+		 * The fabrics command type is not recorded: only I/O fails
+		 * over, and that is never a fabrics command.
+		 */
+		show_opcode_name(__entry->qid, __entry->opcode, 0),
+		__entry->retries, __entry->flags, __entry->status)
+);
+
+#endif /* CONFIG_NVME_MULTIPATH */
+
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


