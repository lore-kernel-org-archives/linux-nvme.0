Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97293606A6A2
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 12:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=igYhOlir;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuA9md09
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yI6dQGQ9KDgwN2p1qquwtQc7hldcfWWPL6+F/pq0/ro=; b=igYhOlirNO0EE2
	aA74JLdXAI8MkAzSKSv2mRC6+GijevjWu70JLFo7eicrdp3ePumC+uCXHHxFomI2Z4D4T1hO0FnAu
	Kuv5Vf7PSZnq7O5V9XAx+scJvRJF54J1qszAPSH+6pXXRYhjLNSY6QKLJ4cUkzdIUSkH9SBpwlPtO
	vxsAwegQmeBJfkifr309mqii9UgUNfCSkKkpyrmTu/J2TruGAmOr5J5cqnn3VbyscuWzCNzR4ZP3y
	osI390KwfCjkKzPqhFZ6YjqX2Supp544fu6ISYdhDu9TU3oPPGMh4vNWQVfNWPKwzsqZhYThGpHmp
	qtuPZ1nTY7N1S8IuvejA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXYF-00000002TVn-0n4k;
	Fri, 18 Dec 2026 12:59:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXYA-00000002TQu-03H4
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 12:59:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0EC4462814;
	Fri, 18 Dec 2026 12:59:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B80551F000DC;
	Fri, 18 Dec 2026 12:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598744;
	bh=yI6dQGQ9KDgwN2p1qquwtQc7hldcfWWPL6+F/pq0/ro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UuA9md09yiW0FPbF7QFdnlTxMFykjfd/ld+PA8ZJXDtiVGeIwLqHiNwLHHTveBLck
	 Trej+731s+VvQqAOfJu6rurC4XZCZ3JoXKomPGX07fgDgktaxFoOVkpk75GpJHSytc
	 9qQof4SlVZ/5pRtsCnqT6p5fmPapsvbbwIPixDir5I2Mvq5p7hDglxblpnbkLgiVnO
	 i3Wc7l9/f8tvNLDx6BfafmAS2KfRw0yhiVNQlVDc17YFg3MvdVze+aXIg1FaqWTapb
	 O31sEGf6riQNBmdm3fPiIOfGItvRQR+whZ6z9JL/pcBgMWMJwk/CTrP4vBgxL3VXNe
	 z/442cb3W/Kqw==
From: Hannes Reinecke <hare@kernel.org>
Date: Fri, 18 Dec 2026 13:58:34 +0100
Subject: [PATCH v11 05/11] nvme-auth: wait for authentication to finish
 when changing keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-dhchap-keyring-v4-v11-5-4f55c49de35a@kernel.org>
References: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
In-Reply-To: <20261218-dhchap-keyring-v4-v11-0-4f55c49de35a@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598718; l=2792;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=xNYk8e6ffau4jMrAS4T++wZFFvHqVVDcUJgQr9vvzto=;
 b=t9mgPsMwDwuWgfFj9Awqcwk7Od7jYZspGZPgZVFTYzSVZzdGI/0dsFLwTsnsKf8aifwl2/kut
 zOcY5mHbZMJD6M4W1gTXFIJlThmy2zHzuHt2Ytu+2uGWqg93QGeOp1m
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

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Tested-by: Martin Belanger <martin.belanger@dell.com>
Signed-off-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/sysfs.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
 	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
 		struct nvme_dhchap_key *key, *host_key;
 		int ret;
@@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
 			return ret;
 		}
 		kfree_sensitive(opts->dhchap_secret);
+		nvme_auth_stop(ctrl);
 		opts->dhchap_secret = dhchap_secret;
 		host_key = ctrl->host_key;
 		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->host_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(host_key);
-	} else
+	} else {
 		kfree_sensitive(dhchap_secret);
+		nvme_auth_stop(ctrl);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }
@@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
 		struct nvme_dhchap_key *key, *ctrl_key;
 		int ret;
@@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 			return ret;
 		}
 		kfree_sensitive(opts->dhchap_ctrl_secret);
+		nvme_auth_stop(ctrl);
 		opts->dhchap_ctrl_secret = dhchap_secret;
 		ctrl_key = ctrl->ctrl_key;
 		mutex_lock(&ctrl->dhchap_auth_mutex);
 		ctrl->ctrl_key = key;
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(ctrl_key);
-	} else
+	} else {
 		kfree_sensitive(dhchap_secret);
+		nvme_auth_stop(ctrl);
+	}
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }

-- 
2.51.0


