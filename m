Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB94606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VawBaDWB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvE5eZ2d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UIRzmonmQiKbcDjWZFGtWVnCX4n6IP7UHuoz9tsPHsc=; b=VawBaDWBzmV54E
	PNFtH3bEZkZBShO7mMs8E1hYC83KwhjrxuxqVVaNSjavbjAuyW0fVMlaxE/CCb2DPg61Dg1RCbLCL
	tSlC5/Sx6JRQt16ZDyX3+Cv1rzUiQ1huQZ0RatJKmbWaW8sDwECbqTWIWWJz1S/hB0797CgmYHl0p
	DYAiXcolRTgIDM8zsovvBOX9yN7bH5sTz7mIzGLr6hWpUnNFc9RmcLO4d6UBQ8VndC+wl30fjHZ5E
	xye5OXcifN6eEB8jNFjAESdYKbpbCgAfUgkk0nHXuJK0VmRF4hSfxBKNk4WJCaGS0+SfWN58Gft6L
	fwmq89lbh0jDU+VcQPvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihlr-00000004pzx-3sCC;
	Wed, 30 Dec 2026 00:42:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihlp-00000004pyo-31L1
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 00:42:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C872417B2;
	Wed, 30 Dec 2026 00:42:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C1A1F000DB;
	Wed, 30 Dec 2026 00:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591345;
	bh=UIRzmonmQiKbcDjWZFGtWVnCX4n6IP7UHuoz9tsPHsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvE5eZ2d3vjXhHs518uv20zp4qV3RXgpS4LK/qoOVHAdhJhPQhz6vrPasOrw9Ge/z
	 Z1P/WyyVXFrjyEUIx6RY2ID5d0wv1xkeR6weqQSSlnECR08PNgOrwzWpKgwWNTVhAn
	 Ab7Oi8pwVmJtxsJoie4PAwuVle2pz0bHp0SSgPSrrd4XzY/+kcGpw+NxO+OrKMHdfd
	 kQxgR4M2PZZdfSc3AOb87XbZHqpux7XV9PGWMpgvAcyXsq5lwjUxKLwP1FsOE4jRFm
	 CkxMJcrYFYJ5OmMiAg4rFxfO/DH3P9MFxyoj+mgFhimFbUfGxaipubOo5kkgJ+ABVl
	 qrcztMCy+GSzg==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Justin Tee <justintee8345@gmail.com>,
	Daniel Wagner <wagi@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] nvme-fc: format the Disconnect LS accept before it can be sent
Date: Tue, 29 Dec 2026 19:42:16 -0500
Message-ID: <20261230004217.1613133-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230004217.1613133-1-sashal@kernel.org>
References: <20261230004217.1613133-1-sashal@kernel.org>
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

A Disconnect Association LS can be answered and freed while the work
item is still in nvme_fc_ls_disconnect_assoc() with it. The response
can then go out with length 0, and the work item uses a request that has
been freed:

  BUG: KASAN: slab-use-after-free in nvme_fc_handle_ls_rqst_work+0xaa6/0x1860
  Read of size 8 at addr ff11000004aea988 by task kworker/7:1/91
  Workqueue: events nvme_fc_handle_ls_rqst_work
  Call Trace:
   nvme_fc_handle_ls_rqst_work+0xaa6/0x1860
  [...]
  Freed by task 546:
   kfree+0x195/0x500
   nvme_fc_xmt_ls_rsp_free+0x2b5/0x2d0
   fcloop_t2h_xmt_ls_rsp+0x123/0x310 [nvme_fcloop]
   nvme_fc_xmt_ls_rsp+0x180/0x210
   nvme_fc_delete_association+0x26c/0x9e0
   nvme_fc_reset_ctrl_work+0x3d/0x1f0

Once nvme_fc_match_disconn_ls() has stored the request in
ctrl->rcv_disconn, nvme_fc_delete_association() or the error path of
nvme_fc_create_association() can take it from there and send the
response. The request is freed when the LLDD calls done. This can happen
at once if the controller is already being reset when the LS arrives, for
example because its commands failed first. The work item formats the
accept only after the match.

The window is a few instructions long. The report is from a test with 64
controllers on the port and a real-time task that kept taking the CPU
away from the work item.

Format the accept before the request is matched to a controller. If no
controller matches, the reject overwrites it. nvmet-fc already formats
its accept before it stores the request in the association.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 14fd1e98afaf ("nvme-fc: Add Disconnect Association Rcv support")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 0f828626fc739..cb08b309184c5 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1535,6 +1535,16 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
 
 	ret = nvmefc_vldt_lsreq_discon_assoc(lsop->rqstdatalen, rqst);
 	if (!ret) {
+		/*
+		 * Format the accept before the request is matched to a
+		 * controller, which can send the response and release the
+		 * request as soon as it has it.
+		 */
+		lsop->lsrsp->rsplen = sizeof(*acc);
+		nvme_fc_format_rsp_hdr(acc, FCNVME_LS_ACC,
+				       fcnvme_lsdesc_len(sizeof(*acc)),
+				       FCNVME_LS_DISCONNECT_ASSOC);
+
 		/* match an active association */
 		ctrl = nvme_fc_match_disconn_ls(rport, lsop);
 		if (!ctrl)
@@ -1554,15 +1564,6 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
 		return true;
 	}
 
-	/* format an ACCept response */
-
-	lsop->lsrsp->rsplen = sizeof(*acc);
-
-	nvme_fc_format_rsp_hdr(acc, FCNVME_LS_ACC,
-			fcnvme_lsdesc_len(
-				sizeof(struct fcnvme_ls_disconnect_assoc_acc)),
-			FCNVME_LS_DISCONNECT_ASSOC);
-
 	/*
 	 * the transmit of the response will occur after the exchanges
 	 * for the association have been ABTS'd by
-- 
2.53.0


