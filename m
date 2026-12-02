Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D75D606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uvrS9LPd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4WjUQbK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eFozU3+7A5vYtznpKvRFtIDWhAegJlQsAFIdzlRGNvU=; b=uvrS9LPd8zXw1w
	Q50Z6QC9n4UBxvTeiTxVc2bwWs/GAtGD0k+nJcqg8+RdlyxrAgk2PjM8NJ9TSaj0568rpb0jIMEjw
	TKgBPlv0huqAcA/aEhtR9WoT8FSLgbb3eaKDM2Purlfle885moJTwGw8Q44EBe2p30VOUBhD/jpnv
	Sjz6knFvwtznwR0Axz7LMoZqv/Rgk8Xz9QP9lf+spJr8Zs/3JZb/Xn9kpVWpLhgcbFcrETPEvyygR
	sXIVIiSdTfOfM5eM2Li+w56IbPNyk2IYItfWw8g1L0R3KtORO9GFRjb7/PAGYW+KMIq7Eg5HRb62H
	8VvM3DNjdZ1iVdfPqeJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmi4-0000000C3FR-15FU;
	Wed, 02 Dec 2026 15:57:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmi0-0000000C3Cm-1J7d
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:57:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 17BFD41E78;
	Wed,  2 Dec 2026 15:57:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227047;
	b=u0VaHMhjXXChjp+vagdpEhizpSflTJOQjWvCYbdbDtrPmRqUgNBX7i6VppvKjfB0L+39
	 +V/DIII7i54+qCCTt8K1BG+TU11fWRqHDPTIDjt6BjOdXHIWCFVp+PabXXtsOr8sxCcwT
	 G067uKtmt8fHmmbMJbkkGwb2I7o8lcNEg80FSHASMSLwUvHtyQx6WK6DzEGfynhOzyxfK
	 tEmK9bevbFz0VYxSESqQuKPQMTLuvVhVHZtcd3zto8p73eL82wA6Xkjkbv/KHI+ADiHGP
	 kQ4sw51xulxCpqoa6D0YsLAHLX9NymKfWtNTkCk/c/3ocSjhWA+GapTA8U8k+tHlJ2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eFozU3+7A5vYtznpKvRFtIDWhAegJlQsAFIdzlRGNvU=;
	b=fc06YSTsaPEVBSh+Xhoe4dMH/mUuTNmj4Jc9lXByLfztLYYt6CZOCJkkXPXZYR9HVNUo
	 hD0Z1gR1KkwMOjgLKN7iJ6A19fkXRdPUlCn0+mYJWnBg9p0ls+PVfAospbyItSyCRDLXH
	 tIfZNqviEr2twlTJwUbmJDsE1NIAwe7aJ70Y+neCLz7IjoxKP3QZbUnFUctFYh48j76Wi
	 W4o8DF7sArzFZU84JU/XgMB4ujBQUI7UZ+kcSHxcsb5Ryx3O4IP9xR8weG3O84GAcdtFP
	 AKj/U6l1Fq1AWjJ2v9zcGIsT7IYgOcFDuEA1EzaY8nSrXPIgageIIAkT/ZUoCOXuJPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 535681F0089F;
	Wed,  2 Dec 2026 15:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227047;
	bh=eFozU3+7A5vYtznpKvRFtIDWhAegJlQsAFIdzlRGNvU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C4WjUQbKfVSbuyihgt+EADukbGq2U/4GKoMLXcArPoJ01O4m/vPvCJAlaRK1mydMa
	 OPLBmhc8NVmiH1PnARhd3JhtzVu9UwGvgAqskfUKSvaNXVZS4MOJ35SOqnT6RSzB5Z
	 NiAECIG7hC6KkNEgLLWyFUhWXX3puhXYnmje48+/NgZI0Iu0kBNIp4NQIba4TR9fgM
	 OOObOvCgpMChVc3oQ8o8gI9Xc1Ch9nLo3Kn2F5+2d8LC1BnzEbsjAWdKKoUEpZg8fD
	 QMnqPnCHJUp3oSZux0vc/BXRp7GTb6pYZzl62c1hY8WcglKSvJ5ncsbla4NTymE6/n
	 iqmrOrjmCVUPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D89B34F4E7;
	Wed,  2 Dec 2026 15:57:15 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:57:15 -0500
Subject: [PATCH 6.18.y 2/3] nvme-tcp: move the TLS record read loop into a
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-live-stable-6-18-v1-2-95135e33ab0d@gmail.com>
References: <20261202-live-stable-6-18-v1-0-95135e33ab0d@gmail.com>
In-Reply-To: <20261202-live-stable-6-18-v1-0-95135e33ab0d@gmail.com>
To: stable@vger.kernel.org
Cc: martin.nvme.dev@gmail.com, hch@lst.de, linux-nvme@lists.infradead.org, 
 axboe@kernel.dk, hare@kernel.org, kbusch@kernel.org, sagi@grimberg.me
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227035; l=3478;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=b0x3M0Xk2XVoPlj2kF3jnQvurqSrnlEY7dvRwgHpQsc=;
 b=c7ufBVbawFoW3anrsJZfmug2redEnNOqGQnlVC9mz4BFTprCSOePZUpB3/HOMLMZMrOrCkgT6
 9uP+/MnNww6BkurB4vIbXTwRZE+akvA28VTunbMZvbinW6fY/LJmpq0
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
index 9eb62974af6c..8b5290d518a6 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1614,31 +1614,16 @@ static int nvme_tcp_recv_tls_alert(struct nvme_tcp_queue *queue,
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
@@ -1652,16 +1637,47 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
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



