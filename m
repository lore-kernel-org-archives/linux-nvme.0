Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D0A606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dyzn3IVb;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=TOpppalg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QeKZ+1tjyUmv3UFYAQ3yElWQtUP1XXfnK2iqRAIKdhg=; b=dyzn3IVbZfd9Ps
	WTxfS2NXqGm3bXvTVG4tcBuntWtqPD1aEMZpdNnU2i0Bru58qOHrXzrapa45XxRZWK24DQffkcLH5
	UJH+F4dbCkwV0IRjd61oRTYFxpS0dvvDRCYsT48dK4z7j9Zm2noBUVY6DaUyzgoB9YZZeNo+xnPrs
	LkvVTeyA3Bx8h9XahzyuS/TjatOze+2iksO99ZfZzHK094aQobAp3l0ei5HC7GiPfc0Ef4qhEpKXj
	pShDEnRqEO1gj+fU9CppMTwxI4T0YOwgjULVoMh7ZbAR8OyadlNiCxBSBXxgVCHrT9KDQXk7nlTP8
	yOtkS9mLaqgjz2V5GEFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaufH-000000090W2-2lSM;
	Tue, 08 Dec 2026 12:51:27 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauf5-000000090T7-1O06
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:51:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796734261; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=QeKZ+1tjyUmv3UFYAQ3yElWQtUP1XXfnK2iqRAIKdhg=;
	b=TOpppalgbxbZTLutfGesehO7etbqXLL2Br1yCs5zppCn01LMWkk0YuKj9vBzZwxlUHfVsDBh8qa8SWa4hAr4YZz0nUwD6mV+9FI62o67G4B0UX4DYI6Om0vREfNhvuEWXcRjxY9wt0lSWoFZxnxFU9UmEFgX9xbDuSWXpnSGUQQ=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGjrvN5_1796734260;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGjrvN5_1796734260 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 20:51:01 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH 3/3] nvme: add a tracepoint for ANA state changes
Date: Tue,  8 Dec 2026 20:50:53 +0800
Message-ID: <20261208125053.1211945-4-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208125053.1211945-1-kanie@linux.alibaba.com>
References: <20261208125053.1211945-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_045117_987982_BB2397A6 
X-CRM114-Status: GOOD (  10.97  )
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

Whether I/O is sent to a path depends on its Asymmetric Namespace
Access state.  A path that becomes inaccessible or comes back as
optimized leaves nothing in the trace buffer; the host reports the
new state only through a dev_dbg() message.

Emit a nvme_ana_state event from nvme_update_ns_ana_state() whenever
the state of a namespace path changes.  The state assigned when the
path is first added is not recorded.

Example output:

  nvme_ana_state: nvme0: disk=nvme0c0n2, nsid=1, grpid=1,
    NVME_ANA_OPTIMIZED -> NVME_ANA_CHANGE

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/multipath.c |  4 ++++
 drivers/nvme/host/trace.h     | 41 +++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index cab93fbb903d6..b5503c3315cf1 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -908,8 +908,12 @@ static int nvme_parse_ana_log(struct nvme_ctrl *ctrl, void *data,
 static void nvme_update_ns_ana_state(struct nvme_ana_group_desc *desc,
 		struct nvme_ns *ns)
 {
+	enum nvme_ana_state old_state = ns->ana_state;
+
 	ns->ana_grpid = le32_to_cpu(desc->grpid);
 	ns->ana_state = desc->state;
+	if (old_state && old_state != ns->ana_state)
+		trace_nvme_ana_state(ns, old_state, ns->ana_state);
 	clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
 	/*
 	 * nvme_mpath_set_live() will trigger I/O to the multipath path device
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index e4f2620808a8f..bd3d2bd2b799d 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -211,6 +211,47 @@ TRACE_EVENT(nvme_failover,
 		__entry->retries, __entry->flags, __entry->status)
 );
 
+#define ana_state_name(state) { state, #state }
+
+TRACE_EVENT(nvme_ana_state,
+	TP_PROTO(struct nvme_ns *ns, enum nvme_ana_state old_state,
+		 enum nvme_ana_state new_state),
+	TP_ARGS(ns, old_state, new_state),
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
+		__entry->grpid = ns->ana_grpid;
+		__entry->old_state = old_state;
+		__entry->new_state = new_state;
+		__assign_disk_name(__entry->disk, ns->disk);
+	),
+	TP_printk("nvme%d: %snsid=%u, grpid=%u, %s -> %s",
+		__entry->ctrl_id, __print_disk_name(__entry->disk),
+		__entry->nsid, __entry->grpid,
+		__print_symbolic(__entry->old_state,
+				 ana_state_name(NVME_ANA_OPTIMIZED),
+				 ana_state_name(NVME_ANA_NONOPTIMIZED),
+				 ana_state_name(NVME_ANA_INACCESSIBLE),
+				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
+				 ana_state_name(NVME_ANA_CHANGE)),
+		__print_symbolic(__entry->new_state,
+				 ana_state_name(NVME_ANA_OPTIMIZED),
+				 ana_state_name(NVME_ANA_NONOPTIMIZED),
+				 ana_state_name(NVME_ANA_INACCESSIBLE),
+				 ana_state_name(NVME_ANA_PERSISTENT_LOSS),
+				 ana_state_name(NVME_ANA_CHANGE)))
+);
+
+#undef ana_state_name
+
 TRACE_EVENT(nvme_sq,
 	TP_PROTO(struct request *req, __le16 sq_head, int sq_tail),
 	TP_ARGS(req, sq_head, sq_tail),
-- 
2.43.7


