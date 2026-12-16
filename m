Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92527606A337
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fdOGrO1F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ShvV7gVl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=; b=fdOGrO1FheAIAO
	e4+qoHEQBMrr7pgOSdLgI1Y9rCNl+yb8Q8JPliAE80PCL46UeknOhu+lZKKqS/Yn5P4sKkcfcg+VQ
	z9DsKXKZsxcL6ovjoMarMxv/TW09GUsBvlV5Tb2IRgsfa4xOnGpjmaSZPxbKZ9cw+jG/Gs4E0RCOy
	XEhYbNelYFkFg8BTryBwzstvFNeo7sUKJMWq44Kmu92LkraZ/1RPwXcaBpf6Hg+DdysfbcPeuwhFM
	JdjVU/hoBa+DxqWOu6jIG1ZUxfeNnEcQbNoUrrNsS8lwasBG+ZWlYtkDVFhmvHenXp3/l6mvGB2Ie
	+H/XIF5dZDin/UrGcurQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnkB-0000000Ddib-1HLn;
	Wed, 16 Dec 2026 12:04:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnkA-0000000Ddi7-0mEL
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:04:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 73A6862784;
	Wed, 16 Dec 2026 12:04:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1E81F01566;
	Wed, 16 Dec 2026 12:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422665;
	bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ShvV7gVl9Ijfu38xsK6nsZjCKYxAF/uCSn3V5Tt7sKU0iilTjfbqsGAkp8udjqlMs
	 WFdArDZD784NYlE0aNoN7MkZYs1H/2weWpYXDSaHjorj2dbCXW0z+XFrGkMxACPwAa
	 xRg8lCg3mQ8Bm5U8Fl9IfOkBlThO4SDwxxGOT09nc6bZISjIeQSXXgANXM2VJXqDeN
	 b7fN7C46aQiYFhRrZ5M6LlJ8Q3fYeSf8efLtR/V5NRi5s+78G0CnC2QPG6naeqMz6p
	 ynZcSPSCvSLEvMS4Ot/69X+myoOnS/6kBpUsP+cZTkriRtsEvaGjqcPQ0iTcQ1VtNx
	 REkqWl6Y6vSng==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:02 +0100
Subject: [PATCH v9 02/11] nvme-keyring: use user_describe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dhchap-keyring-v4-v9-2-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=1207;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=kAKIcbQAcNi6lms7j0mLUTg5SVbk+fSdLiDpRBTBzL8=;
 b=SMkSHY4efZClYi2evLzc9+d+pDxXC3UJqbqKVZ+vdsDWdsgDIcDZBNz7ou2r3tDLMWFytPCWu
 UILJrMKkHS6BX2AMiuWe8dKy1oviQrM07ppp22wVlOI8PQxDXcu4seG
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
 drivers/nvme/common/keyring.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
index 87cb51e1f5a7f330af4705f4058f661d15f5984a..f3b6fb60b312be8160135d497ada0c31bae2ef0d 100644
--- a/drivers/nvme/common/keyring.c
+++ b/drivers/nvme/common/keyring.c
@@ -42,12 +42,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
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
@@ -85,7 +79,7 @@ static struct key_type nvme_tls_psk_key_type = {
 	.instantiate    = generic_key_instantiate,
 	.revoke         = user_revoke,
 	.destroy        = user_destroy,
-	.describe       = nvme_tls_psk_describe,
+	.describe       = user_describe,
 	.read           = user_read,
 };
 

-- 
2.51.0


