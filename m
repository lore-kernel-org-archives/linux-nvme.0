Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99AC606A69C
	for <linux-nvme@archiver.kernel.org>; Tue, 15 Dec 2026 02:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DqfLhLHE;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LkDMQzNy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MqkPiDIVJruTL3orCV/SLyyc03/SyIkH1unPk+Gg0o8=; b=DqfLhLHE9A7eWi
	uQ5KkGTEPezl629Syo8cWV8qYUu/+Qg0GTjDSoqszOCuJR3/cdmoxYvhIbwmKZa3oZq9N0OCkwWlV
	YGP8gPaLTYX/NMwACnImh6AwAzquoq/6qRy9iAj3fjSw8PU+uj1YiMdyLBHd5LuQuXKKq7p0akLPC
	U2TiWZ7u8FHNuzJFLQGMYsRytG03gk7kpAVmWjF8+1lBaDzmy0UnF2eOnb8UTFJaio5THHnhKiy3D
	zOON+wzDjg3znxGJFOYcbywtdMCSG0lJQ9yfOVx9/gznv45zr+QF20of90TNjGMxAmAE/nQMFatS8
	SNKrWvz5OZWZj1r9n2ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIER-00000009Quy-2kHP;
	Tue, 15 Dec 2026 02:25:35 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIEL-00000009QtD-271N
	for linux-nvme@lists.infradead.org;
	Tue, 15 Dec 2026 02:25:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797301525; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MqkPiDIVJruTL3orCV/SLyyc03/SyIkH1unPk+Gg0o8=;
	b=LkDMQzNy5myEQ+YMd51Gf/C9tXrPG3TA4vgK6kTlvnSkGzfud1NI/nLm5Spx8vhUzQYm34BxNxlqA3gsCxtVKv9s42uc/Nut6+jwSXbblcLSFYKlj3q94mktOl+5ywvkTXg+l9mmDCcNj8a3kMRqgYYN/8rpmUKlcelkHPLFcvg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R341e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHMDdgC_1797301524;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHMDdgC_1797301524 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 10:25:24 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v2 3/3] nvme: add a tracepoint for ANA state changes
Date: Tue, 15 Dec 2026 10:25:17 +0800
Message-ID: <20261215022517.1518639-4-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261215022517.1518639-1-kanie@linux.alibaba.com>
References: <20261215022517.1518639-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_182530_701593_16C40DC9 
X-CRM114-Status: GOOD (  13.73  )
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

Whether I/O is sent to a path depends on its Asymmetric Namespace
Access state.  A path that becomes inaccessible or comes back as
optimized leaves nothing in the trace buffer; the host reports the
new state only through a dev_dbg() message.

Emit a nvme_ana_state event from nvme_update_ns_ana_state() whenever
the state of a namespace path changes.  The state assigned when the
path is first added is not recorded.

The states are exported with TRACE_DEFINE_ENUM() so that user space
tools such as trace-cmd can decode them.

Example output:

  nvme_ana_state: nvme0: disk=nvme0c0n2, nsid=1, grpid=1,
    NVME_ANA_OPTIMIZED -> NVME_ANA_CHANGE

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/multipath.c | 10 ++++++++--
 drivers/nvme/host/trace.h     | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index cab93fbb903d6..29b659177c251 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -908,8 +908,14 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
 static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
 		struct nvme_ns *ns)
 {
-	ns->ana_grpid = le32_to_cpu(desc->grpid);
-	ns->ana_state = desc->state;
+	enum nvme_ana_state old_state = ns->ana_state;
+	enum nvme_ana_state new_state = desc->state;
+	u32 grpid = le32_to_cpu(desc->grpid);
+
+	ns->ana_grpid = grpid;
+	ns->ana_state = new_state;
+	if (old_state && old_state != new_state)
+		trace_nvme_ana_state(ns, grpid, old_state, new_state);
 	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
 	/*
 	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index 25ebcad36c8a1..52f0b90967c33 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -218,6 +218,41 @@ TRACE_DEFINE_ENUM(NVME_ANA_INACCESSIBLE);
 TRACE_DEFINE_ENUM(NVME_ANA_PERSISTENT_LOSS);
 TRACE_DEFINE_ENUM(NVME_ANA_CHANGE);
 
+#define ana_state_name(state) { state, #state }
+#define show_ana_state(state)						\
+	__print_symbolic(state,						\
+			 ana_state_name(NVME_ANA_OPTIMIZED),		\
+			 ana_state_name(NVME_ANA_NONOPTIMIZED),		\
+			 ana_state_name(NVME_ANA_INACCESSIBLE),		\
+			 ana_state_name(NVME_ANA_PERSISTENT_LOSS),	\
+			 ana_state_name(NVME_ANA_CHANGE))
+
+TRACE_EVENT(nvme_ana_state,
+	TP_PROTO(struct nvme_ns *ns, u32 grpid,
+		 enum nvme_ana_state old_state, enum nvme_ana_state new_state),
+	TP_ARGS(ns, grpid, old_state, new_state),
+	TP_STRUCT__entry(
+		__array(char, disk, DISK_NAME_LEN)
+		__field(int, ctrl_id)
+		__field(u32, nsid)
+		__field(u32, grpid)
+		__field(enum nvme_ana_state, old_state)
+		__field(enum nvme_ana_state, new_state)
+	),
+	TP_fast_assign(
+		__entry->ctrl_id = ns->ctrl->instance;
+		__entry->nsid = ns->head->ns_id;
+		__entry->grpid = grpid;
+		__entry->old_state = old_state;
+		__entry->new_state = new_state;
+		__assign_disk_name(__entry->disk, ns->disk);
+	),
+	TP_printk("nvme%d: %snsid=%u, grpid=%u, %s -> %s",
+		__entry->ctrl_id, __print_disk_name(__entry->disk),
+		__entry->nsid, __entry->grpid,
+		show_ana_state(__entry->old_state),
+		show_ana_state(__entry->new_state))
+);
 #endif /* CONFIG_NVME_MULTIPATH */
 
 TRACE_EVENT(nvme_sq,
-- 
2.43.7


