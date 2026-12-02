Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594FC606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p0rp6mTW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOAPjhsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NjDvzwfgf77rVOiUJS3+n+zvSuB+gCt2I3m2rzwRNDM=; b=p0rp6mTW4TtQWj
	H2R73jVM8DrtzD4C6q1q1D6N9j+2fC6L48lXIhgcPd34UGmg65RPaatAyj/FyBCP9XSAOpdgxx3Tz
	GhXw/6AMAfjP88s/dsfoAwfkKXYU6tneT7QjbZMYBBBIjkid6v5HpCc+NBTDl8rmrXx4v38jyzPlI
	Iomd8P+5WxUtU5wGru4UU6hWIz5uiXahmyo9f/1HIvDsYadOL7kSl8ng3FCqQjtsSYUZYhaDe1R/K
	GIEvK0riZ7YXmQl2yAMp9raCZr92LwnOsEprFnocFSw094IwpOnei3yTt5tgf4gyXIDcIa/mx6HkX
	hd7+fK4q5rkMVhEGQJ6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmi1-0000000C3DW-4BAD;
	Wed, 02 Dec 2026 15:57:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmhz-0000000C3CJ-48iz
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:57:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 771CD4405F;
	Wed,  2 Dec 2026 15:57:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227047;
	b=w28BogLGilv5RyWf5qHnfrnAk4yTm8RC6rCAK/84ZnaxM9lY2bB++6mjd+N+1j9Auy82
	 GYrAPMWaOutdq1d6t33kXGSwt/1chzY/G5l8MI08SeCFlxKGGrVKA0Rc4cQk+8HxQB2kP
	 JJjKEj+y1FJI6ONUIO/aqFdiqy134XSzQNqGxHGuKZl8zDT2hIU19NwAHOKRq77hf9H3p
	 YkwGWzCG/iygCPhx9B2/r6o/y3k2+LR+gjPb1Nl5rnvRk4kvJ2Jksf+Kv+9kRkcub+mG6
	 UQuvarKieHeSqpkhTxYXlZTFnVnvQAAIxpP7wFluEU6gR6lxfw3Q8BEj6qgykFSEhaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NjDvzwfgf77rVOiUJS3+n+zvSuB+gCt2I3m2rzwRNDM=;
	b=2PaH42Re6uTYCTHkrXtPX8cB+3ERO9OQ++xJcObgc2iOnycvanPdLFmIYR8L9ywjwkBD
	 cWNwvZWQlrrQKTdqpqeS9nYIYe2a4MkuJR/ERhbuwfHT5PwyECAdElFoV0ZXpTgGap8X8
	 Mcyye3PYGoCufrl3YfebqVLOEZC2jHNfK6zs+5w/3aQGSDUF0kKakgSZxHLzn1HyiIhhR
	 6hPaDFzcoimhc7rS1uyHBwrfZLEe21YdPo63LMTvwDMO1CoxObr/zhltgDlz7zkhxFXob
	 ONYvijCGWsPU1nfxc8rUGqslNry0Lwf1YYoblbfFc+FK3sakHPi09+SOAtShwoH/hXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2967D1F0089C;
	Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227047;
	bh=NjDvzwfgf77rVOiUJS3+n+zvSuB+gCt2I3m2rzwRNDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hOAPjhsQ6AQ28cVqnNN7pry30Rf9t7zTQOcsyjY7huRWmP4beLwcUolq+FKayFlOK
	 ve+xGUjJALlog1BLYk/NrmWSWT/yyKTHsAs6Z4mmQ8q4QyL6hNxWdIT6uVUzQTdq5k
	 0udHh7OXSM3vt6yQrSLAaLuQhWm5aGeAh3zl8I/TuyzfYx3Cudgix8XREf2rStfuGh
	 4yDlZoDHCFdkz8SrOSU5TrIZrc7qNOOaovO3BFlvjWAkRset0xkWy5gWZL0jsXlgND
	 d1geZTozp2DvYsNlEoaki8NwohOwPFhjTxsAXuKUZXmKRJ/iP3O8cSm8iL/wL+PlyK
	 bE8uFv8YoWKDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE81E4F4EB;
	Wed,  2 Dec 2026 15:57:15 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:57:14 -0500
Subject: [PATCH 6.18.y 1/3] nvme-tcp: use an aligned buffer for the TLS
 record type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-live-stable-6-18-v1-1-95135e33ab0d@gmail.com>
References: <20261202-live-stable-6-18-v1-0-95135e33ab0d@gmail.com>
In-Reply-To: <20261202-live-stable-6-18-v1-0-95135e33ab0d@gmail.com>
To: stable@vger.kernel.org
Cc: martin.nvme.dev@gmail.com, hch@lst.de, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk, hare@kernel.org, kbusch@kernel.org, sagi@grimberg.me
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227035; l=3236;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=Z9g2rJ2kbbYSAcxrsaLJYMHSNDgfs4k40gQBzhcsKNw=;
 b=mXC/t2GWcgCAs5zUEjzo+VRZ+Taeg7hQd4aCdW5KT3GdO4zLlcwVPF6rkj3k0YFGT6wcNFjgT
 CAJk7VrZntbDd4KPF1zjk9OvrU1kg9hvV9YcccdeNbXkwra4IVpFXeD
X-Developer-Key: i=martin.nvme.dev@gmail.com; a=ed25519;
 pk=4K+XXetGK35w2LzRRddd/bbHawZU222BN+YZRuSpN+k=
X-Endpoint-Received: by B4 Relay for martin.nvme.dev@gmail.com/20261014
 with auth_id=1176
X-Original-From: Martin Belanger <martin.nvme.dev@gmail.com>
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: martin.nvme.dev@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Belanger <martin.belanger@dell.com>

commit 1193566c35ead643e954ff8356bb54b1cd78378a upstream.

The buffers that receive the TLS record type are char arrays.
put_cmsg() and tls_get_record_type() access them as struct cmsghdr,
which needs a stricter alignment than a char array has.

Use a union with struct cmsghdr, sized with CMSG_SPACE(), as
svc_tcp_recv_cmsg() and xs_tls_read_record() in sunrpc do.

Fixes: 2837966ab2a8 ("nvme-tcp: control message handling for recvmsg()")
Cc: stable@vger.kernel.org
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ Martin: resolved a context conflict next to nvme_tcp_cpu_queues ]
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 drivers/nvme/host/tcp.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index e25cc8e55cf4..9eb62974af6c 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -75,6 +75,12 @@ MODULE_PARM_DESC(tls_handshake_timeout,
 /* TLS records read while waiting for the ICResp, the ICResp included */
 #define NVME_TCP_ICRESP_MAX_RECORDS 8
 
+/* control message buffer for the TLS record type */
+union nvme_tcp_tls_cmsg {
+	struct cmsghdr	cmsg;
+	u8		buf[CMSG_SPACE(sizeof(u8))];
+};
+
 static atomic_t nvme_tcp_cpu_queues[NR_CPUS];
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
@@ -1638,11 +1644,11 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 			.iov_base = buf,
 			.iov_len = sizeof(buf),
 		};
-		char cbuf[CMSG_LEN(sizeof(char))] = {};
+		union nvme_tcp_tls_cmsg u = {};
 		/* kTLS fails a control record read without a cmsg buffer */
 		struct msghdr drain = {
-			.msg_control = cbuf,
-			.msg_controllen = sizeof(cbuf),
+			.msg_control = &u,
+			.msg_controllen = sizeof(u),
 		};
 
 		ret = kernel_recvmsg(queue->sock, &drain, &iov, 1, sizeof(buf),
@@ -1667,7 +1673,7 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 				struct nvme_tcp_icresp_pdu *icresp)
 {
-	char cbuf[CMSG_LEN(sizeof(char))];
+	union nvme_tcp_tls_cmsg u;
 	struct msghdr msg;
 	struct kvec iov;
 	u8 ctype;
@@ -1675,12 +1681,12 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 
 	for (i = 0; i < NVME_TCP_ICRESP_MAX_RECORDS; i++) {
 		memset(&msg, 0, sizeof(msg));
-		memset(cbuf, 0, sizeof(cbuf));
+		memset(&u, 0, sizeof(u));
 		iov.iov_base = icresp;
 		iov.iov_len = sizeof(*icresp);
 		if (nvme_tcp_queue_tls(queue)) {
-			msg.msg_control = cbuf;
-			msg.msg_controllen = sizeof(cbuf);
+			msg.msg_control = &u;
+			msg.msg_controllen = sizeof(u);
 		}
 		msg.msg_flags = MSG_WAITALL;
 		ret = kernel_recvmsg(queue->sock, &msg, &iov, 1,
@@ -1688,8 +1694,7 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 		if (ret <= 0 || !nvme_tcp_queue_tls(queue))
 			return ret;
 
-		ctype = tls_get_record_type(queue->sock->sk,
-					    (struct cmsghdr *)cbuf);
+		ctype = tls_get_record_type(queue->sock->sk, &u.cmsg);
 		if (ctype == TLS_RECORD_TYPE_DATA)
 			return ret;
 

-- 
2.55.0



