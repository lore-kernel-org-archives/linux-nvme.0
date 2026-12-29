Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4737606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 15:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4/wo+wxL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaaIwltf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N2z7CGFTzI6mVWnwUgTe8z0FUvq18z+7DaN1wn0O86A=; b=4/wo+wxLYn1veWHRol6XOXSHhJ
	DPSwTXKqaMWqnvJsm4LfRAwHjl4SJ0cOeHteSDdHVp5m0YhkLw/TqWhlwRyTJBgnxhKG9Pj9wzVc0
	XLKTobHdlV+9m8cflFOXN4yVaGWisgvw5rt2PjCHZIV/wD+agRWwpTTUGel1GTvRsVP0rPvYVcyGo
	Lg+ZQbPO8FmZuhBS/jJBDfd4Rux4uFOqD2pUj988APiksL+wt737VAScFgvhskJnrnWhMYIy286Up
	agNVrci2XcpfnrfSpQouBqrSOIS/tr92xlxUAXAZuVDHA37/GlPaMmTp14SAvEfBjnBb/S3kL50iB
	8FZtOW9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYun-000000048S1-46zx;
	Tue, 29 Dec 2026 15:15:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiYum-000000048Rv-05E2
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 15:15:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 151C140AB3;
	Tue, 29 Dec 2026 15:15:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2C8B1F000D9;
	Tue, 29 Dec 2026 15:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557302;
	bh=N2z7CGFTzI6mVWnwUgTe8z0FUvq18z+7DaN1wn0O86A=;
	h=From:To:Cc:Subject:Date;
	b=BaaIwltfj+9p/YHUafJ37ukmsw8INezfSor8Cfbjxs6HBoQAisAyYwMV456ED0g2n
	 DmjTKeIYIFcJgNLp2QKeR1viesope4i3wO8fzkeD4JlSIWJaQ/KbPCYHUHJJcxpE6m
	 UwEyzvKv/CKcbJVr4evZx3pYPMLngK+i3twmzRKAqIvQjPGDIbLk3tM84vwu3s+C5g
	 BIBw5QRCa0EGacFZC6M+CMvtn2ZUDTtJNd+bRaX23w7xThf1nySXnnXlr0qbo3oPz8
	 GBmGjtXryLjalSZTfaxvHqQk1b79GJtAnV2v+ob9ch9FsJ0UKE2fl3TNa8sPtPO89z
	 JWLVUX+v64JkA==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Yi Zhang <yi.zhang@redhat.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] nvme-fc: mark a completed AEN op idle before it can be resubmitted
Date: Tue, 29 Dec 2026 10:14:57 -0500
Message-ID: <20261229151457.1399451-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deleting or resetting an FC controller can free the LLDD private data
of the AEN op while the LLDD still has the op. blktests nvme/058 over
nvme-fcloop can crash this way, when the target completes an op whose
private pointer is NULL:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  Workqueue: nvmet-wq fcloop_tgt_fcprqst_done_work [nvme_fcloop]
  RIP: 0010:kasan_byte_accessible+0x12/0x30
  Call Trace:
   __kasan_check_byte+0x12/0x40
   lock_acquire+0x6f/0x290
   _raw_spin_lock+0x31/0x40
   fcloop_call_host_done+0x54/0x140 [nvme_fcloop]
   process_scheduled_works+0x974/0x11b0
   worker_thread+0x772/0xbb0

nvme_fc_fcpio_done() hands a completed AEN to
nvme_complete_async_event(), which can queue the work that submits the
op again, and only then sets the op state to FCPOP_STATE_IDLE. If the
work is faster, the op is outstanding but marked idle.
nvme_fc_abort_aen_ops() leaves such an op alone, so
nvme_fc_delete_association() does not wait for it and
nvme_fc_term_aen_ops() frees its private data. lpfc and qla2xxx also use
that data when an op completes.

Set the state before the event is handed over. The flags cannot be
reset that early, because __nvme_fc_fcpop_chk_teardowns() tests
FCOP_FLAGS_TERMIO, and not later, because the teardown that it wakes
goes on to release the op. Drop the reset: only a teardown sets that
flag, and nvme_fc_init_aen_ops() initializes the op again for the next
association.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 78a7ac260e38 ("nvme_fc: add aen abort to teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index f9e25261d408e..b290ab6f04f5f 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -2037,10 +2037,15 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 
 done:
 	if (op->flags & FCOP_FLAGS_AEN) {
+		/*
+		 * The op can be submitted again as soon as the core has the
+		 * event, and a teardown that waited for the op releases it as
+		 * soon as __nvme_fc_fcpop_chk_teardowns() has run. Mark the
+		 * op idle before both and do not touch it afterwards.
+		 */
+		atomic_set(&op->state, FCPOP_STATE_IDLE);
 		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
 		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
-		atomic_set(&op->state, FCPOP_STATE_IDLE);
-		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
 		nvme_fc_ctrl_put(ctrl);
 		goto check_error;
 	}

base-commit: 51eeae9c13d686c90cde96159302b5c8b959b523
-- 
2.53.0


