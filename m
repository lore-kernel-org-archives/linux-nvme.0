Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE43E60A2603
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 19:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJ2770qZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqMtWKDp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2KZOeVcRvVZDOROri6aKs1G7dwPO7BeMk55BBBFsuFE=; b=RJ2770qZbN+cDg
	i0mMHnqRSEMa3i3cPQ0GejVPtVyR5rj3htteTaPsqRwgmJxQWXiul9K8kLk+mampor3QIjbI77m/k
	R6eDV5MH6x0GQ1fKK11S4fv9tgbhtOvYKF6if4AEHtF6dbMgMM+YLxPr4gz+OMKr4EASWE7YMDN3j
	iOJth86f2WOyGru4H74JjoPk/GL5rjLeFeYsO0tVdHdTM70RgB9RLqCM4+FmzEupVq/XMkL0Hfb1C
	Hr5igy8K6OFVLoB+bU8ufy3LwWCTuAXCpYPgVCP16V7PsqEYOZiKzSrwlWOFo3SkmCk1DgILEM/5m
	gIPWTIcidnt1YU/mepfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjYE-0000000GN8j-0zrf;
	Thu, 10 Dec 2026 19:11:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjYC-0000000GN87-3bLF
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 19:11:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5362E45655;
	Thu, 10 Dec 2026 19:11:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796929892;
	b=gFUSlhC9KH8KOwgIpbamZev0vZHP77M8k6HD3Fwrxtd/gdxPYXP78SWAbSg2rR8nHCFu
	 l4rYw7WNHKlLxDpNLZhZDb9zLIe08DX8z+29AbUUgR32Vw8OkiVf5yE1VDEQdiGKqixEO
	 FIW5rOTWODMfcHdPL2ctjyCfu0xDxTgLQlw8J7IVsmYu+BvXwE89WJWNglRRw1Icalad3
	 30mWYuZGa4s4Ug78e1nWiokBIU0Rz9T6jPNZH2wN5VIlWH8rmTMdpaN6zhotStwG8YE86
	 8Cerh5bKktQ30CQMq8ntPEe1qf8ykUqWikndMjocjwkeosEuD5ej6li6ZGo8Xjmqh+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796929892;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2KZOeVcRvVZDOROri6aKs1G7dwPO7BeMk55BBBFsuFE=;
	b=0evYziaoX948AT08oFxQ/kucJM7MasP3EpGOvFZXJyO8f00EZUfXIogdoKEdL5Ii7aFa
	 Ha13ub+tJR39yP/0hFQpogHMzWhZeiQaQu/Gb0ZOdzgLMl3hUsIl85mYblNeWBFJ/W+Jv
	 lq1RcE5Iyruzzm530ehlt2yysDYX0gPqVhdAjqP1+8iFY2LEf9MSWrryOlCDnfd0EOUe/
	 ElhEueC2NyhLGnV5eK7AZUOqwryocvv7uvKp51Jk7AkqXKwPwpWRAM439bUCopDwHt+Bl
	 ++frscQBhtNWJLMNvyBeaHZJVDq59DSBXn1DIJhLk4Pxqlp3WWU4D2f2JXsr357I82w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65DFF1F00A06;
	Thu, 10 Dec 2026 19:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929892;
	bh=2KZOeVcRvVZDOROri6aKs1G7dwPO7BeMk55BBBFsuFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aqMtWKDpUUYBIsNvGy+srwtvJ/VgK1pVBG+X4MeDpuiLjKotJvZ5NRjzKXtWefNxC
	 H+SP3sjiGhHxiIxwk/biaIYxua5Pn7Le+MBiVvAXGnA/Ou6+odYt+KE5ttANLsvmLP
	 y3ekX/+zMYu7eG6vn9GthdpLAtTb9nsCDJM7kdvESdRn7O6ScAONzAYGLrkQEoi/Ag
	 gJ2/rGeJv4zSFGBy9fA9ssebBQxQ5k4V+WHl2JZ9gs36YjNLtMwwD/puxWX1pWyVjM
	 XWgwaeA8/jGX4KaQJNpMiqV2Tx1a5aY25lTOlVSglIbTC+LCPaY6pPkMlTcnyTUvC8
	 BSOiej/79sigw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EAEE752288;
	Thu, 10 Dec 2026 19:11:30 +0000 (UTC)
From: Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:11:30 -0500
Subject: [PATCH RFC net-next 3/4] handshake: pass the traffic secrets in
 the DONE command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-keyupdate-handshake-rfc-v1-3-42c927f5b26c@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796929889; l=2982;
 i=martin.nvme.dev@gmail.com; s=20261014; h=from:subject:message-id;
 bh=4FU/ogeY3XabtgpjqhCbv4KLaicsy0NUGEMg9W1FT5c=;
 b=3Gm4eDDnQJsU+V8Xz/AONx/+qKDaWpHZSGxppIEY3JxUmPs6hW9EVG+uEmoH4v8YpeMHWQiQ0
 VTxxvxIDjcCDCREp6WglxsL+BWxsvVA5aLfmDawViuFxYFpo1oa1Jfg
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

Add the tx-secret and rx-secret attributes, so that the handshake agent
can pass the TLS 1.3 application traffic secrets to the kernel. An agent
that does not send them gets the current behavior. An agent detects
support from the policy of the DONE command.

Signed-off-by: Martin Belanger <martin.belanger@dell.com>
---
 Documentation/netlink/specs/handshake.yaml | 13 +++++++++++++
 include/uapi/linux/handshake.h             |  2 ++
 net/handshake/genl.c                       |  6 ++++--
 3 files changed, 19 insertions(+), 2 deletions(-)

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

-- 
2.55.0



