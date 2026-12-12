Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA298606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 12:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=byYDVFM+;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=UTtqI0Yd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LT1TUsgyYhDGMbplAtiEbmVeu4aYxOn2XBQ/3kl4K5g=; b=byYDVFM+/WOhZS
	rhwUwrEnrdYp4epYNHYADG9bK9ugI7LAenPOyGIa+uFsVoVKJGpVNEOtiBY51WgutQEtgnc9jb9kk
	GglbHCG1QdBJXReb9CpGa6Lq5ymR0wmSwckD9ero5GnvibYNrmKMP90VZdJgPxLnNkUkMXJ+eZJTL
	ixZ8RG5ylo0TSTOuByPufC77X0948S8YpnjSLDttmPvcDg54FJELk63iXbOSrwAYTSWWKnhB2qdiY
	M7hm2zXwPC/iHdcFn55azA17Kqud7XyTjYLOnQpZHwSjhQKciSQi4/x2fa1u1Wuds8daC6joyajra
	MKnItgzE4R9QImEuM0Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLyU-000000030mX-3eoZ;
	Sat, 12 Dec 2026 12:13:14 +0000
Received: from esa3.hgst.iphmx.com ([216.71.153.141])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLxZ-000000030Vv-3oUF
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 12:12:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077547; x=1828613547;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GcnF9JEtHszKq9O7twwMf68K6f4rrrqTaesLxc+yYNI=;
  b=UTtqI0Yd9J++m1n+OPhNnvBDt74rTlhTGXk080ot6w5XiyXY8tq2qriq
   O5eGwSXewFytiDWWM0N5DjegHsvvR3siC+HaKozohLYqLxnCbY8uBB4Cv
   80BnNefP1nH5JWWIokmM3CUVHsvLL5Ge1szzMdm4mKWaHMK3j/DTT2ANw
   Dk2VQFcwz4ySMUUYxC6k6TMB70ZxgBt2L/iqyfOP8Fulpw6GumRQpyBgm
   zWpFEn+izc7ByP+QKhs/PwM3M6Mb48sKwNAyVuoVVpiijg7m0gZJ3llhy
   PYQ8vYCRm9AoMcLF/yg/PaYwWZ5vlBhWrJOPmgR3ca/8L/s2rzCj58Dla
   w==;
X-CSE-ConnectionGUID: CWHPBk0kTY6S/yxwYEn3kQ==
X-CSE-MsgGUID: tQq3FcZNTB60NARF5hX8Gg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="163142995"
Received: from uls-op-cesaip01.wdc.com (HELO uls-op-esad1-o.wdc.com) ([199.255.45.14])
  by ob1.hgst.iphmx.com with ESMTP; 12 Dec 2026 20:12:20 +0800
X-CSE-ConnectionGUID: Zr3EKhGgTMmJvweK4Xhv7w==
X-CSE-MsgGUID: I5cGQM67RDG5VBRZJQHYpA==
Received: from uls-op-esai1-o.wdc.com ([10.248.3.45])
  by uls-op-esad1-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 04:12:11 -0800
X-CSE-ConnectionGUID: 3VIP7nd5QKC4s5GuN2LMyQ==
X-CSE-MsgGUID: +y1f23pFR/ikeX/S4w3I5A==
WDCIronportException: Internal
Received: from unknown (HELO shindev.ssa.fujisawa.hgst.com) ([10.149.67.30])
  by uls-op-esai1-o.wdc.com with ESMTP; 12 Dec 2026 04:12:10 -0800
From: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
To: linux-nvme@lists.infradead.org,
	Keith Busch <kbusch@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Surabhi Gogte <sgogte@purestorage.com>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v2 5/5] nvmet-rdma: execute waiting commands in two batches
Date: Sat, 12 Dec 2026 21:12:01 +0900
Message-ID: <20261212121201.1189846-6-shinichiro.kawasaki@wdc.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
References: <20261212121201.1189846-1-shinichiro.kawasaki@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_041217_971020_0C5F1DD2 
X-CRM114-Status: GOOD (  23.39  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_rdma_establish_queue_work() moves the queue to LIVE before it
executes the commands on &queue->rsp_wait_list. Once the queue is LIVE,
nvmet_rdma_recv_done() executes newly received commands directly. If a
host sends commands after the Connect command without waiting for the
Connect command response, such a command can be executed before the
Connect command on the list completes. It then fails with Invalid
Opcode, because the queue does not have a controller yet. This has been
the case since nvmet_rdma_queue_established() executed the commands.
Keeping the queue CONNECTING until the list becomes empty would avoid
it, but then a host that keeps sending capsules could keep the list
non-empty, and the queue might not become LIVE for a long time.

To ensure that the commands sent after the Connect command are executed
after the Connect command completes, execute the commands on the wait
list in two batches. The first batch holds the commands received before
the establish work starts, including the Connect command if it has
arrived. While the Connect command is being executed, the queue is still
CONNECTING, so that no other command is executed before it completes.
After the first batch has completed, the work takes the commands
received in the meantime and moves the queue to LIVE under the state
lock, and executes those commands as the second batch. If the queue is
disconnected in the middle of a batch, the remaining commands are
dropped with nvmet_rdma_drop_rsp().

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Signed-off-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
---
 drivers/nvme/target/rdma.c | 56 ++++++++++++++++++++++++--------------
 1 file changed, 35 insertions(+), 21 deletions(-)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index bcd442274a29..4ede213ed453 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -1704,35 +1704,49 @@ static void nvmet_rdma_drop_wait_cmds(struct nvmet_rdma_queue *queue)
 	}
 }
 
+static void nvmet_rdma_handle_wait_cmds(struct nvmet_rdma_queue *queue,
+		struct list_head *cmds, enum nvmet_rdma_queue_state state)
+{
+	struct nvmet_rdma_rsp *cmd, *tmp;
+
+	list_for_each_entry_safe(cmd, tmp, cmds, wait_list) {
+		list_del(&cmd->wait_list);
+		if (READ_ONCE(queue->state) == state)
+			nvmet_rdma_handle_command(queue, cmd);
+		else
+			nvmet_rdma_drop_rsp(cmd);
+	}
+}
+
 /*
- * Move the queue to the LIVE state and execute the commands which were
- * received before the queue became LIVE.
+ * Execute the commands which were received before the queue became LIVE and
+ * move the queue to the LIVE state. The first batch holds the Connect command
+ * if it has arrived, and is executed with the queue still CONNECTING, so that
+ * nvmet_rdma_recv_done() does not execute later commands before it. The
+ * commands received in the meantime are executed after the transition to the
+ * LIVE state, which bounds the work to two batches.
  */
 static void nvmet_rdma_establish_queue_work(struct work_struct *work)
 {
 	struct nvmet_rdma_queue *queue =
 		container_of(work, struct nvmet_rdma_queue, establish_work);
 	unsigned long flags;
+	LIST_HEAD(cmds);
 
 	spin_lock_irqsave(&queue->state_lock, flags);
-	if (queue->state != NVMET_RDMA_Q_CONNECTING)
-		goto out_unlock;
-	queue->state = NVMET_RDMA_Q_LIVE;
-
-	while (!list_empty(&queue->rsp_wait_list)) {
-		struct nvmet_rdma_rsp *cmd;
-
-		cmd = list_first_entry(&queue->rsp_wait_list,
-					struct nvmet_rdma_rsp, wait_list);
-		list_del(&cmd->wait_list);
-
-		spin_unlock_irqrestore(&queue->state_lock, flags);
-		nvmet_rdma_handle_command(queue, cmd);
-		spin_lock_irqsave(&queue->state_lock, flags);
-	}
-
-out_unlock:
+	list_splice_init(&queue->rsp_wait_list, &cmds);
 	spin_unlock_irqrestore(&queue->state_lock, flags);
+
+	nvmet_rdma_handle_wait_cmds(queue, &cmds, NVMET_RDMA_Q_CONNECTING);
+
+	spin_lock_irqsave(&queue->state_lock, flags);
+	if (queue->state == NVMET_RDMA_Q_CONNECTING) {
+		list_splice_init(&queue->rsp_wait_list, &cmds);
+		queue->state = NVMET_RDMA_Q_LIVE;
+	}
+	spin_unlock_irqrestore(&queue->state_lock, flags);
+
+	nvmet_rdma_handle_wait_cmds(queue, &cmds, NVMET_RDMA_Q_LIVE);
 }
 
 static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
@@ -1748,8 +1762,8 @@ static void nvmet_rdma_queue_established(struct nvmet_rdma_queue *queue)
 	/*
 	 * Defer the command execution and the transition to the LIVE state to
 	 * nvmet_wq. This avoids acquiring nvmet locks here. The queue stays
-	 * CONNECTING until the work runs, so record the event separately for
-	 * __nvmet_rdma_queue_disconnect().
+	 * CONNECTING until the work has executed the first commands, so record
+	 * the event separately for __nvmet_rdma_queue_disconnect().
 	 */
 	queue->established = true;
 	queue_work(nvmet_wq, &queue->establish_work);
-- 
2.56.0


