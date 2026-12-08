Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEE5606A32F
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jcGJtZHO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MS4cR4yZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=; b=jcGJtZHOSqlX6j
	K9EcKeE5FLXIsk68+7Cx2vUQXNA/Xs7uR6wnJt/ElTbc+qEDLx5cYd71ZaJxlkARrPDY/qPNZuc42
	jcY4yhL9pefwJaGlATGfQlxHH6+n/Jl5bfODyW8vHZeaCHcvhyW9WUOJU+j+qxVUnMvNHGQ7A5wnu
	aNnr8SIinO41WTZyq5BvVtnGpBhIsMonqIraIse5dCX/EjCwRRdtuXBzcDui1diySDg7x5d4gNtba
	sDVGUgDnfUgLwqqRiPYiPIuee07bWuQ7LhTJSjpCu3MhXWEswuVZTICBX4ZhEUJW7pbqAT7bDRYf2
	BrXLzjIAXye3hsV7RsiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCT-00000008vDV-38L2;
	Tue, 08 Dec 2026 12:21:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCT-00000008vD5-0TLl
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:21:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CAF561D99;
	Tue,  8 Dec 2026 12:21:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2051F0092B;
	Tue,  8 Dec 2026 12:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732500;
	bh=LYH/RuGe2aPlDUYuIjnhsmnOEU9dOO/cT5aSku50wtw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MS4cR4yZmHosOiU0DZE+JfaGveLSKmAU4QdnSHFM0gRk+ZIzZZbkT9Cpy8cLme473
	 F3rsWoO7Hqgx39OGFPVOcesPEO2U5iOjnuHjyGA05fUBNd0ozLGgdkvptp9yUv9tLx
	 KSeEoZKDZG3u/SSqYlH7TEbIPKdSrIRinQK555URE85eutrp1P+X5NBd9KAcxuBhZG
	 stSB77hGssiKbgJKkAxEwfWYaRG12ogR3jNtDJFBUdpeWyn7cPUDC1tBxMvVMuscv2
	 hA5J4sJ2cekd0p6GZ67LdOUEj/gBPWU6HYIeCn35+tv8mNC5O8FavRV8gDOkExFLNK
	 y7dw3pKr5mvaQ==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:06 +0100
Subject: [PATCH v8 04/15] Documentation/security/keys: fixup function name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-4-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=880;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=yIHvpiweIAuxxVqephqS1I279bBXE9X6X4rNhWIZIWw=;
 b=/D+hcL85uBqCwV6/EFmY+BgDTPpX+JnqXiSFoW8WqDb5Eq80VvCib9G4u//wGO75zVfBy6Nz/
 ScVIHdxsj0WDPpEhra8rvGZj5doZZZavZK9QLI61BSFjK+hibR0lGRi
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


