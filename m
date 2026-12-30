Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214BD606A335
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 00:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vbVmYDiP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/b0JZWM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LtFJVAM8VcuMaqBNlUgGDen9MIZz9w17r98Hz/Lz9mE=; b=vbVmYDiPZ83cVy
	KB0B5/KkfYI1DeYPDxV2KmjcNXrHFjo96nzANDHTgKXaKQH3GBeqUZJGEwqjeZu6EjYzTx9SV6Lf5
	RQKLQ0T5rUxK8/fED2PHbi9bWDk4uCA57CC0R9AD8epWKQrF7VuzMuHVW2auaPBJujcH3U9RH8zYi
	5Xf37QVTCY1i5OeftKorQ5s0BBcq1kDFUx4BemieIEByPBUDW0aNQYc1FjRMVnJCRkVqROwbPiUIQ
	gYCnERglbKA07K0O2BVDqqXgIrO1Nefsfm96PsU3JvR122BtmYD2THn/ttx+SlaI6NRx/296yk+0h
	OuKYzhwA/myb8bkEZMug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihlo-00000004pyG-3Mmz;
	Wed, 30 Dec 2026 00:42:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihln-00000004pxi-36bu
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 00:42:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8099741FA4;
	Wed, 30 Dec 2026 00:42:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151111F000DA;
	Wed, 30 Dec 2026 00:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591343;
	bh=LtFJVAM8VcuMaqBNlUgGDen9MIZz9w17r98Hz/Lz9mE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q/b0JZWMWj6FjEirJjTpCAAUM5qnoAT8o2qBcZQQdcMFteB7KWSQH4K6xtdymvDWj
	 h61HSNRAvrnpAkqRo3Plv34wXOcxE2l4D9GWvzFwY/5Kv+JK/xYESj8jAYlPL97sVr
	 64MBgSL51uONdVKdQC8XTLQiollhJSbn/MqIobkfzfYnl2EMsDiiZNHgJPJwk9yGzd
	 XOG2PALYbHNeQwaSft37CTdz+NditbWiNfP9YpKzDEXpk+1CzPPwuLTUgN1LroGUKA
	 TF5VrHplMt6XDtbwS0zKJ1Sonnzq/U5thfnVW2lM1PsUQ9dAEkN6/AEcagYDIvMNJB
	 pMTE1r9U5lQcQ==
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
Subject: [PATCH 2/4] nvme-fc: set up the LS response when the LS request is received
Date: Tue, 29 Dec 2026 19:42:15 -0500
Message-ID: <20261230004217.1613133-3-sashal@kernel.org>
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

If a remote port is unregistered while an LS request from it waits for
nvme_fc_handle_ls_rqst_work(), the work item rejects the request and
gives the LLDD a response that was never set up. With nvme-fcloop:

  BUG: KASAN: null-ptr-deref in fcloop_t2h_xmt_ls_rsp+0xff/0x310 [nvme_fcloop]
  Read of size 24 at addr 0000000000000000 by task kworker/5:1/89
  Workqueue: events nvme_fc_handle_ls_rqst_work
  Call Trace:
   __asan_memcpy+0x29/0x70
   fcloop_t2h_xmt_ls_rsp+0xff/0x310 [nvme_fcloop]
   nvme_fc_xmt_ls_rsp+0x180/0x210
   nvme_fc_handle_ls_rqst_work+0xa5c/0x1860
  [...]
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:0x0
  Call Trace:
   fcloop_t2h_xmt_ls_rsp+0x123/0x310 [nvme_fcloop]
   nvme_fc_xmt_ls_rsp+0x180/0x210
   nvme_fc_handle_ls_rqst_work+0xa5c/0x1860

rspbuf, rspdma, done and nvme_fc_private of struct nvmefc_ls_rsp are
set in nvme_fc_handle_ls_rqst(), which the work item calls only for a
remote port that is online. For any other port it formats the reject
itself and calls ->xmt_ls_rsp() with whatever the LLDD had in the
structure. nvme-fcloop copies the response from rspbuf and calls done,
as above. lpfc and qla2xxx normally refuse to send to such a port, but
use rspdma and done if they do send.

nvme-fc-driver.h says that the transport sets all of the structure for
->xmt_ls_rsp(), and that it makes this call for an unregistered port too,
so that the LLDD can call done. Commit dd677d059838 ("nvmet-fcloop: Check
remoteport port_state before calling done callback") made nvme-fcloop
return an error for such a port, but only when its target port is gone
as well.

Set the response up in nvme_fc_rcv_ls_req(), before the request is put
on the list, so that it is valid whichever way the request is answered.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 14fd1e98afaf ("nvme-fc: Add Disconnect Association Rcv support")
Cc: stable@vger.kernel.org # 5.10.x: 0164d1350a65: nvme-fc: do not reference lsrsp after failure
Cc: stable@vger.kernel.org # 5.10.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index c634172d931f5..0f828626fc739 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1589,13 +1589,6 @@ nvme_fc_handle_ls_rqst(struct nvmefc_ls_rcv_op *lsop)
 	struct fcnvme_ls_rqst_w0 *w0 = &lsop->rqstbuf->w0;
 	bool ret = true;
 
-	lsop->lsrsp->nvme_fc_private = lsop;
-	lsop->lsrsp->rspbuf = lsop->rspbuf;
-	lsop->lsrsp->rspdma = lsop->rspdma;
-	lsop->lsrsp->done = nvme_fc_xmt_ls_rsp_done;
-	/* Be preventative. handlers will later set to valid length */
-	lsop->lsrsp->rsplen = 0;
-
 	/*
 	 * handlers:
 	 *   parse request input, execute the request, and format the
@@ -1758,6 +1751,13 @@ nvme_fc_rcv_ls_req(struct nvme_fc_remote_port *portptr,
 	lsop->rport = rport;
 	lsop->lsrsp = lsrsp;
 
+	lsrsp->nvme_fc_private = lsop;
+	lsrsp->rspbuf = lsop->rspbuf;
+	lsrsp->rspdma = lsop->rspdma;
+	lsrsp->done = nvme_fc_xmt_ls_rsp_done;
+	/* Be preventative. handlers will later set to valid length */
+	lsrsp->rsplen = 0;
+
 	memcpy(lsop->rqstbuf, lsreqbuf, lsreqbuf_len);
 	lsop->rqstdatalen = lsreqbuf_len;
 
-- 
2.53.0


