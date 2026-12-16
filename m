Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F001606A336
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 16:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mj1jOVIj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQLOxXy7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qcg+71zfnkb2++L72HMyUfC/EreuCwwkJVzHpZ441+g=; b=Mj1jOVIjufMjn5
	dse7l3vzK+1n4lu53IQscWRVBdtx2hogl9n548YbjqjxPeBPx69ly01lpYiOtF1mJSdnIv7JPYsUW
	YyM4dwDVM6pQws5wJ+rVtjhjKqXTJnn4kTVaaIizk0nCQXfN7aRnucNf+s1qKTAnUJQ1ohFj5jJvj
	JYBr2JmAPbwnubjJdqJlZ5K/PIPhGhtwVmbokf5CqL1c5n6HHuT5IizDg/SB74x86ZP5LnIV8ttrs
	4P8DGuTyMqMs05yGBG+CBDY5CjHF9Nu33enTpmmTGgt55JdIbW3CURJm0H1nlp0fdz/BtAitBmmA+
	W5LNp92uPDGLYpkDbbIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdryT-0000000EQDy-0gvQ;
	Wed, 16 Dec 2026 16:35:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdryR-0000000EQC6-3qAW
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 16:35:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A62A1415C5;
	Wed, 16 Dec 2026 16:35:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5D081F01562;
	Wed, 16 Dec 2026 16:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438927;
	bh=qcg+71zfnkb2++L72HMyUfC/EreuCwwkJVzHpZ441+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XQLOxXy7wQPpofjlN8J6ZFZrGfFHBNW72htHJYj25e3oV80dlDyJry6Bf98zf82j8
	 jVsM7el8FB4vQbW5nX69xNB9On9ZVbn15kEaUcvPjn3RCL8THiNr+ffEPRi8O7gynb
	 2clTUOlrE9m8gmk8et3XqNgnllrjXbTHRKagokOMJdHpFU8Tmac1zTzNzQSN+rnZgd
	 iL9h/CLKo4dyzfKER3063eiqRlYrLDHvYghq6ZR5kvi3H11zyiViTbXWcVVftK69Pd
	 5/o7jhrW0T+0/+ofiZYdCrtjhnpFwgiD+os5FRh2m9v4Tv+dy7rJBdwN7aIJkebZrn
	 ZPOiLuIS9Wsjg==
From: Hannes Reinecke <hare@kernel.org>
Date: Wed, 16 Dec 2026 17:35:00 +0100
Subject: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-dhchap-keyring-v4-v10-5-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
In-Reply-To: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797438901; l=1303;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=E+43cMAVsgZBl8BwOu5/VXadqDqfp+4+NW8uk0mvpR8=;
 b=zhtfHMosLX1zavNr00jmnWPtcWluRvYtleVjdfPveFrNlKHcnVFTD5efMUN4nElnOvDwMmnJc
 +Fwhdzcobs5ARHXEtSC8BElS2Kh+BkdQGSARGnMuDre7a4MKxIPJeeJ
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

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 drivers/nvme/host/sysfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 35f871e3e0c0ae49b390f0fb64c538796207a98f..45aeb858bb23af19f12653680d422391eab08a95 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -865,6 +865,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }
@@ -922,6 +923,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
+	flush_work(&ctrl->dhchap_auth_work);
 
 	return count;
 }

-- 
2.51.0


