Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07951606A32D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 14:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rhstxfdP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fECZ4Q2H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JIwxR26KaBrMyGyfSyttdfcXZekEnVsA7njz4FGBAQ4=; b=rhstxfdPqc3Cz7
	8M68ayQFj3bRRNfBmpj2s0rCzKI8CSHw9ZNqgCbKe2Ca2TGxdjYDcC59UqnAF3DRrs16BZWH+3KFH
	TtmJMVPhqwvxsmuVdCpqnK027JNvGFOihlLbf+jW/U7H+/Iwd8JRaNHt3CgtTV/v68rou4uASXBdh
	cQvpTCz5UUXSjTXbjoPRB8vsfqCXM328RdPsE+q5dYzptgTudiCGD0O1AgieSWPalKeVcWq/Jzuml
	1QIiEQZ5gJK2nucVoHBrbi7JPEoKhJuszWiGCSxMrXWKgqhsfc3/a0M4VlAXRCCdDB0bh5/tzZk2U
	hN7jczI12MMr4OtA22Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd75Q-00000007pYn-1RG9;
	Mon, 14 Dec 2026 14:31:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd75O-00000007pXx-2lRk
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 14:31:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 54DC4447A3
	for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 14:31:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13FDF1F01565;
	Mon, 14 Dec 2026 14:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258690;
	bh=JIwxR26KaBrMyGyfSyttdfcXZekEnVsA7njz4FGBAQ4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fECZ4Q2HMFC+kNyXdfigpQIBPyFi8Ax83TrnNYxFlGWtXsM/LxQW6RZqLmBfBq6X6
	 EI7fbl0fYV46cCGIwIsuI9uPAJJqh46iqJPo1cKJ0XJDihf3rK0uRN8Uh1ZUaEstGe
	 wpstDJAbgP8Mcm/PXZmemlDWcGzZkMrQUcceEBooA1GKPd0d0pjiBA9ve3l2mHHf6P
	 Kros3Tc34fMLZO28gf1ToLI5o5eM7RHjrZWxRQTt+nUVQ9bG2oFM6atd+JoBriNgo8
	 AiVQN9+rTyLFBxcdeQP10+90l4hkI0C/6LKv3qPYchvUUoAgjLZs/tWeW86/m99m2D
	 3YyR8wc2Ul3FQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A21B4780043;
	Mon, 14 Dec 2026 09:31:29 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:31:29 -0500
X-ME-Sender: <xms:wf0fa_2vES3u8HP-i543bzMWS5SMQV7IZ2yDrNwmWlNE9I6upz-3lw>
    <xme:wf0fa44QcJONT44sxIiwrA4HN2gA_DAVYYliW-B9xppOsWyo8iDi4A0f39EaPPjbq
    SpBPo7y3IVKEijc7SrZqbdjTnfqkWWLQlwkyWMDnQi2tNrBIXWRAOj4>
X-ME-Proxy-Cause: dmFkZTEm7l78P6cX8s7pTE7FBNYKxPHTnQyv1LWxFMHqVIXO+hTCf2kHfO9nmhpS4dHxtH
    lBhdotBmM7kEfuS1ivWAtc2TRiEOfHyAWEeL4BHtT31y5A64JGBTvVRsBpISOKqowrPzk5
    8QBYuxn/ByVCefctmm/tJS3uucGgDeE+6uXZAhFJSujQs2MqZH582tU/apwIvoF1j6Aq4x
    RiS/Uia9DTo2pldfYjw1F1/XrV0Atp+arl22Y+BBkx/fEhI+SptcaBp7ovyGM//CKtVZUc
    d2ZAB0mKlBk+ymtM3f1SeTkqb6eEn12g6LIt57Gm+b8aIE3DGpjhQNCCpu5+uobvhygAn+
    WchPunzsRG1pV10Y2p1mTd3la0guJFZKOsmAOfkJmNArGH45XpXG37qpOmb/2BpDGcTSxX
    oaXZkWAlmhv2BZw3kGBLJrTMZ/j/vsieT9hYFQZetSE9WW1+Gpjw83hXkGPTumE26TC3s2
    L832D68UTCfLUEgakf9zgUsNnSLDoEfhbgomePMmvU1lrQR/V6fxuTaYSGqjDpX8y6+jPC
    vXklV6lxpnlXlKL5Hl78ygKUG8xjKNpnuPNJFXozLonwCeJi9bbf9nkZW9GnUi6ytd/xsh
    sJBij0LdAO3xbdtc2WmfQZQNqgK9qywM4LxThfSsFHUjseVmJ9I5eVT6ZPUA
X-ME-Proxy: <xmx:wf0fa0E2S502aVn2S2CDmLiV_EfaBba8OJUT1a9KSWX-TqSUEbF7AQ>
    <xmx:wf0fa9w1Uv9IOkwhMw6bEFNPyIT30w-KUpDcCHHgo5_Oh4yfuQZtyw>
    <xmx:wf0fa-2SO8qQTSw8vpTGynAdA87NYzNE4eib03Q_vLVALfNHZA1igA>
    <xmx:wf0fa9pjphGsQohbh2Zr-I1N04UhbfQdszt8sUVuknTIYCzqj_GcmA>
    <xmx:wf0fa7WYLI72yuZhM5VYM9BugX9pJCocfnAJ0rGQqvmfzvjUGSRhVTGQ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 79B5EF6008B; Mon, 14 Dec 2026 09:31:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ApGF2MyXXhkF
Date: Mon, 14 Dec 2026 09:31:09 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261214113736.31744-2-mason@kernel.org>
In-Reply-To: <20261214113736.31744-1-mason@kernel.org>
References: <20261214113736.31744-1-mason@kernel.org>
Subject: [PATCH v2 1/3] nvme-tcp: copy data if splicing it fails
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac8..0d5b75b992bcee 100644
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
 


