Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70228606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 17:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YqI4/7IK;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hoKDWmlW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CowCFx6lxJtqX8sXNJ2jtNS4HkIjJcPPofwT0o0qHCE=; b=YqI4/7IKFcDKkxPKggnsR2Aa/9
	U/GHQzFmwZm6hppTeWEq+7VUh+wjAH4iq/bfDor4PJFJJtqC9H+4FCHkc9FvOjgStZ42TegyaTvsO
	Y5FPRi34NSIZD9f3Dt3+hHg5kOODxhbkXQhNJxNr7N9UL90IJQy3H0BXn0oYlFdM31l18LWpSHkPi
	jvVjnnC56+VHecHLYpt2+7VTRoqbo1Yq+MtPs6d3Li++oTuorSCeQQaj+GZD50YeTu4rEKm//J4UW
	Z8PFk2lHcHfQCK6yQUNGuOFB4DdBVSfae7sqzsaWBHGDK5oMbNcuY6ACEbLHlORjcTJJI+97musEw
	dwZr2vMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRN8-00000003Nfs-04Rg;
	Sat, 12 Dec 2026 17:59:02 +0000
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRN5-00000003Ndg-0hWG
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 17:59:01 +0000
Received: by mail-qt1-x833.google.com with SMTP id d75a77b69052e-55e31e33b00so17607781cf.1
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 09:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797098338; x=1797703138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CowCFx6lxJtqX8sXNJ2jtNS4HkIjJcPPofwT0o0qHCE=;
        b=hoKDWmlWlJVUCO+hUxXyf98d85+TVSOjHNrg5PYB3xkqpvyQHHl305B3F5IeZgTSix
         S9zi+VufnJLOHCNG/fRdG4RZd3FjfOiUe4wklcd34Vop0IBBgEf8Kl8a3IWIdY4PZIfm
         Dpefj7ljkSY9+SmL+qQxT4/GbsOnLP0NY3wq3g1rykWcy+h3jhoUwWEtC0JeGkuqGHv6
         el0f2bKM06kyUzhp62MOQekgNK0qcl7PebdX99kbVEBY3JwX8v6gW3Fv3WYwrUGcJPr2
         sjwaAh0K93HBksGMQNlo6NSiv0cTFBF5GhLs67amrf3FnnfrCrlhWXKmhe+HSMEiXB8Q
         t9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098338; x=1797703138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CowCFx6lxJtqX8sXNJ2jtNS4HkIjJcPPofwT0o0qHCE=;
        b=Y4CYJWRL06mR5Sd93cZHSmO/KR+2xe4DCcn6h4RFOfNq95L93OE5WitT3qRDo6LyeH
         ebUfPkPtFfHiQ5F0jpbVzabnKK7FJwhEHSWUC1Seuq4yTyS/WPzrNCZOjjjeWf1hhLeu
         wFFjhJbzqRD/9mwfV0KD50R2O49mg3mCt9Ob13QFG5PycPfM5QyHrL+nuiVpGq/ZDb0S
         VJ4CEmpOxhVlHbzHhWV9ty+dGseHE+iEbmFqL2ZcFKXtI61bngOP1WOfLcwdqGsDiS/K
         B0gRX5/rGOin3GZ2+3L2QSkIGM6TR8UeBDOteP/aKDx72ms/VUWsjTNjgRI89wPaSnfg
         PHEQ==
X-Forwarded-Encrypted: i=1; AL+hErHyX2ZWATsuUMB+QEPF6FIDfGj5+luB+q/0ESbo05FFIJU7PM8L47D09yxpptNnlOCiAPjNVNolxp/6@lists.infradead.org
X-Gm-Message-State: APuU4Z9yPZwxK8dHVxfvHA6xm8h9rh1d8F+Xrz8n6EZyPZ3xFNGfoQAa
	VjFKOxHMj1iAr0hNr1u4yTTCLYsQul1CqFlkCfkarsoIlim/9fYQ1Z2aVG4O0l4luFA=
X-Gm-Gg: AZFdTZeafE6s2LaVr4JjSlftD0mkpg4djDIkfOhqrzAt0KE1jlru4AE6IM+2oXRuyQ/
	kcC/fnOPWUDHyQHTpEpv3qIHlBvI8hSAA9sJ0NdUbnDKQHnu725EL+DcF239MoNDjOTF1z6UbRi
	F2wh5rlslkWDXSG8b3NU+A7QzUWXh6cFglgj/8ui/XvJWyUpo4N6zN6avArR5eZ3tCzT+lNM786
	p4DTOr64U90xoR3UJ3ZbC9JrUFprjULw0Fh0iCNe8ODNCFlfSCYIlOmQbXVBmeQeAV7wIeQ1Mlk
	4zG4zZYWz6kCngR8bxqE/vzC9exF86SGqTi3RzCPHGJtbsBL8nXKA3b3xdyR86dMlceh2sIjm1P
	5V00xvdUjKM7ZSAAD6/0CJ2mEld5pb0dhBHDuC3rRN9TV8k/s9zlFfj483K5P39m4e+ypER46DE
	gu/mull6bIsXZo8gOV7Ysy+pUEUAI4kyCmZDhyVBqDjstlbLt+iokBfMtxtQ6ThWCq9D/6gUvnB
	M3ihGTxN44q5x+RmU8svAIc9XYHGoC5GDwKDJGRqZ1AnOBX8wbDXJ2+lovd24G8qkNNULiooR60
	DD0jU74QMu7ILRUIGUeZPt3HP6V3v8isqWXppjEMsDaRIZS1cFDApi+cJyd3LRK6Oc6ivmEXiBc
	dBX5nyufJfTEbhnXRYCOzJqw=
X-Received: by 2002:ac8:5751:0:b0:54d:8cea:50bb with SMTP id d75a77b69052e-55ea9dd21fbmr33064381cf.66.1797098337869;
        Sat, 12 Dec 2026 09:58:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a791b72sm42155321cf.24.2026.12.12.09.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 09:58:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-auth: generate a DH key pair for each transaction
Date: Sat, 12 Dec 2026 12:58:56 -0500
Message-ID: <20261212175856.36822-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_095859_526490_E260812E 
X-CRM114-Status: GOOD (  22.21  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_setup_dhgroup() generates a DH key pair when the controller is set
up, so nvmet_auth_challenge() uses the same DH value for every
authentication transaction on that controller. Generate a new key pair
in nvmet_auth_challenge() for each Challenge and free it after
nvmet_auth_ctrl_sesskey() derives the session key. This moves the cost
of generating the key pair from controller setup to each Challenge.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 23d20e47c809 (arm64 QEMU, KASAN, ffdhe2048): one DH
value in a connect and two reauthentications before, three after.

A reproducer is available on request.
 drivers/nvme/target/auth.c             | 134 +++++++++++++------------
 drivers/nvme/target/fabrics-cmd-auth.c |  21 ++--
 drivers/nvme/target/nvmet.h            |   8 +-
 3 files changed, 87 insertions(+), 76 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 3cbe90a432ef..c48d4ffa6c63 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -57,22 +57,14 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 int nvmet_setup_dhgroup(struct nvmet_ctrl *ctrl, u8 dhgroup_id)
 {
 	const char *dhgroup_kpp;
-	int ret = 0;
+	struct crypto_kpp *dh_tfm;
 
 	pr_debug("%s: ctrl %d selecting dhgroup %d\n",
 		 __func__, ctrl->cntlid, dhgroup_id);
 
-	if (ctrl->dh_tfm) {
-		if (ctrl->dh_gid == dhgroup_id) {
-			pr_debug("%s: ctrl %d reuse existing DH group %d\n",
-				 __func__, ctrl->cntlid, dhgroup_id);
-			return 0;
-		}
-		crypto_free_kpp(ctrl->dh_tfm);
-		ctrl->dh_tfm = NULL;
-		ctrl->dh_gid = 0;
-	}
-
+	if (ctrl->dh_gid == dhgroup_id)
+		return 0;
+	ctrl->dh_gid = NVME_AUTH_DHGROUP_NULL;
 	if (dhgroup_id == NVME_AUTH_DHGROUP_NULL)
 		return 0;
 
@@ -82,45 +74,12 @@ int nvmet_setup_dhgroup(struct nvmet_ctrl *ctrl, u8 dhgroup_id)
 			 __func__, ctrl->cntlid, dhgroup_id);
 		return -EINVAL;
 	}
-	ctrl->dh_tfm = crypto_alloc_kpp(dhgroup_kpp, 0, 0);
-	if (IS_ERR(ctrl->dh_tfm)) {
-		pr_debug("%s: ctrl %d failed to setup DH group %d, err %ld\n",
-			 __func__, ctrl->cntlid, dhgroup_id,
-			 PTR_ERR(ctrl->dh_tfm));
-		ret = PTR_ERR(ctrl->dh_tfm);
-		ctrl->dh_tfm = NULL;
-		ctrl->dh_gid = 0;
-	} else {
-		ctrl->dh_gid = dhgroup_id;
-		pr_debug("%s: ctrl %d setup DH group %d\n",
-			 __func__, ctrl->cntlid, ctrl->dh_gid);
-		ret = nvme_auth_gen_privkey(ctrl->dh_tfm, ctrl->dh_gid);
-		if (ret < 0) {
-			pr_debug("%s: ctrl %d failed to generate private key, err %d\n",
-				 __func__, ctrl->cntlid, ret);
-			kfree_sensitive(ctrl->dh_key);
-			ctrl->dh_key = NULL;
-			return ret;
-		}
-		ctrl->dh_keysize = crypto_kpp_maxsize(ctrl->dh_tfm);
-		kfree_sensitive(ctrl->dh_key);
-		ctrl->dh_key = kzalloc(ctrl->dh_keysize, GFP_KERNEL);
-		if (!ctrl->dh_key) {
-			pr_warn("ctrl %d failed to allocate public key\n",
-				ctrl->cntlid);
-			return -ENOMEM;
-		}
-		ret = nvme_auth_gen_pubkey(ctrl->dh_tfm, ctrl->dh_key,
-					   ctrl->dh_keysize);
-		if (ret < 0) {
-			pr_warn("ctrl %d failed to generate public key\n",
-				ctrl->cntlid);
-			kfree(ctrl->dh_key);
-			ctrl->dh_key = NULL;
-		}
-	}
-
-	return ret;
+	dh_tfm = crypto_alloc_kpp(dhgroup_kpp, 0, 0);
+	if (IS_ERR(dh_tfm))
+		return PTR_ERR(dh_tfm);
+	crypto_free_kpp(dh_tfm);
+	ctrl->dh_gid = dhgroup_id;
+	return 0;
 }
 
 u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
@@ -207,6 +166,56 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	return ret;
 }
 
+static void nvmet_auth_sq_free_dhkey(struct nvmet_sq *sq)
+{
+	if (sq->dhchap_tfm) {
+		crypto_free_kpp(sq->dhchap_tfm);
+		sq->dhchap_tfm = NULL;
+	}
+	kfree_sensitive(sq->dhchap_pubkey);
+	sq->dhchap_pubkey = NULL;
+	sq->dhchap_pubkey_len = 0;
+}
+
+int nvmet_auth_sq_gen_dhkey(struct nvmet_req *req)
+{
+	struct nvmet_sq *sq = req->sq;
+	struct nvmet_ctrl *ctrl = sq->ctrl;
+	const char *dhgroup_kpp;
+	int ret;
+
+	nvmet_auth_sq_free_dhkey(sq);
+	if (ctrl->dh_gid == NVME_AUTH_DHGROUP_NULL)
+		return 0;
+
+	dhgroup_kpp = nvme_auth_dhgroup_kpp(ctrl->dh_gid);
+	if (!dhgroup_kpp)
+		return -EINVAL;
+	sq->dhchap_tfm = crypto_alloc_kpp(dhgroup_kpp, 0, 0);
+	if (IS_ERR(sq->dhchap_tfm)) {
+		ret = PTR_ERR(sq->dhchap_tfm);
+		sq->dhchap_tfm = NULL;
+		return ret;
+	}
+	ret = nvme_auth_gen_privkey(sq->dhchap_tfm, ctrl->dh_gid);
+	if (ret < 0)
+		goto out_free;
+	sq->dhchap_pubkey_len = crypto_kpp_maxsize(sq->dhchap_tfm);
+	sq->dhchap_pubkey = kzalloc(sq->dhchap_pubkey_len, GFP_KERNEL);
+	if (!sq->dhchap_pubkey) {
+		ret = -ENOMEM;
+		goto out_free;
+	}
+	ret = nvme_auth_gen_pubkey(sq->dhchap_tfm, sq->dhchap_pubkey,
+				   sq->dhchap_pubkey_len);
+	if (ret < 0)
+		goto out_free;
+	return 0;
+out_free:
+	nvmet_auth_sq_free_dhkey(sq);
+	return ret;
+}
+
 void nvmet_auth_sq_free(struct nvmet_sq *sq)
 {
 	sq->auth_expiry_active = false;
@@ -218,6 +227,7 @@ void nvmet_auth_sq_free(struct nvmet_sq *sq)
 	kfree(sq->dhchap_skey);
 	sq->dhchap_skey = NULL;
 	sq->dhchap_skey_len = 0;
+	nvmet_auth_sq_free_dhkey(sq);
 }
 
 void nvmet_auth_sq_destroy(struct nvmet_sq *sq)
@@ -229,14 +239,7 @@ void nvmet_auth_sq_destroy(struct nvmet_sq *sq)
 void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
 {
 	ctrl->shash_id = 0;
-
-	if (ctrl->dh_tfm) {
-		crypto_free_kpp(ctrl->dh_tfm);
-		ctrl->dh_tfm = NULL;
-		ctrl->dh_gid = 0;
-	}
-	kfree_sensitive(ctrl->dh_key);
-	ctrl->dh_key = NULL;
+	ctrl->dh_gid = 0;
 
 	if (ctrl->host_key) {
 		nvme_auth_free_key(ctrl->host_key);
@@ -412,16 +415,16 @@ int nvmet_auth_ctrl_exponential(struct nvmet_req *req,
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	int ret = 0;
 
-	if (!ctrl->dh_key) {
+	if (!req->sq->dhchap_pubkey) {
 		pr_warn("ctrl %d no DH public key!\n", ctrl->cntlid);
 		return -ENOKEY;
 	}
-	if (buf_size != ctrl->dh_keysize) {
+	if (buf_size != req->sq->dhchap_pubkey_len) {
 		pr_warn("ctrl %d DH public key size mismatch, need %zu is %d\n",
-			ctrl->cntlid, ctrl->dh_keysize, buf_size);
+			ctrl->cntlid, req->sq->dhchap_pubkey_len, buf_size);
 		ret = -EINVAL;
 	} else {
-		memcpy(buf, ctrl->dh_key, buf_size);
+		memcpy(buf, req->sq->dhchap_pubkey, buf_size);
 #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
 		pr_debug("%s: ctrl %d public key %*ph\n", __func__,
 			 ctrl->cntlid, (int)buf_size, buf);
@@ -437,15 +440,18 @@ int nvmet_auth_ctrl_sesskey(struct nvmet_req *req,
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	int ret;
 
+	if (!req->sq->dhchap_tfm)
+		return -ENOKEY;
 	req->sq->dhchap_skey_len = nvme_auth_hmac_hash_len(ctrl->shash_id);
 	req->sq->dhchap_skey = kzalloc(req->sq->dhchap_skey_len, GFP_KERNEL);
 	if (!req->sq->dhchap_skey)
 		return -ENOMEM;
-	ret = nvme_auth_gen_session_key(ctrl->dh_tfm,
+	ret = nvme_auth_gen_session_key(req->sq->dhchap_tfm,
 					pkey, pkey_size,
 					req->sq->dhchap_skey,
 					req->sq->dhchap_skey_len,
 					ctrl->shash_id);
+	nvmet_auth_sq_free_dhkey(req->sq);
 	if (ret)
 		pr_debug("failed to compute session key, err %d\n", ret);
 #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 8b60065cbc2d..acbfcd082b44 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -158,12 +158,12 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 		 data->hl, data->cvalid, dhvlen);
 
 	if (dhvlen) {
-		if (!ctrl->dh_tfm)
+		if (!req->sq->dhchap_tfm)
 			return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
 					    dhvlen) < 0)
 			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
-	} else if (ctrl->dh_tfm) {
+	} else if (req->sq->dhchap_tfm) {
 		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 	}
 
@@ -438,12 +438,15 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 {
 	struct nvmf_auth_dhchap_challenge_data *data = d;
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
-	int ret = 0;
+	int ret;
 	int hash_len = nvme_auth_hmac_hash_len(ctrl->shash_id);
 	size_t data_size = sizeof(*data) + hash_len;
 
-	if (ctrl->dh_tfm)
-		data_size += ctrl->dh_keysize;
+	ret = nvmet_auth_sq_gen_dhkey(req);
+	if (ret)
+		return ret;
+	if (req->sq->dhchap_tfm)
+		data_size += req->sq->dhchap_pubkey_len;
 	if (al < data_size) {
 		pr_debug("%s: buffer too small (al %u need %zu)\n", __func__,
 			 al, data_size);
@@ -462,15 +465,15 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 		return -ENOMEM;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
-	if (ctrl->dh_tfm) {
+	if (req->sq->dhchap_tfm) {
 		data->dhgid = ctrl->dh_gid;
-		data->dhvlen = cpu_to_le16(ctrl->dh_keysize);
+		data->dhvlen = cpu_to_le16(req->sq->dhchap_pubkey_len);
 		ret = nvmet_auth_ctrl_exponential(req, data->cval + data->hl,
-						  ctrl->dh_keysize);
+						  req->sq->dhchap_pubkey_len);
 	}
 	pr_debug("%s: ctrl %d qid %d seq %d transaction %d hl %d dhvlen %zu\n",
 		 __func__, ctrl->cntlid, req->sq->qid, req->sq->dhchap_s1,
-		 req->sq->dhchap_tid, data->hl, ctrl->dh_keysize);
+		 req->sq->dhchap_tid, data->hl, req->sq->dhchap_pubkey_len);
 	return ret;
 }
 
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 2c2460ef5e2b..7800d9a2d3f1 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -176,6 +176,9 @@ struct nvmet_sq {
 	u32			dhchap_s2;
 	u8			*dhchap_skey;
 	int			dhchap_skey_len;
+	struct crypto_kpp	*dhchap_tfm;
+	u8			*dhchap_pubkey;
+	size_t			dhchap_pubkey_len;
 #endif
 #ifdef CONFIG_NVME_TARGET_TCP_TLS
 	struct key		*tls_key;
@@ -312,10 +315,7 @@ struct nvmet_ctrl {
 	struct nvme_dhchap_key	*host_key;
 	struct nvme_dhchap_key	*ctrl_key;
 	u8			shash_id;
-	struct crypto_kpp	*dh_tfm;
 	u8			dh_gid;
-	u8			*dh_key;
-	size_t			dh_keysize;
 #endif
 #ifdef CONFIG_NVME_TARGET_TCP_TLS
 	struct key		*tls_key;
@@ -1014,6 +1014,8 @@ static inline bool nvmet_has_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq)
 {
 	return ctrl->host_key != NULL && !nvmet_queue_tls_keyid(sq);
 }
+
+int nvmet_auth_sq_gen_dhkey(struct nvmet_req *req);
 int nvmet_auth_ctrl_exponential(struct nvmet_req *req,
 				u8 *buf, int buf_size);
 int nvmet_auth_ctrl_sesskey(struct nvmet_req *req,
-- 
2.53.0


