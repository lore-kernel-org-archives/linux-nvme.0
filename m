Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10798606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 18:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LsnIPk/0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SouJWuGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HodtSTdPf/2tw6NNZ152EoS3G8behkUAQV2MzGQaGtg=; b=LsnIPk/0qaXMXDRogiO1JN1HVB
	pb2daYrKYWo0lfngjq8Z0y1bEk2fqaEOa31UFhTSi6W+UskS58G17ktHCB2oK9Fbk86PCkkM6eeP3
	txHgbEUlsyZsrRk5XsOleAK/WNXITP7PplZItPl5HwMUDu+LGJ1nx0vx5vd4b1GNE5AHpyvXGAGxp
	cyULkMG9/pLH0Tif8WBpNnmL8jAvSfqOEY9OsS7RKf/DhE9QWZ07DMkyVWSjQ/wtb3BpugaGI8dye
	KC43wzpBw+jqcNZkINpTHi84kQBQBTrbgxMKfOnT8HdAfpk8hA+nHkkeex+JlrNNq2e5W+/CGPmTQ
	ah3GaG7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWeF-000000005X5-2BdD;
	Sat, 26 Dec 2026 18:37:43 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWeD-000000005We-16Fv
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 18:37:42 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38aa42d64daso6914714eec.0
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 10:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798310260; x=1798915060; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HodtSTdPf/2tw6NNZ152EoS3G8behkUAQV2MzGQaGtg=;
        b=SouJWuGyFmvVpZS1nQX3KNPrSJvWgtX9hSwJmtBhavqrgxXVEyRwqm91R1grTjqYA4
         aGCTUZu5cdy+NtS9E7RWtY/R0N1c7GZoIjoehn6CgqgDHA7K2YH1NKmp0sNWewHLXpkB
         zBf8ONP+kUvRh4ozLnqhFdhujFpwUEuTY2uPROxoAqgQGbfAE6b+BNbmsPvGSmcJyFRf
         B7ecXP7b3+BsM915i9pm6q75LNgLJRWbc/hXahLfD6sta3YWsQHZ+Kqe+n4UDZ0uk6zZ
         i0C/q5c7pcf5PC+AHfhMgc+sNAbVcGuP76YcH+kfBNpxqWQh+S0EwrTLr3/gTs+7TLiP
         7awQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310260; x=1798915060;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HodtSTdPf/2tw6NNZ152EoS3G8behkUAQV2MzGQaGtg=;
        b=FZcODwFVx1Kl1Inz9hoa96/srRe2OwxjwW37TSU1sCGGpXww2z4HucGgIF0YHqXBjk
         HROBzxmCqUe3etNvABX5Hf90a06xK3Jtx9OsqILQY1NFHM3UbApCHqkiv16rISgd4IC7
         1p2AmZjCtco5CH9a6kHUHkx1ChALFFk5OZHITmgNL4Um98q2N3FkP2MqaGKkORb19XqY
         uA108622qcjpNYM4btBpKfDzAg1Do4j0o7E8zgdwwN81v7kenSoxoT8tLr2lchnWTEH3
         12il89pprR3DRXs1Vdckf5KRNowcWl3O3GztX0TzAtArxr+ODFen6zl283lcDJVYU8f0
         sX1g==
X-Gm-Message-State: AB4q+uGbJ69Q84PFiCww2/gaV8JAMKnZmDP5yEjd13rcZvlpdggp3yI3
	8Ht8CkeSQVnxTEoduKRRSflSDJw/6ituM8E9picHoshlFgmmJt/+4NOCODrkV4SN
X-Gm-Gg: AZFdTZduZ/yKtaVVdeOJQJX427tZXdcWuNZ+XysylyuzseRrsI4Y2KDC1+D7KpS+CiV
	eKqRliJBedyIpPDO5fSgxDSsnpAzBewu6yivUY9sAFrR4LSjGu3dF3sly0GTJHXsEMXqRzCvGnA
	wGIjoSYm4eJrBjdbYXUBokbSpcv5doHX5nP9gn1fT0o7YQITNbipC6jzbD/XASiBSVaBW3auFaZ
	wO0pLLWf7ZtYBeJbjZjXV/ep+fTOTQ9qfp6RG/1EwNuQUxkhCQA4plkMkEUYq7gdNHF6lPEBnB6
	+E2D4qx3Oi7jIbUxjnwtwttV4//4iAiiS5KqDFY0ZuQEC4aYeo2KizBAGYzc4hlubi5UR4ClVHB
	T/A9iMH/DBuhw7Stip05JWE+N3621d8AdVqALczJungisXrZbkRKwf3s/+n6wm3L81PUPttyW/H
	zJVgW4UABVxfKRHNcZcGR2W9Dj9gPxkXRS0H/wa4E4D50pbAOtNJ+V63WOvOqZXy1gnsvDHUWLB
	EKPMPryZKqIptAKiil1oCUM4TUQfKevC0ovV97cAyOvFsVHKbvbSFNMGDsinmIl3nAEfFfuu3j2
	bpAbSlZnS8g+lTuvRjj8ByFs8bD/w/XQyCGphQgzENglFIBYM6uvY7pLmS5yUOstsj+7MBzNuOA
	IN0S/wbyYVRO1WN+ezxMwtmoWZaFeJx2a7bNsM/9hfrpiQbkk//xp1xC1aTjo62byukehrfY9mr
	5/Txurxjc0Z5HSWi15Fu0krN32NSEtw3uyoX8=
X-Received: by 2002:a05:7300:dc05:b0:386:aa60:d560 with SMTP id 5a478bee46e88-38b182d0a60mr20895230eec.8.1798310260201;
        Sat, 26 Dec 2026 10:37:40 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm88144605eec.24.2026.12.26.10.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:37:39 -0800 (PST)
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
Subject: [PATCH] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
Date: Sat, 26 Dec 2026 18:36:44 +0000
Message-ID: <20261226183644.36697-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_103741_326913_A2437564 
X-CRM114-Status: GOOD (  16.79  )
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

nvme_fc_delete_association() aborts the outstanding ops and waits for
them. When an aborted op completes, nvme_fc_fcpio_done() first wakes the
teardown and drops the controller reference of the op, and only then
reads the controller state to decide whether to queue ioerr_work. If the
controller is being deleted, it can be freed in between:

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

An op that was aborted by the teardown needs no error recovery, as the
association is already going away. Let __nvme_fc_fcpop_chk_teardowns()
report such an op, and do not touch the controller after completing it.

Fixes: f874d5d079ec ("nvme-fc: on lldd/transport io error, terminate association")
Reported-by: Shuangpeng Bai <shuangpeng.kernel@gmail.com>
Closes: https://lore.kernel.org/linux-nvme/C0EE55F1-9ACD-494A-9EEC-D94EDC220AF9@gmail.com/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Tested on nvme-7.5 with nvme-fcloop in a VM with KASAN and lockdep, by
connecting and deleting a controller in a loop. I have no FC hardware. To
hit the window reliably I added an msleep(500) at check_error for aborted
ops (test only, not part of this patch):

  before, with delay:    KASAN report in the first round
  after, with delay:     no reports in 40 rounds
  after, without delay:  no reports in 20 rounds

Resetting a controller under direct reads also still recovers.

This does not cover an op that was aborted by nvme_fc_timeout() before
the teardown started. The teardown does not wait for such an op, so the
state check can still race with the controller being freed.

Mohamed's "nvme-fc: start error recovery instead of aborting timed out
IOs" and "nvme-fc: Hold inflight requests while in FENCING state" (v8)
rework the same code. I am sending this as a small fix for the reported
bug that can also go to stable, but I am fine with dropping it if you
prefer to wait for that series:
https://lore.kernel.org/all/20261224041350.4091690-13-mkhalfella@purestorage.com/

An AI assistant (Claude) helped me find the cause and prepare the patch
and the test script. I ran all the tests myself.

 drivers/nvme/host/fc.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 0b9ff50d26f..64c92666ea4 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1848,21 +1848,29 @@ nvme_fc_abort_aen_ops(struct nvme_fc_ctrl *ctrl)
 		__nvme_fc_abort_op(ctrl, aen_op);
 }
 
-static inline void
+/*
+ * Returns true if the op was aborted by the association teardown. The
+ * teardown may then free the controller once the op has completed.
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
@@ -2037,14 +2045,16 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 done:
 	if (op->flags & FCOP_FLAGS_AEN) {
 		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
-		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
+		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
+			terminate_assoc = false;
 		atomic_set(&op->state, FCPOP_STATE_IDLE);
 		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
 		nvme_fc_ctrl_put(ctrl);
 		goto check_error;
 	}
 
-	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
+	if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
+		terminate_assoc = false;
 	if (!nvme_try_complete_req(rq, status, result))
 		nvme_fc_complete_rq(rq);
 
-- 
2.53.0


