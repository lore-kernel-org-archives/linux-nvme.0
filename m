Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A5E606A31F
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 19:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WHwTRbTW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb93l9Ks
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+T7j6nqEyo+tt59lPo+pGM32BKxsGASknoI+i/cjoXU=; b=WHwTRbTWAj6C4TwOJmQMooM6vE
	d8PctJQ3l2Bb5s5dyDQ3Rf1num8dEDMkiSWHShQI/y5GPMTnv2FN3IKj55AzJMDkITBsGMNnNZcAB
	1DE3O3UtLvU9ZkefTua5Z1p6FUaTEhoqZzazNa/TSE+iqNAmgUeWn6/v5Sc1QepravMKgEPltWpcj
	jKXznWEN+sn70goPhuMkLiKm3RZ+eoiFDjisBlN2/ekQyAH7OXJ06N++0ZCGdOZg0MI6qf6nu/znk
	Q2Qwvzaa3w6yUBSxcBrOFBGpi4/qTVFoTxd1JQC1I/FsQ4sSG5ouXde/0dbVvFbBRSMefmPGO33Mw
	ASkqkQFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXEZ-000000006x4-250w;
	Sat, 26 Dec 2026 19:15:15 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXEW-000000006wi-20nP
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 19:15:13 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38aa699ce1cso7037974eec.1
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 11:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312511; x=1798917311; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+T7j6nqEyo+tt59lPo+pGM32BKxsGASknoI+i/cjoXU=;
        b=Mb93l9Ksx5xXVcmk8o9XgWGnmN40nTaORZjFsf6agB82x0e8B2DWtGNXUH1bl8qxi7
         /DXPSGyH3p7SB8ZsldYZZbpH2K9A9pOMX8QyFBAWbxFNxlv/H7I7XVQ1HMi9Yf3dWyIq
         HtfIQChLMygDqqfhLpDF9/s98SAgZvJTFT8aqqyCfym2ULYVqxnXPqdPYuuwxSUfg/n7
         et7vrlBer3jzNNq41J3JgNXRZqmdvTO2Yu8WFZONXry5pq9GAcHbiKN8iep4gCK+GqGC
         Ls23COJrn/rcfXAWNnfshyc5HDTyS+Ehb6rEkdfLCIOiJPvN2mQ5+xySWq2TL2XjnrAT
         cOPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312511; x=1798917311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+T7j6nqEyo+tt59lPo+pGM32BKxsGASknoI+i/cjoXU=;
        b=VTAKRPCgE7w37rQ0cWd2O6ywc0QOL8ayCWDHDEGQJJ/4pfp5vYyJhh3G96d2z1FY0y
         zNJErwc1I0rTAygJ5bDqIQe/7uBWdFax1eYGTS2URwmLxN3PEykAJLIr16xXzbXFTQO5
         IrZRfH91rPIjIPU2ByCLfM8eCLEgzYoXDpUmGRhjaIPPz+SIC40lmOzzUC/QGdV0sB3y
         EDLlh0McWDqkgEPwQVtqbgOxzOHW2oQxlJ5q4QmPIVnMBqhAKpwSE4RkcqrCnuNv8b+W
         pFb5tYsGJWPrPkJA1/0HMbDY1zbL6olT8zxyn71v3qZ/GTRgF1n2sfod//ORQb0cibhM
         SZog==
X-Gm-Message-State: AB4q+uGrjAAmfqaYxXPFAiM2QvnwXvTYpekersvSAFcba163kDn0t8/+
	06XKbbYW75QsvuSFpqvA2ojYjUpINfrfoBG9k1snDeV8yC2O7Cb+4M20quvpVHWh
X-Gm-Gg: AZFdTZcgMgRVGZmYXkK8TLBxZykmW0Peog/O+SspI6vsL+uv6u/QvSZJebar+DaYmFe
	6iLV4wGf/JCgbdd+AN8lmzxi22YjXsGkYIjOMhmCtDpb4VNK7XK2gMZshOU3O2d17btw6rH53HV
	1jewFcGwI/KfWNaQn00XD6qiu0TFv33qJxw7PtggAEd9PNrAFxiFmKH6EWbS9rdfb8F4Gc/MQlD
	foKtbLR8TgOwBkuc0jSdAQcNV+dEXNlRqk19dj6aTtQ4tmOJDKJIQBXSbuO4Ul3HfUdMcr/zWjt
	VE5tjTpLshW6B3FxqjhnkFjQ6jdeBRLIcz7dPtKYBrt0IqMhUFZqP+s/TBindf+meUvVNS16dVx
	h9ZItwRD/AH+yTB9pudD6LlPqb9/AonbyhwtZ1MBiH11UqSCJij2hTp99giXBBWdDSnJRbNAw/y
	CaiHux2DbYnvipQC/EKbKk7+No0+H7IbLI+jo7NZo/0sOPLp5C32Uw/IUvUOWXKkiDQleFmQQf+
	2PXdrL8FfGQoiQ8MBIkw2mRe2I4VEc2v/vsRRtLngR2/VMDik0+6w3ChVlFUYIIWphczzdmuKZf
	sF9aZqpVPT5yCHCgdmyI+W6E0iZa0zEID4aOOYXeZuLpSW657CLcX1RY75yevXqBlYUCmo1IBab
	17U/Z9F+4r+3LwpUJpZuaeW39GbckfpTjReg5h5ZB8z34FzN3TjBhCHJ3lMo7lmz9iuoWnU3XRs
	PS8Il0kxfOdXPbtgq+0jZ/i30v1kTUYoy037Q=
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr15551292eec.23.1798312511233;
        Sat, 26 Dec 2026 11:15:11 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm69054517c88.6.2026.12.26.11.15.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:15:10 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com,
	mkhalfella@purestorage.com,
	hare@kernel.org,
	shuangpeng.kernel@gmail.com,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH v2] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
Date: Sat, 26 Dec 2026 19:14:51 +0000
Message-ID: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_111512_656322_A88ECE2A 
X-CRM114-Status: GOOD (  18.15  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_fc_fcpio_done() drops the controller reference of the op when it
completes the op, and only then reads the controller state to decide
whether to queue ioerr_work. If the controller is being deleted, it can
be freed in between:

  BUG: KASAN: slab-use-after-free in nvme_fc_fcpio_done+0xac7/0xd40
  Read of size 4 at addr ffff888009df46ec by task kworker/u17:0/37
  Workqueue: nvmet-wq fcloop_fcp_abort_recv_work
  Call Trace:
   nvme_fc_fcpio_done+0xac7/0xd40
   fcloop_fcp_abort_recv_work+0x1d9/0x270
   process_one_work+0x8e6/0x1640

  Freed by task 219:
   kfree+0x1c5/0x580
   nvme_free_ctrl+0x2d5/0x660
   device_release+0xcf/0x250
   kobject_put+0x152/0x2f0
   nvme_sysfs_delete+0x9a/0xc0

Decide while the op still holds its reference. Queue ioerr_work under
the controller lock and only for a LIVE or CONNECTING controller, as it
does nothing in the other states. The controller cannot move to DELETING
in between, so the delete path always cancels a queued ioerr_work.

An op that was aborted by the association teardown needs no recovery at
all, as the association is already going away. Let
__nvme_fc_fcpop_chk_teardowns() report such an op.

Fixes: f874d5d079ec ("nvme-fc: on lldd/transport io error, terminate association")
Reported-by: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
Closes: https://lore.kernel.org/linux-nvme/C0EE55F1-9ACD-494A-9EEC-D94EDC220AF9@gmail.com/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Changes in v2:
- v1 only covered ops aborted by the teardown. Also cover ops that
  complete with a transport error or were aborted earlier: decide before
  the op drops its controller reference. (Sashiko AI review)
- Queue ioerr_work under ctrl->ctrl.lock and only in LIVE or CONNECTING.

v1: https://lore.kernel.org/linux-nvme/20261226183644.36697-1-soumyadipsaha1990@gmail.com/

Tested on nvme-7.5 plus three nvme-fcloop fixes, in a VM with KASAN and
lockdep. I have no FC hardware. With an msleep() added in
nvme_fc_fcpio_done() to widen the window (test only):

  op aborted by delete:        unpatched: report in the first round
                               v2: no reports in 20 rounds
  transport error in delete:   v1: report in the first round
                               v2: no reports in 10 rounds

Both tests also pass without the msleep(), and resetting a controller
under direct reads still recovers.

Mohamed's v8 series reworks the same code. This is meant as a small fix
for the reported bug that can also go to stable, but I am fine with
dropping it if you prefer to wait for that series:
https://lore.kernel.org/all/20261224041350.4091690-13-mkhalfella@purestorage.com/

An AI assistant (Claude) helped me find the cause and prepare the patch
and the test scripts. I ran all the tests myself.

 drivers/nvme/host/fc.c | 45 +++++++++++++++++++++++++++++++++---------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 0b9ff50d26f..d625ae6985c 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1848,21 +1848,28 @@ nvme_fc_abort_aen_ops(struct nvme_fc_ctrl *ctrl)
 		__nvme_fc_abort_op(ctrl, aen_op);
 }
 
-static inline void
+/*
+ * Returns true if the op was aborted by the association teardown.
+ */
+static bool
 __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
 		struct nvme_fc_fcp_op *op, int opstate)
 {
 	unsigned long flags;
+	bool teardown = false;
 
 	if (opstate == FCPOP_STATE_ABORTED) {
 		spin_lock_irqsave(&ctrl->lock, flags);
 		if (test_bit(FCCTRL_TERMIO, &ctrl->flags) &&
 		    op->flags & FCOP_FLAGS_TERMIO) {
+			teardown = true;
 			if (!--ctrl->iocnt)
 				wake_up(&ctrl->ioabort_wait);
 		}
 		spin_unlock_irqrestore(&ctrl->lock, flags);
 	}
+
+	return teardown;
 }
 
 static void
@@ -1874,6 +1881,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
 	nvme_fc_error_recovery(ctrl, "transport detected io error");
 }
 
+/*
+ * Start error recovery after an op failed. The op must still hold its
+ * controller reference. ctrl->ctrl.lock keeps the controller from moving to
+ * DELETING before the work is queued, so the delete path can cancel it.
+ */
+static void
+nvme_fc_queue_ioerr_work(struct nvme_fc_ctrl *ctrl)
+{
+	enum nvme_ctrl_state state;
+	unsigned long flags;
+
+	spin_lock_irqsave(&ctrl->ctrl.lock, flags);
+	state = nvme_ctrl_state(&ctrl->ctrl);
+	if (state == NVME_CTRL_LIVE || state == NVME_CTRL_CONNECTING)
+		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
+	spin_unlock_irqrestore(&ctrl->ctrl.lock, flags);
+}
+
 /*
  * nvme_fc_io_getuuid - Routine called to get the appid field
  * associated with request by the lldd
@@ -2037,21 +2062,23 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 done:
 	if (op->flags & FCOP_FLAGS_AEN) {
 		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
-		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
+		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
+			terminate_assoc = false;
 		atomic_set(&op->state, FCPOP_STATE_IDLE);
 		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
+		if (terminate_assoc)
+			nvme_fc_queue_ioerr_work(ctrl);
 		nvme_fc_ctrl_put(ctrl);
-		goto check_error;
+		return;
 	}
 
-	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
+	if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
+		terminate_assoc = false;
+	/* ctrl may be freed once the request has completed */
+	if (terminate_assoc)
+		nvme_fc_queue_ioerr_work(ctrl);
 	if (!nvme_try_complete_req(rq, status, result))
 		nvme_fc_complete_rq(rq);
-
-check_error:
-	if (terminate_assoc &&
-	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
-		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
 }
 
 static int
-- 
2.53.0


