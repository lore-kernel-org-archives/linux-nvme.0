Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D981606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xi+ehKu3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0Q/jPWu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qG03ag923LmqC5vuMUBj4NSsGpk/YhtpWNVX7684k4I=; b=Xi+ehKu3L/3s7t
	HAl2f7/Azk2N2M1PiKJkZPSB/V6SQkMLJAMJyFzyKsv+1c+jC2A5FYuDbu2EMQkviTOhi4sTkLOxC
	hGg80qNXf6D+DbduKLBCRONOXpQwSJEUQKtQtauXN4xlSp/cqF2pVpcGuKeFHgLv4IOLVkd1dbSbQ
	aA9TmlxKPbPqNPBvrLavLPe68fybMGkcwlHBE1LYQj+oYLYQ6ZiRAcMfRZxdba6xfeRQB/CoeNKEi
	SZjXfJhp4hQcV81QNttV7YsQobzDWKXsJ24FeHYuGKwHZkkT024x+w/UgbngxyS1yG+OSkSNHVCVn
	mMvT3HSmjuLH7kgIwHXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmiK-0000000C3UZ-0olL;
	Wed, 02 Dec 2026 15:57:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmiF-0000000C3Po-272U
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 15:57:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4243B43246;
	Wed,  2 Dec 2026 15:57:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796227062;
	b=wosiTr1AqREiIZP1tXX1Tanz/8+bAOOtfTD/OhOedKQfY5DRt22OYyGOrfcIgHAexf8b
	 c/jneyPYUFT4dt1Rfnw/ZY7LQeJC1NU/m9vdfFm8K0uppCBoogNRSUhiFdv9BSzD75qkj
	 GIAN76+OLcMzPcL7S7c2I0dtYyLTRUkvQF2WPSO2vOnRG1nUsXkLiXiTAhLMsZV+VQ5f+
	 HrPjkplXRbDXtxTV8DFpp9m0YV4YJN12M1i1fvZn9e4YhK6RPHYDkOvAa0YPFfsj1VkG3
	 j4aLXU8sHsi+gWEKl23L9EX52pixppNtIeoDAV7fLjHVLo4htbmBP2Wo9fy7kiKhfXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227062;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qG03ag923LmqC5vuMUBj4NSsGpk/YhtpWNVX7684k4I=;
	b=EZlRInskrzQe6Vbd4RboAah8K0L0wWx+U9CjfNaJkY7yqh8S8a8mO7D2n/X7WFDkh3wj
	 VPi5CV/pChUzxDaoqkcD18bKdg1OYjDww3XDCzlRg5dtkVLAeK9lpb0+5FEGEnVoDngPl
	 xYVvlSG4zCUqXANtcwbod40bBx8v2fiu+jAmdS8CAGi1snro80D4sZ6Yu9pNIRpGYY+00
	 WCNfqx43J6cFjIOvk1bPY2ataIXhx+MYryiM7sTWUc8pkrKtujtXwS9hWEGUMIJr/dCiC
	 +j2BZiNQN1yOpEdk4m7oIl6pLj35TkLVezFc5imoOT+7kxwqAqrqcPBBZEJUPbmOJYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2053A1F00899;
	Wed,  2 Dec 2026 15:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227062;
	bh=qG03ag923LmqC5vuMUBj4NSsGpk/YhtpWNVX7684k4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a0Q/jPWuZIOXlIPyO4nWBs1uIJAQBXPGkU8Tn/l+PMtfXW4gkPngDvfeJiTtWNzH3
	 szfsSi7QGzPCBt2Pj1etVsTuKecbBF2R3W58Hb7XXqwkpzjq09+RJOdEvRFfcz60z9
	 sZo7tCqGBsQuWJmGXcNbPQAQxCtkaYuoKdMpYUcM58XjYkZPCI+VKd1uRAL3PEoxVT
	 f4IHFO0yABw6KAD1zxi0xLhSFWef/OtEQ99y1MuajQMKGTNarGH4/BRsoLAP/GyPP/
	 9oeKpNEEX3TxnSaA80NOqfXb4ZCIr/j5/vr7awXrFTWWEoJU87abkAdWOz5KVIG4Mm
	 iYftaL+xRiuGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A281F4F4F7;
	Wed,  2 Dec 2026 15:57:30 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 10:57:29 -0500
Subject: [PATCH 6.12.y 1/3] nvme-tcp: use an aligned buffer for the TLS
 record type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-live-stable-6-12-v1-1-588eb088119f@gmail.com>
References: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
In-Reply-To: <20261202-live-stable-6-12-v1-0-588eb088119f@gmail.com>
To: stable@vger.kernel.org
Cc: hare@kernel.org, martin.nvme.dev@gmail.com, sagi@grimberg.me, 
 axboe@kernel.dk, kbusch@kernel.org, linux-nvme@lists.infradead.org, 
 hch@lst.de
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796227050; l=3236;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=+1RFePX33Gg/3k4/7pwRVB+fCfmzkZWSUi/QaQlNzlM=;
 b=IpdEh8UFC4x81tKNgHL9tu2rKNhwHFZXeK7rp4sk5jIBvD8CYVHc4/0FMh+7YujGD+6cKvuOf
 MMpty/MRWgDBH0ePdvJ6kmDJvnGF4mlDASvB5AkwsZoOhs1YHTPxoK2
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
index 5c051f5644cc..a2e71d7164d7 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -76,6 +76,12 @@ MODULE_PARM_DESC(tls_handshake_timeout,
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
@@ -1672,11 +1678,11 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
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
@@ -1701,7 +1707,7 @@ static int nvme_tcp_skip_tls_record(struct nvme_tcp_queue *queue,
 static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 				struct nvme_tcp_icresp_pdu *icresp)
 {
-	char cbuf[CMSG_LEN(sizeof(char))];
+	union nvme_tcp_tls_cmsg u;
 	struct msghdr msg;
 	struct kvec iov;
 	u8 ctype;
@@ -1709,12 +1715,12 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 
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
@@ -1722,8 +1728,7 @@ static int nvme_tcp_recv_icresp(struct nvme_tcp_queue *queue,
 		if (ret <= 0 || !nvme_tcp_queue_tls(queue))
 			return ret;
 
-		ctype = tls_get_record_type(queue->sock->sk,
-					    (struct cmsghdr *)cbuf);
+		ctype = tls_get_record_type(queue->sock->sk, &u.cmsg);
 		if (ctype == TLS_RECORD_TYPE_DATA)
 			return ret;
 

-- 
2.55.0



