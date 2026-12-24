Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C1B606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 03:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DvHQ8gOv;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=RyT2EvTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Subject:To:Content-Type:Mime-Version:Message-Id:Date:From:Cc:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1UODPVcVR+FRXTkkZ+J8aia3Xr2kEN4QJjr/18YLHU8=; b=DvHQ8gOv+W6eQIDVo2JvoLGFeM
	DffWMlUk+GYtNkO+1kIUlpafZliwpvCl0gCj/9tNKeFXRjtIFe5PEiUm5rHAsjescNbzMfdfpPmgp
	GQXT2hEhFkSRdYXWOwOTsxToQJpsJU9vWSQERViNbZLuQYqIxfW3l/cOba/SecRYwcuG7E5MHihVG
	ev15ASZ7JBr1/Ozkiuao1klBR9D0+S9Db2XrbXoUANFNgXevd9iSIu9uzFXTxFW5hi8WxZD8VIIrC
	qbQ7AZ0TDIYfFZbNMDXbzz+5yfYBlQNfOwxznFlXc8Z3cDLp3cCClOURyIzriTRJVDb9IxilpBalJ
	o2kt0LHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZKU-0000000EMNu-1ZIL;
	Thu, 24 Dec 2026 03:17:22 +0000
Received: from va-2-115.ptr.blmpb.com ([209.127.231.115])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZKM-0000000EMN7-2WFL
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 03:17:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798082224; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=1UODPVcVR+FRXTkkZ+J8aia3Xr2kEN4QJjr/18YLHU8=;
 b=RyT2EvTj7Q4rT9Wms/blZwomotUDsQEq9URkfV2eEAGHEG2trKSlp7Hu8+oOGNUuZO7kzs
 VykpItUtiHy6q4FzSvpaQ+ifDwvdSHXPaRsPzt8p2Cgm2+qWGlJA0TBpdTEoZSvmNmLJVr
 YVsg7uE/3I+X7jFwZ1V2fgmlibs5Y1V+mkXhppKuxUh2oQk9uvyMs3aVgH5FQBIAJsk008
 GoqFxwIiA/9+RMPofS+t7vHdZT8oTuStpR/GTFegrgWJm1LW4ZtL2nGlHcz4hAxXkc6IqS
 +ESaourGPx6VSlWQP9QcDMq6OlZcbl+LFyRtxMe0z7cmMYkyc5UktnRBk2Gl2w==
Cc: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>
X-Mailer: git-send-email 2.50.1
From: "lvyongzhao" <lvyongzhao@bytedance.com>
Date: Thu, 24 Dec 2026 11:16:33 +0800
Message-Id: <20261224031632.676-2-lvyongzhao@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b2c8eae+a1c6b5+lists.infradead.org+lvyongzhao@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: <linux-nvme@lists.infradead.org>
Subject: [RFC PATCH] nvme-pci: serialize admin queue access with lifecycle changes
Content-Transfer-Encoding: 7bit
X-Original-From: lvyongzhao <lvyongzhao@bytedance.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_191714_785352_E427770E 
X-CRM114-Status: GOOD (  21.88  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Admin submissions and completion processing can overlap controller
shutdown or admin IRQ/BAR reconfiguration. A controller state check
before submission does not synchronize the final SQE copy and doorbell
write with queue withdrawal. Direct AER submissions also need this
boundary. In-flight IRQ handlers and independent timeout polls can
continue using admin completion resources during these transitions.

Route blk-mq admin requests and direct AER submissions through a common
SQ-locked admission check. Require the queue to be enabled and not paused
before starting a prepared request, copying its SQE or notifying the
controller. Apply the same check to admin batch commits, preserving the
existing last-request and wraparound notification rules.

Serialize admin timeout resource access with lifecycle transitions using
a PCI-private mutex. Wait for timeout polls and in-flight IRQ processing,
then withdraw submission access under the SQ lock before disabling the
controller or replacing resources. Drain residual admin CQEs without a
CQ doorbell write before cancelling outstanding requests. Publish the
queue only after IRQ registration succeeds, and notify a preserved
pending SQ batch after temporary resource reconfiguration. Synchronize
old AER work before a full reset reinitializes the admin queue.

Pause admin access during transitions that retain queue resources, and
clear the pause flag on successful publication.

Keep the change within the PCI transport. Preserve existing I/O
submission and batching behavior and the BAR mapping structure. Core,
fabrics and target implementations remain unchanged.

Signed-off-by: lvyongzhao <lvyongzhao@bytedance.com>
---
Test results (2026-12-22, upstream Linux 7.4)
  Base: c912c0c963de8cfd561de2f7711a06eb3a623f6c.
  Patched kernel: 7.4.0-nvme-ep-r2; Intel P5510, firmware JCV10200.
  W=1 kernel/modules and NVMe objects: PASS.
  Strict diff checkpatch: 0 errors / 0 warnings / 0 checks.
  In each normal/threaded IRQ mode: six admin queries, 512 concurrent
  queries, read workloads and CRC, 32 reset+admin+fio cycles, 20 PCI
  rebind cycles and 25 loop blktests results: PASS.
  Real Identify completion via timeout/poll with IRQ held for five
  seconds: PASS, 2.066 / 2.080 seconds normal/threaded.
  nvme/050: PASS, 93.963 / 94.063 seconds normal/threaded.
  Concurrent reset-time admin queries recorded transient failures;
  no query timed out. No new NVMe test-stage WARN observed.
  Final normal-IRQ reboot, baseline-file CRC and injection cleanup: PASS.

 drivers/nvme/host/pci.c | 266 +++++++++++++++++++++++++++++++++-------
 1 file changed, 220 insertions(+), 46 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index f58fe6e63f7d76326d2f5d977af5b3ea7eb6f8e3..464015105dada8c3676315eb748aefe459aaf6f6 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -285,6 +285,7 @@ struct nvme_queue;
 static void nvme_dev_disable(struct nvme_dev *dev, bool shutdown);
 static void nvme_delete_io_queues(struct nvme_dev *dev);
 static void nvme_update_attrs(struct nvme_dev *dev);
+static void nvme_suspend_admin_queue(struct nvme_dev *dev);
 
 struct nvme_descriptor_pools {
 	struct dma_pool *large;
@@ -310,6 +311,8 @@ struct nvme_dev {
 	void __iomem *bar;
 	unsigned long bar_mapped_size;
 	struct mutex shutdown_lock;
+	/* Pins admin IRQ and doorbell resources for independent timeout polls. */
+	struct mutex admin_poll_lock;
 	bool subsystem;
 	u64 cmb_size;
 	bool cmb_use_sqes;
@@ -391,6 +394,7 @@ struct nvme_queue {
 	unsigned long flags;
 #define NVMEQ_ENABLED		0
 #define NVMEQ_SQ_CMB		1
+#define NVMEQ_ADMIN_PAUSED	2
 #define NVMEQ_POLLED		3
 	__le32 *dbbuf_sq_db;
 	__le32 *dbbuf_cq_db;
@@ -1623,7 +1627,7 @@ static blk_status_t nvme_map_metadata(struct request *req)
 	return nvme_pci_setup_meta_mptr(req);
 }
 
-static blk_status_t nvme_prep_rq(struct request *req)
+static blk_status_t nvme_prep_rq(struct request *req, bool start)
 {
 	struct nvme_iod *iod = blk_mq_rq_to_pdu(req);
 	blk_status_t ret;
@@ -1650,7 +1654,8 @@ static blk_status_t nvme_prep_rq(struct request *req)
 			goto out_unmap_data;
 	}
 
-	nvme_start_request(req);
+	if (start)
+		nvme_start_request(req);
 	return BLK_STS_OK;
 out_unmap_data:
 	if (blk_rq_nr_phys_segments(req))
@@ -1683,7 +1688,7 @@ static blk_status_t nvme_queue_rq(struct blk_mq_hw_ctx *hctx,
 		return ret;
 	}
 
-	ret = nvme_prep_rq(req);
+	ret = nvme_prep_rq(req, true);
 	if (unlikely(ret))
 		return ret;
 	spin_lock(&nvmeq->sq_lock);
@@ -1721,7 +1726,7 @@ static bool nvme_prep_rq_batch(struct nvme_queue *nvmeq, struct request *req)
 	if (unlikely(!nvme_check_ready(&nvmeq->dev->ctrl, req, true)))
 		return false;
 
-	return nvme_prep_rq(req) == BLK_STS_OK;
+	return nvme_prep_rq(req, true) == BLK_STS_OK;
 }
 
 static void nvme_queue_rqs(struct rq_list *rqlist)
@@ -1755,6 +1760,76 @@ static __always_inline void nvme_pci_unmap_rq(struct request *req)
 		nvme_unmap_data(req);
 }
 
+static bool nvme_admin_queue_live(struct nvme_queue *nvmeq)
+{
+	return test_bit(NVMEQ_ENABLED, &nvmeq->flags) &&
+		!test_bit(NVMEQ_ADMIN_PAUSED, &nvmeq->flags);
+}
+
+static void nvme_commit_admin_sq(struct nvme_queue *nvmeq)
+	__must_hold(&nvmeq->sq_lock)
+{
+	if (nvme_admin_queue_live(nvmeq) &&
+	    nvmeq->sq_tail != nvmeq->last_sq_tail)
+		nvme_write_sq_db(nvmeq, true);
+}
+
+static void nvme_admin_commit_rqs(struct blk_mq_hw_ctx *hctx)
+{
+	struct nvme_queue *nvmeq = hctx->driver_data;
+
+	spin_lock(&nvmeq->sq_lock);
+	nvme_commit_admin_sq(nvmeq);
+	spin_unlock(&nvmeq->sq_lock);
+}
+
+/* Direct AER and blk-mq admin commands share the last admission check. */
+static bool nvme_submit_admin_cmd(struct nvme_queue *nvmeq,
+				  struct nvme_command *cmd, struct request *req,
+				  bool last)
+{
+	bool allowed;
+
+	spin_lock(&nvmeq->sq_lock);
+	allowed = nvme_admin_queue_live(nvmeq);
+	if (allowed) {
+		if (req)
+			nvme_start_request(req);
+		nvme_sq_copy_cmd(nvmeq, cmd);
+		nvme_write_sq_db(nvmeq, last);
+	}
+	spin_unlock(&nvmeq->sq_lock);
+	return allowed;
+}
+
+static blk_status_t nvme_admin_queue_rq(struct blk_mq_hw_ctx *hctx,
+					const struct blk_mq_queue_data *bd)
+{
+	struct nvme_queue *nvmeq = hctx->driver_data;
+	struct request *req = bd->rq;
+	struct nvme_iod *iod = blk_mq_rq_to_pdu(req);
+	blk_status_t ret;
+
+	if (unlikely(!nvme_admin_queue_live(nvmeq)))
+		return BLK_STS_IOERR;
+	if (unlikely(!nvme_check_ready(&nvmeq->dev->ctrl, req, true))) {
+		ret = nvme_fail_nonready_command(&nvmeq->dev->ctrl, req);
+		if (ret == BLK_STS_OK && bd->last)
+			nvme_admin_commit_rqs(hctx);
+		return ret;
+	}
+
+	ret = nvme_prep_rq(req, false);
+	if (unlikely(ret))
+		return ret;
+	if (!nvme_submit_admin_cmd(nvmeq, &iod->cmd, req, bd->last)) {
+		nvme_pci_unmap_rq(req);
+		nvme_cleanup_cmd(req);
+		return BLK_STS_IOERR;
+	}
+	return BLK_STS_OK;
+}
+
 static void nvme_pci_complete_rq(struct request *req)
 {
 	nvme_pci_unmap_rq(req);
@@ -1843,7 +1918,7 @@ static inline void nvme_update_cq_head(struct nvme_queue *nvmeq)
 }
 
 static inline bool nvme_poll_cq(struct nvme_queue *nvmeq,
-			        struct io_comp_batch *iob)
+				struct io_comp_batch *iob, bool ring_doorbell)
 {
 	bool found = false;
 
@@ -1858,7 +1933,7 @@ static inline bool nvme_poll_cq(struct nvme_queue *nvmeq,
 		nvme_update_cq_head(nvmeq);
 	}
 
-	if (found)
+	if (found && ring_doorbell)
 		nvme_ring_cq_doorbell(nvmeq);
 	return found;
 }
@@ -1868,7 +1943,10 @@ static irqreturn_t nvme_irq(int irq, void *data)
 	struct nvme_queue *nvmeq = data;
 	DEFINE_IO_COMP_BATCH(iob);
 
-	if (nvme_poll_cq(nvmeq, &iob)) {
+	if (!nvmeq->qid && !nvme_admin_queue_live(nvmeq))
+		return IRQ_NONE;
+
+	if (nvme_poll_cq(nvmeq, &iob, true)) {
 		if (!rq_list_empty(&iob.req_list))
 			nvme_pci_complete_batch(&iob);
 		return IRQ_HANDLED;
@@ -1880,6 +1958,9 @@ static irqreturn_t nvme_irq_check(int irq, void *data)
 {
 	struct nvme_queue *nvmeq = data;
 
+	if (!nvmeq->qid && !nvme_admin_queue_live(nvmeq))
+		return IRQ_NONE;
+
 	if (nvme_cqe_pending(nvmeq))
 		return IRQ_WAKE_THREAD;
 	return IRQ_NONE;
@@ -1899,7 +1980,7 @@ static void nvme_poll_irqdisable(struct nvme_queue *nvmeq)
 	irq = pci_irq_vector(pdev, nvmeq->cq_vector);
 	disable_irq(irq);
 	spin_lock(&nvmeq->cq_poll_lock);
-	nvme_poll_cq(nvmeq, NULL);
+	nvme_poll_cq(nvmeq, NULL, true);
 	spin_unlock(&nvmeq->cq_poll_lock);
 	enable_irq(irq);
 }
@@ -1914,7 +1995,7 @@ static int nvme_poll(struct blk_mq_hw_ctx *hctx, struct io_comp_batch *iob)
 		return 0;
 
 	spin_lock(&nvmeq->cq_poll_lock);
-	found = nvme_poll_cq(nvmeq, iob);
+	found = nvme_poll_cq(nvmeq, iob, true);
 	spin_unlock(&nvmeq->cq_poll_lock);
 
 	return found;
@@ -1929,16 +2010,14 @@ static void nvme_pci_submit_async_event(struct nvme_ctrl *ctrl)
 	c.common.opcode = nvme_admin_async_event;
 	c.common.command_id = NVME_AQ_BLK_MQ_DEPTH;
 
-	spin_lock(&nvmeq->sq_lock);
-	nvme_sq_copy_cmd(nvmeq, &c);
-	nvme_write_sq_db(nvmeq, true);
-	spin_unlock(&nvmeq->sq_lock);
+	nvme_submit_admin_cmd(nvmeq, &c, NULL, true);
 }
 
 static int nvme_pci_subsystem_reset(struct nvme_ctrl *ctrl)
 {
 	struct nvme_dev *dev = to_nvme_dev(ctrl);
-	int ret = 0;
+	struct nvme_queue *adminq = &dev->queues[0];
+	int irq, ret = 0;
 
 	/*
 	 * Taking the shutdown_lock ensures the BAR mapping is not being
@@ -1947,7 +2026,7 @@ static int nvme_pci_subsystem_reset(struct nvme_ctrl *ctrl)
 	 * proceed to iounmap until we're done.
 	 */
 	mutex_lock(&dev->shutdown_lock);
-	if (!dev->bar_mapped_size) {
+	if (!dev->bar_mapped_size || !nvme_admin_queue_live(adminq)) {
 		ret = -ENODEV;
 		goto unlock;
 	}
@@ -1957,17 +2036,27 @@ static int nvme_pci_subsystem_reset(struct nvme_ctrl *ctrl)
 		goto unlock;
 	}
 
+	mutex_lock(&dev->admin_poll_lock);
+	irq = pci_irq_vector(to_pci_dev(dev->dev), adminq->cq_vector);
+	disable_irq(irq);
+	spin_lock(&adminq->sq_lock);
+	set_bit(NVMEQ_ADMIN_PAUSED, &adminq->flags);
+	spin_unlock(&adminq->sq_lock);
+	enable_irq(irq);
+
 	writel(NVME_SUBSYS_RESET, dev->bar + NVME_REG_NSSR);
 
 	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_CONNECTING) ||
 	    !nvme_change_ctrl_state(ctrl, NVME_CTRL_LIVE))
-		goto unlock;
+		goto unlock_poll;
 
 	/*
 	 * Read controller status to flush the previous write and trigger a
 	 * pcie read error.
 	 */
 	readl(dev->bar + NVME_REG_CSTS);
+unlock_poll:
+	mutex_unlock(&dev->admin_poll_lock);
 unlock:
 	mutex_unlock(&dev->shutdown_lock);
 	return ret;
@@ -2108,16 +2197,13 @@ static void nvme_warn_reset(struct nvme_dev *dev, u32 csts)
 		 "Try \"nvme_core.default_ps_max_latency_us=0 pcie_aspm=off pcie_port_pm=off\" and report a bug\n");
 }
 
-static enum blk_eh_timer_return nvme_timeout(struct request *req)
+/* A negative result delegates recovery to the caller, outside poll locks. */
+static int nvme_timeout_check(struct request *req, bool poll)
 {
-	struct nvme_iod *iod = blk_mq_rq_to_pdu(req);
 	struct nvme_queue *nvmeq = req->mq_hctx->driver_data;
 	struct nvme_dev *dev = nvmeq->dev;
-	struct request *abort_req;
-	struct nvme_command cmd = { };
 	struct pci_dev *pdev = to_pci_dev(dev->dev);
 	u32 csts = readl(dev->bar + NVME_REG_CSTS);
-	u8 opcode;
 
 	/*
 	 * Shutdown the device immediately if we see it is disconnected. This
@@ -2130,7 +2216,7 @@ static enum blk_eh_timer_return nvme_timeout(struct request *req)
 	if (pci_dev_is_disconnected(pdev))
 		nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
 	if (nvme_state_terminal(&dev->ctrl))
-		goto disable;
+		return -EIO;
 
 	/* If PCI error recovery process is happening, we cannot reset or
 	 * the recovery mechanism will surely fail.
@@ -2144,9 +2230,13 @@ static enum blk_eh_timer_return nvme_timeout(struct request *req)
 	 */
 	if (nvme_should_reset(dev, csts)) {
 		nvme_warn_reset(dev, csts);
-		goto disable;
+		return -EIO;
 	}
 
+	if (!poll)
+		return blk_mq_rq_state(req) != MQ_RQ_IN_FLIGHT ?
+			BLK_EH_DONE : -ETIMEDOUT;
+
 	/*
 	 * Did we miss an interrupt?
 	 */
@@ -2162,6 +2252,40 @@ static enum blk_eh_timer_return nvme_timeout(struct request *req)
 		return BLK_EH_DONE;
 	}
 
+	return -ETIMEDOUT;
+}
+
+static int nvme_admin_timeout_check(struct request *req)
+{
+	struct nvme_queue *nvmeq = req->mq_hctx->driver_data;
+	struct nvme_dev *dev = nvmeq->dev;
+	int ret = BLK_EH_RESET_TIMER;
+
+	mutex_lock(&dev->admin_poll_lock);
+	if (test_bit(NVMEQ_ENABLED, &nvmeq->flags))
+		ret = nvme_timeout_check(req,
+					 !test_bit(NVMEQ_ADMIN_PAUSED, &nvmeq->flags));
+	mutex_unlock(&dev->admin_poll_lock);
+	return ret;
+}
+
+static enum blk_eh_timer_return nvme_timeout(struct request *req)
+{
+	struct nvme_iod *iod = blk_mq_rq_to_pdu(req);
+	struct nvme_queue *nvmeq = req->mq_hctx->driver_data;
+	struct nvme_dev *dev = nvmeq->dev;
+	struct request *abort_req;
+	struct nvme_command cmd = { };
+	int ret;
+	u8 opcode;
+
+	ret = nvmeq->qid ? nvme_timeout_check(req, true) :
+		nvme_admin_timeout_check(req);
+	if (ret >= 0)
+		return ret;
+	if (ret == -EIO)
+		goto disable;
+
 	/*
 	 * Shutdown immediately if controller times out while starting. The
 	 * reset work will see the pci device disabled when it gets the forced
@@ -2312,7 +2436,7 @@ static void nvme_reap_pending_cqes(struct nvme_dev *dev)
 
 	for (i = dev->ctrl.queue_count - 1; i > 0; i--) {
 		spin_lock(&dev->queues[i].cq_poll_lock);
-		nvme_poll_cq(&dev->queues[i], NULL);
+		nvme_poll_cq(&dev->queues[i], NULL, true);
 		spin_unlock(&dev->queues[i].cq_poll_lock);
 	}
 }
@@ -2430,10 +2554,61 @@ static void nvme_init_queue(struct nvme_queue *nvmeq, u16 qid)
 	nvmeq->q_db = &dev->dbs[qid * 2 * dev->db_stride];
 	memset((void *)nvmeq->cqes, 0, CQ_SIZE(nvmeq));
 	nvme_dbbuf_init(dev, nvmeq, qid);
-	dev->online_queues++;
+	if (qid)
+		dev->online_queues++;
 	wmb(); /* ensure the first interrupt sees the initialization */
 }
 
+static void nvme_suspend_admin_queue(struct nvme_dev *dev)
+{
+	struct nvme_queue *adminq = &dev->queues[0];
+	struct pci_dev *pdev = to_pci_dev(dev->dev);
+	int irq;
+
+	lockdep_assert_held(&dev->shutdown_lock);
+	if (!test_bit(NVMEQ_ENABLED, &adminq->flags))
+		return;
+
+	mutex_lock(&dev->admin_poll_lock);
+	irq = pci_irq_vector(pdev, adminq->cq_vector);
+	/* Finish every CQ consumer before withdrawing SQ admission. */
+	disable_irq(irq);
+	spin_lock(&adminq->sq_lock);
+	clear_bit(NVMEQ_ENABLED, &adminq->flags);
+	spin_unlock(&adminq->sq_lock);
+	enable_irq(irq);
+	pci_free_irq(pdev, adminq->cq_vector, adminq);
+	mutex_unlock(&dev->admin_poll_lock);
+
+	dev->online_queues--;
+	if (dev->ctrl.admin_q)
+		nvme_quiesce_admin_queue(&dev->ctrl);
+}
+
+static int nvme_publish_admin_queue(struct nvme_dev *dev)
+{
+	struct nvme_queue *adminq = &dev->queues[0];
+	int ret;
+
+	ret = queue_request_irq(adminq);
+	if (ret)
+		return ret;
+
+	mutex_lock(&dev->admin_poll_lock);
+	spin_lock(&adminq->sq_lock);
+	set_bit(NVMEQ_ENABLED, &adminq->flags);
+	clear_bit(NVMEQ_ADMIN_PAUSED, &adminq->flags);
+	/* Resource reconfiguration can leave a batch awaiting notification. */
+	nvme_commit_admin_sq(adminq);
+	spin_unlock(&adminq->sq_lock);
+	/* Catch a completion whose only interrupt preceded publication. */
+	if (dev->ctrl.admin_q)
+		nvme_poll_irqdisable(adminq);
+	mutex_unlock(&dev->admin_poll_lock);
+	dev->online_queues++;
+	return 0;
+}
+
 /*
  * Try getting shutdown_lock while setting up IO queues.
  */
@@ -2449,7 +2624,8 @@ static int nvme_setup_io_queues_trylock(struct nvme_dev *dev)
 	/*
 	 * Controller is in wrong state, fail early.
 	 */
-	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_CONNECTING) {
+	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_CONNECTING ||
+	    !test_bit(NVMEQ_ENABLED, &dev->queues[0].flags)) {
 		mutex_unlock(&dev->shutdown_lock);
 		return -ENODEV;
 	}
@@ -2508,9 +2684,9 @@ release_cq:
 }
 
 static const struct blk_mq_ops nvme_mq_admin_ops = {
-	.queue_rq	= nvme_queue_rq,
+	.queue_rq	= nvme_admin_queue_rq,
 	.complete	= nvme_pci_complete_rq,
-	.commit_rqs	= nvme_commit_rqs,
+	.commit_rqs	= nvme_admin_commit_rqs,
 	.init_hctx	= nvme_admin_init_hctx,
 	.init_request	= nvme_pci_init_request,
 	.timeout	= nvme_timeout,
@@ -2635,14 +2811,9 @@ static int nvme_pci_configure_admin_queue(struct nvme_dev *dev)
 
 	nvmeq->cq_vector = 0;
 	nvme_init_queue(nvmeq, 0);
-	result = queue_request_irq(nvmeq);
-	if (result) {
-		dev->online_queues--;
+	result = nvme_publish_admin_queue(dev);
+	if (result)
 		nvme_disable_ctrl(&dev->ctrl, false);
-		return result;
-	}
-
-	set_bit(NVMEQ_ENABLED, &nvmeq->flags);
 	return result;
 }
 
@@ -3231,8 +3402,7 @@ static int nvme_setup_io_queues(struct nvme_dev *dev)
 	result = nvme_setup_io_queues_trylock(dev);
 	if (result)
 		return result;
-	if (test_and_clear_bit(NVMEQ_ENABLED, &adminq->flags))
-		pci_free_irq(pdev, 0, adminq);
+	nvme_suspend_admin_queue(dev);
 
 	if (dev->cmb_use_sqes) {
 		result = nvme_cmb_qdepth(dev, nr_io_queues,
@@ -3258,10 +3428,6 @@ static int nvme_setup_io_queues(struct nvme_dev *dev)
 	adminq->q_db = dev->dbs;
 
  retry:
-	/* Deregister the admin queue's interrupt */
-	if (test_and_clear_bit(NVMEQ_ENABLED, &adminq->flags))
-		pci_free_irq(pdev, 0, adminq);
-
 	/*
 	 * If we enable msix early due to not intx, disable it again before
 	 * setting up the full range we need.
@@ -3284,10 +3450,10 @@ static int nvme_setup_io_queues(struct nvme_dev *dev)
 	 * path to scale better, even if the receive path is limited by the
 	 * number of interrupts.
 	 */
-	result = queue_request_irq(adminq);
+	result = nvme_publish_admin_queue(dev);
 	if (result)
 		goto out_unlock;
-	set_bit(NVMEQ_ENABLED, &adminq->flags);
+	nvme_unquiesce_admin_queue(&dev->ctrl);
 	mutex_unlock(&dev->shutdown_lock);
 
 	result = nvme_create_io_queues(dev);
@@ -3301,6 +3467,7 @@ static int nvme_setup_io_queues(struct nvme_dev *dev)
 		if (result)
 			return result;
 		nvme_suspend_io_queues(dev);
+		nvme_suspend_admin_queue(dev);
 		goto retry;
 	}
 	dev_info(dev->ctrl.device, "%d/%d/%d default/read/poll queues\n",
@@ -3572,18 +3739,23 @@ static void nvme_dev_disable(struct nvme_dev *dev, bool shutdown)
 			nvme_wait_freeze_timeout(&dev->ctrl);
 	}
 
+	if (dead && dev->ctrl.queue_count)
+		nvme_suspend_admin_queue(dev);
+
 	nvme_quiesce_io_queues(&dev->ctrl);
 
 	if (!dead && dev->ctrl.queue_count > 0) {
-		nvme_delete_io_queues(dev);
+		if (nvme_admin_queue_live(&dev->queues[0]))
+			nvme_delete_io_queues(dev);
+		nvme_suspend_admin_queue(dev);
 		nvme_disable_ctrl(&dev->ctrl, shutdown);
-		nvme_poll_irqdisable(&dev->queues[0]);
 	}
 	nvme_suspend_io_queues(dev);
-	nvme_suspend_queue(dev, 0);
 	pci_free_irq_vectors(pdev);
 	if (pci_is_enabled(pdev))
 		pci_disable_device(pdev);
+	if (dev->ctrl.queue_count && dev->ctrl.admin_q)
+		nvme_poll_cq(&dev->queues[0], NULL, false);
 	nvme_reap_pending_cqes(dev);
 
 	nvme_cancel_tagset(&dev->ctrl);
@@ -3662,6 +3834,7 @@ static void nvme_reset_work(struct work_struct *work)
 	if (dev->ctrl.ctrl_config & NVME_CC_ENABLE)
 		nvme_dev_disable(dev, false);
 	nvme_sync_queues(&dev->ctrl);
+	flush_work(&dev->ctrl.async_event_work);
 
 	mutex_lock(&dev->shutdown_lock);
 	result = nvme_pci_enable(dev);
@@ -3953,6 +4126,7 @@ static struct nvme_dev *nvme_pci_alloc_dev(struct pci_dev *pdev,
 		return ERR_PTR(-ENOMEM);
 	INIT_WORK(&dev->ctrl.reset_work, nvme_reset_work);
 	mutex_init(&dev->shutdown_lock);
+	mutex_init(&dev->admin_poll_lock);
 	nvme_init_buf_list(&dev->dmabufs);
 
 	dev->nr_write_queues = write_queues;

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c

