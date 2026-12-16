Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1BA606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 03:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qk1JK7RK;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mb3EHJ06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cabapQ8aamzqQ3qzkRjYp8TMyWfDZzvT+RzAYiRUYAM=; b=Qk1JK7RKn1WOar
	d5B+D2SUOJHxPQLYw/54MYSx/NM0uI5dCn8/T02Y3Meip42zPVt0B6pwtGAGw/lAURfM4bLfkHs3S
	+c546+hmIeq09biswj5vMisQ4tuqEMZjy1B3PUwr3MbptPWPy/tLhg01fOI80nQDjncymCToQqBif
	pFOfzek1UPYmm/G6MS7lNPPFOn1aOrrFimBGKXkrrvOEcMciqSGzPZF9Piupvgr1fvi1KNmstKVpj
	zAiMhzgfcZ1VMDPV2eWaeBZ9ZvpnOBzOd8IbixQufCy6SZK/eP5/hxk6XnU5LAMC0QaoxRAE8P7EZ
	TzUjOTAdTOEeemJdnLzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB7-0000000CKsj-0TZC;
	Wed, 16 Dec 2026 03:59:45 +0000
Received: from out30-111.freemail.mail.aliyun.com ([115.124.30.111])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdgB2-0000000CKnN-0oYx
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 03:59:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797393573; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cabapQ8aamzqQ3qzkRjYp8TMyWfDZzvT+RzAYiRUYAM=;
	b=mb3EHJ06UVwip/aVG+/aMhp3fJNuA20wJEsYXVNEyDtqDALitDG9442r3WzjsZjUSb1iAiTmNlPBchkgqjX6PIukIATfacz4BxJ7d+rP+edDzOtKsIPI4OvQ0+/tW2jPTjwPBu+qukxU2B/Axa2ldYYaQbwJlwHjvgrUbQOaolA=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R541e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHWMd7q_1797393572;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHWMd7q_1797393572 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:59:32 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v3 2/5] nvme: add a tracepoint for path failover
Date: Wed, 16 Dec 2026 11:59:22 +0800
Message-ID: <20261216035925.3972285-3-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261216035925.3972285-1-kanie@linux.alibaba.com>
References: <20261216035925.3972285-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_195940_450644_197FF5BE 
X-CRM114-Status: GOOD (  19.37  )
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
opcode are taken from the command only if the command was set up.
nvme_setup_cmd() sets NVME_REQ_CMD_SETUP in the request once that is
done, and a request without it records 0 as the command id and U8_MAX
as the opcode.

Example output:

  nvme_failover: nvme0: disk=nvme0c0n1, qid=7, cmdid=4161, nsid=2,
    cmd=nvme_cmd_write, retries=0, flags=0x15, status=0x371

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/core.c      |  2 ++
 drivers/nvme/host/multipath.c |  3 +++
 drivers/nvme/host/nvme.h      |  1 +
 drivers/nvme/host/trace.h     | 48 +++++++++++++++++++++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 6b717758c3e7d..d10bdcc08f1a4 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1155,6 +1155,8 @@ blk_status_t nvme_setup_cmd(struct nvme_ns *ns, struct request *req)
 	}
 
 	cmd->common.command_id = nvme_cid(req);
+	if (!ret)
+		nvme_req(req)->flags |= NVME_REQ_CMD_SETUP;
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
index 3d24cd4147146..37d7e0487db46 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -276,6 +276,7 @@ enum {
 	NVME_REQ_USERCMD		= (1 << 1),
 	NVME_MPATH_IO_STATS		= (1 << 2),
 	NVME_MPATH_CNT_ACTIVE		= (1 << 3),
+	NVME_REQ_CMD_SETUP		= (1 << 4),
 };
 
 static inline struct nvme_request *nvme_req(struct request *req)
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index 51914956185a0..05b1934fd939f 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -177,6 +177,54 @@ TRACE_EVENT(nvme_ctrl_state,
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
+		if (nr->flags & NVME_REQ_CMD_SETUP) {
+			__entry->cid = nr->cmd->common.command_id;
+			__entry->opcode = nr->cmd->common.opcode;
+		} else {
+			/* no command was set up for this request */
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


