Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CB4606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 14:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFhXWYrp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0alq2v5T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dk4fvzaim3iB9U7MnxnJ3U8ITo/cI8Z1hWTfmcElSCA=; b=hFhXWYrpSUodWCTHWR4eZJifv7
	DvANdaGHl1AVV8oZntqlf6voOy71tg65om9zfxvGL7wdCsaDiYzvyuqp8cX1+FvXPHQcH4p+u6mGh
	Hjnf03eBlu7DScDY7E31cmc3nNClWXfLtcPVfCKXrdNuQGjjKh/ihU/J5vv9EYdmS9MQB7WGAheCq
	VgmIbGZeDYJch4+DDImHdZGJ/TBXwxP+2CugfQg+73yMBb/qyhB39vY2KgCukIHu0klvIBEo8D6BL
	gtvewlTRsSOtls/yE4u2U+qa2AETA1aXcwz9SXVJBHnG2enQJ4mFyX3MMOrNy31m9b2aRNBq3g7TF
	+Itxlpjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSRh-0000000HVHR-2aLl;
	Sat, 26 Dec 2026 14:08:29 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhSRd-0000000HVH4-0pIy
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 14:08:27 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5756709c88.1
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798294104; x=1798898904; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dk4fvzaim3iB9U7MnxnJ3U8ITo/cI8Z1hWTfmcElSCA=;
        b=0alq2v5TqsmGxWeqt97gcmnIVzdMRTMdsUCJf3u9MuCWTrzhXYlCfxqiek0Gl6eu8e
         0xGVH274MzLZGXDXfRy0spQxcS697xgKnVW2W7rEqNAQB7BSQ7cnb3Xp9Ww3/LFT1l8v
         vep9aXBaAvZG82AfmCpyE5TRHV2ngf0KLA0ZFXWfoAs/G8CO+7sc+rHyzZlyZM8kCOus
         8jVkKsTrhMlytiVgk4G/cWIyGrv+8N5ux4b6rKQyvg3ijqmNndMm2VGob3Gl1K0rNB92
         go4DDuGrvRg1FA422/Rlakpexrj+t2SiUc/SvDhSgZ/q03sKW46YzcOcRoaAgKnUpRxH
         hUVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798294104; x=1798898904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dk4fvzaim3iB9U7MnxnJ3U8ITo/cI8Z1hWTfmcElSCA=;
        b=IWKWZY+XBtlAwAbGJjsvrVwhm7N9MgUgb9ri4LcXHvrrG7x6HHDY3VGDgW0kovx8r/
         nI7yyY7rA08Lh1gmdILsrluU/DA6snr+3nqSqEk1muhD0uFi6pTF2CgPqP/GYfzKLXoi
         N8CGeTqSJ5FAeX8RdSunDKFYVb2krjZyosBE/ILB1l5L6sG0UGL9Wk3DQHnipdKW5H4t
         cscMOhAtvSb+9j/nftMLe8EEyZ9QtXrMd+qIVa3F6/9s8q/YU0stX8oPYnbl/qI+lms2
         jRlY9fCUGRdRgXPl+458JkmxzHyyy7JEGCR+PCiAqKA9D5cukmHTGUuYUazWbo//hAH4
         GaKg==
X-Gm-Message-State: AB4q+uHaNeRysabSg4h8Z79fYtv5KzP+KnYwxzOln760G0EhdNTqWSmQ
	urNplWnDu7g4x3zr8F/gQ+aS70VvepgnAPlJi6ftCPh2b25t++CuD3hhZfzzXxGn
X-Gm-Gg: AZFdTZcrdbnu9kSoUjfrqbB+XYvqibLtJp/Q2cWEyAm4wFoNWLvDcI69kNPiR5vgCih
	e5t10lfZT4G2g5DYWTFOUDtsrEO8SzxxlscFlUyGqpIsUCVoB2SkUWa/EbpOI3v+95pLmIdNJDu
	WUTRJqWybLP7MSB48gYg4+kOW7R568Supu9rOQV0kHlBaEEuSkBowiFYfoCQq3tozNpjFaX+dpX
	Al2W7Q5ilXODq4F5tJk8TtqyYNrz4W6Vvi+znfAz7GDlLFeL/y1L8kpFzM2lFz5YihY5stdgKIA
	1x7SLapIP9ek0ieUbrmvvKu8Wj6euqayPcE9/J+TIJDbt3caUPlfPGi5feGI98+05CvxCc4uM/L
	E+npiHhPxvT9DDUIaewGr5mqG/94MVuYGtFKQSGg5dyEDMEGzT1Grh/ARyXs/lC7EpyeSwi5j9D
	OoY2kQn+XL/sL9MbQiR0GbLbGBlym6I+8xJ7au3YzT4TRZvgSk5QcFphOQ1Ov/KB9NpFoISMOso
	jyu/H8NSLEqOSlvR2b0wh+Caxj6FEl6+NolHerKfQRAdgTLoubw57V1/oqDAzsRoZRxcWixEPn/
	u4DH4nrP2r8feUAnKnevzH3ZPz/1gHkeze1M8Qa5oVlDpp6hT2XA9/j/bfUbV6e6dJDTojugiFA
	WUjrMVaLd65BiWsQpsmCJWbAizna3lOeN
X-Received: by 2002:a05:7301:d813:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38b2554105bmr13580596eec.28.1798294103628;
        Sat, 26 Dec 2026 06:08:23 -0800 (PST)
Received: from arch ([2409:40f2:3006:7bd4:f158:b6dd:539d:b73])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm18222686eec.9.2026.12.26.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:08:23 -0800 (PST)
From: Kritharth Shetty <kritharth26@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Casey Chen <cachen@purestorage.com>,
	linux-rdma@vger.kernel.org
Subject: [BUG] nvme-rdma: device removal hangs while a queue is connecting
Date: Sat, 26 Dec 2026 19:37:01 +0530
Message-ID: <20261226140756.1128919-1-kritharth26@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_060825_596230_B5E0154C 
X-CRM114-Status: GOOD (  23.67  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

If an RDMA device is removed while an nvme-rdma queue is still
connecting, the removal never finishes. I can reproduce this on 7.4-rc6,
and the code involved is the same in 7.4.

Cause
-----
nvme_rdma_alloc_queue() sleeps in nvme_rdma_wait_for_cm() until cm_done
is completed. On removal, cma_send_device_removal_put() moves the id to
RDMA_CM_DEVICE_REMOVAL, after which the CMA drops later events for it,
and delivers RDMA_CM_EVENT_DEVICE_REMOVAL as the last one.
nvme_rdma_cm_handler() ignores that event, so nothing completes cm_done.
The sleeper still holds the cm_id, and cma_process_remove() waits for it:

  Workqueue: ib-unreg-wq ib_unregister_work [ib_core]
   wait_for_completion+0x148/0x280
   cma_process_remove+0x3fb/0x4a0 [rdma_cm]
   cma_remove_one+0xb1/0x1c0 [rdma_cm]
   remove_client_context+0xaa/0x100 [ib_core]
   disable_device+0xf0/0x1f0 [ib_core]
   __ib_unregister_device+0x1b1/0x250 [ib_core]

  Workqueue: nvme-wq nvme_rdma_reconnect_ctrl_work [nvme_rdma]
   wait_for_completion_interruptible+0x24/0x40
   nvme_rdma_alloc_queue+0x1b5/0x290 [nvme_rdma]
   nvme_rdma_configure_admin_queue+0x43/0x410 [nvme_rdma]
   nvme_rdma_reconnect_ctrl_work+0x46/0x70 [nvme_rdma]

(The traces are shortened to the main calls.)

A user can interrupt "nvme connect", but not the reconnect worker. The
event was already ignored before 0525af711b66 ("nvme-rdma: remove timeout
for getting RDMA-CM established event"), but the wait then timed out
after 3 seconds.

How to reproduce
----------------
nvme-rdma over rdma_rxe on an emulated igb NIC in QEMU:

  1. connect a controller, then pause the target VM so that connect
     requests go unanswered (its address pinned with "arp -s");
  2. wait for a reconnect attempt to start;
  3. echo 1 > /sys/bus/pci/devices/<nic>/remove

A new connect in step 2 behaves the same. On my laptop, under KVM, the
removal was still blocked after 131 s in 4 of 4 runs (two new connects,
two reconnects), which is when the script stops watching. Without a
removal, the same connect gives up after about 82 s. On a second machine,
without KVM, it was blocked after 131 s in 5 of 5 runs, and after 400 s
in 2 of 2 longer runs where the target was resumed 40 s after the
removal.

This all uses software RDMA on an emulated NIC. I have not tested RDMA
hardware.

Relation to other patches
-------------------------
"nvme-rdma: fix ib_device removal race that hangs PCI unbind" v3 [1] ends
in the same cma_process_remove() wait, but fixes a controller published
after nvme_rdma_remove_one() walked the list. With v3 applied, a new
connect plus PCI removal still hung (1 run, without KVM).

The reconnect case also hits the use-after-free that "nvme-rdma: hold
nvme_rdma_device reference in remove_one" [2] fixes.

Possible fix
------------
Only completing cm_done on RDMA_CM_EVENT_DEVICE_REMOVAL is not enough.
The error path calls rdma_destroy_id() before it destroys the QP and CQ,
and that lets cma_remove_one() finish. With a 5 s sleep added between the
two, device teardown overtook the cleanup and KASAN reported
use-after-free (2 of 2 runs).

The diff below also destroys the QP and CQ before the cm_id, under
rdma_lock_handler(), and ignores CM events from then on. With it, removal
finished without warnings in four different tests, one run each, without
KVM. Two of them had the same 5 s sleep and [2] applied. It has not been
tested with I/O under load, target restarts or RDMA hardware.

It changes the teardown order for every queue, and the comment it removes
says the current order was chosen to avoid late CM events. So I would
like your view first: is this the right direction, or should
nvme_rdma_remove_one() stop and wait for connects in progress instead?

I would like to work on the fix myself, and can send a proper patch for
whichever approach you prefer.

The bug was found and this report and the diff were written with the help
of an AI assistant (Claude), which also ran the tests.

[1] https://lore.kernel.org/r/20260831221355.1715088-1-cachen@purestorage.com
[2] https://lore.kernel.org/r/20260704162757.1792325-1-zzzccc427@gmail.com

Thanks,
Kritharth Shetty

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45d..26aad70 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -88,6 +88,7 @@ enum nvme_rdma_queue_flags {
 	NVME_RDMA_Q_ALLOCATED		= 0,
 	NVME_RDMA_Q_LIVE		= 1,
 	NVME_RDMA_Q_TR_READY		= 2,
+	NVME_RDMA_Q_CM_CLOSING		= 3,
 };
 
 struct nvme_rdma_queue {
@@ -443,12 +444,7 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_rdma_queue *queue)
 		ib_mr_pool_destroy(queue->qp, &queue->qp->sig_mrs);
 	ib_mr_pool_destroy(queue->qp, &queue->qp->rdma_mrs);
 
-	/*
-	 * The cm_id object might have been destroyed during RDMA connection
-	 * establishment error flow to avoid getting other cma events, thus
-	 * the destruction of the QP shouldn't use rdma_cm API.
-	 */
-	ib_destroy_qp(queue->qp);
+	rdma_destroy_qp(queue->cm_id);
 	nvme_rdma_free_cq(queue);
 
 	nvme_rdma_free_ring(ibdev, queue->rsp_ring, queue->queue_size,
@@ -457,6 +453,20 @@ static void nvme_rdma_destroy_queue_ib(struct nvme_rdma_queue *queue)
 	nvme_rdma_dev_put(dev);
 }
 
+/*
+ * The cm_id keeps the RDMA device from being torn down, so it must go last.
+ * Close it to further CM events first, as they may use the QP.
+ */
+static void nvme_rdma_destroy_queue_cm(struct nvme_rdma_queue *queue)
+{
+	rdma_lock_handler(queue->cm_id);
+	set_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags);
+	nvme_rdma_destroy_queue_ib(queue);
+	rdma_unlock_handler(queue->cm_id);
+
+	rdma_destroy_id(queue->cm_id);
+}
+
 static int nvme_rdma_get_max_fr_pages(struct ib_device *ibdev, bool pi_support)
 {
 	u32 max_page_list_len;
@@ -589,6 +599,7 @@ static int nvme_rdma_alloc_queue(struct nvme_rdma_queue *queue)
 	else
 		queue->pi_support = false;
 	init_completion(&queue->cm_done);
+	clear_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags);
 
 	if (idx > 0)
 		queue->cmnd_capsule_len = ctrl->ctrl.ioccsz * 16;
@@ -629,8 +640,7 @@ static int nvme_rdma_alloc_queue(struct nvme_rdma_queue *queue)
 	return 0;
 
 out_destroy_cm_id:
-	rdma_destroy_id(queue->cm_id);
-	nvme_rdma_destroy_queue_ib(queue);
+	nvme_rdma_destroy_queue_cm(queue);
 out_destroy_mutex:
 	mutex_destroy(&queue->queue_lock);
 	return ret;
@@ -658,8 +668,7 @@ static void nvme_rdma_free_queue(struct nvme_rdma_queue *queue)
 	if (!test_and_clear_bit(NVME_RDMA_Q_ALLOCATED, &queue->flags))
 		return;
 
-	rdma_destroy_id(queue->cm_id);
-	nvme_rdma_destroy_queue_ib(queue);
+	nvme_rdma_destroy_queue_cm(queue);
 	mutex_destroy(&queue->queue_lock);
 }
 
@@ -1921,6 +1930,9 @@ static int nvme_rdma_cm_handler(struct rdma_cm_id *cm_id,
 		rdma_event_msg(ev->event), ev->event,
 		ev->status, cm_id);
 
+	if (test_bit(NVME_RDMA_Q_CM_CLOSING, &queue->flags))
+		return 0;
+
 	switch (ev->event) {
 	case RDMA_CM_EVENT_ADDR_RESOLVED:
 		cm_error = nvme_rdma_addr_resolved(queue);
@@ -1952,7 +1964,11 @@ static int nvme_rdma_cm_handler(struct rdma_cm_id *cm_id,
 		nvme_rdma_error_recovery(queue->ctrl);
 		break;
 	case RDMA_CM_EVENT_DEVICE_REMOVAL:
-		/* device removal is handled via the ib_client API */
+		/*
+		 * Teardown is handled via the ib_client API, but no further
+		 * CM event will arrive: wake a queue still connecting.
+		 */
+		cm_error = -ENODEV;
 		break;
 	default:
 		dev_err(queue->ctrl->ctrl.device,

