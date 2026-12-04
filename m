Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CE1606A32C
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 06:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fe3avVU+;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MkZGRXjy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cJlWnPv3ECm5K+Y+w6jKgzcUBfThQZhHp3D5iipxCnI=; b=Fe3avVU+9PRiw84Ctj6Gv2xXrZ
	SkoDA82wGhiAKXrR7fn8slmRuJRAfTVGkSh//BLKBI2Uqvt4uLiXfCd2jHsbqVy4DUDCW7vA4wG79
	RUmFAyQ4PfMv/eE3/2h4XirXzpObpnoRAKODPwRgoYcJJkoUj7AVdoSFN734M0pyAfARpWDtLPiAF
	e7OMx1Vt+cYZjkEfO4673rTmbVhG4IO6/UNlpY7jOKGSMqit5JEqSRqsHgh9+c6Mq29QZ4awhRHnT
	u6eWJ6R14+PrdlSEQY+rgfhRpuac3oIAxsfvHLQ3Ga8mztyawjUhbrPbUk1Xv3Q8DODx+LQxMGTzp
	HYEAuSEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMki-0000000GnHW-2Rus;
	Fri, 04 Dec 2026 06:26:40 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMjj-0000000GnBk-0xbe
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 06:26:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796365536; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=cJlWnPv3ECm5K+Y+w6jKgzcUBfThQZhHp3D5iipxCnI=;
	b=MkZGRXjyzvsMQYuRa91Y8Nfaue7PyfkIkRy2aR9c0b3jGP8R+qiBYx0S9ip/TZri+/swp4mgphu0cyM2Z8HhDS+aaz5wjingslR233QnRlXstdLxo2lNNTCqaENcc6kvfvCj2/rqHAxT9pTJvAg3zCQ68YCRNcMClyxLok0J4+A=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R541e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGGEUgT_1796365535;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGGEUgT_1796365535 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 14:25:35 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH] nvme: document the per-path multipath sysfs attributes
Date: Fri,  4 Dec 2026 14:25:30 +0800
Message-ID: <20261204062530.3499466-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222613_352038_A76C0DFB 
X-CRM114-Status: GOOD (  11.74  )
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-multipath.rst documents how to set the iopolicy but does not
mention the per-path sysfs attributes that observe the result of the
path selection: numa_nodes for the numa policy, queue_depth for the
queue-depth policy, and path_state, which is available regardless of
the configured policy. Document all three, following the same style
used for the per-path attributes of the queue-depth policy in
Documentation/ABI/stable/sysfs-nvme.

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 Documentation/admin-guide/nvme-multipath.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/admin-guide/nvme-multipath.rst b/Documentation/admin-guide/nvme-multipath.rst
index 058894187cbb..113666226680 100644
--- a/Documentation/admin-guide/nvme-multipath.rst
+++ b/Documentation/admin-guide/nvme-multipath.rst
@@ -56,6 +56,13 @@ The list of policies supported by the kernel can be read from the read-only
 Discovery subsystems have no I/O paths and report "none" for both attributes;
 writing to their "iopolicy" attribute is not supported.
 
+The state of a path can be monitored regardless of the configured policy
+through the read-only "path_state" attribute of the path device
+(/sys/block/nvmeXcYnZ/path_state): "enabled" if the path is usable for I/O,
+or "ctrl-down", "ana-pending" or "ns-not-ready" if the path is disabled
+because its controller is not live, an ANA state change is pending, or the
+namespace is not ready.
+
 
 NUMA
 ----
@@ -64,6 +71,10 @@ The NUMA policy selects the path closest to the NUMA node of the current CPU for
 I/O distribution. This policy maintains the nearest paths to each NUMA node
 based on network interface connections.
 
+Each path shows the NUMA nodes for which it is the currently selected path in
+the read-only "numa_nodes" attribute (/sys/block/nvmeXcYnZ/numa_nodes), e.g.
+"0-1,3". It returns empty while the subsystem's iopolicy is not "numa".
+
 When to use the NUMA policy:
   1. Multi-core Systems: Optimizes memory access in multi-core and
      multi-processor systems, especially under NUMA architecture.
@@ -91,6 +102,10 @@ Queue-Depth
 The queue-depth policy manages I/O requests based on the current queue depth
 of each path, selecting the path with the least number of in-flight I/Os.
 
+Each path shows the number of I/Os currently in flight on its controller in
+the read-only "queue_depth" attribute (/sys/block/nvmeXcYnZ/queue_depth). It
+returns empty while the subsystem's iopolicy is not "queue-depth".
+
 When to use the queue-depth policy:
   1. High load with small I/Os: Effectively balances load across paths when
      the load is high, and I/O operations consist of small, relatively
-- 
2.43.7


