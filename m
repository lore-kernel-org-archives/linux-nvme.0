Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749CE606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 18:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0pTxEdCh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDmhMqI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ypTOO3WQpysW56e/z1lIJLgMDoXnaj1QntDzn1YQKIs=; b=0pTxEdChjMRtSAF5hcZeAm8BUs
	O14HPg4ejBtJlxt9HlHA4uD1kQkh826wLqQXB/Ko82ETR6lLjhp5NTm4UOV7HvReR1t3tu6y8e0ID
	F8UGUNwxksZZ053hVJPP0tFKKsgeVV6989WJ3zCsVbYws//XMb+sykuSTYcns+upQMef8BVY9Zg/3
	0O8+2rUs0V75YFdmbmEbAs9Jvqa/PqV4r30k2ojNxCYgCsjk4UjLJ/UnUv4lEpE2AIZjCasCj1z5E
	AGoNuRwMwIyyC8YSWHkvZHewyv61wfbuyVdojetPSv66rCc75aQVM1slNKKVpdb/ifb9Pd3UcyVfm
	RvW+9JCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWGC-000000004JQ-1fhO;
	Sat, 26 Dec 2026 18:12:52 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWG9-000000004J4-1qIU
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 18:12:51 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4952160c88.0
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 10:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308769; x=1798913569; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypTOO3WQpysW56e/z1lIJLgMDoXnaj1QntDzn1YQKIs=;
        b=vDmhMqI0ZpQ0NHF8vK1rCTdrkrYxVfNmGVuZnCpv7TlK/vFBnj2fxYT6cYjuaqLW5F
         ZTUnYM/MgECAXaq1PW7W++TYbb6vZs2BETgSQTd6iSyZg7MLZjH0W9LFR1B8bhtHBP27
         9myecxATiWDZ6qEELaM1aQyT9eVPToOOXwVxtHW7HXe39qK/6TeMzPrRwpsx+BF0dO9F
         86BJiumhor73QrHJQRuxSjSiWm87wHDMcwnchQeuugU+qsVN1faG+wXXokZDjKZIosrU
         AYAUUQRW16iFzI1I3+u8Wm/lIghsDmrFgY4X/Xhn2OvoLe4avQ+JoWVZgm7W2y0C0QmL
         YOrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308769; x=1798913569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypTOO3WQpysW56e/z1lIJLgMDoXnaj1QntDzn1YQKIs=;
        b=ilhunL9njd79xvcSsvxMnCT1SC2hOV01QCj3DLjBlBcFBlWQxE6Au7wcd7Undov5hK
         bPruyHT5CsNIAptZjp3Fyk1kVoyzx9aPCK39BhsdAwNsZh6eIWjB2rm7e7uGsjDWiqWf
         XjyLYdiPPqjFDihMvr/8JpnlHn62Avojfw7M4AJ/QXPP+FatdUaPNMevpsU5c0nse6ZA
         6RA37aYzO+DTl09Wu3E5dSO07vcgGgusKE5u21xoj2nI6YnzClRGbXgoAn1VtvytUcJX
         MKES7s+M/1e4kRxF3WNgJ7+EKzRhqyeGBorEzB66ZvjWw1hysvOKTofoyhPgzMD95l9/
         b4YQ==
X-Gm-Message-State: AB4q+uGgJ8wdpw1x/alEzyAMtnajXeGsZCJ8xWcicHv+P1X++7/7EiaH
	iRguKH5D4TEkKuhJ5dtS6kGcKhABNp4yceeu566WssiTJcZ2wxNq9PWY3fGIID/8
X-Gm-Gg: AZFdTZc2Hf7QuFKBsFwyEMrpp+4wFTxurD0HHHg5RyXAdH1acYV56tViA3OqOKF+ExA
	poRKyKg/G/2tcbNBcbd3CMk0ue3HIfm+MplcGd4+tZGyG19jUl/RLjFI6Z0SmBNQsq/0kxI4qnu
	8jOhb7eVlQbp8gCmcfJ4/H2FbYXFOksLu3RWRnril3pH+L0pneVCuDClnlEzO/dQFa83WAU0ggs
	HdyP84VX3lMGVV89yvh6YO8m0I7J0gQQP54uTirGnmCWtbd5FItHa+cl37HDKWIuoCu6U7xhUqy
	oVQdHCG6+Ovmse4s08gzXaeoIidCeGmAExe8GrCbAFz7+/ZINTEaAS6rxd+3RBZQKhgfpW/T0O9
	WuSLbBskBqRu6hGv6QOnyVP2boH8OTUYYE0KS67F90k3FExTFOd0WoPKsn6HPFf2v7KTobp/EyI
	iC1YxaEAbkGx2B2+voXhADUnm0Ass94zP94u1B7VXHhRQ+WBKd5gLiH6icP6+nn7YXjP/9I1xCo
	u+rLYXswJFDy+z1W7n2qGZEY0EyDCyd5snDvAnLCjtIQagP9yjJPbU5qsD4sNSHUwQ5yUJppRkD
	p4LUBea7XYlj3JBc9LEaskPl+hNqD0PnpJOH6Vjnq5wEMxD1lSUJpJAmVNxhNjWN3lxtTfw0Id0
	ULc4vz50T62F0axvEKJIBqUaxldKXVpb3KT3zjQabjOkp43Fw6ATOjCHKpUghx8/x0PZVohifjd
	xcOb7MjUe431shhOOxfvP0z6n907CQvX2PgFMzfHEvyEUtunu5bdtcK/Dm
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr21717719eec.28.1798308768407;
        Sat, 26 Dec 2026 10:12:48 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm70265800eec.4.2026.12.26.10.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:12:48 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	wagi@kernel.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH] nvmet-fcloop: fix use-after-free when an abort races with a data copy
Date: Sat, 26 Dec 2026 18:12:29 +0000
Message-ID: <20261226181229.28775-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_101249_618997_C635BB7D 
X-CRM114-Status: GOOD (  19.06  )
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

fcloop_fcp_op() reads tfcp_req->fcpreq under reqlock, drops the lock and
then copies data to or from the host buffers. If the host aborts the
request meanwhile, fcloop_fcp_abort_recv_work() clears
tfcp_req->fcpreq and completes the request right away. The host then
frees the scatterlist while fcloop_fcp_op() is still walking it:

  BUG: KASAN: slab-use-after-free in fcloop_fcp_copy_data+0x970/0xa10
  Read of size 8 at addr ffff8880067f0880 by task kworker/2:3/235
  Workqueue: nvmet-buffered-io-wq nvmet_file_buffered_io_work
  Call Trace:
   fcloop_fcp_copy_data+0x970/0xa10
   fcloop_fcp_op+0x576/0x880
   nvmet_fc_transfer_fcp_data+0x4c7/0xb30
   __nvmet_req_complete+0x2a5/0x1020
   nvmet_req_complete+0x3b/0x60
   nvmet_file_execute_io+0x483/0x840

tfcp_req->active is set while an op runs, but the abort path does not
look at it. Wait for it to clear before completing the request to the
host. No later op can use the host buffers, because tfcp_req->fcpreq is
already NULL by then.

Fixes: a97ec51b37ef ("nvmet_fc: Rework target side abort handling")
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
I found this by reading the code while working on the request leak fix:
https://lore.kernel.org/linux-nvme/20261226172322.19991-1-soumyadipsaha1990@gmail.com/
The two patches are independent.

Tested on nvme-7.5 in a VM with KASAN and lockdep, resetting an
nvme-fcloop controller 10 to 20 times under 256k direct reads. To hit the
window reliably I added an mdelay(20) in fcloop_fcp_op() after it drops
reqlock (test only, not part of this patch):

  before, with delay:    KASAN reports in 3 of 3 runs
  after, with delay:     no reports in 5 of 5 runs
  after, without delay:  no reports in 3 of 3 runs

With this fix and the delay, one reconnect attempt failed with "transport
error during (re)connect" in 3 of 5 runs, and the retry then succeeded. I
did not see it without the delay, or without the fix. I think this is a
separate race in the host: nvme_fc_fcpio_done() wakes the reset work and
only then checks for NVME_CTRL_RESETTING, so it can queue ioerr_work
against the new association. Reading the state before the wakeup made it
go away in 3 of 3 runs, but that is not proof.

An AI assistant (Claude) helped me find the bug and prepare the patch
and the test script. I ran all the tests myself.

 drivers/nvme/target/fcloop.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index a9cbcd88b72..7ad2e947318 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -279,6 +279,7 @@ struct fcloop_fcpreq {
 	bool				active;
 	bool				aborted;
 	refcount_t			ref;
+	wait_queue_head_t		active_wait;
 	struct work_struct		fcp_rcv_work;
 	struct work_struct		abort_rcv_work;
 	struct work_struct		tio_done_work;
@@ -739,6 +740,15 @@ fcloop_fcp_abort_recv_work(struct work_struct *work)
 		nvmet_fc_rcv_fcp_abort(tfcp_req->tport->targetport,
 					&tfcp_req->tgt_fcp_req);
 
+	/*
+	 * No new op can use the host buffers, as tfcp_req->fcpreq is NULL
+	 * now. Wait for an op that is already copying to finish.
+	 */
+	spin_lock_irq(&tfcp_req->reqlock);
+	wait_event_lock_irq(tfcp_req->active_wait, !tfcp_req->active,
+			    tfcp_req->reqlock);
+	spin_unlock_irq(&tfcp_req->reqlock);
+
 	fcloop_call_host_done(fcpreq, tfcp_req, -ECANCELED);
 	/* call_host_done releases reference for abort downcall */
 }
@@ -789,6 +799,7 @@ fcloop_fcp_req(struct nvme_fc_local_port *localport,
 	tfcp_req->tport = rport->targetport->private;
 	tfcp_req->inistate = INI_IO_START;
 	spin_lock_init(&tfcp_req->reqlock);
+	init_waitqueue_head(&tfcp_req->active_wait);
 	INIT_WORK(&tfcp_req->fcp_rcv_work, fcloop_fcp_recv_work);
 	INIT_WORK(&tfcp_req->abort_rcv_work, fcloop_fcp_abort_recv_work);
 	INIT_WORK(&tfcp_req->tio_done_work, fcloop_tgt_fcprqst_done_work);
@@ -879,6 +890,7 @@ fcloop_fcp_op(struct nvmet_fc_target_port *tgtport,
 		/* target transport has aborted i/o prior */
 		spin_lock_irqsave(&tfcp_req->reqlock, flags);
 		tfcp_req->active = false;
+		wake_up(&tfcp_req->active_wait);
 		spin_unlock_irqrestore(&tfcp_req->reqlock, flags);
 		tgt_fcpreq->transferred_length = 0;
 		tgt_fcpreq->fcp_error = -ECANCELED;
@@ -938,6 +950,7 @@ fcloop_fcp_op(struct nvmet_fc_target_port *tgtport,
 
 	spin_lock_irqsave(&tfcp_req->reqlock, flags);
 	tfcp_req->active = false;
+	wake_up(&tfcp_req->active_wait);
 	spin_unlock_irqrestore(&tfcp_req->reqlock, flags);
 
 	tgt_fcpreq->transferred_length = xfrlen;
-- 
2.53.0


