Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9CA606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 09:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gnfav8sg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmDGN56e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=; b=gnfav8sgIJQikg
	1uJF8wndG4JtTTGL2dbHco5g9CgKIMZ77KdlEseUnf5khO/GShT6k4kQXaQ2GcCh2WLn0TK68yuOC
	XgpejiFZN4RwCarkT4G1EIBvvpDWadyMq7JbyGvpcM9bbd2Hw/uLzDQBFJ3RGw0cD+NcZsuBvCoxv
	Vil/aCw3pyYm9dvaKgzKWGmJ1vvgjruxBNJlK1/LoYA6VB4Y5iZTF78uiZIfRjy07b8YT/BdqXTn0
	t5hPlm536ImsTNUmBWDhPLhg6+h+fZzJ6ncR5Htgn/eBte4hpSZo1mIg32c8ghbnvkcsimUM/HbW8
	+1so+rYHk9XsCoukhtaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUJ6-00000001pG6-2VZn;
	Fri, 18 Dec 2026 09:31:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUJ2-00000001pEU-3Uvn
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 09:31:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 963D840B56;
	Fri, 18 Dec 2026 09:31:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B1B1F000E4;
	Fri, 18 Dec 2026 09:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586276;
	bh=g4eRW9cPJYrw2utd/wK6A+4zEl+TpJm3Ct6tEUpM6ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PmDGN56ea6Y4KP9hDtCgLoyalNCb/Pr1nmOE9fxDd6B/X8BgxPAdYZ58136vADzSh
	 vQqhSpcXJentsnYlAkwSt3glaojrhWW7yvZbGPEOBuF7TkGH+LWkji/vJL2y2pGLb0
	 643LhvmAngEWgxOSBCjChXkdQon8tYg9nYlhoF6iFMB4vDMxnG+lG4WKgp0F/rWcKN
	 eTt8WUrTqE0CmM/VH66Xvh0WnCNSwerfwc99FR8poogFl6fnQkjJwj61vT4Hp9Pj7K
	 vbjtmWYp1dsRiUVqF/R/3wdl2q6rsoEdLsEr3jCxWN3jCfrSYI0f9aB92a5tbqv148
	 S+31oXgUv1r8g==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 10:30:37 +0100
Subject: [PATCH v10 02/11] nvme-keyring: use user_describe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797586261; l=1378;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=T32buuyk1ZKerXW1QRGbo9rl1l9/fX15rgMa6YWCKrA=;
 b=c7C+QXuZFxsRv1NBln9XEt3Y2jL5AYdTT9a5CXWsGss3Nu7+JrM3xk2y7nCaUUWb0xXcQfixW
 dSYaLkhNrMlBjc+/1TGAY2wjY/sTPvd4MAQ/EiQ/HD/79D+JCyddZVN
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


