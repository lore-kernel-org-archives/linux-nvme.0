Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27160606A330
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hpY+73SY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPM/+zjI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BX7yOKUw1yULvFO0F7wyzImgRiDe4/ZUSDbAFKsJZTc=; b=hpY+73SYUEu4Bl
	x+q8GkUHE50Xl5w/GSNyU0yAh4zBzThqMxZjgj+cG/gCRpni3DbddKdcGlYN7J++xWmdK8E1LQZg9
	JZ+WcqKiSmoB+pDwnUgyUseJZ90bGcO4veBmc3OifNABhRHcHiz3AtLgPLfubQ1Xrijlmocfa66Qv
	x3R8lmDlDkUi6gI1QfAns9iRzbpf/FnJJO8Lr2dld+AkPTntshdVjRmznK+gPjJr/1voKGiTcM/b6
	h23bxWK+42rAyjKugeOdcP2Cpq6lc4izyFGZZ/J7N6bTR270kqq/7Py5Phgr9JCHAUvAS7yzjgNd/
	DsUdb0Foc8d58Js9/Olw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauDD-00000008w0T-1rgL;
	Tue, 08 Dec 2026 12:22:27 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauDA-00000008vun-0wxh
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:22:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1711600DB;
	Tue,  8 Dec 2026 12:22:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA851F00936;
	Tue,  8 Dec 2026 12:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732543;
	bh=BX7yOKUw1yULvFO0F7wyzImgRiDe4/ZUSDbAFKsJZTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lPM/+zjIuw96sHJT3EBp4jIt5qkC/1kvkbHFO4pREDiWMfXVpC6NUISv3uGsQ2T+6
	 lldmjhx89uLJD2W3oxODmaF55a2pNr84bCNl3mhCOk3okyB0tk8978yX/hpNx/Z1Ca
	 mgcrcRggIjWVJFbcm4XsZqsiKXnjl+gfbxm1wUJe0TCITKQbDiNiuzjNcYzUTRV/sK
	 aU3n5uxylZMlZAmFwabywxq10JJgsVuV7Y7cjAXhK3TeERkNSHkR7zO7KaxFn7kY/r
	 BHXKWrqrmUAlIk3M+TivksZ5Kryis2wyDMCEzEgoMwjMKM1gMMCa+P5aOC2VYGWcSG
	 vh6LHoBYyjqOg==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:16 +0100
Subject: [PATCH v8 14/15] nvme-auth: allow to update pre-provisioned keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-14-78b559207d47@kernel.org>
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
 linux-hardening@vger.kernel.org, Hannes Reinecke <hare@kernel.org>, 
 Martin Belanger <martin.nvme.dev@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=5444;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=3pQ6Z+j7uqTPLshLPuxBU1LZG7pWxxN+K6M5L7rdutg=;
 b=DbsoNpkt+Wwe5jPEv5JlPZD6jt0hhgCT9PqQ/vTrz94ZImocTYWJfDqKtWB8K6/PvESBMmvAq
 1gN1UnBcX7aCvmVOd1zn2dI0vV6K26QLyXZmciABDqZjBmeQQ3aHJNw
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

As we're passing key serial ids between fabrics options and the
actual nvme controller structure we can implement key rotation by
allowing the key contents to be updated (ie calling 'keyctl update').
This results in the key serial to remain stable, and we just need
to do a re-authentication with the new key contents.
In order for this to work we need to disallow changing of
pre-provisioned keys from sysfs, and implement an .update callback
to the dhchap key type.

Suggested-by: Martin Belanger <martin.nvme.dev@gmail.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/sysfs.c | 106 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 88 insertions(+), 18 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 47e36e1f37c6e4ae9aae84d0b3ba2226ade39bc4..d27bcc75392a25ba3c110e511896418da74b3a12 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -854,6 +854,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	char *dhchap_secret;
 	bool generated = false;
 	size_t len;
+	int ret;
 
 	if (!ctrl->host_key || !count)
 		return -EINVAL;
@@ -873,16 +874,41 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	}
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->host_key;
-	if (old_key && key_serial(old_key) == key_serial(key)) {
-		dev_warn(ctrl->device, "using existing key %08x\n",
-			 key_serial(old_key));
-		old_key = key;
-	} else {
-		if (ctrl->host_key_generated) {
-			dev_dbg(ctrl->device, "revoke host key %08x\n",
-				key_serial(old_key));
-			key_revoke(old_key);
+	if (old_key) {
+		/*
+		 * Pre-populated keys cannot be changed; key rotation
+		 * has to be done via 'keyctl update'.
+		 */
+		if (!ctrl->host_key_generated) {
+			if (key_serial(old_key) != key_serial(key)) {
+				dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
+					 key_serial(old_key));
+				mutex_unlock(&ctrl->dhchap_auth_mutex);
+				ret = -EPERM;
+				goto out_revoke;
+			}
+			old_key = key;
+		} else {
+			/*
+			 * And only revoke the key if it's not the configured
+			 * key, otherwise it might be used by other controller
+			 * instances (and will be revoked when freeing fabric
+			 * options anyway).
+			 */
+			if (key_serial(old_key) != ctrl->opts->dhchap_key) {
+				dev_dbg(ctrl->device, "revoke host key %08x\n",
+					key_serial(old_key));
+				key_revoke(old_key);
+			}
+		}
+		if (old_key == key) {
+			dev_warn(ctrl->device, "using existing key %08x\n",
+				 key_serial(old_key));
+			old_key = key;
+			key = NULL;
 		}
+	}
+	if (key) {
 		ctrl->host_key = key;
 		ctrl->host_key_generated = generated;
 	}
@@ -894,6 +920,15 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 	return count;
+out_revoke:
+	if (generated) {
+		dev_dbg(ctrl->device, "revoke host key %08x\n",
+			key_serial(key));
+		key_revoke(key);
+	}
+	key_put(key);
+	kfree_sensitive(dhchap_secret);
+	return ret;
 }
 
 static DEVICE_ATTR_ADMIN_RW(dhchap_secret);
@@ -936,6 +971,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	char *dhchap_secret;
 	bool generated = false;
 	size_t len;
+	int ret;
 
 	if (!ctrl->ctrl_key || !count)
 		return -EINVAL;
@@ -954,16 +990,41 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	}
 	mutex_lock(&ctrl->dhchap_auth_mutex);
 	old_key = ctrl->ctrl_key;
-	if (old_key && key_serial(old_key) == key_serial(key)) {
-		dev_warn(ctrl->device, "using existing ctrl key %08x\n",
-			 key_serial(old_key));
-		old_key = key;
-	} else {
-		if (ctrl->ctrl_key_generated) {
-			dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
-				key_serial(old_key));
-			key_revoke(old_key);
+	if (old_key) {
+		/*
+		 * Pre-populated keys cannot be changed; key rotation
+		 * has to be done via 'keyctl update'.
+		 */
+		if (!ctrl->ctrl_key_generated) {
+			if (key_serial(old_key) != key_serial(key)) {
+				dev_warn(ctrl->device, "cannot change pre-populated key %08x\n",
+					 key_serial(old_key));
+				mutex_unlock(&ctrl->dhchap_auth_mutex);
+				ret = -EPERM;
+				goto out_revoke;
+			}
+			old_key = key;
+		} else {
+			/*
+			 * And only revoke the key if it's not the configured
+			 * key, otherwise it might be used by other controller
+			 * instances (and will be revoked when freeing fabric
+			 * options anyway).
+			 */
+			if (key_serial(old_key) != ctrl->opts->dhchap_ctrl_key) {
+				dev_dbg(ctrl->device, "revoke ctrl key %08x\n",
+					key_serial(old_key));
+				key_revoke(old_key);
+			}
+		}
+		if (old_key == key) {
+			dev_warn(ctrl->device, "using existing key %08x\n",
+				 key_serial(old_key));
+			old_key = key;
+			key = NULL;
 		}
+	}
+	if (key) {
 		ctrl->ctrl_key = key;
 		ctrl->ctrl_key_generated = generated;
 	}
@@ -975,6 +1036,15 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
 	flush_work(&ctrl->dhchap_auth_work);
 	return count;
+out_revoke:
+	if (generated) {
+		dev_dbg(ctrl->device, "revoke host key %08x\n",
+			key_serial(key));
+		key_revoke(key);
+	}
+	key_put(key);
+	kfree_sensitive(dhchap_secret);
+	return ret;
 }
 
 static DEVICE_ATTR_ADMIN_RW(dhchap_ctrl_secret);

-- 
2.51.0


