Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697ED606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1An7XbW5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbJ2FErr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0902HRc3oBKnHd8Ky7WPKaqGRNedfphhbp5/51nx+G8=; b=1An7XbW5TC+7ET
	NKToInNwTPUy04zRQ0hhuJofJaIqTsSSwNwROOZdroUiOxT6rj80O8qiR8DJkDuvsNKh5LyI6kPC7
	4kcYor9uNOMEv5dipT/WdL0T+NH+LJ+6LV/5BdmOKdeCWbvC76IHJ+wEBCx00gGt5ejkzSgR4BIJk
	jRLaNf2TB6S+rM3gZCSKuzWNYIVyMdG9Pw889GWv3uBp1G2PnhFHTOgL7umxEya1ahubaiskdfgvL
	or7KRSPXH9ApccFyL6PhwVFT41q+EIgEuZmIDTrDfXkqIn/cNB+0ttRRlvuil+srdS372PQLlSC2V
	ZoUsiyBpGIA57rEJq6MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmhe-0000000C33F-0XMf;
	Wed, 02 Dec 2026 15:57:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmhc-0000000C32O-1Z8U
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:57:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE8B06187F;
	Wed,  2 Dec 2026 15:57:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227023;
	b=va3Om66OOa9e95R21WQZTbRkobAKW3+Cjqk8gLiA8MOK7k3+GOZjFZjlhuSpaFWJAprU
	 UkvCPHb8L05iy+aXwK+XHE8FCZv+tGVUs9h7scnEyfxtwBQeGxc8dknG41iXjj3CrtTST
	 ls0vsyP98Ig1fKfoPGTOj8Yxt0V5K5I8f8TI9bpxwAz8QK9z11aCUd537ZnWTWkuMxDXA
	 TJTEcMtxevnwZhEbE1PkRbXTVz7v09HvBoaLW63uEJfgULb8Wxq4lIkrFXFf28K8yojAb
	 aZBW5MdfHLzYQWQTpqHq9Gc5eVdYPlnVkd+yCJrl/Q51lto9yBp230v3X2YfmjbK4xA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0902HRc3oBKnHd8Ky7WPKaqGRNedfphhbp5/51nx+G8=;
	b=G5KaR6cb0C1EkkIA4De81qIuLy0I7ICumoBd7uVZMe+kVHyEzLRE5C6ScYqROSVqbBRn
	 yi6AskyT5Dfdyb4JvtaCZctO+1VsSe3g9z4mkScvjzhEBDgXGabIfKDRTvB4Nr6RSnP5z
	 yopqVQ312HpbX3LnhXk17gRHy0iFOE759XeYpUzY5dx8ApR/dUUyLttEluvdijK2tKEng
	 2j2F1nVQ3/44mVEtYvr0qqGvGQYCTBFqVA/+yfi8q3PNrQFGKMLqaK7IrgLiJ3PeuPASh
	 UFxHFtl/b8iKj7MXrPV2kIeAA1U/vwTTRwfwK2gTl2draysM5VQHW8vhLU6vkPYgiKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B30B41F000C1;
	Wed,  2 Dec 2026 15:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227023;
	bh=0902HRc3oBKnHd8Ky7WPKaqGRNedfphhbp5/51nx+G8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gbJ2FErrSVBjCuWPztfyIBeSVCXQ6Rc3CH/4IlPfMbfRi/j2v6QKIv32Dw4jIXrvw
	 9o8o9Jwthm257u/Il5hJh9YpMTBxPgroxg/cQHdk6ko4xEEBW9folHq55IeZ4E4Stq
	 GRuMG6Qt+qyilzPYJs6lLfPaMtCzYUDBSjfy+ICYNBrmFxTKW/CK1vxEB1ABGka6ri
	 wxQBjfPBas0QBIH3MzrwBpiYp8fGC+P53yKsZTBirfR4U8XL5lFvA816eISdBuCudd
	 CGh0flJaNyO5OCe/ugaiH7MkAZI7S55lvqg4wV/7CHqkpDSlrpVhxhzOjl9rEX/HPI
	 23gcbdOA/EjUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F40D4F4DF;
	Wed,  2 Dec 2026 15:56:51 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:56:02 -0500
Subject: [PATCH 7.3.y 2/3] nvme-tcp: move the TLS record read loop into a
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-live-stable-7-3-v1-2-a1c81558f118@gmail.com>
References: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
In-Reply-To: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
To: stable@vger.kernel.org
Cc: kbusch@kernel.org, sagi@grimberg.me, hch@lst.de, 
 martin.nvme.dev@gmail.com, hare@kernel.org, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227010; l=3478;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=XLHPzI4NIbGMG7zLMQSRvakPO943AkvYEtXMUuQHNfw=;
 b=L1HoHKBF2H0boLxf83EoiH42uo+L3VXpn4OPrKiYf3KPW3rDlLESYWEtFxMpvXXjIAMEO8ubJ
 wbXQvy1GgtcDdTZ36Ffh6Iy6STpuoaJvki4Av4Tt3rOVVB4+DjM91a7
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

commit 76afef5e29221e68f9a19df767f94b092c31e974 upstream.

Move the read loop out of nvme_tcp_skip_tls_record() into a new
helper, nvme_tcp_drain_tls_record(). The next patch uses the helper
to read TLS records that arrive on a live queue.

No functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 drivers/nvme/host/tcp.c | 60 +++++++++++++++++++++++++++++++------------------
 1 file changed, 38 insertions(+), 22 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 61be80df51ae..2c81f2332050 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1622,31 +1622,16 @@ static int nvme_tcp_recv_tls_alert(struct nvme_tcp_queue *queue,
 }
 
 /*
- * Discard a TLS record that arrived in place of the ICResp. A peer may send
- * a NewSessionTicket as soon as the handshake completes.
+ * Read the rest of a TLS record whose first part was read into @msg.
  *
- * Returns 0 when the record was discarded and the ICResp can be read, or a
- * negative errno if the connection cannot continue.
+ * Returns the bytes read, or a negative errno.
  */
-static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
-				    struct msghdr *msg, u8 ctype, int len)
+static int nvme_tcp_drain_tls_record(struct nvme_tcp_queue *queue,
+				     struct msghdr *msg, int flags)
 {
 	u8 buf[NVME_TCP_TLS_REC_CHUNK];
-	int ret;
+	int ret, drained = 0;
 
-	switch (ctype) {
-	case TLS_RECORD_TYPE_HANDSHAKE:
-		break;
-	case TLS_RECORD_TYPE_ALERT:
-		ret = nvme_tcp_recv_tls_alert(queue, msg, len);
-		return ret ? : -ENOTCONN;
-	default:
-		pr_err("queue %d: unhandled TLS record %u\n",
-		       nvme_tcp_queue_id(queue), ctype);
-		return -ENOTCONN;
-	}
-
-	/* the ICResp is in a later record, drain this one first */
 	while (!(msg->msg_flags & MSG_EOR)) {
 		struct kvec iov = {
 			.iov_base = buf,
@@ -1660,16 +1645,47 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 		};
 
 		ret = kernel_recvmsg(queue->sock, &drain, &iov, 1, sizeof(buf),
-				     0);
+				     flags);
 		if (ret <= 0) {
 			pr_warn("queue %d: failed to drain TLS record: %d\n",
 				nvme_tcp_queue_id(queue), ret);
 			return ret ? : -ECONNRESET;
 		}
+		drained += ret;
 		msg->msg_flags = drain.msg_flags;
 	}
 
-	return 0;
+	return drained;
+}
+
+/*
+ * Discard a TLS record that arrived in place of the ICResp. A peer may send
+ * a NewSessionTicket as soon as the handshake completes.
+ *
+ * Returns 0 when the record was discarded and the ICResp can be read, or a
+ * negative errno if the connection cannot continue.
+ */
+static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
+				    struct msghdr *msg, u8 ctype, int len)
+{
+	int ret;
+
+	switch (ctype) {
+	case TLS_RECORD_TYPE_HANDSHAKE:
+		break;
+	case TLS_RECORD_TYPE_ALERT:
+		ret = nvme_tcp_recv_tls_alert(queue, msg, len);
+		return ret ? : -ENOTCONN;
+	default:
+		pr_err("queue %d: unhandled TLS record %u\n",
+		       nvme_tcp_queue_id(queue), ctype);
+		return -ENOTCONN;
+	}
+
+	/* the ICResp is in a later record, drain this one first */
+	ret = nvme_tcp_drain_tls_record(queue, msg, 0);
+
+	return ret < 0 ? ret : 0;
 }
 
 /*

-- 
2.55.0



