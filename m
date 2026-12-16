Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7DA606A32F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IHRVCCoM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGrc7MnQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=; b=IHRVCCoMBWroOe
	NLu48YmjaIeCkmFpMJ8e1OZXMLry91M+H0RvmSh1u45VxFX/KS2xIyYHr3GdczggkHAdB7C4BIPs2
	mHDAyRSwJv57Du7s9v3mUpSpcArZh+Xof4jW9z7a3NrNJqz02W/SMVvmOab7qP1tcVBRl2FoXBOo1
	EHdPQl3/GloB1KgKlwzLTpMoWYyfHEqpz/Rr837m+BLvFZyaJI06ojBNuQEpnGNkJ1pl5GqvZEWhu
	G8BItG0VXmGNZQCQ3ZMcOA1wwVdYuTNStrZGJueuS1xM3QBoeXr1+Umy/okDzGi5LGvBj5AgAlDPE
	ChW3LCsB+CdpbaGv/WcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdryL-0000000EQ3T-1qn2;
	Wed, 16 Dec 2026 16:35:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdryF-0000000EPy0-4Ao5
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:35:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0DC1F62D2D;
	Wed, 16 Dec 2026 16:35:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6B381F01567;
	Wed, 16 Dec 2026 16:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438914;
	bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KGrc7MnQzANURI5EamBcTwH+GkQXddVTWBTujNWD3Bf68zelByGkdcfHCiiFA16Dl
	 sNoJJDZ3jkjClvmrNOBbdh5KSr3LjNauG493c5D1KkwWAlZIbSGLfCKkhOC4mEOAwS
	 dJB9pQvjl1ItRG0VuXgCzbNiT8IaJyW9JqIDIppCQC4f97VU+TBJAI7Z1bub+pa3RV
	 ESANbibHAkrSCoxMnR5Cm6YodJpHEFuOQz6tTRksawxGcDY0yd/e76PipPxowCqiHW
	 u2fKKTnN48Ael5Lfzzr/o/VB+lz6RUWbBpY17EeNUy6TkfjLNSSItoZBWIG27489fk
	 kr0QAHSF2V8qw==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:34:57 +0100
Subject: [PATCH v10 02/11] nvme-keyring: use user_describe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dhchap-keyring-v4-v10-2-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, 
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>, 
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>, 
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=1378;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=T32buuyk1ZKerXW1QRGbo9rl1l9/fX15rgMa6YWCKrA=;
 b=ja8TK7SOV6xIW0AMY9qOks0r4hLxNYQC7qCKIXu9yLCcgMY74Vdiuv0MmPcoQfC37NP0w1xYu
 YuUj0Pu5543Bn0DajyN+OGn+xbBHh5AHur4iGcrO60KsPVFrw2JsX5i
X-Developer-Key: i=hare@kernel.org; a=ed25519;
 pk=iekPF4ZZFva3sutm7d1ryPNR1G/WFfUgHaDB423JXho=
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The .describe callbacks are indentical to user_describe(), so use
the generic function.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/keyring.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -4,7 +4,6 @@
  */
 
 #include <linux/module.h>
-#include <linux/seq_file.h>
 #include <linux/key-type.h>
 #include <keys/user-type.h>
 #include <linux/nvme.h>
@@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
 }
 EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
 
-static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
-{
-	seq_puts(m, key->description);
-	seq_printf(m, ": %u", key->datalen);
-}
-
 static bool nvme_tls_psk_match(const struct key *key,
 			       const struct key_match_data *match_data)
 {
@@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
 	.instantiate    = generic_key_instantiate,
 	.revoke         = user_revoke,
 	.destroy        = user_destroy,
-	.describe       = nvme_tls_psk_describe,
+	.describe       = user_describe,
 	.read           = user_read,
 };
 

-- 
2.51.0


