Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EBB606A33D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 15:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5RFQpil;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dog0m1eX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mulbGgAawAp7zUngm6AJYvVW1PHZF62Dn898bW7puh4=; b=Q5RFQpilNIF9I6
	z3ISC+EX9esfcac6qeetbJIMXZ4JAmiSKCR7DTICXRjGl0UzzYPMwZxcXS6XG0WNzxh0r2lseDCbX
	bpvS2du9PUZKWWE0Kic4Pooby6gKoh+TcNJ2E3G4iQ7b1cYymjkRGghzVaz6VXJc+BLRn97e1wWof
	UAbGTxDfR5BDFvnp9M512oa02XwNglBQmqjqjqHY09nDHtt0Uj56Y7vWau/wNt+t8ek6TTYn8TWts
	lxPdqUjil+TC43SgnJZnNEiQ9oR0kx+0Uao/3yzPHsvHiC+D6apBumiPkqq69OwEG988oQO9QoZeR
	U9R4Dfl65oTotnKny6Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaFl-00000002zFo-3BLG;
	Fri, 18 Dec 2026 15:52:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaFh-00000002zEw-0e1C
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 15:52:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AEF3943376;
	Fri, 18 Dec 2026 15:52:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C5C1F000DB;
	Fri, 18 Dec 2026 15:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609132;
	bh=mulbGgAawAp7zUngm6AJYvVW1PHZF62Dn898bW7puh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dog0m1eXzmZGB2i608KnqD9vJM3a4g7qnpSIAh/8rs1x2lM+MZrB2UbRWJfjs72Oe
	 s1YZIewxkAQLyFdRi01SYCCARmieoyRf7aDz4u08IVX1yAm0x218bpLAFz+t6vDmud
	 kH58xYS0t2KhM7/37gvSlzKTjlDy+65gVwrPyGGxEZKVYAYMeXLr/GU2s4ScB4i4/B
	 fLF2ujHAsZXnf8bBTupnX2qEQD3CEcsr4G84UeXiQ4s1bwwF/ZGMRFE2HpV/WTpw1J
	 ZE3mbV3KfhfBxSldjxCm5lf8BEwmo1QyaMSXjxDS5dXyT5wSPp9ztbI1ysrJDhw+cP
	 QRWGIahurVEMQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 16:51:54 +0100
Subject: [PATCH v12 02/11] nvme-keyring: use user_describe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-dhchap-keyring-v4-v12-2-e6c531595986@kernel.org>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=1435;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=aaj+6hrKjPJ58Hze1b8kyuaL1n07utpXq5uW0XNGNfs=;
 b=zKWV0YqYNL8kFOE2xUosdwxZgeKY2qLHACLAJ4zDEmw9YTk7a7I1lR92oi0bTX4MUKDhfuFCL
 C2cAyrCE/imDrMDGjoV9/xLy5SN9sUeqxbREJQ4ijogNIuFzm6/FwoY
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

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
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


