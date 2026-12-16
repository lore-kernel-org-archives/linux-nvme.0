Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F21606A687
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=luC/EPHb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIPnHw+p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=; b=luC/EPHbjuMHYJ
	AB+YMTunllPvkghZFSXoHorj7UabtaswzHz5ce+3pD+dc7gw3Nc0fHYOia8sEO8BvMvA8uWj12vlL
	qvKB+4Qb3QPRZ1XnqRY81ETSHqYrl4ms7JqM127BBTMJTBm2mwP7c17M9zLlIyG2J4PVAyRii7Ghv
	jJw6mn8NElSNPBCxogwmbdUr/MmqBQ+7ULZQvgPJxdDbvfCaRmXqsNPTWiYRfsAcfFRO9ubR/wdgW
	ptI/y1jKtBsd9O8qgz4tOZWryw9/s6BJdnDwONovqiaixfXj6aNoWWNjKRClcPSXstgByDgK5MR/4
	gvuovL4UyRLGcIDQ+6gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnkI-0000000Ddmw-29h3;
	Wed, 16 Dec 2026 12:04:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnkI-0000000Ddmc-0TWR
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:04:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C1C8B41612;
	Wed, 16 Dec 2026 12:04:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85CF1F00936;
	Wed, 16 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422673;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XIPnHw+prW3R9wByW7pvJPJgxtOGCVmnoQ9frcG44E1dOppXe+z8oSWyoLMaBP7G1
	 NDz4D+0HS4JNpERMOnqyexlL7oOLAvZ2XUQWv9wk5aVh4SkqKHjGBtuJsdCdpIWV08
	 jk+PZRFgCHMxx8eQ5rSb0RMjl499vNOLU9lU2VLWjr0SRG4u+KUX+goqUycl1M9xI2
	 0MEaY/4e3cowdcM/yJWntLU+NQfbf14JmjnvnuSgBrb3lYzhHKsib1o8RQU8R4udZ2
	 qsjsuWZ+NLU34b6CPYb+iaZt6/biBLy/ycInopfTjAKglmPx5Zly+YFc2f1rp90ULg
	 eA+CEAGS49+Zg==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:04 +0100
Subject: [PATCH v9 04/11] Documentation/security/keys: fixup function name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=880;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=yIHvpiweIAuxxVqephqS1I279bBXE9X6X4rNhWIZIWw=;
 b=FFtJyd+X7bUya0RW2Gyp2/84ikOkQInfteoQO4uKUF+La5pJbFDvH5blnvHa3bX9Z/5ObNHHt
 rQSIjAsHoRBBcW840yRxpsFoEvmavBhq79Q1gK7Baa+6IjXX+r2biJW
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

The function is called 'key_validate()', not 'validate_key()'.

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


