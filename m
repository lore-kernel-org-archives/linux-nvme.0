Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7848D606A33B
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 12:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S5ZczIQO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqY8ZIgu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5EGgG7iAHRsIkjXClnjf/Z7dYKAiqLutc88QvLWMVQw=; b=S5ZczIQOqHT68h
	7ecHhJANqFAoW33UdxfkKEpUmP1C8nv5X/GpXRQK2doS4uaqk1ebh1zPqBOfhLGlhprgPMeGpjY8i
	bw5lVfcUpCsGHOKYDks0wSRjw3YzFE6ixROjuJqbp98ahwlpYVdN2gHY+HgslEeJAPhBj2IeDRXAX
	igmpir0a8c6/JQCXndgLmsnxELVkFpAoGTQl8JjPqxMHovW/UbOJwm3b3yO0dVdaaSXP57I6C1jUj
	DPYxPQRQxRzR2aDamrd1Hdy9SerFEEjHUrI5fiEZ9rT4vZjuVm/N1496FHfD1dAUw8tnHh/2bUgBz
	SyDa+DC7fjOtT/bO530w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauD2-00000008vkg-0nZj;
	Tue, 08 Dec 2026 12:22:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauD0-00000008vhi-46Z1
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 12:22:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B974345605;
	Tue,  8 Dec 2026 12:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EAD1F00A04;
	Tue,  8 Dec 2026 12:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732534;
	bh=5EGgG7iAHRsIkjXClnjf/Z7dYKAiqLutc88QvLWMVQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LqY8ZIguA0Hp9cqv2Z9vAxQNvBWYyztKr8ZAR0wtnT4JJLYmgHFvGUfoZumjgNlu0
	 mm0V0PhhJpm/BlZe9PKKpBAx+rrajWCyas13T3OeVCEwS8i5IMIix1Y+Q2xD1qi/TG
	 RfXz2/ebw4eUmtvp33ANlf6GXFe6UXKapMvpLf7fv0aFdXEWolJlCU8zgjabyoccsj
	 AoSaGxeFUgYXR5Pz+EvLAXs7kfaOwJ6yhhxtO6m3/lne7ahX77elobqNxIZpZ/QJBN
	 f1lwrcf91wu5mIgZxEWYI0O0FWDZko3O/V7RX/venFxIn/tiSYO/vafPgTjbaDvUzr
	 xKy7E+OSYYltw==
From: Hannes Reinecke <hare@kernel.org>
Date: Tue, 08 Dec 2026 13:21:14 +0100
Subject: [PATCH v8 12/15] nvme-auth: wait for authentication to finish when
 changing keys
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dhchap-keyring-v4-v8-12-78b559207d47@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796732478; l=1263;
 i=hare@kernel.org; s=20260619; h=from:subject:message-id;
 bh=c8velmTJMi6sVtZcQdGfUuzVPDE5VCwUYSteY2iq4qY=;
 b=y7DLFAKpMQ2wJkE1PtLBwC1SfsZkjuG0HPGls281pv/+MFVklvyqOFljC/5X7ggxBK5/RL/cH
 S5+WwMsAmpGBZJBLqhZ+oGgViCFSC5fViJWyX7xFJxXqFtP85fPt6+3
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

When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
to complete on all queues. Otherwise the user might change the keys while
authentication is in progress, causing the authentication to fail and
I/O to be interrupted.

Signed-off-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 drivers/nvme/host/sysfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 768e167cb283c52e9b5f492c133972ce59edcf48..47e36e1f37c6e4ae9aae84d0b3ba2226ade39bc4 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -892,7 +892,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
-
+	flush_work(&ctrl->dhchap_auth_work);
 	return count;
 }
 
@@ -973,7 +973,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
-
+	flush_work(&ctrl->dhchap_auth_work);
 	return count;
 }
 

-- 
2.51.0


