Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E84606A32E
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 15:52:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cezf2gcw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4MzBv91
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=; b=Cezf2gcwIapLaG
	L01EF5pBGcYbabrh47zZn6qB0AIFt8pAG+eeuFv7ESLz1XfRvCbXZV2DAyH/uGPZVOIKZP4HxBV9F
	EqqX/JCG1A475LbeUsgFIY91h/P1j6XBfwW5eATNEcOjiZQCacJkqGmHsCWnWMbxcoeiuRqdKY7cD
	d57hBlRNl23H1ejYoMsYd4TXvGjgqUjERi1KeogI9H6Zrikn8K9r/ZCXS1KW4SitikF7mXGA2VsCK
	1QcL4XqncfxlHimGK6EOJIXxwFLVUukgFyVUoTWn+QhHu784ABMMEiPat4I18B3hZQyFG5PcLVrAq
	tHSsrtDLixu5lu59iyhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaFr-00000002zMH-3ClP;
	Fri, 18 Dec 2026 15:52:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaFq-00000002zKu-2Boz
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 15:52:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BFDDD61FFA;
	Fri, 18 Dec 2026 15:52:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5521F000DB;
	Fri, 18 Dec 2026 15:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609141;
	bh=aXswed8fk4YxQhMK/uBQi+Wwr4K9caPYGknShKNJjZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G4MzBv91OO4MbdIZBSZGcPGite7Lm0e1n1uJ3P+iXSkCWu+zS/dosT4lNZhc+ZXaN
	 DDGL3lznOZZZlEIxjCwfdBfVsX8wxoyVc11STukSUY4/BEzAZP8Kzs/vospa6L4LUU
	 iuoYVz4WomF/9Q7Z+A+Rlf5BTvOiaduo0K69/T+4h8MUBQUvMCfCEs0xSS5mkeH7CG
	 1k+T7tKn7RoglC2KzANpX1AKu6j9S6Jp6+d3jgmrHLcInFtC/YTvZ9tambimK6wGva
	 UAw8h5Ti086kwx2djYj16TGDsxdPmOb/WN4+8eZY5XQOCIJdTOWgF5FlZhEJZ87mrl
	 21dBrXJ3JInRw==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 16:51:56 +0100
Subject: [PATCH v12 04/11] Documentation/security/keys: fixup function name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-dhchap-keyring-v4-v12-4-e6c531595986@kernel.org>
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
 Ben Boeckel <mathstuf@gmail.com>, 
 Martin Belanger <martin.belanger@dell.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797609118; l=984;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=oPwDdtY5KSDwVNl5h580xWIWvhUFvzfea1dVU7RWnvE=;
 b=Q2S387fclbVqPDD9H6eScS+J7m2x2KBSxr5RYDZzWXnSC2JtucqPWY9NkwZLkOwZazmNq5UIr
 YZ53ZrYbOp4B8l/lG0C/ZgW7sKdUp6qUfAdnyCDY+DM4Ktw/i6keajK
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

The function is called 'key_validate()', not 'validate_key()'.

Reviewed-by: Ben Boeckel <mathstuf@gmail.com>
Reviewed-by: Martin Belanger <martin.belanger@dell.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/security/keys/core.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/security/keys/core.rst b/Documentation/security/keys/core.rst
index 37ed42382f1672a5c822e7a042b077ffb84c7abd..c0f69e93e0c5f0efe0ae2e7a45a3a40391346423 100644
--- a/Documentation/security/keys/core.rst
+++ b/Documentation/security/keys/core.rst
@@ -1306,7 +1306,7 @@ payload contents" for more information.
 
  *  To check the validity of a key, this function can be called::
 
-	int validate_key(struct key *key);
+	int key_validate(struct key *key);
 
     This checks that the key in question hasn't expired or and hasn't been
     revoked. Should the key be invalid, error EKEYEXPIRED or EKEYREVOKED will

-- 
2.51.0


