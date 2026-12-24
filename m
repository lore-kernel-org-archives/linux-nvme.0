Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815AE606A336
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WDbsnjv4;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=gFsZYNaB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3VvuMO4u+kr2LaJj8AzqPyPGkySl4xfBzWRb2LMdhfw=; b=WDbsnjv4JmPJCv
	3G/Bx7nb5uY+EmprA+gwF9FGCV00hnDD9k6cJ8i3V05ItSoDOagKVcRHFZjc2dFcYg6zCBsGLweI9
	RrbRO6mVaRpPiW8Cc/VMm3vkB8K03uXKvJgDimylWbvZcdYd/S13rm8C9jWF6zA0lioKCihia6oZV
	95/XNGxUBVR2uc4zu/mlSBOKnh00yVVZ+T0zkUWWwXnKAl8rvEKmiuXjnPYk6pOC/QS+Ua8LXAVBl
	l6jEwjvyUu1Q71QmzyvNtPM4aUYOQ1MQVH2AZBNEnGiMgV5lxIOK1jMpVnfr4N+4K/88otX1xGGv8
	BdzpujmoUvq1n+RRQXZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDw-0000000EPv6-0EeN;
	Thu, 24 Dec 2026 04:14:40 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDj-0000000EPcr-0sJL
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:30 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38d03109f4cso4284805eec.0
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085667; x=1798690467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VvuMO4u+kr2LaJj8AzqPyPGkySl4xfBzWRb2LMdhfw=;
        b=gFsZYNaBHjQyrBv/kHiYrD62PGlZK3xFS8ugaQT843+8oL004hWlfK9svYh7M3cHD6
         H7G/vaxwe/8xpi1lstD57sjkIyWE/VrymGudyMH4yleNe2HgRn90tS6MDZAoPkE/MkeF
         E4Fw0c88gB8iFFVdgsjeTfrPi4oYhUSt6pcAa/VnglQZYwakGHCicWoOD/TdhWy4X/Qa
         KPPBWn+wpKUIyIzZwKdKXuxT+u3l5zSPIzmm44+CqGzVLCfwthN38O68H502ppRWVZvZ
         GzJQib4iutPdDxN0Y4J4pAdoFVQLgMxpZyVuPaTanrohG2wUasZADWphmViejyxwYOJZ
         jgEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085667; x=1798690467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VvuMO4u+kr2LaJj8AzqPyPGkySl4xfBzWRb2LMdhfw=;
        b=1IEL8+mCW6zqfvBEaG8IwgQ3OKoqh5znwAW1poR9JAxtKyqYfSMLKNG2+IxvXILV8x
         YsXAZ84qTaMGYyC9XRM+0URQLVO2wDMh0svHUNfvFbN6w8RZ1cHKgUrAswH0/fhvn5Wy
         D8sW0/yhtbDtBSnx9HyUYynIAWiXpJHIqNrWZ08ugi25tmQuLy0Xy0aNsdJwJ+e7VQr0
         lo0zmqPeiNnkzpCrjC3preIQAsg/SCn4vH7HjiRzUXrhlq987n7wB8quBeobXU/ivexX
         6SkDnwRUd9AXVwv1SAt1FziTnBx5bx1cgS/9LAzexfSVeIwRBbpYHNf7l6y9Gmqv8IYi
         AuEA==
X-Forwarded-Encrypted: i=1; AL+hErGTPTNimMHM6s+rq4xiEv5uqwptlY6svigsRjV7riXcZ1zePAzrO1PFJKKlsQO0ZPcjs9LFTxtKLw3L@lists.infradead.org
X-Gm-Message-State: AB4q+uFM3My/aFwZV2RwTQl8hzx/Z8CyvM3qJ0kHz1eIg+HnjodG8qMZ
	kQjV6lNaYbvqwr3rGOF46jilV06SLkxpniMwjWuS6P24uZEtv7pdWt+MnvReIWgDVyc=
X-Gm-Gg: AZFdTZfwDaOsAWu97BnzF3dwQqTXdAuPM3+e2Hd/FiRiqIIPJ7AryubXm+Ug1PTEPFU
	/ftHQKkFoPJ0T9hojqCzjD4Qyhj5QGUweg0Pk9LEQ2ULwHLGAMjsUmI4F4hgJlsIWb1UENw0eWn
	QYTNMCQA3eFtwt6OcvNvPmPq0m5/vTuA4ErDhdJWhjm3NK/AzMIVoWKE0tmnBkIRNvcaeHHhQ3d
	TyBAxyIqp0xzhqMszxidmmuwE5LgWrQEwimlLi8SfyQ7ib5eKWxgmZvEKPq0VVRBSRaXl2b42NC
	UelIhF9MYJXcHqzPYZ+rd5Wd0pZAjC10jruWtoPjZlnZ51EbkKcPKtNsBslE79tDIvs3WxFeCIy
	cCWO/QsUBTPYM1eZVuo6PergERhRntTL7rn8Ujk4ZqaP9czJKB8EON7rK2SDTFKkkdYMyAe5rU9
	l1VuSFFm3LsDcqizx0L8hHy4y7vbvouzea/yoLia8wtkP1fYgJE7EHz7dgAnoKBkB9kRJR7C8kn
	Xg10wWh3R7YycnBBcMPUW+rEgKYPjZpl0zJCUVn+4k2h0HOoItoMxkD7TNKy9UxmGRGzs+EnLAp
	ZGTDAfYSECHK7k6S3C3nDSh1K7HfYzlx3v6+Z/NPE83jRRmIqIy16bDsPbmCoJLiKNz9NbRJO6g
	m6x4=
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr10890634eec.3.1798085666301;
        Wed, 23 Dec 2026 20:14:26 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:25 -0800 (PST)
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
Subject: [PATCH v8 12/17] nvme-fc: start error recovery instead of aborting timed out IOs
Date: Wed, 23 Dec 2026 21:12:59 -0700
Message-ID: <20261224041350.4091690-13-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201427_267010_EF4C8B81 
X-CRM114-Status: GOOD (  30.70  )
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

Aborts issued from the timeout handler run outside the FCCTRL_TERMIO
window, so they are not counted in ctrl->iocnt and
nvme_fc_delete_association() does not wait for them. The association
can be torn down while the LLDD is still working on the abort.

Instead of aborting the timed out command, reset the controller like
the other fabrics transports do. The association teardown aborts the
outstanding IOs, counts the aborts and waits for them to complete.

Count every abort in ctrl->iocnt, not only the ones issued while
FCCTRL_TERMIO is set, and do not reset the count when the teardown
starts. An abort issued before the teardown is then waited for as well.
__nvme_fc_abort_op() now claims an op with a single
cmpxchg(ACTIVE -> ABORTED) instead of exchanging in ABORTED and
restoring the old state when the op was not ACTIVE, so an op that is
not being aborted never reads as ABORTED.

Only a LIVE controller starts error recovery. In every other state the
association is being set up, being torn down or already gone, so abort
the timed out command from the timeout handler instead and return
BLK_EH_DONE. The command completes through nvme_fc_fcpio_done() once
the LLDD has finished the abort, and the abort is counted so a teardown
that follows waits for it. This matters for a controller being deleted.
The delete path drains the IOs itself and tears the association down in
nvme_fc_delete_ctrl() once the drain is done, and DELETING cannot move
to RESETTING, so without the abort a timed out IO would hang the drain
against a dead target.

A command aborted this way completes with NVME_SC_HOST_ABORTED_CMD,
which some synchronous callers do not treat as fatal:
nvme_set_queue_count() would let the controller go LIVE without I/O
queues. Set NVME_REQ_CANCELLED on every request __nvme_fc_abort_op()
aborts, so such a caller gets -EINTR instead.

The new nvme_fc_start_ioerr_recovery() is the common entry point for IO
timeouts, transport errors reported by nvme_fc_fcpio_done(), Disconnect
LS and connectivity loss. It moves the controller to RESETTING and
queues ioerr_work only if that succeeds, so nothing is ever queued on a
controller that is CONNECTING or being deleted. A Disconnect LS or a
transport error received while CONNECTING is resolved when the inflight
request fails, or times out and is aborted.

Errors while CONNECTING therefore no longer abort the other outstanding
requests, so the nvme_fc_create_association() error path now aborts
them itself and waits for ctrl->iocnt to drop to zero before it sends
the Disconnect Association LS and deletes the hardware queues, as the
association teardown does. A request such as a keep-alive that is still
in the LLDD then cannot outlive the failed association.

ioerr_work still calls nvme_fc_error_recovery(), which returns without
doing anything for a controller that is not LIVE. With the controller
already in RESETTING when the work runs, no recovery takes place yet
and the controller stays in RESETTING. The next patch moves the
recovery into ioerr_work itself and completes the change.

Fixes: 52793d62a696 ("nvme-fc: fix io timeout to abort I/O")
Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/fc.c | 85 +++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 25 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 0b9ff50d26ff..2f2bd6371b3c 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -227,6 +227,8 @@ static DEFINE_IDA(nvme_fc_ctrl_cnt);
 static struct device *fc_udev_device;
 
 static void nvme_fc_complete_rq(struct request *rq);
+static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
+					 char *errmsg);
 
 /* *********************** FC-NVME Port Management ************************ */
 
@@ -788,7 +790,7 @@ nvme_fc_ctrl_connectivity_loss(struct nvme_fc_ctrl *ctrl)
 		"Reconnect", ctrl->cnum);
 
 	set_bit(ASSOC_FAILED, &ctrl->flags);
-	nvme_reset_ctrl(&ctrl->ctrl);
+	nvme_fc_start_ioerr_recovery(ctrl, "Connectivity Loss");
 }
 
 /**
@@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
 	 */
 
 	/* fail the association */
-	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
+	nvme_fc_start_ioerr_recovery(ctrl,
+				     "Disconnect Association LS received");
 
 	/* release the reference taken by nvme_fc_match_disconn_ls() */
 	nvme_fc_ctrl_put(ctrl);
@@ -1807,31 +1810,36 @@ nvme_fc_exit_request(struct blk_mq_tag_set *set, struct request *rq,
 	return __nvme_fc_exit_request(to_fc_ctrl(set->driver_data), op);
 }
 
-static int
+static void
 __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
 {
 	unsigned long flags;
 	int opstate;
 
+	/*
+	 * Every abort is counted, not only those issued by the association
+	 * teardown: the teardown waits for iocnt to drop to zero before it
+	 * deletes the hw queues, and an abort issued earlier, by
+	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
+	 * path, must not still be in progress in the LLDD then.
+	 */
 	spin_lock_irqsave(&ctrl->lock, flags);
-	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
-	if (opstate != FCPOP_STATE_ACTIVE)
-		atomic_set(&op->state, opstate);
-	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
+	opstate = atomic_cmpxchg(&op->state, FCPOP_STATE_ACTIVE,
+				 FCPOP_STATE_ABORTED);
+	if (opstate == FCPOP_STATE_ACTIVE) {
 		op->flags |= FCOP_FLAGS_TERMIO;
+		op->nreq.flags |= NVME_REQ_CANCELLED;
 		ctrl->iocnt++;
 	}
 	spin_unlock_irqrestore(&ctrl->lock, flags);
 
 	if (opstate != FCPOP_STATE_ACTIVE)
-		return -ECANCELED;
+		return;
 
 	ctrl->lport->ops->fcp_abort(&ctrl->lport->localport,
 					&ctrl->rport->remoteport,
 					op->queue->lldd_handle,
 					&op->fcp_req);
-
-	return 0;
 }
 
 static void
@@ -1856,8 +1864,7 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
 
 	if (opstate == FCPOP_STATE_ABORTED) {
 		spin_lock_irqsave(&ctrl->lock, flags);
-		if (test_bit(FCCTRL_TERMIO, &ctrl->flags) &&
-		    op->flags & FCOP_FLAGS_TERMIO) {
+		if (op->flags & FCOP_FLAGS_TERMIO) {
 			if (!--ctrl->iocnt)
 				wake_up(&ctrl->ioabort_wait);
 		}
@@ -1892,6 +1899,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
 }
 EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
 
+/*
+ * Start recovery only if this caller can claim it with a state change.
+ */
+static void
+nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
+{
+	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
+		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
+			 ctrl->cnum, errmsg);
+		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
+	}
+}
+
 static void
 nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 {
@@ -2049,9 +2069,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 		nvme_fc_complete_rq(rq);
 
 check_error:
-	if (terminate_assoc &&
-	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
-		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
+	if (terminate_assoc)
+		nvme_fc_start_ioerr_recovery(ctrl, "io error");
 }
 
 static int
@@ -2548,24 +2567,32 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
 	struct nvme_command *sqe = &cmdiu->sqe;
 
-	/*
-	 * Attempt to abort the offending command. Command completion
-	 * will detect the aborted io and will fail the connection.
-	 */
 	dev_info(ctrl->ctrl.device,
 		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
 		"x%08x/x%08x\n",
 		ctrl->cnum, qnum, sqe->common.opcode, sqe->fabrics.fctype,
 		nvme_fabrics_opcode_str(qnum, sqe),
 		sqe->common.cdw10, sqe->common.cdw11);
-	if (__nvme_fc_abort_op(ctrl, op))
-		nvme_fc_error_recovery(ctrl, "io timeout abort failed");
+
+	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
+		/*
+		 * The association is being set up, being torn down or is
+		 * already gone, so recovery cannot be started from here.
+		 * Abort the command so the connect or teardown it would
+		 * block can make progress. It completes through
+		 * nvme_fc_fcpio_done() once the LLDD has finished the
+		 * abort, and the abort is counted so a teardown that
+		 * follows waits for it.
+		 */
+		__nvme_fc_abort_op(ctrl, op);
+		return BLK_EH_DONE;
+	}
 
 	/*
-	 * the io abort has been initiated. Have the reset timer
-	 * restarted and the abort completion will complete the io
-	 * shortly. Avoids a synchronous wait while the abort finishes.
+	 * A LIVE controller starts error recovery, which tears the
+	 * association down and completes this request.
 	 */
+	nvme_fc_start_ioerr_recovery(ctrl, "io timeout");
 	return BLK_EH_RESET_TIMER;
 }
 
@@ -3180,6 +3207,15 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ctrl)
 	dev_warn(ctrl->ctrl.device,
 		"NVME-FC{%d}: create_assoc failed, assoc_id %llx ret %d\n",
 		ctrl->cnum, ctrl->association_id, ret);
+	/*
+	 * A failed connect step has already completed its request, but
+	 * other requests, such as keep-alive, may still be outstanding in
+	 * LLDD. Abort these requests and wait for them.
+	 */
+	__nvme_fc_abort_outstanding_ios(ctrl, true);
+	spin_lock_irq(&ctrl->lock);
+	wait_event_lock_irq(ctrl->ioabort_wait, ctrl->iocnt == 0, ctrl->lock);
+	spin_unlock_irq(&ctrl->lock);
 	/* send a Disconnect(association) LS to fc-nvme target */
 	nvme_fc_xmt_disconnect_assoc(ctrl);
 	spin_lock_irqsave(&ctrl->lock, flags);
@@ -3217,7 +3253,6 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
 
 	spin_lock_irqsave(&ctrl->lock, flags);
 	set_bit(FCCTRL_TERMIO, &ctrl->flags);
-	ctrl->iocnt = 0;
 	spin_unlock_irqrestore(&ctrl->lock, flags);
 
 	__nvme_fc_abort_outstanding_ios(ctrl, false);
-- 
2.56.1


