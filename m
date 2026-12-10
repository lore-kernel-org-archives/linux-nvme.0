Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1D1606A32D
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 19:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ztZmyM2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+RPT3RN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pIEiA+JeZf7aAhmgRPeujPyL8+W9/d4jJD0Gcqd9of0=; b=0ztZmyM2Tf5vC5
	da+6pwYtKrLHUt13TqNE4jv0DuJHcNpJPCxY7i+w3bCDigoosmVutPd6/oZWgvuRFHNJHfR6J9fW5
	Ye4D9+wrfBbYsz0iMP03GuH5By+dm7JxiWiOuCgy/Bzyt/e3/04tGmYxyw5Um0FSNuZQ6oeBTYTnw
	sUbt/vEDy08FCh1gvFexPdNkXa/awK11Zz3cka74gITVOfWfFR5vCAZyIaxcm/2Zy+ax9TtZPfoKR
	W8vgkK0JBOaktdP4yYFLbBw3bhyKo7GNljZbIGZ9JvyxmLKlwEZKO9B+wt0lJ6UnB8vPypZE86DxS
	uFEaCZarvB6obzJ0bEHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk33-0000000GR0i-2JDf;
	Thu, 10 Dec 2026 19:43:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbk32-0000000GR00-1owv
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 19:43:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CBF145C36;
	Thu, 10 Dec 2026 19:43:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E661F00A07;
	Thu, 10 Dec 2026 19:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931804;
	bh=pIEiA+JeZf7aAhmgRPeujPyL8+W9/d4jJD0Gcqd9of0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=P+RPT3RNoyOvXesH+O1U4O0V85ICqm55prl5WeD/Sn+TfaywXlnCJx4MF5rtSoF4F
	 eowOV52VAKKZXw7UsyQnAdTLR4coS8qc7b78Af9Fu3jZXwC9iShDRY1C3VhdVNxacW
	 EXzUQ+aivA90rfr92hvAb5pxnXsY1Y1b6/qbO4mkmHoJZc7hx/+Q2yAm9QWleWZdgZ
	 KGOsYhcUY+SriCNpicO4fZQi5KJ6h7SgZG4c8tiuZyBB5Dl+759V9gQIUziYjuaFBm
	 CfxIsFRiXnQYNPf0xzgWGKJLj2Md05cJNOFGWJfifPu32oeXHOLdHXelg0qpgqLXhw
	 dfloxgiGGsl2w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 5EBD1780043;
	Thu, 10 Dec 2026 14:43:23 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:23 -0500
X-ME-Sender: <xms:2wAba7_39hZAJPtTk-t6vHNAEzv5ztZXU_fL3-hfco2LbKO7DfJG4g>
    <xme:2wAbayjqX4tdtUwvIWc1jwloD0dQzITkYCPhpUJKv_JeHU-_xPNQlyZ2jVpCCKIGW
    XPSv8TRYvvr0p5CC4qKd-oxbeftxAw__qyTvkdztE0IT8yWjCDaja4R>
X-ME-Proxy-Cause: dmFkZTGetjftcX4dPB7QtgvqCD6GhJ581dDerFL1/Ln3yY2yiWxEkT0nQ0PdWQNdZuex3r
    4pcX0stWVcLYOuaMamGCNDNvIdTBkwS6Ja+etpfRzDbo5ZLMklHjoPcIG988X+T+8xZd9H
    gMhODrn3cxfgSTlRCzlq1/hwqRbcVB1EvbSdnV3VThyPbHKOHXPERKIvzax7gBDqbQiIfr
    hQBKVHN9Gxd2AeOiL6C2VLjAtKA2KddRpNq7zfmusliA09ECh9oxJIhAde8GhSlvqL8dvd
    cvF3qd5YntD+74Fr6Q8IYqdnw13XMeR4pMiqg5Y0nr5wjMuAYM+u+qs3mdX3FCLx2KzTLn
    nbYWZrV/WSoDwmyj5z6FUWlT6EOMvQ4V/m2sid4L5WpJePH6AMwzT3bT83Zk8kSnl0+DXR
    DpSouusB41Z+SuRGG0bpTx9Hu6zWMU33OSAlTy3vdgu2Fm+aFWrroGarcNX2y2KR4yOqhI
    gM6suIhxYfJquziJTYgCh3kmnWii1ZFQ/sYtO+ZMwDlx5zlL/HfaSHFQoXV1+LHrfEz5lC
    hLJLhbM72XsmXxdBTzh7mvgmeds3QLepv2OE69+8apDAwBxwMKXMuouTEM5M4Rjdsr80iq
    2K7h9lqxTQ2QvQAkgHMpD7F5jwO8QoaqPiZhfm8EGtcU2X3zrMHQjs/8WvRA
X-ME-Proxy: <xmx:2wAba-PXHa7w2msUyqRw5kzk6231gxKqX0HZr3wqkm6Sv0WYr9tAow>
    <xmx:2wAba9aTkONBv6eXMlASwJaN0jwkaoJ8jHDM-s6OJX3DMBi3wdIIUw>
    <xmx:2wAba18ysG_eVCqHYRXnkfsJJbxkSV-43XGSGOGDVhlUhRliNALVnA>
    <xmx:2wAba2SzpiQWE2U1kOVIeIKiKAU3ApDTDdCgQNcSw9BWNoDMsDML_g>
    <xmx:2wAba3dy_OvNQTbg1vNPEyjHsTy3t-VSyzvO70V0PuW7VQzqhDr8tiW0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 142DFF60088; Thu, 10 Dec 2026 14:43:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AjZGq0g2lqTs
Date: Thu, 10 Dec 2026 14:43:02 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-2-mason@kernel.org>
In-Reply-To: <20261210192717.31744-1-mason@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme-tcp corrupts data on disk when writing a page that has reached the
folio refcount limit.

TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
not the data:

    nvme_tcp_try_send()
      nvme_tcp_try_send_cmd_pdu()   /* sends the header */
      nvme_tcp_try_send_data()
        tcp_sendmsg()
          skb_splice_from_iter()    /* -EFAULT */
      nvme_tcp_fail_request()

The controller then treats the next PDU as the data.

The fix used here is to let TCP copy the data if it can't splice it.

Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac..0d5b75b992bce 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1235,6 +1235,7 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
 	struct nvme_tcp_queue *queue = req->queue;
 	int req_data_len = req->data_len;
 	u32 h2cdata_left = req->h2cdata_left;
+	bool copy = false;
 
 	while (true) {
 		struct bio_vec bvec;
@@ -1253,12 +1254,17 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
 		else
 			msg.msg_flags |= MSG_MORE;
 
-		if (!sendpages_ok(page, len, offset))
+		if (copy || !sendpages_ok(page, len, offset))
 			msg.msg_flags &= ~MSG_SPLICE_PAGES;
 
 		bvec_set_page(&bvec, page, len, offset);
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
 		ret = sock_sendmsg(queue->sock, &msg);
+		if (unlikely(ret == -EFAULT && !copy)) {
+			/* TCP can't take a page reference, so copy the data */
+			copy = true;
+			continue;
+		}
 		if (ret <= 0)
 			return ret;
 


