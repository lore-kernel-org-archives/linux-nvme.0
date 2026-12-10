Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D664B606A338
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 19:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TLl6RWoe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOQ53sVe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S421W4rhEEMg9fl5N602FOAhYWJ1qEfwTK7scOYX0q0=; b=TLl6RWoe4pQpak
	D2Nfh7ubjsICm6n8hU42FJQtsLq2Bw9y8AkesZoUGtQDbSk12Rhr70JWd+N1pkZGtty/EQGJpul1W
	2rtu3aiROpOadn35Nu0ofeYGFShNL5i68/3ipjceRKxNS3qkiYkty3SDpaMqCtjZC6iajM5AZTM+O
	/GcLdxwrsVXhShqLRY2VZn9uSislfYi8zfBJAYPMgvvnPxRR6TtHWYD+mw2ou+Ddupqqmpu08C6SJ
	9KuGmWG07A4McEwC5+WMb5ZNbc+0PTU4q56qnEpLvldz8a1xUIdixduSDpQm6C4f3b/w4dlosCAT/
	QtWjhAWHtyvM1rw/X2bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjYE-0000000GN97-297y;
	Thu, 10 Dec 2026 19:11:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjYD-0000000GN86-0Ng7
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 19:11:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2EA1861106;
	Thu, 10 Dec 2026 19:11:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796929891;
	b=rDTqIySdxAZ6eh9mVEXl8yTNNOivwjDfWpWxDzJAwtaKiQ7f8vIxZba/bLyOeVgzmpzo
	 3aMLMJG2tAfA+l3AcE53Ovy3uGG3Silj3zT7Zb6qMaGGowtTOZQLuaFdj5tTbj4gU1Y9k
	 C0pDS4Rgq09kNlQp7/5Ys0tKvXy5FzfenQkLMTKEdX5WlNMLRZ8wGry+bZLa3EU/7lbuU
	 TWMDoaM1SsdFf0YvYBGrL2cAWIVqBrQW3S0f+T2dvhxKODbLIuI9FWVaPnQpbKUGaOSHI
	 GuLxyUDcj2V2O5ySIOuVhqiK+LPqbD8AuBpUvKTNbIcIegkeVfXnkWI9jQntqy2nCog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796929891;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=S421W4rhEEMg9fl5N602FOAhYWJ1qEfwTK7scOYX0q0=;
	b=GSKbgPHICcd0kJRZgQ+FB8Zdx5kvrgvXslmyf+g0rT2nWIFh35aZ3G5050Op8tCLvo7s
	 ZVX76RFnQx+0DhU+XT9/2+HXEwjK0Gwx8skPDjof/I3cmOvrCyFzJbZYfENi81olnk1vI
	 q6A6+YppGtLyfqZs1k8R4UnJjRAIyLSspSoTsqz9MTAZZh1QyMOXafaU7+LRVQ4cNZPXn
	 tB1Cxr/D/7MVmq5vo8Q0Vym26yVuRrHukp6iuUmpeRUls0VicmQIBEruA4fXDG5CLjnzz
	 wuvVbf1hXqhWZbLnMHPwJ5Qp54YkeBcCM/qaptYRuJFDJXHWKBOI/L3wud6UmfnLpcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E1D41F00936;
	Thu, 10 Dec 2026 19:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929891;
	bh=S421W4rhEEMg9fl5N602FOAhYWJ1qEfwTK7scOYX0q0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EOQ53sVeWxqz43E8gYa+wsE0S+p0mW1LicE1xt02vOpVxJeLxWVc3kl52jRI6pJ94
	 wZZiw+bb7RU3WjqxZTOCTTt3aYUR2lxP6h/VukUqGDZlx4JIhCTG1ZYde83tush4lF
	 AIbTOv16wajUWk9vV4ONMvoAwSRiqpgfsn0W54GJAWwo/cijLQh46elYuMfCsIEILI
	 ZtmoilRTYt6RlPuDdOBvPEAySPWArPwaAiAz5bR+iCEuZAcMaFp4R3uow1kJGAm525
	 QOCps7WKnVuc2/A+LwdrLR3E2FX34PVYQMMy/a7LsWqv30ejqqycAa8+jrofNtijxp
	 N2OlVGCdMu/5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9248A5227E;
	Thu, 10 Dec 2026 19:11:30 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:11:28 -0500
Subject: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
To: Sabrina Dubroca <sd@queasysnail.net>, 
 John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>, 
 Donald Hunter <donald.hunter@gmail.com>, 
 =?utf-8?q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>, 
 Hannes Reinecke <hare@kernel.org>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Eric Biggers <ebiggers@kernel.org>, "Jason A. Donenfeld" <Jason@zx2c4.com>, 
 Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Martin Belanger <martin.nvme.dev@gmail.com>, netdev@vger.kernel.org, 
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org, 
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929889; l=5172;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=NjivbYbno15UMpGT8F/I93H3dmTY/7c5Lh246mHzp+0=;
 b=8EExoyOHhJ6jMunkulLLHLAqASuDXPugmhs/Wf+rlIOJ+9TGmkD79mgvwY1ULBINcfh33TcU0
 tfsYPQLXsgvDBH2bU37jyiKpY5Rki+olbl2HcFOnv9s8SkTAXr+5ADJ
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Belanger <martin.belanger@dell.com>

The next patch lets the kernel install TLS 1.3 keys for KeyUpdate.
Use one function for both, so that such a key takes the same path as
a key set with the TLS_TX or TLS_RX socket option, including device
offload.

No functional change.

Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 net/tls/tls.h      |   3 ++
 net/tls/tls_main.c | 117 +++++++++++++++++++++++++++++++----------------------
 2 files changed, 71 insertions(+), 49 deletions(-)

diff --git a/net/tls/tls.h b/net/tls/tls.h
index 60a37bdaaa25..1e7b2d1568ad 100644
--- a/net/tls/tls.h
+++ b/net/tls/tls.h
@@ -147,6 +147,9 @@ void tls_strp_abort_strp(struct tls_strparser *strp, int err);
 int init_prot_info(struct tls_prot_info *prot,
 		   const struct tls_crypto_info *crypto_info,
 		   const struct tls_cipher_desc *cipher_desc);
+int tls_install_crypto_info(struct sock *sk,
+			    struct tls_crypto_info *crypto_info, int tx,
+			    bool update);
 int tls_set_sw_offload(struct sock *sk, int tx,
 		       struct tls_crypto_info *new_crypto_info);
 void tls_update_rx_zc_capable(struct tls_context *tls_ctx);
diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
index d24e86e7f42d..71977a8f4860 100644
--- a/net/tls/tls_main.c
+++ b/net/tls/tls_main.c
@@ -618,6 +618,71 @@ static int validate_crypto_info(const struct tls_crypto_info *crypto_info,
 	return 0;
 }
 
+/* Install the key in @crypto_info for one direction: offload it to the
+ * device if possible, in software otherwise. With @update, replace the
+ * current TLS 1.3 key, else @crypto_info is ctx->crypto_send or
+ * ctx->crypto_recv. Called with the socket locked.
+ */
+int tls_install_crypto_info(struct sock *sk,
+			    struct tls_crypto_info *crypto_info, int tx,
+			    bool update)
+{
+	struct tls_context *ctx = tls_get_ctx(sk);
+	int conf, rc;
+
+	if (tx) {
+		rc = tls_set_device_offload(sk);
+		conf = TLS_HW;
+		if (!rc) {
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
+		} else {
+			rc = tls_set_sw_offload(sk, 1,
+						update ? crypto_info : NULL);
+			if (rc)
+				return rc;
+
+			if (update) {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
+			} else {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
+			}
+			conf = TLS_SW;
+		}
+	} else {
+		rc = tls_set_device_offload_rx(sk, ctx);
+		conf = TLS_HW;
+		if (!rc) {
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
+			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
+		} else {
+			rc = tls_set_sw_offload(sk, 0,
+						update ? crypto_info : NULL);
+			if (rc)
+				return rc;
+
+			if (update) {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
+			} else {
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
+				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
+			}
+			conf = TLS_SW;
+		}
+		if (!update)
+			tls_sw_strparser_arm(sk, ctx);
+	}
+
+	if (tx)
+		ctx->tx_conf = conf;
+	else
+		ctx->rx_conf = conf;
+	update_sk_prot(sk, ctx);
+
+	return 0;
+}
+
 static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 				  unsigned int optlen, int tx)
 {
@@ -629,7 +694,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 	union tls_crypto_context tmp = {};
 	bool update = false;
 	int rc = 0;
-	int conf;
 
 	/* TLS and sockmap are mutually exclusive. A socket already in a
 	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
@@ -707,55 +771,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
 		goto err_crypto_info;
 	}
 
-	if (tx) {
-		rc = tls_set_device_offload(sk);
-		conf = TLS_HW;
-		if (!rc) {
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
-		} else {
-			rc = tls_set_sw_offload(sk, 1,
-						update ? crypto_info : NULL);
-			if (rc)
-				goto err_crypto_info;
-
-			if (update) {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
-			} else {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
-			}
-			conf = TLS_SW;
-		}
-	} else {
-		rc = tls_set_device_offload_rx(sk, ctx);
-		conf = TLS_HW;
-		if (!rc) {
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
-			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
-		} else {
-			rc = tls_set_sw_offload(sk, 0,
-						update ? crypto_info : NULL);
-			if (rc)
-				goto err_crypto_info;
-
-			if (update) {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
-			} else {
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
-				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
-			}
-			conf = TLS_SW;
-		}
-		if (!update)
-			tls_sw_strparser_arm(sk, ctx);
-	}
+	rc = tls_install_crypto_info(sk, crypto_info, tx, update);
+	if (rc)
+		goto err_crypto_info;
 
-	if (tx)
-		ctx->tx_conf = conf;
-	else
-		ctx->rx_conf = conf;
-	update_sk_prot(sk, ctx);
 
 	if (update)
 		return 0;

-- 
2.55.0



