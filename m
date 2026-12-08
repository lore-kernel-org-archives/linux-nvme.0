Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8DB606A330
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MwNScA2x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hgul2fjC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=; b=MwNScA2xi/r54n
	+rZd93y8LwZpeQgW5rWOtdKFnpvz4lxvtz4dV8GRe+uOOCGNGO81jdzWNSZ0+2kx72COp1IGwTY17
	FQJKfCla6LGuNcgTTlWY0xPAZkHFfwGrnCDNFdrCd+TYJpdfgcNdX25zy98HhVyoHzVaporw4Bbcq
	iKU5UFq7bb4x6c9n4iRFOGXxIzHbPwMlV0APfLj6y0T1GntDqk8VPdQbAuMWanq5hfllEeuzwaWAz
	6pHfJwRSA37RimGETk3iDPsqeWjMzfVcTvPZwaZQNufoRqbrqCerPZNkj30LYTWol4uTKlh7izIbP
	4/8LgvAllOQupcu8/Now==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCL-00000008vAD-3iEm;
	Tue, 08 Dec 2026 12:21:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCK-00000008v9U-1nYU
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:21:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC92544FA0;
	Tue,  8 Dec 2026 12:21:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6741F0092B;
	Tue,  8 Dec 2026 12:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732491;
	bh=0LeLyBADe6salKRTLXF/AVOG0zXQ+7N6DOyTKM8bTU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hgul2fjC0KFqWKwDl8wKOmT2bjdWJOLfCNLINQpWzCYO/vC3/PL1lzI45YwS5AuNW
	 9QOfDd9fxidb7lP+b3Nfkzm/XWP1D7kjbMkHjsM7/6bWaRslyYjZC8wHKdwgCdG3fM
	 whXcpGGD5Ct6Bgd0t10GYPZOi+pVYawuprB+kYKc943YyBg/OUw1LedJcWSuWlAXEA
	 eMbWPU9x46hYcJENifsxYd8QzOrFWm20d2QzEp1qkE83V57zJIeKNt/qDTW7gy1Dv2
	 t+J9mCtYOd2JxDqNcXEqz3hf25qXzZ0xtoLt9fi2bOzqGi6Jg4LPMjzZAfOzJ5wlWH
	 Yxi6eqGObzDng==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:04 +0100
Subject: [PATCH v8 02/15] nvme-keyring: use user_describe()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-2-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=1207;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=kAKIcbQAcNi6lms7j0mLUTg5SVbk+fSdLiDpRBTBzL8=;
 b=+APEqmzxFY4d3/J6u79Qu5o3u6vDf6gkLnrYaXCEtWrMsUeXazF2sQrEzXjPtwulF6a5dVkKs
 aPfy54ok/poDx2aVDhjbGKV+qeExUzL/Za2aO5/forrWlk4lfYjFqiB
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


