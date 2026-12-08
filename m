Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA67606A33A
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rreJyEpa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZOLTrvB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9QqXi/4aJ/VuedpT2NxhZp5IaNsj4GPfNQ3Vebica1U=; b=rreJyEpalAjqjY
	wL8pZ3XhqP68EaPnkaCnoIh1ietzrHk16Ou3H+CQOo0Q1pUeznh96mzgoJTa/U81U5CtslfxQ+Pvl
	WnN0gBn55aMFF9IWzO0RhdX24Y0CQbzMCSOzhnhVfGo9SHdjaZL8I5y2GL6QuXzko+2rZo3PnciaJ
	CDxX6Ne2DpalWJQ3hgZwqq097fXXj9T2j8ho6B6TE7bStKkfkmO7evQ3V4rBzEfbDkbLeFCgnd2cn
	qWwVEEXu266DQDlZLoNL8z4GTh5Yv9GaiiwifqBPuFptIQwi3TsdK1J3xjE1pIKJjSLcyP62XUj5A
	PdrQV9QLZgC0uENqkH7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCy-00000008vgC-06aM;
	Tue, 08 Dec 2026 12:22:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauCw-00000008ves-30qP
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:22:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75CF3404A0;
	Tue,  8 Dec 2026 12:22:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843161F00936;
	Tue,  8 Dec 2026 12:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732530;
	bh=9QqXi/4aJ/VuedpT2NxhZp5IaNsj4GPfNQ3Vebica1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dZOLTrvB/Mx18mohOovsn6VDB8cW9/ke58L6FxlQDs+BmM29EfrXP/k1dSfsr/ifp
	 WvjZsxTKNKtrgTuMITvxoAQnBsn0xLWy0yzHCWBw73ky4yxU/g62+/eLn/BxMPSHZR
	 IbrQtJA+m5awP573Qi5n3hLuyHJSZ9AF6KhrWjhfXGp+l0Qtb3MrcST8SYsptgjdoS
	 xw2+L/d8B24ZcJtRwDMlwErVjLeN2+Ve3ajGbIE/rX+ke/ZDdT4B/0cJESg1lbo8qT
	 fVYcyXzm2yL+Gbw0KXlnUbKm/cByYFRNaTCsPy7YpnlBS3utA0zMxA4XaabwsIov3L
	 gVCt2qnRzh29w==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:13 +0100
Subject: [PATCH v8 11/15] nvme-auth: allow to specify the key by key serial
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-11-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=1472;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=dtzcUaUIRIchiTUZybgg0znbNoFl5THxmmWzHiCVCKw=;
 b=gfaJHFXsjd+aP4NGEY1DDqoOJQohdxOrgNUJv7cbVmO6IGJHTTYmsql9kAyHFR1eYu0mA8AlH
 QLA8MhdABoGCRGwlHL6x3QZb+pZSDR2bAyHb99wNkwPBdU090bncCUw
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

Update nvme_auth_extract_key() to accept a key serial
number in addition to the existing input formats.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/common/auth.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 15e72fe8868af5698809cd6634a1f1f1da11ca2d..1760182e1d120812d35f5d477292b5035f0e2796 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -148,7 +148,7 @@ EXPORT_SYMBOL_GPL(nvme_auth_hmac_hash_len);
  * @generated: indicate whether a key has been generated
  *
  * Extracts or generates a key from @input.
- * @input can either be a key description or raw key data; in
+ * @input can be a key serial, a key description or raw key data; in
  * the latter case a key is generated from @input and
  * @generated is set to 'true'.
  *
@@ -158,7 +158,18 @@ struct key *nvme_auth_extract_key(const char *input, size_t input_len,
 				  bool *generated)
 {
 	struct key *key;
-
+	key_serial_t key_serial;
+
+	/* Check if @input is a key serial */
+	if (!kstrtos32(input, 0, &key_serial) && key_serial > 0) {
+		key = key_lookup(key_serial);
+		if (!IS_ERR(key)) {
+			if (!nvme_dhchap_validate_key(key)) {
+				*generated = false;
+				return key;
+			}
+		}
+	}
 	/* Check if @input is a key description */
 	key = nvme_dhchap_psk_lookup(input);
 	if (!IS_ERR(key)) {

-- 
2.51.0


