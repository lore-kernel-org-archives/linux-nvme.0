Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658E7606A32F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 13:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lRzKoKUg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRX2jGyw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hopHB2wDqN5tZ5dahTCGPykJqYvqS7EJUWxHSK8HAdY=; b=lRzKoKUg8/IJaU
	Irl5e5AayYEbXhq4DWtforS1KEIq+pTU4Br3lkEnuGcyZUBmjqdIXv5LHGYPLd221A3yLPwPhvtrX
	Ac38rnXb9E91QT3N+Ut4mstf4NlwRcHSXHxcAUqYlEqwNEw7FvxhX3yl42Cg/T+ThKfqPRkX72NbA
	V7dTnIlj9p7FINqXB36DzL0f83mZHXNNHYQ6piX99OmL6UDHnfvQqmYPQaE8ejwH3SmLgWA/nTq6o
	98rfBW6iMtA4Tp8ZTum4y+JCbLtbCGMwfH6vfQGerZ3YqNDiaTulXFc1vx9gBlZ9gx8wvhDsfCFs0
	kSSz/6EL2504O5ZHdz7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoye-0000000DqtU-0PNq;
	Wed, 16 Dec 2026 13:23:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoyc-0000000Dqsx-428P
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 13:23:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3B1B4071C;
	Wed, 16 Dec 2026 13:23:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797427406;
	b=aBsS582CKG8T7kL3hUZE88JxSdIk9xk1wLlKlZmrVBdk7wNY1TefkyDAy3u1/YFwIeEi
	 LtOMiYH6Gju6XpfiFTqfPmPh0NDvXD6AsANsLjfaJQBlbPytAPP/yySZVXR/xm5mgDjvg
	 +1l/unbtAWZ7LXukDVkHyGGbbMz+PO6Lgd4Lr8dgyRXKdF2iqCBWn9msSVAKSkw7oMwqz
	 xVS22oDf9ECLqe1fAItFSdCpvffh7Bd6SWEzXgc2+c8MCeesXaIbjay9VKvej/huB2WgX
	 /SAq5lolJarKSkngbqxBjjkEA5SJaG2a2GZgKbwRdFnGCSOge7pwYweZEzikc0dL/BQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427406;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hopHB2wDqN5tZ5dahTCGPykJqYvqS7EJUWxHSK8HAdY=;
	b=wH7shv0899zF7FSn5KmO/sjVSW2kHQlmLqPEKA0sCWgAmVxf5BfoLchOevkBVdlQxSkn
	 a24P84x8DPON0aAgcRuoDQ2nDdv88VTbullqBvWgPSyV+yp5XDVgmU5+4SBla9Esiom4g
	 OFi0OzWU6F8FV3HL/onz1HnUMbso5LqouRDNWf8MXVNTyTVQ3OQRU/AxIM7Hqg9Ty1XU3
	 UhJta6rilz6oxxwUzJUCI2o92JVLcBk9DCEmm754bhOZdDuVCvgP3Z2Wn7L57CAR0gGj4
	 OHFEvAjeB6TOtV3YZ9YKUo1NKXPzYVbqd3GRhAYdngNkDiI79ZTKiJOFo6r4Eh9vPyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9CAA61F01566;
	Wed, 16 Dec 2026 13:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427406;
	bh=hopHB2wDqN5tZ5dahTCGPykJqYvqS7EJUWxHSK8HAdY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oRX2jGywGr3I1oIhLWrfkTq0TrcmjDDjkBD/wDUHA556ytsWa2VwIyYc5S7uenQCg
	 qdZPRNqHCiAPqBoaoEYCSt4SnB3TL6ssjIltoefwoXl3/YzBc6QJ71XJ3FATnyZWha
	 jlcTCcM80oOQGlqD938OpaeDCiEJQThdzqA2gxmI9NmddjxIVta1Jq5flVPkcVI6oq
	 SDODaIyqfL5GcpCYRgzxSHqi9pHSsDXFkFw5geA80aKjF9kschOzkOO0UNhaFNYLpR
	 oWCj+ppm7F8Y/paLDvPK1DpdJpz1ZI26HcQASNGuII5EdMVJY/85IA87UPTcAuJfMe
	 fGC0MMixKp1zA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2740E546F6;
	Wed, 16 Dec 2026 13:23:25 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 08:23:22 -0500
Subject: [PATCH RFC net-next v2 3/4] handshake: pass the traffic secrets in
 the DONE command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-keyupdate-handshake-rfc-v2-3-02e4ea588eca@gmail.com>
References: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
In-Reply-To: <20261216-keyupdate-handshake-rfc-v2-0-02e4ea588eca@gmail.com>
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
 David Laight <david.laight.linux@gmail.com>, 
 Martin Belanger <martin.nvme.dev@gmail.com>, netdev@vger.kernel.org, 
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org, 
 linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427403; l=5115;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=1fsMTf4rGVVNT8VWQ86XaqjJ/5f03uYOxXCSZW/dIT8=;
 b=CmAijvfMJ9bpePhPsMyeeKCX1nkJWKibOFDcna9JuQv4BXeLXfDBE9QUGW4HQo/7C1qoXN1CJ
 CDXJAgN+P1gD2PWZTDlQKSsPIl1xB1kWeW3B5KK3lKR8cwyLN2xb6HE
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin Belanger <martin.belanger@dell.com>

Add the tx-secret and rx-secret attributes, so that the handshake agent
can pass the TLS 1.3 application traffic secrets to the kernel. An agent
that does not send them gets the current behavior. An agent detects
support from the policy of the DONE command.

Clear both attributes in the netlink message before the DONE command
returns.

The new attributes start at 5. Attribute 4 is reserved for the session
tag of the "TLS session tags" series.

Link: https://lore.kernel.org/r/20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 Documentation/netlink/specs/handshake.yaml | 13 +++++++++++++
 include/uapi/linux/handshake.h             |  2 ++
 net/handshake/genl.c                       |  6 ++++--
 net/handshake/netlink.c                    | 25 +++++++++++++++++++------
 4 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/netlink/specs/handshake.yaml
index 0498ada2dd97..35953d0af7c7 100644
--- a/Documentation/netlink/specs/handshake.yaml
+++ b/Documentation/netlink/specs/handshake.yaml
@@ -96,6 +96,17 @@ attribute-sets:
         name: remote-auth
         type: s32
         multi-attr: true
+      -
+        name: tx-secret
+        type: binary
+        value: 5
+        checks:
+          max-len: 48
+      -
+        name: rx-secret
+        type: binary
+        checks:
+          max-len: 48
 
 operations:
   list:
@@ -133,6 +144,8 @@ operations:
             - status
             - sockfd
             - remote-auth
+            - tx-secret
+            - rx-secret
 
 mcast-groups:
   list:
diff --git a/include/uapi/linux/handshake.h b/include/uapi/linux/handshake.h
index f907aa082520..896a5c92ce89 100644
--- a/include/uapi/linux/handshake.h
+++ b/include/uapi/linux/handshake.h
@@ -59,6 +59,8 @@ enum {
 	HANDSHAKE_A_DONE_STATUS = 1,
 	HANDSHAKE_A_DONE_SOCKFD,
 	HANDSHAKE_A_DONE_REMOTE_AUTH,
+	HANDSHAKE_A_DONE_TX_SECRET = 5,
+	HANDSHAKE_A_DONE_RX_SECRET,
 
 	__HANDSHAKE_A_DONE_MAX,
 	HANDSHAKE_A_DONE_MAX = (__HANDSHAKE_A_DONE_MAX - 1)
diff --git a/net/handshake/genl.c b/net/handshake/genl.c
index 26e3efec64ca..245cf0875de8 100644
--- a/net/handshake/genl.c
+++ b/net/handshake/genl.c
@@ -18,10 +18,12 @@ static const struct nla_policy handshake_accept_nl_policy[HANDSHAKE_A_ACCEPT_HAN
 };
 
 /* HANDSHAKE_CMD_DONE - do */
-static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE_REMOTE_AUTH + 1] = {
+static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE_RX_SECRET + 1] = {
 	[HANDSHAKE_A_DONE_STATUS] = NLA_POLICY_MAX(NLA_U32, MAX_ERRNO),
 	[HANDSHAKE_A_DONE_SOCKFD] = { .type = NLA_S32, },
 	[HANDSHAKE_A_DONE_REMOTE_AUTH] = { .type = NLA_S32, },
+	[HANDSHAKE_A_DONE_TX_SECRET] = NLA_POLICY_MAX_LEN(48),
+	[HANDSHAKE_A_DONE_RX_SECRET] = NLA_POLICY_MAX_LEN(48),
 };
 
 /* Ops table for handshake */
@@ -37,7 +39,7 @@ static const struct genl_split_ops handshake_nl_ops[] = {
 		.cmd		= HANDSHAKE_CMD_DONE,
 		.doit		= handshake_nl_done_doit,
 		.policy		= handshake_done_nl_policy,
-		.maxattr	= HANDSHAKE_A_DONE_REMOTE_AUTH,
+		.maxattr	= HANDSHAKE_A_DONE_RX_SECRET,
 		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
 	},
 };
diff --git a/net/handshake/netlink.c b/net/handshake/netlink.c
index 73b8314d9010..fc4ce822cbf7 100644
--- a/net/handshake/netlink.c
+++ b/net/handshake/netlink.c
@@ -130,6 +130,12 @@ int handshake_nl_accept_doit(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
+static void handshake_wipe_attr(struct nlattr *attr)
+{
+	if (attr)
+		memzero_explicit(nla_data(attr), nla_len(attr));
+}
+
 int handshake_nl_done_doit(struct sk_buff *skb, struct genl_info *info)
 {
 	struct net *net = sock_net(skb->sk);
@@ -137,20 +143,21 @@ int handshake_nl_done_doit(struct sk_buff *skb, struct genl_info *info)
 	struct socket *sock;
 	int fd, status, err;
 
-	if (GENL_REQ_ATTR_CHECK(info, HANDSHAKE_A_DONE_SOCKFD))
-		return -EINVAL;
+	if (GENL_REQ_ATTR_CHECK(info, HANDSHAKE_A_DONE_SOCKFD)) {
+		err = -EINVAL;
+		goto out;
+	}
 	fd = nla_get_s32(info->attrs[HANDSHAKE_A_DONE_SOCKFD]);
 
 	sock = sockfd_lookup(fd, &err);
 	if (!sock)
-		return err;
+		goto out;
 
 	req = handshake_req_hash_lookup(sock->sk);
 	if (!req) {
 		err = -EBUSY;
 		trace_handshake_cmd_done_err(net, req, sock->sk, err);
-		sockfd_put(sock);
-		return err;
+		goto out_put;
 	}
 
 	trace_handshake_cmd_done(net, req, sock->sk, fd);
@@ -160,8 +167,14 @@ int handshake_nl_done_doit(struct sk_buff *skb, struct genl_info *info)
 		status = -(int)nla_get_u32(info->attrs[HANDSHAKE_A_DONE_STATUS]);
 
 	handshake_complete(req, status, info);
+	err = 0;
+
+out_put:
 	sockfd_put(sock);
-	return 0;
+out:
+	handshake_wipe_attr(info->attrs[HANDSHAKE_A_DONE_TX_SECRET]);
+	handshake_wipe_attr(info->attrs[HANDSHAKE_A_DONE_RX_SECRET]);
+	return err;
 }
 
 static unsigned int handshake_net_id;

-- 
2.55.0



