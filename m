Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE65606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9Br96qX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGEwABOd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wmNu5fHdpHF0OZQZdCQQ4EJ3OfGMr5TD7nbZkZ6GvQU=; b=Q9Br96qXrzkXRH
	CtYWCYp1QCjP9enlmYD4+thSO6k5mAut2/WhXpylOpV1+uDdXkmOrwRLWI9dfY/keiJHTxgGl5Yhd
	5GNUcFnTk75WmHzvfzYiw4Y/lQqgl9bGlkDAEL25hP/858WhXznBWKMmzF5hGhMO3f+L0hFYtnRJf
	iSel3zqL0KAJht9WH4uUDxHDsklXFPlnctTwmXPNOC70YDuD5jydE/y64RZQdiPjFUzGpHhmnM6G1
	Q6FLZEVAtCuR51pEsPVkjzEVEGJJxyH9Veq30gLNGHLWzez+5rOLJux6sTu6FEkyGO44E8//6ACQN
	EOMiwri2zGH5dwUcSMHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihls-00000004q0I-062M;
	Wed, 30 Dec 2026 00:42:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihlq-00000004pzZ-3TOY
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 00:42:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 948F543A08;
	Wed, 30 Dec 2026 00:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426B01F000DD;
	Wed, 30 Dec 2026 00:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591346;
	bh=wmNu5fHdpHF0OZQZdCQQ4EJ3OfGMr5TD7nbZkZ6GvQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGEwABOd7dPc9cAVSPR4eOm7azolS8pidwd947+/FygxbMMp8zYdZY3r1Eh4h2Ccv
	 +pxvT8TXiVcI8JoOUOKhFFlp1KhPWvJZwrDKF5RBtGD92vBGbaMO5C9OYFDoibaIhZ
	 xCaRG7dYKqHOo4o9/x1lB1OBU8MI9WuvjBD+ji6/JFreQMQW+3+MLIWZlvMkDRto8p
	 eAS+gw4lRY99al3mp0NhrT0TzDt1b3Q5K0zo/UoakOtdtAHk1Hz7XVUBo3j6P49jhV
	 n6iCZ8A8paKXak/IRdbqs/95BCx4FPCklM26CWSHk1xybHbLW2UG3JRuhnb616ReIt
	 PVoBGe+dAdQNA==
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
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 4/4] nvme-fc: take the LS command for a Disconnect LS reject from that LS
Date: Tue, 29 Dec 2026 19:42:17 -0500
Message-ID: <20261230004217.1613133-5-sashal@kernel.org>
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

When a second Disconnect Association LS arrives for an association
whose first one still waits at the controller, nvme_fc_match_disconn_ls()
rejects the first one. It reads the LS command for that reject from the
second request, after it has stored the second request in
ctrl->rcv_disconn and dropped the locks. From then on
nvme_fc_delete_association() can send the response to the second
request and have it freed, so this can be a read of freed memory.

Take the command from the request that is rejected. Both are Disconnect
Association requests, so the reject stays the same.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 14fd1e98afaf ("nvme-fc: Add Disconnect Association Rcv support")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index cb08b309184c5..aa61dadcf9f8e 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1506,7 +1506,7 @@ nvme_fc_match_disconn_ls(struct nvme_fc_rport *rport,
 		/* overwrite good response with bogus failure */
 		oldls->lsrsp->rsplen = nvme_fc_format_rjt(oldls->rspbuf,
 						sizeof(*oldls->rspbuf),
-						rqst->w0.ls_cmd,
+						oldls->rqstbuf->w0.ls_cmd,
 						FCNVME_RJT_RC_UNAB,
 						FCNVME_RJT_EXP_NONE, 0);
 		nvme_fc_xmt_ls_rsp(oldls);
-- 
2.53.0


