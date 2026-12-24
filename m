Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FD8606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c8rEQzbv;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=Suu4m1q9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9oDrtjhlimvwUnK5RmarohwF/PHRVaZCIw77+I8xagw=; b=c8rEQzbviTnRX8
	57CE0JfznLuQT6tA69Q7VdWNhabuSBV8WRFZHxBma+1+jdJAsjilXz+3wz8G0CgDzSe/NR+NV9eWj
	0L25bhk/G7XARgzMQNPfTWfc7LZSDkOUvi2lZQEI5TIoyQf31gScn/kSlbwK8HamFD9gXMcU0voDx
	aJu1tM3l175YElGkFfzMEo6yjzHsxEUbwh8nK1IA/LbiDb4n68eKlkLQrdLrEw5LXAL3O0VxPP8C2
	yWF7uMymzFj2h3+6gwHimGPVxB6MpgIOJ02EVd5oXDwLm6D8fz38b7aYK87E+snSnB8pl/mXUQm7o
	dzWuDffjhV8ezpOe8x/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDx-0000000EPyb-1xex;
	Thu, 24 Dec 2026 04:14:41 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDk-0000000EPdu-3qzH
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:33 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4320709eec.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085668; x=1798690468; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oDrtjhlimvwUnK5RmarohwF/PHRVaZCIw77+I8xagw=;
        b=Suu4m1q959EMCGsCaQ4fHo8P1T3D8JMOApWvNos8uZTPjhvZRTr0vlCW4A4dSkEB8k
         aZyeSt6XlI/UYR4B9meNNL607NOa2HahyciopLnLoE0Q0mEIOZYy8N13ZFLSwFs0/Gca
         80hIJ7bPivPGakjoR98sy0Ql6y6spJ29+4xMQOfS+T1R8PVTD2wnj5+aJ6n5SrdrAZo6
         FJZOeBYwIElQIOZOMBOwYd5aD9Jz4WshvMOxdQTm7nl7XfElPUJ0YvjOQAdXcwxCaSSI
         b+443LFX1MZbJSl1G4Zus1dgQ+NHJyeukqGfv87fICegbWLKpC/S2WXkYYqM6XOHRv4y
         26IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085668; x=1798690468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oDrtjhlimvwUnK5RmarohwF/PHRVaZCIw77+I8xagw=;
        b=DLLHvBmnokrgdO4mE+4S2K6SRYdN1GxQAg6uqoI96PPJL7mSkaBNNgvIdNl4a21c4g
         SylbjnekmYzsY0O87TU06hTacgf4XGcHk29Tq1fnpx+bVZaXom3HydJUlewEaBrpSd+H
         nuZeUaU1Af+JiZUkI76LqVwybCXVQRlUV+qZA06+leIKCKniuOqs11A6bRLQJ6hyhK2A
         lwlvTGrazRwOKFbBsKkwJQTHu3GWyC5QUWYtWTtRp2yl0Mwyf9lFItEOckeZ3GSICDiv
         AbHGVm/4FfHSZB15SqdDbUKbGeS0BJNyBnMVPGaEoGLX/LBVUFTyJARGu7W/uS9QSUue
         9t2Q==
X-Forwarded-Encrypted: i=1; AL+hErEFPC7Pk1K+jP+9DkRqpeV/79CL12trShljTTqVHOSPxU/J/7lCAi5kCu1fosEdv6PdbJFr3w2xKGSX@lists.infradead.org
X-Gm-Message-State: AB4q+uFXP8M9/lmbgfHM84PRKuLE1aUL+0CetCt33DUvxcKkBOJsixgc
	xQquFfAzF4CJydpjUSVcGxStlq90tp0xxURPW7xzzC8NPjkTCkeNZDhLZ55oH7jvhb0=
X-Gm-Gg: AZFdTZc/nV/VxxODehnBFaMjgEAnooSojnkDfHcKfIVUX+vzqxu4ptdHxjQwJyQRmIg
	s0tIIEHKUfGdyPjWDUIyqr73YLV61FgMzxJ70Is0K60whXusaxK1WbSSLoEJfu9kRNF9ZPYRvFe
	dMPuj49ACjJDffFby3sVLR7/P3huNZouFSVlcufx34fvqyz89KAY/FxgnXYp/ZL2NP9jWw0tSaS
	MsApBNjSHzcCeSv2XC7lmwVkh4EgNy72ROVwH1VHPqwWjoqUteDtDwjJkVoYUKavLcdBMgQSBSA
	6CYu5yyf3lpMT8uU7pf91Gi+E2Rk1KGMjB16ufkuEWlGOP+pCXvk/U9f+BaSSUQ5Hus1VyAePDx
	/TwU2OjibTWju6Rq4j68gUtx42lbwxx7sP9O/91zts2l4EcvvuwDm10h2a3y4OgDDu2NN5zWBM+
	mTlTBU7QxJpQeFLSxMwDXTHkzYug6FPIWU4jPnW+7xly3BsfzUS0Zah2Uk1MazOJbZAs24+7hiG
	eKEotxvc5S473J3t7tGPUdObbJFNl7pd/tCjIFXT9IvteK0htT50aFUB+kUrsvkICued6QMuiWL
	FTL3aAR4ZbdfhSj/qTRrYpKge20QZM5c7rOU20hTSn/LFhNjaoxrx4YSquZoASNVuyoZIbJsksP
	Qlm8=
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr10492354eec.17.1798085668062;
        Wed, 23 Dec 2026 20:14:28 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:27 -0800 (PST)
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
Subject: [PATCH v8 14/17] nvme-fc: Use CCR to recover controller that hits an error
Date: Wed, 23 Dec 2026 21:13:01 -0700
Message-ID: <20261224041350.4091690-15-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201429_783338_939AB859 
X-CRM114-Status: GOOD (  20.45  )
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

nvme_fc_fencing_work() tears down the association before fencing so
the LLDD can finish unregistering the remoteport/localport. With this
patch alone that still completes the inflight requests at the start of
the fence, which matches the behavior before this series. The next
patch holds them until fencing has finished.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/fc.c | 67 ++++++++++++++++++++++++++++++++----------
 1 file changed, 52 insertions(+), 15 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 002a0f8d46a6..dba0dbb062c9 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -166,6 +166,7 @@ struct nvme_fc_ctrl {
 	struct blk_mq_tag_set	admin_tag_set;
 	struct blk_mq_tag_set	tag_set;
 
+	struct work_struct	fencing_work;
 	struct work_struct	ioerr_work;
 	struct delayed_work	connect_work;
 
@@ -1873,6 +1874,33 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
 	}
 }
 
+static void nvme_fc_fencing_work(struct work_struct *work)
+{
+	struct nvme_fc_ctrl *fc_ctrl =
+			container_of(work, struct nvme_fc_ctrl, fencing_work);
+	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
+	unsigned long rem;
+
+	/*
+	 * Tear down the association before fencing starts. Fencing can take
+	 * a long time and the LLDD can't finish unregistering the
+	 * remoteport/localport until all associations on it are gone.
+	 * Inflight requests are held and only completed once fencing has
+	 * finished.
+	 */
+	nvme_stop_keep_alive(ctrl);
+	cancel_work_sync(&ctrl->async_event_work);
+	nvme_fc_delete_association(fc_ctrl);
+
+	rem = nvme_fence_ctrl(ctrl);
+	if (rem)
+		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
+
+	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
+	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
+}
+
 static void
 nvme_fc_ctrl_ioerr_work(struct work_struct *work)
 {
@@ -1918,16 +1946,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
 EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
 
 /*
- * Start recovery only if this caller can claim it with a state change.
+ * Start recovery only if this caller can claim it by moving the controller
+ * from LIVE to FENCING.
  */
 static void
 nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
 {
-	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
-		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
-			 ctrl->cnum, errmsg);
-		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
-	}
+	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
+		return;
+
+	dev_warn(ctrl->ctrl.device,
+		 "NVME-FC{%d}: starting controller fencing %s\n",
+		 ctrl->cnum, errmsg);
+	queue_work(nvme_wq, &ctrl->fencing_work);
 }
 
 static void
@@ -2439,6 +2470,7 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
 static void
 nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
 {
+	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
 	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
 	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
 }
@@ -2558,6 +2590,7 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 	u16 qnum = op->queue->qnum;
 	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
 	struct nvme_command *sqe = &cmdiu->sqe;
+	enum nvme_ctrl_state state;
 
 	dev_info(ctrl->ctrl.device,
 		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
@@ -2566,15 +2599,16 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 		nvme_fabrics_opcode_str(qnum, sqe),
 		sqe->common.cdw10, sqe->common.cdw11);
 
-	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
+	state = nvme_ctrl_state(&ctrl->ctrl);
+	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
 		/*
-		 * The association is being set up, being torn down or is
-		 * already gone, so recovery cannot be started from here.
-		 * Abort the command so the connect or teardown it would
-		 * block can make progress. It completes through
-		 * nvme_fc_fcpio_done() once the LLDD has finished the
-		 * abort, and the abort is counted so a teardown that
-		 * follows waits for it.
+		 * The fence is over or the association is being set up,
+		 * being torn down or is already gone, so recovery cannot
+		 * be started from here. Abort the command so the connect
+		 * or teardown it would block can make progress. It
+		 * completes through nvme_fc_fcpio_done() once the LLDD has
+		 * finished the abort, and the abort is counted so a
+		 * teardown that follows waits for it.
 		 */
 		__nvme_fc_abort_op(ctrl, op);
 		return BLK_EH_DONE;
@@ -2582,7 +2616,9 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 
 	/*
 	 * A LIVE controller starts error recovery, which tears the
-	 * association down and completes this request.
+	 * association down and completes this request. While FENCING the
+	 * request must not be completed before the fence is over, so only
+	 * rearm the timer; the fence completes it.
 	 */
 	nvme_fc_start_ioerr_recovery(ctrl, "io timeout");
 	return BLK_EH_RESET_TIMER;
@@ -3530,6 +3566,7 @@ nvme_fc_alloc_ctrl(struct device *dev, struct nvmf_ctrl_options *opts,
 
 	INIT_WORK(&ctrl->ctrl.reset_work, nvme_fc_reset_ctrl_work);
 	INIT_DELAYED_WORK(&ctrl->connect_work, nvme_fc_connect_ctrl_work);
+	INIT_WORK(&ctrl->fencing_work, nvme_fc_fencing_work);
 	INIT_WORK(&ctrl->ioerr_work, nvme_fc_ctrl_ioerr_work);
 	spin_lock_init(&ctrl->lock);
 
-- 
2.56.1


