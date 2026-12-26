Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B7F606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 11:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=prTkGzzr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnoQboQ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:References:
	In-Reply-To:Cc:To:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F7EmrhlH9WxnWR03GepUqfQzOa3KHzPiTbs4khrfsXA=; b=prTkGzzrWu1uo5wPHGsrpwCwew
	yiuh2PD948pOZ2V/afMoDJsBeQ320GgJoakAXK7ccbfUITR2oXsBgK+YsJzQtEoI0P6G1GC10pk3E
	cE+jAh/jbAK0dZJEmbeG7tTxUIW5Cn9sKmsopToQYtyK3xewLP7W8ZShdBPMS5PKqlWRZ/GYdDUI2
	0w05yXkoMN4sSNpUPv73v91NMQlMSyTCrEzvvwC3WFyqr6j1r28Wc5t2PpheXD9sNRu/9Qav/S+cQ
	YbDNfE5g2EbUVOqte186gf6sfuFFexyiiJYpxZK0feJYOZNO97EtaydM2jVEN0Z2wFDETRJmv53BG
	tr3+uE1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ9V-0000000HN7L-2ZOf;
	Sat, 26 Dec 2026 11:41:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQ9O-0000000HN6f-2lfO
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 11:41:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13031442AC;
	Sat, 26 Dec 2026 11:41:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285286;
	b=iOerqfILWYGz8zcKGHhi7PDG6tl7r76xnouWhGKar5r0fWRp6LrN4D/9E59pZTV5Rfw6
	 zNiUL8DA62ov702ZJSJNaZ4SoJTMQ2/Q9JFF2E+AhzEdasyPgEMb4M1POrCnNSVNee6c9
	 LuCtFFHREF8O6v7cIip5WNpDP6H4oCJKBKDX27Xbpg1NhqRARaGbFmASsdr8b/Aa+3/rB
	 Y1yLsC4lYd7zXcwXo0cqJMQFofOPIQZmIl3u7tw8kqE0sBT+6iPTUdZuBiLiFaAvu/QYe
	 TCiml39hjWWf9YUyUMZIomKQ7a7MQsD/LS/4PLB9YplEWPgEIAUlKkE60dpPxQ6fc6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285286;
	h=DKIM-Signature:Received:From:Date:Subject:To:Cc:In-Reply-To:
	 References:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F7EmrhlH9WxnWR03GepUqfQzOa3KHzPiTbs4khrfsXA=;
	b=CbHg0oBoCXwx73kcBiDlMyJIVigYj1jf/5w60w/uzQ4LMjxzyZTaiP8ktrTiQdIBUpSk
	 MBL68zK42KCBW7DuuQtfWqi3nc8ZWq8n4759tJtqD7IpS+eU/R6kKFQ1nZm/8xu1fObv8
	 fJ0p8h0k110/17wt5za+MYEac7vsOeO4hqVV6sTN6kwmJd3vucw/XRhbRZvCluK5Rfzb1
	 jCwclXp/hoKbsv6PGkY88Sg3isQm4/JzV90dkYAaIGZsYWYIn1nmfmt5nS8ygl1NtHZgT
	 6TUSyAuKgpqUOPWPKv8l7nOaKfQf6Yfuv53LoNA0g1eGefkv46595zipklLXFY9eL3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4B4B61F000DA;
	Sat, 26 Dec 2026 11:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285285;
	bh=F7EmrhlH9WxnWR03GepUqfQzOa3KHzPiTbs4khrfsXA=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:Reply-To;
	b=MnoQboQ35WatNk8FhrS+A0pdnHVvrKwfSnrlK8lG0tMLZWZEs1+pXxOa0wTks4yR6
	 C9SG4zvlHcUddozqEpZnfWAJzcVuiLlmuFB8dAu96yHTa8rVyPY1kwtupy/ZP6Whj8
	 DBGwlFs4lYx+TYy8LhW1UYODGSNY6HW2sb0Pp942461KY3fTB5VsJsc8FgvHgH2wo7
	 I/cFUipgGATUBSOC+bLGqTZYumUxIRqvjcMmfSYPbT4wRtZoJdvlwxjyDpDq8ReoAj
	 6asS7LR5MPAT1px+skkSC5UimuMjb3gQiftDrGeEDlIGmH2VviftannN00NnW1vedZ
	 x9Bg75jxh642g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA08F57BF0;
	Sat, 26 Dec 2026 11:41:24 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 19:40:48 +0800
Subject: [PATCH v2 1/2] net/handshake: pin consumer module across TLS
 handshake callbacks
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Chaitanya Kulkarni <kch@nvidia.com>, Chuck Lever <cel@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, linux-nvme@lists.infradead.org, 
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4>
References: <179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4>
Message-ID: <179828528297.375.9735988549923111688.nvmet-tcp-tls-teardown-v2-1@b4>
X-Mailer: b4 0.16.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285283; l=6375;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=z3mxx/8tiWdEDdDFEo+2S/TPhYbQ4NY5eaJhQlVLxnE=;
 b=6YW4ehZX3mTGu+BwlGdmkxrUiSEBI22JfEXH3LhW49H4t6OqgMJRCP3Jp+TSiSLOM4MTo4b8C
 7+cWPGCHbfgB1R//9W93piUrUyGFTzLHptCca9gH439eqJb54yAD8OA
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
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
Reply-To: luob87709@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Luo <luob87709@gmail.com>

TLS handshake completion callbacks (args->ta_done) run in tlshd's
preemptible netlink syscall context.  When the consumer is a loadable
module such as nvmet_tcp, unloading the module after cancelling or
draining handshakes can still race with tlshd returning out of the
completion callback and unmap module text while it is executing.

Add an optional ta_owner module pointer to struct tls_handshake_args
and an hp_cancel hook to struct handshake_proto.  When ta_owner is set,
take a module reference on submission and release it from built-in
net/handshake code only after ta_done() returns, on successful
cancellation, or on error/destruction.

Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 include/net/handshake.h   |  3 +++
 net/handshake/handshake.h |  1 +
 net/handshake/request.c   |  6 +++++
 net/handshake/tlshd.c     | 47 ++++++++++++++++++++++++++++++++++-----
 4 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/include/net/handshake.h b/include/net/handshake.h
index 8ebd4f9..a1e2e20 100644
--- a/include/net/handshake.h
+++ b/include/net/handshake.h
@@ -20,8 +20,11 @@ enum {
 typedef void	(*tls_done_func_t)(void *data, int status,
 				   key_serial_t peerid);
 
+struct module;
+
 struct tls_handshake_args {
 	struct socket		*ta_sock;
+	struct module		*ta_owner;
 	tls_done_func_t		ta_done;
 	void			*ta_data;
 	const char		*ta_peername;
diff --git a/net/handshake/handshake.h b/net/handshake/handshake.h
index da61cad..1c6b16e 100644
--- a/net/handshake/handshake.h
+++ b/net/handshake/handshake.h
@@ -61,6 +61,7 @@ struct handshake_proto {
 	void			(*hp_done)(struct handshake_req *req,
 					   int status,
 					   struct genl_info *info);
+	void			(*hp_cancel)(struct handshake_req *req);
 	void			(*hp_destroy)(struct handshake_req *req);
 };
 
diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee..fc660ae 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -256,12 +256,16 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	int ret;
 
 	if (!sock || !req || !sock->file) {
+		if (req && req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
 
 	req->hr_sk = sock->sk;
 	if (!req->hr_sk) {
+		if (req->hr_proto->hp_destroy)
+			req->hr_proto->hp_destroy(req);
 		kfree(req);
 		return -EINVAL;
 	}
@@ -380,6 +384,8 @@ bool handshake_req_cancel(struct sock *sk)
 out_true:
 	trace_handshake_cancel(net, req, sk);
 
+	if (req->hr_proto->hp_cancel)
+		req->hr_proto->hp_cancel(req);
 	fput(req->hr_file);
 	return true;
 }
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150..b6be113 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -28,6 +28,7 @@ struct tls_handshake_req {
 	void			(*th_consumer_done)(void *data, int status,
 						    key_serial_t peerid);
 	void			*th_consumer_data;
+	struct module		*th_owner;
 
 	int			th_type;
 	unsigned int		th_timeout_ms;
@@ -85,6 +86,39 @@ static void tls_handshake_remote_peerids(struct tls_handshake_req *treq,
 	}
 }
 
+static void tls_handshake_put_owner(struct tls_handshake_req *treq)
+{
+	struct module *owner = xchg(&treq->th_owner, NULL);
+
+	module_put(owner);
+}
+
+static void tls_handshake_cancel_req(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	tls_handshake_put_owner(handshake_req_private(req));
+}
+
+static int tls_handshake_submit(const struct tls_handshake_args *args,
+				struct handshake_req *req, gfp_t flags)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	if (args->ta_owner) {
+		if (!try_module_get(args->ta_owner)) {
+			kfree(req);
+			return -ENODEV;
+		}
+		treq->th_owner = args->ta_owner;
+	}
+
+	return handshake_req_submit(args->ta_sock, req, flags);
+}
+
 /**
  * tls_handshake_done - callback to handle a CMD_DONE request
  * @req: socket on which the handshake was performed
@@ -106,6 +140,7 @@ static void tls_handshake_done(struct handshake_req *req,
 
 	treq->th_consumer_done(treq->th_consumer_data, status,
 			       treq->th_peerid[0]);
+	tls_handshake_put_owner(treq);
 }
 
 #if IS_ENABLED(CONFIG_KEYS)
@@ -271,6 +306,8 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_cancel		= tls_handshake_cancel_req,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
@@ -295,7 +332,7 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags);
 }
 EXPORT_SYMBOL(tls_client_hello_anon);
 
@@ -323,7 +360,7 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags);
 }
 EXPORT_SYMBOL(tls_client_hello_x509);
 
@@ -358,7 +395,7 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	for (i = 0; i < args->ta_num_peerids; i++)
 		treq->th_peerid[i] = args->ta_my_peerids[i];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags);
 }
 EXPORT_SYMBOL(tls_client_hello_psk);
 
@@ -386,7 +423,7 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_certificate = args->ta_my_cert;
 	treq->th_privkey = args->ta_my_privkey;
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags);
 }
 EXPORT_SYMBOL(tls_server_hello_x509);
 
@@ -414,7 +451,7 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	treq->th_num_peerids = 1;
 	treq->th_peerid[0] = args->ta_my_peerids[0];
 
-	return handshake_req_submit(args->ta_sock, req, flags);
+	return tls_handshake_submit(args, req, flags);
 }
 EXPORT_SYMBOL(tls_server_hello_psk);
 



