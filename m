Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C8B606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 18:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+ZGTLV+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGx3Ktb/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pdviACBveyQigysw97gqC5cOpC8dVn5qdWvm96bhyeY=; b=J+ZGTLV+1HJxhCmXsF3J0ou+l5
	qNuje3FhCUyKEE1A/ebskQUt3Br0uLihab0p6wqX7UsOR/7a+vrIb+D8YPyM9Ze4KvalyfA/ZtUMV
	vqYiFNJmW4+XaDE0bPY4igszvZONnqFEWcve31WsOsYoF0C0A+WIJNTcFrEuYouSczgcmv4A2cFTV
	ujCxydoJPj2FGtKhMmasmk532JMO1BCHc/Z2HLpzXTDeMb3OymxUX3Kb2GxR6GLBfcvCBLMC//9Or
	ccJdOFG6OE6KJ/OwhGolFrbSkI/gTJpRNt0nk1Suo8aEKym+2AEhYJoUs+VvLLCHbUW1zM8q0wsuV
	hxTrFyyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFYw-00000002j6A-2vjl;
	Mon, 28 Dec 2026 18:35:14 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFYt-00000002j5F-2r4j
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 18:35:12 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so8030305c88.1
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 10:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482910; x=1799087710; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pdviACBveyQigysw97gqC5cOpC8dVn5qdWvm96bhyeY=;
        b=EGx3Ktb/quJbQKQUMqYSxslHfl5TFj/9bzMAaoBWs05R2nipGcQlvccn8y5I3WE0QO
         x/w1wXDSjUkfngRq64mXqUG0I9B7jwJ87AOk9wcDxeaGDO2z8NZrrh5kIH8/peY/N4Qe
         5VTLrp6C+bZHePkmhdpuSa/lp0Q43MW6UKU3UPUHccKKc2guvKPcRMkU65uiRJVOfSX2
         OD7uI1MUq/YClCwetKz7IMXjv2J697UhXrzr9OmwII7zlsHrI5AvBibO/Cz6u3EykKFU
         uGNFjXN8y3IaDGbD2eQy/zwSpapnr1ZYNGSJyTkg8l+9PKX8RlrsjzMREHhW+DJvCKgE
         cbvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482910; x=1799087710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdviACBveyQigysw97gqC5cOpC8dVn5qdWvm96bhyeY=;
        b=fgifaF9a0qkV6wxyE0HYwDnBW91rWLF0OeooPq5wTnkvUo0WB4zWOcRTxLzSgVsyC/
         yzLsOuTZp7jzwqtCnaGGaIdR692XRpyl5sIhBESNVyFs2Ch+vdBXIupgTl692TJCQnIl
         Oz8aYsyS+7wLKGdhyXYDef7VC4zpV78bSFUlkQ62rU+h7h/xnthGvtkXoSz6yfl0bkHp
         rZeE/X05ql36LaUVn9AL+OexZ6TjDxnUqXmLHC3mCE2YWdb/sJWSHtc46EzFEW8gqVc2
         W5hjMjZvXmv/EJ//3M/tJ3be71ZMxEbMWkBu+3lvVZ4g2oePfBf8rKx6M1z8KJxlEuI1
         M7JA==
X-Forwarded-Encrypted: i=1; AL+hErHJvyidKm4grObcn4rPzOTp5m+Mca55FVv2krl7xgOqcaYxEJzLfmaZ7Xxy2LQBZlz/8WhXvqseejvG@lists.infradead.org
X-Gm-Message-State: AB4q+uGXDor5FKP1xn32StSRd+Q4yZN9ACTjleumhNGdAAmfxEIUB7E0
	Ta+wFuBddjkaZE0TFIKY+/XhPZwLsZ5kFxk8J/q1cs6JaQmWmogqokqe
X-Gm-Gg: AZFdTZeubcFnvdeSPe2kDvvKj+A8J5FLaWuYUag1kEyQ1YnoE3GIw8oOnhp96hn/618
	C51p9txjK4i4pmU64EXorA4GX8XEv/K9vWwk18U1I0dNQL7sMtuucWNvda8zysZflAtjbC6xgXE
	TDs08JGLpbQVLo/ehmKSelSrd89PvmjWkEDB8rWUQmIpqYih+j+tqnS8FYL9mt7oPkfAWgYYH7A
	kp7VkgCs8s5h9mb2nFlgBa8TUtxtQkRPU1+XtKSt7mPlZgmxuXn/QoAXRXxMF1f/iyU3AzyibiM
	r8nYi+5mhb59/hsmdIii+qUnWg8ZZFXn/6zVBF4UuWZmAHmRRZzLyhmdW47nSv9AZ39uBGl9kke
	O11rSr+71wBRN6ysqYa+uX5zSR7pY+359QIgl9V9j1rXWPtk76QMRJ4SF/gT04jRB1Jrn/HkIfN
	qTcRNyTiTPYenwZ9w73yr56W8PDmZxn/IisuNBLwe+wIwEBYcNhYNO4X3saKoRgqcuUG2weACTB
	8wkzenG6OQAhRh6whrCsLDZ+l75W2rnyVRQsDdAoedel9WBOAza/thZSX9388hwYbWllljy4AHS
	YtrVJneojDNzv5ip05ZQ0T2/cw8y/RLacqNDEkI19BSoC/KucuFDpEt18edqMR2DAHAXT//tVsI
	=
X-Received: by 2002:a05:701a:cc01:10b0:1b6:2426:d846 with SMTP id a92af1059eb24-1c9b7410682mr23023991c88.17.1798482910107;
        Mon, 28 Dec 2026 10:35:10 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84444455c88.7.2026.12.28.10.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:35:09 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Mohamed Khalfella <mkhalfella@purestorage.com>,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] nvme: start failfast_work under ctrl->lock
Date: Tue, 29 Dec 2026 02:35:05 +0800
Message-ID: <20261228183505.2755621-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_103511_734240_750003A9 
X-CRM114-Status: GOOD (  14.42  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_change_ctrl_state() drops ctrl->lock before calling
nvme_start_failfast_work(ctrl) on the NVME_CTRL_RESETTING ->
NVME_CTRL_CONNECTING transition.  For transports whose error recovery
worker transitions RESETTING -> CONNECTING and is only flushed by
ops->stop_ctrl() after nvme_stop_failfast_work() in nvme_stop_ctrl()
(TCP and RDMA), a concurrent controller deletion can free the controller
while ctrl->failfast_work remains armed when fast_io_fail_tmo is set:

  err_work                              nvme_delete_ctrl_sync()
  nvme_change_ctrl_state(CONNECTING)
    ctrl->state = CONNECTING
    spin_unlock(&ctrl->lock)
                                        nvme_change_ctrl_state(DELETING)
                                        nvme_do_delete_ctrl()
                                          nvme_stop_ctrl()
                                            nvme_stop_failfast_work()
    nvme_start_failfast_work()
                                            ops->stop_ctrl()
                                          ...
                                          nvme_free_ctrl() -> kfree(ctrl)
  timer expires -> UAF

When the timer expires on the freed nvme_tcp_ctrl, KASAN reports a
slab-use-after-free in __run_timer_base() / delayed_work_timer_fn()
followed by execution of nvme_failfast_work() (found by fuzzing on
v7.4-rc5-656-gd14d00a5fea1 without out-of-tree modules):

  BUG: KASAN: slab-use-after-free in nvme_failfast_work+0xc6/0xd0
  Read of size 4 at addr ff110000145804ec by task kworker/1:0/27
  Workqueue: events nvme_failfast_work
  Call Trace:
   nvme_failfast_work+0xc6/0xd0
   process_scheduled_works+0xc96/0x1a10
   worker_thread+0x87f/0xd70
  Allocated by task 476:
   nvme_tcp_create_ctrl+0x60/0x1290
   nvmf_dev_write+0x26b8/0x30b0
  Freed by task 475:
   nvme_free_ctrl+0x3b1/0x430
   device_release+0xc9/0x1f0
   kobject_put+0x16c/0x270
   nvme_sysfs_delete+0xb4/0xd0

Move nvme_start_failfast_work(ctrl) inside the ctrl->lock critical
section in nvme_change_ctrl_state().  nvme_start_failfast_work() only
calls schedule_delayed_work(), which is safe under spin_lock_irqsave().
Because NVME_CTRL_DELETING is set under the same lock and prevents any
subsequent transition to NVME_CTRL_CONNECTING, a succeeding RESETTING ->
CONNECTING transition is now guaranteed to have queued failfast_work
before deletion can proceed to nvme_stop_ctrl() and
nvme_stop_failfast_work().  Keep nvme_stop_failfast_work() on the
NVME_CTRL_LIVE path outside ctrl->lock since cancel_delayed_work_sync()
may sleep.

The automated review of the pending CCR series pointed out the same
unlocked arming for the new FENCING state [1]; it is already reachable
on mainline via the existing RESETTING -> CONNECTING transition.

[1] https://lore.kernel.org/linux-nvme/sashiko-outbox-286863@kernel.org/

Fixes: 8c4dfea97f15 ("nvme-fabrics: reject I/O to offline device")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 drivers/nvme/host/core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773..93b750902 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -654,6 +654,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 	if (changed) {
 		WRITE_ONCE(ctrl->state, new_state);
 		wake_up_all(&ctrl->state_wq);
+		if (new_state == NVME_CTRL_CONNECTING &&
+		    old_state == NVME_CTRL_RESETTING)
+			nvme_start_failfast_work(ctrl);
 	}
 
 	spin_unlock_irqrestore(&ctrl->lock, flags);
@@ -664,9 +667,6 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		if (old_state == NVME_CTRL_CONNECTING)
 			nvme_stop_failfast_work(ctrl);
 		nvme_kick_requeue_lists(ctrl);
-	} else if (new_state == NVME_CTRL_CONNECTING &&
-		old_state == NVME_CTRL_RESETTING) {
-		nvme_start_failfast_work(ctrl);
 	}
 	return changed;
 }
-- 
2.49.0


