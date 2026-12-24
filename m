Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DC4606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TQc2J2xI;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=a1Y64oTK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4y5grQu1ZW9JGgoU/gQCHWfqdMWyMtNR2lCyHQYzvTY=; b=TQc2J2xI52YJoI
	JbYnL7gb7oz3swcLU0zupoHYBjARfKvdhiH9kWdawRTe45u6Z6pdlEZ5YHTqxWAoULgrTDsrcOVky
	rWLmw5ueoZeaTz0fmrKLfgbJdqO0vM5yufoWagBJTG+KlsC2PZf5h3LFvFwmQyRJeskOXHYShx+uZ
	rvK0Z2HpMHe2CRy5SoH3RSAcEYQ5j9RKi2VyEXYsgpCPc7j+yYSzaT8olDitMlbxbFtDQ3Rf+mSRe
	Y0xWjawIik2ytB7J9uHADTNO0oS0FRnGC1q+cvOmROIxvY9EKzfHgTNfYQuWRR1IbmB0biu2Er2ou
	zak+a/XiibZB8Sy8EJVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDw-0000000EPvo-1NB5;
	Thu, 24 Dec 2026 04:14:40 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDi-0000000EPba-1Pg7
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:28 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3282db206d3so1545758eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085666; x=1798690466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4y5grQu1ZW9JGgoU/gQCHWfqdMWyMtNR2lCyHQYzvTY=;
        b=a1Y64oTKDETSlutcnpZ0mt7x8ZZnwSgZ7DEzZOOImlEcKA2c98bUnzZBwLKxnK6iqw
         ANwjLinc2ZMTeGFzG2NZJLoI2T7W2yFhWjoni/5jUH3WhwzJAque6yd9gBhIJuYaUCwU
         d37K//I2rO4OXcnyVk2CuTTSuzNt/4Yj5lv8KhB8M6+QXJam+YZRSILoIc9dGlfqa02v
         1FyAYy54VVX9azSR9+qTNl8Yi3WE3Ec5uM/ziQ2+dzLnDJtqy9LdT0ihmx8h42LzJOOa
         1x/p9zRPSb7paCF3t4jNAIhJvEw2wdNpHbJcG01zp9OybsqPureA46V/g0FXDJ7aJ9VV
         Qeag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085666; x=1798690466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4y5grQu1ZW9JGgoU/gQCHWfqdMWyMtNR2lCyHQYzvTY=;
        b=TSLY6V2vJkBHeTPFUWKlyRJGAIlg77rV2crxVnh8R1KasyYN6thwaB3CtiD7IlzsT0
         APNYrQTkW4iTveKPfkxHzaVCuaRjPDiLQ2+1GMhDPc6JkiJDbL7jXiQRxETN8VACTyfn
         MkyZ+HX8ylSfObf7On1Xdt/JZ2lxAVvoVShqk78hXxI4CyK1QwlZnEUMjCtSnAaE6VFY
         Q+tRPwsSIBAdhiEwKcr9cJS3KcjMbuEhR6zmy8cObOt28JTIVaH1Epb0L9tPNuuagd1f
         Ea/9bJcOfh8L6PYVhkeWG+EfphrGpvwTlxD4myPCzLRTkI8xyfPENcOeP3f2Eg/ElI73
         ET7w==
X-Forwarded-Encrypted: i=1; AL+hErEZB24E0G+dVYt80NLH0svI2W6SLuHISpc+8iq+kUh03+W8SHBoB+B7vjifAZFwR2qfdmVIR//MGNnM@lists.infradead.org
X-Gm-Message-State: AB4q+uG2HU9/3CpSYhkLYYxUvQHkar7yeSPCYscUepqj8ND3Vtl8VTnB
	jeuQgr6lYjSJyz5vZBp85eXxIe8FAKdQdet9nwXyF8LZmhkbQ/ynhB21VyTAAyPkOxo=
X-Gm-Gg: AZFdTZdExzBw4BEl5/grOqyGg8XORNUeoKDBiQHTIGMajUPkCgYaQPbHn+OzFd0dgev
	bBOuMr3/8k9OAi8cXNyJSIR6aHC5MlOA6IF6eUrad/84FeMV5L8HgAG7suL3zcI6fzHSLjk7Pxx
	MF5XQk6JXOm0E3o8Wk5HHaoV0Y/ArfZopi86jXhhhHcQdCH5A+EHGs3zBO5p+/f16ZKr31Ct9Yq
	79TZakwawxObfgHCVjdfzImmQ1bksEM8e8v1cWR/mCrrDyLmHQl4fmzoXYOJuxQaxRODkJZylCR
	CmQyDzXwYTbDzUxn/H11fZ2ptTmcfK2PDF0hkHBHCzc7oByOwSAIu/Y+K0ekPhaZtgdYOY4ZWP/
	1Oj7J6+LvvVZWNfwYKZ4y7v7MBukWNJl04uyudKBOUiQaw8NOQdw4MowMEJRW37UGws5aRKqQXX
	I/pYr7l3yPH89A97VCeWpy6e0Kf2FBYikulUEL+5xv7B8uROB8ecZB7hsMTBxQXVcspi73O+NdA
	LkcMLbV66Hgic8UJtWCO5ZFHNEQAYpU66BrgjM6OlwcBUD0y0pzESC3n0tB+6lhqgfGtyul5vdE
	bjOcGfn4vEUZ0dTvvnnKsRpKujhqgQGcvmpyHJcgm9ElTDLCJVHEGgO0uU7iuBqrnRQ+HHWOGzy
	a9v0h/Euw4/Yp8WGTtZ1MNeM9
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr9885199eec.19.1798085665425;
        Wed, 23 Dec 2026 20:14:25 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:24 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 11/17] nvme-rdma: Use CCR to recover controller that hits an error
Date: Wed, 23 Dec 2026 21:12:58 -0700
Message-ID: <20261224041350.4091690-12-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201426_388302_4CD9AE6D 
X-CRM114-Status: GOOD (  19.27  )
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

A LIVE controller that hits an error now moves to FENCING instead of
RESETTING. ctrl->fencing_work attempts CCR to terminate inflight IOs.
Regardless of the success or failure of the CCR operation, the
controller then moves to RESETTING to continue error recovery.

A request that times out while the controller is FENCING is not
completed. Its timer is rearmed, since inflight requests must not be
retried before the fence is over. nvme_rdma_stop_ctrl() flushes
fencing_work, so deleting a controller that is fencing waits for the
fence to finish.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/rdma.c | 44 ++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45dec287..66988c17755c 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -119,6 +119,7 @@ struct nvme_rdma_ctrl {
 
 	/* other member variables */
 	struct blk_mq_tag_set	tag_set;
+	struct work_struct	fencing_work;
 	struct work_struct	err_work;
 
 	struct nvme_rdma_qe	async_event_sqe;
@@ -986,6 +987,7 @@ static void nvme_rdma_stop_ctrl(struct nvme_ctrl *nctrl)
 {
 	struct nvme_rdma_ctrl *ctrl = to_rdma_ctrl(nctrl);
 
+	flush_work(&ctrl->fencing_work);
 	flush_work(&ctrl->err_work);
 	cancel_delayed_work_sync(&ctrl->reconnect_work);
 }
@@ -1147,6 +1149,26 @@ static void nvme_rdma_reconnect_ctrl_work(struct work_struct *work)
 	nvme_rdma_reconnect_or_remove(ctrl, ret);
 }
 
+static void nvme_rdma_fencing_work(struct work_struct *work)
+{
+	struct nvme_rdma_ctrl *rdma_ctrl = container_of(work,
+			struct nvme_rdma_ctrl, fencing_work);
+	struct nvme_ctrl *ctrl = &rdma_ctrl->ctrl;
+	unsigned long rem;
+
+	/* Skip fencing if the controller has been deleted */
+	if (nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING)
+		return;
+
+	rem = nvme_fence_ctrl(ctrl);
+	if (rem)
+		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
+
+	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
+	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+		queue_work(nvme_reset_wq, &rdma_ctrl->err_work);
+}
+
 static void nvme_rdma_error_recovery_work(struct work_struct *work)
 {
 	struct nvme_rdma_ctrl *ctrl = container_of(work,
@@ -1174,11 +1196,11 @@ static void nvme_rdma_error_recovery_work(struct work_struct *work)
 
 static void nvme_rdma_error_recovery(struct nvme_rdma_ctrl *ctrl)
 {
-	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING))
+	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
 		return;
 
-	dev_warn(ctrl->ctrl.device, "starting error recovery\n");
-	queue_work(nvme_reset_wq, &ctrl->err_work);
+	dev_warn(ctrl->ctrl.device, "starting controller fencing\n");
+	queue_work(nvme_wq, &ctrl->fencing_work);
 }
 
 static void nvme_rdma_end_request(struct nvme_rdma_request *req)
@@ -1985,17 +2007,19 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
 	struct nvme_rdma_ctrl *ctrl = queue->ctrl;
 	struct nvme_command *cmd = req->req.cmd;
 	int qid = nvme_rdma_queue_idx(queue);
+	enum nvme_ctrl_state state;
 
 	dev_warn(ctrl->ctrl.device,
 		 "I/O tag %d (%04x) opcode %#x (%s) QID %d timeout\n",
 		 rq->tag, nvme_cid(rq), cmd->common.opcode,
 		 nvme_fabrics_opcode_str(qid, cmd), qid);
 
-	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
+	state = nvme_ctrl_state(&ctrl->ctrl);
+	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
 		/*
-		 * If we are resetting, connecting or deleting we should
-		 * complete immediately because we may block controller
-		 * teardown or setup sequence
+		 * If fencing has finished or we are resetting, connecting,
+		 * or deleting we should complete immediately because we may
+		 * block controller teardown or setup sequence
 		 * - ctrl disable/shutdown fabrics requests
 		 * - connect requests
 		 * - initialization admin requests
@@ -2011,7 +2035,9 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
 
 	/*
 	 * LIVE state should trigger the normal error recovery which will
-	 * handle completing this request.
+	 * handle completing this request. In FENCING state the request must
+	 * not be completed before fencing has finished, so just rearm the
+	 * timer and let the error recovery pick it up.
 	 */
 	nvme_rdma_error_recovery(ctrl);
 	return BLK_EH_RESET_TIMER;
@@ -2191,6 +2217,7 @@ static void nvme_rdma_shutdown_ctrl(struct nvme_rdma_ctrl *ctrl, bool shutdown)
 static void nvme_rdma_delete_ctrl(struct nvme_ctrl *ctrl)
 {
 	nvme_rdma_shutdown_ctrl(to_rdma_ctrl(ctrl), true);
+	cancel_work_sync(&to_rdma_ctrl(ctrl)->fencing_work);
 }
 
 static void nvme_rdma_reset_ctrl_work(struct work_struct *work)
@@ -2322,6 +2349,7 @@ static struct nvme_rdma_ctrl *nvme_rdma_alloc_ctrl(struct device *dev,
 
 	INIT_DELAYED_WORK(&ctrl->reconnect_work,
 			nvme_rdma_reconnect_ctrl_work);
+	INIT_WORK(&ctrl->fencing_work, nvme_rdma_fencing_work);
 	INIT_WORK(&ctrl->err_work, nvme_rdma_error_recovery_work);
 	INIT_WORK(&ctrl->ctrl.reset_work, nvme_rdma_reset_ctrl_work);
 
-- 
2.56.1


