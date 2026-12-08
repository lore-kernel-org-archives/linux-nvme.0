Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B913606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wtlHJbcf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SY74rJlD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bx/EzmtC/MiOhBmvLUWwpdFLirFtsngcsleHCB+RFb8=; b=wtlHJbcfphRSAv
	JqqP3xiGRkBJaHZgsdAkiVplXPTHIjLe2ZTWf3un+9x0VNP6xVUE3Ax6ujCaCWJiLRCkiG5BBxYjy
	+PI8xwdFS3g8CtwJzdioN+JRhQEaRsDfdQ34+9JnLx9+DFZm9tjucvczplDkO5GTo6oNeP082EfGa
	MdJb+pYNo9GHUC+SbcuBSMu7Vs9GvB1rIGZ4uScBM9MINN87mANpXOwhh2gokKzanAMIu364orF/O
	8goRfKR4c1wawfmmMOuNs158Rxm+2FoFf+gmDYxJCuuz3ybSigdmmxQkP3jTBTuhX9hsfWLmi845H
	EJDvXI9ba3i/+psdKbsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauDF-00000008w47-2vTJ;
	Tue, 08 Dec 2026 12:22:29 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauDE-00000008w1c-1yP9
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:22:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E351961DEA;
	Tue,  8 Dec 2026 12:22:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93511F0092B;
	Tue,  8 Dec 2026 12:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732547;
	bh=Bx/EzmtC/MiOhBmvLUWwpdFLirFtsngcsleHCB+RFb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SY74rJlDAaZFmTOT6jPl5B9GIDh3XffP9NFs6fcN2ElndMEW3b5mMsiT78s4m13H5
	 tYOzNKrxn9cyXpHHYGQFkEwqStApZnOElgbOwJfbWN83L9jhM2Ec56G5gQp4r+HaKa
	 IATWgHeRBAjoz1Ydjbch4wX328SgsF+S3ywAGmftEceYRwkLJF9h3PtDEQkBHWTker
	 EVhw6V3TC+oDZONX+TpsE2Jlh2Tpb3K70julCr53jg2AU/yLNgsye0Ts0Y09m0WJNe
	 0OyFzmLUdl27qyIlNsjZBYHdYV22T50eJyluw1TPjohkeDuR0bOYwU9h98Nj+7/t6x
	 szJtFvLW1sTmw==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:17 +0100
Subject: [PATCH v8 15/15] nvmet-auth: do not allow to change
 pre-provisioned keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-15-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=2781;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=WX530d43eVWH/mKSl4yi4+0bnzXvf2pABSCUzYVGSw4=;
 b=It0kBisz6Sa2UPZC5QCuCaN5qWDLxZQDqjWBUJcv2ejYU9/ohSV6622cjab2syF/T6o6t5JxS
 J8jNdfRgprDDeDZSS5A5t+v4RlCDXvFcKloLJ5UrU/8LC7C5kBOMdhp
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

Pre-provisioned keys can only be changed by updating the keys, the
keys themselves cannot be rotated or removed while in use. So disallow
key rotation when the original keys are pre-provisioned.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/target/auth.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 3ee2b887d4dd3b6bf55deda9d1c2bbc6c8bc9577..2a8dcb199aca618142f2c73064d6c6a506016f26 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -20,7 +20,7 @@
 #include "nvmet.h"
 
 static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
-				 struct key *new_key, bool new_generated)
+				 struct key *new_key, bool new_generated, bool force)
 {
 	key_serial_t old_key_id = 0, new_key_id = key_serial(new_key);
 	struct key *key = NULL;
@@ -28,6 +28,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 
 	if (set_ctrl) {
 		if (host->dhchap_ctrl_key) {
+			if (!host->dhchap_ctrl_key_generated && !force)
+				return -EPERM;
 			if (host->dhchap_ctrl_key == new_key_id) {
 				if (new_key && new_generated)
 					key_revoke(new_key);
@@ -41,6 +43,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 		host->dhchap_ctrl_key_generated = new_generated;
 	} else {
 		if (host->dhchap_key) {
+			if (!host->dhchap_key_generated && !force)
+				return -EPERM;
 			if (host->dhchap_key == new_key_id) {
 				if (new_key && new_generated)
 					key_revoke(new_key);
@@ -73,8 +77,8 @@ static int nvmet_auth_update_key(struct nvmet_host *host, bool set_ctrl,
 
 void nvmet_auth_clear_key(struct nvmet_host *host)
 {
-	nvmet_auth_update_key(host, false, NULL, false);
-	nvmet_auth_update_key(host, true, NULL, false);
+	nvmet_auth_update_key(host, false, NULL, false, true);
+	nvmet_auth_update_key(host, true, NULL, false, true);
 }
 
 int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
@@ -87,7 +91,8 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 
 	if (!secret || !strlen(secret)) {
 		down_write(&nvmet_config_sem);
-		ret = nvmet_auth_update_key(host, set_ctrl, NULL, false);
+		ret = nvmet_auth_update_key(host, set_ctrl, NULL,
+					    false, false);
 		up_write(&nvmet_config_sem);
 		return ret;
 	}
@@ -98,7 +103,7 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 		return PTR_ERR(key);
 	}
 	down_write(&nvmet_config_sem);
-	ret = nvmet_auth_update_key(host, set_ctrl, key, generated);
+	ret = nvmet_auth_update_key(host, set_ctrl, key, generated, false);
 	up_write(&nvmet_config_sem);
 	key_put(key);
 	return ret;

-- 
2.51.0


