Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB8A606A33B
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 14:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S+dv6Npd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhUdFkOz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wp7QFIyQ8Od06xG5yS+bTtbreD4J+S8I471kTHJpl5U=; b=S+dv6Npdm+5XgG
	q/BLggm8/cFyf3SbXfzUWoQR3YgN+WENjI+efWZJz2E9EfpHmXo+D8QAINJp8Qlk6p8BYYeKbawDS
	2QeINthysXY4w/KYCJxqQPWdTrsrl9OLIQK6jea7D/RNvoUj1L7E5Ftq6R0JtIUx4YOYTSTXkQu1C
	7qJTdyKsDZLHFxFzdOMayYTgjUASMwWHMeQZtYtpG2Q78Lo2UQ1B+kguteLLPvUqcQzO21Be5vs+P
	tUetLQtqxagmY7qDBhP8JK2Pit186b/0FmcSKavb1qe1jhaq6nMqiB8EgIdhAXMJgc2VWE+DqQg9w
	ISc31xf+TIBrNOu6nAqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd75T-00000007paN-2b4V;
	Mon, 14 Dec 2026 14:31:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd75S-00000007pZk-1MgX
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 14:31:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1CB66152E;
	Mon, 14 Dec 2026 14:31:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B0B11F01566;
	Mon, 14 Dec 2026 14:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258693;
	bh=Wp7QFIyQ8Od06xG5yS+bTtbreD4J+S8I471kTHJpl5U=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HhUdFkOzhKFYrdlDgf+chpFPAAueePzydvlU7xpiBRrXD5IkOBNTEC5umwlAvV+Sw
	 6P04+QDyyUICvq92jpeE2IH6/0IMf8eFboDs1zgq6GljiCtidws4XSvM3yF+xW70gH
	 9NDq/Kw4jsMFtK0r6YhRbmfYvpIK1wOTSuFPMsCKoananGqGrQhTaGqKbB1oKPFcxY
	 Dy/KCu+gYBrgDxuwgMWDoclXFRoUcfKhW6vjcfKQ7SYst2iChPUPuIR9S0/g3ym1QG
	 KaJ140Ivx2bhy9fvo/uiLB2DXxrKra1RyLWzPwhKsUD9DviY/mZyAXxKKDs1vXSMVT
	 POjkxF9pAOJqw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id DD3D7780043;
	Mon, 14 Dec 2026 09:31:32 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:31:32 -0500
X-ME-Sender: <xms:xP0faynmksZLGVg43J5sqdEibVj_ThvuExSjuqrSva9z1A2wlpKbYQ>
    <xme:xP0fa0qprx4JJqxQFVh_CiZN28-r80hfJInGbwaz6xb9pP8f4iF9-j8LpYFIrXcLE
    z7PZCEVgu4Yo59JHULoWyYQfmqAVWS95vTBkUK0ca6LJspxvP-8_pPG>
X-ME-Proxy-Cause: dmFkZTFPbYd+Kx5AOPbLin1ONSzNWQuxjzTfcLRRRYJYw4XAEtisrCSvq//oAl/WZMXxM6
    QxuWb3hfUJvXk07yItW4cDzqsPEXru3TTi88Zgk09WZIzVi9HZjaNjYsfng/0LRfa67WeP
    UQvgZatJv/4oIzqNZPUVZrki9NIDbkz6fCD5JBUzn5+K476JWtnAPUXJVA0NlGaP8BjzMK
    jXOmvlAddcz6iaj8M8who+4zDGZ54/meZCZRkDA3LEQY4wsVO+89TRKf2633lNID0oAHXl
    kuJKKgM5ohuZD/jOP+znrSshdKBaGWyxmIPU8GJcqaVjDLdcdnK7TluSdhFlYyUfoDk3II
    lGJLOT7qBsku+OwIw/BvlnskAfd2VP30cKc5Y/isRgL+o9W7qIN6LN+qx4fDYxO7qQFsiw
    t4FKuf1fxEHyWng8SrPHoWSrhzRbWrk+bshzOtBK2cF7wdgi4+RPqb2UzDNYKlfHg2cJEP
    METsoRt/LvWjuEiDHv2BN/EuNyrj1uS3Ujpc2mTALu7IJGDVn1ij5c7CgpRzUiisewvYLf
    5tGJgk6Jq38qqvR6ZTWQOp8lqErPuTTEvVUr7og1J29aO2tMWF5Kh2xWHr9Nosc17P3XV/
    KeGUQnRFYx9qlRAMrvFJzuLb4ifsYlNnlY44QES6DS+/AlH1V3NiTrY5XnUA
X-ME-Proxy: <xmx:xP0fa63tv93MF7XsNX1eU_HuW5mpUbY3m83Dh7wlk_HrDEfcv4_zPA>
    <xmx:xP0fa9hWXw2hBbrlYq8XDHCdZ_c8TUA3DoEspd1rr-AwT7r-ttyJTw>
    <xmx:xP0fazkGxYGHOvKsNgxSfpTp17bFJmSNY-MHJQbsDLjxpixhbU8RIw>
    <xmx:xP0fazbD0uZOnsfBU9KBcnZ8IYU_0fgKqKpXjW9NWCv_k79TTLXCrw>
    <xmx:xP0fa-HajeDPchCKA4HvI2d0xJQuILQPPjwo75CiTh2aeejSxrjOe0zg>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B5CC6F6008B; Mon, 14 Dec 2026 09:31:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ApGF2MyXXhkF
Date: Mon, 14 Dec 2026 09:31:12 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261214113736.31744-3-mason@kernel.org>
In-Reply-To: <20261214113736.31744-1-mason@kernel.org>
References: <20261214113736.31744-1-mason@kernel.org>
Subject: [PATCH v2 2/3] nvme-tcp: don't splice the header of a PDU with data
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

nvme-tcp sends a corrupted PDU header if sending the PDU's data fails.

The header is spliced, so TCP sends it straight from req->pdu. But if
sending the data fails, the request gets reused, which overwrites the
header before TCP has sent it:

    nvme_tcp_try_send()             /* 8 KB write */
      nvme_tcp_try_send_cmd_pdu()   /* TCP references req->pdu */
      nvme_tcp_try_send_data()      /* fails after 4 KB */
      nvme_tcp_fail_request()
    nvme_tcp_queue_rq()             /* reuses the request for a read */
      nvme_tcp_setup_cmd_pdu()      /* overwrites req->pdu */

The controller then parses the write's data as PDUs.

The fix used here is to let TCP copy the header if data follows it.
The data itself is still spliced.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 0d5b75b992bcee..4db4b8040c5270 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1315,6 +1315,13 @@ static int nvme_tcp_try_send_cmd_pdu(struct nvme_tcp_request *req)
 	else
 		msg.msg_flags |= MSG_EOR;
 
+	/*
+	 * If the data can't be sent, another command reuses this memory while
+	 * TCP may still hold the header, so let TCP copy it.
+	 */
+	if (inline_data)
+		msg.msg_flags &= ~MSG_SPLICE_PAGES;
+
 	if (queue->hdr_digest && !req->offset)
 		nvme_tcp_set_hdgst(pdu, sizeof(*pdu));
 
@@ -1353,9 +1360,6 @@ static int nvme_tcp_try_send_data_pdu(struct nvme_tcp_request *req)
 	if (queue->hdr_digest && !req->offset)
 		nvme_tcp_set_hdgst(pdu, sizeof(*pdu));
 
-	if (!req->h2cdata_left)
-		msg.msg_flags |= MSG_SPLICE_PAGES;
-
 	bvec_set_virt(&bvec, (void *)pdu + req->offset, len);
 	iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
 	ret = sock_sendmsg(queue->sock, &msg);


