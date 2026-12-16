Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17008606A68E
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AsRiHkmA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdnTw/eM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qz7PidehpR8VC5yo0tHsKqa5tc9Y6TCGsvSEKLXYdTc=; b=AsRiHkmAKcD42n
	ufElNHx0JtU6bL9jBa6Cv0LRy2ouQ65ShWD9YI5DahW540nsh0KD4+CoR58NLhIhFbkknBreFtNA1
	CldU+tYCXda4567K59cW9TBdd5ZTefDD2Fl0hUCLwf4uBNG+zD7CEUwK+uNijXMWQB4z7N2Apd0Qh
	Nt3rDwjXhqP493Du2of5V+sPcBG7pPFMVXmiMKVak/kBey8Eecl6yKcQsM9rcNTkFK2vsPYZkmEkh
	Iy1GvKWGlNCfAOj7m74C9lY08rLtDI2zIEhJ0PeQMwjZwao5GDLB8PjQWCPK6b7hXGZr/zv6EnuXp
	F/UytIHuPVeYK/U269Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnkN-0000000DdrG-3FfQ;
	Wed, 16 Dec 2026 12:04:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnkM-0000000Ddq7-1BrU
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:04:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EFB643CAB;
	Wed, 16 Dec 2026 12:04:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2291A1F01567;
	Wed, 16 Dec 2026 12:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422677;
	bh=qz7PidehpR8VC5yo0tHsKqa5tc9Y6TCGsvSEKLXYdTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SdnTw/eMd9r5eeIOgdzahpn7XWabghNf91RixLy8VGhuiQV4islKmWL++oEtB/UFj
	 Bzzc1Uq39EGTsmX6AvINy8yQ/HPHc1EF1hTwjUXpUXUinKrbCHILkXE4FZdt4EzoKu
	 17sirm/e69+1ndSOxD0MXHWdZlKDYj7TzvJuzq2j2QztepSjjxd8OErvLJWPVMSmQO
	 Td7T2HCXf9LA8ia570JHwFAJtFupDPZRO1d1NJfp3eSItMpliDlseqbV/v2vgU9oqf
	 drPIGfWM/r6D5DhpLK1qJIjVoA9ZApRyd3fKkMS9rlReknKo9to2+qHCP21JwLT32h
	 SJiUm/Jo6n8ng==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 13:04:05 +0100
Subject: [PATCH v9 05/11] nvme-auth: wait for authentication to finish when
 changing keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dhchap-keyring-v4-v9-5-6fa48550137d@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797422652; l=1975;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=j82uZ6uuMtyCmY9tNF0axd8tpD3xlsyNbXy4LmC5BnE=;
 b=byCSgoW93AZ1uMey258MJapNCl9Hcjr8XsWt61k8Nn7Yag7UCQbtt0BePwpXl7uGFkPv9mfIQ
 p2zn7dcoWrQCzHnL9WO6yN1U12sQHpZts/BShaV2w9Gb8h3Nh1XWfq0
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

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 drivers/nvme/host/sysfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 35f871e3e0c0ae49b390f0fb64c538796207a98f..6097a6795bba8babf884f18eecb7e7c4d66d074e 100644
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
@@ -864,7 +863,9 @@ static ssize_t dhchap_secret_store(struct device *dev,
 		kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
+	nvme_auth_stop(ctrl);
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }
@@ -900,7 +901,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	if (!dhchap_secret)
 		return -ENOMEM;
 	memcpy(dhchap_secret, buf, count);
-	nvme_auth_stop(ctrl);
 	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
 		struct nvme_dhchap_key *key, *ctrl_key;
 		int ret;
@@ -921,7 +921,9 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
+	nvme_auth_stop(ctrl);
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }

-- 
2.51.0


