Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31357606A322
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mnQlw/T/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkJpmH50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c3SWbU2ZenIPefMKAdEfTCah7HPAtxqcasmM1euDS4g=; b=mnQlw/T/N+pHNo
	WzN/YwXTtK6oQPCgYbwuaIgPka6Xf0U47/ov13y6roSWSRtJw6MOJSEFMWCZUewuo5vB1y8RC5+Oh
	lPL6eYaknYSmpgvbJIjcn2qyJp1xdrK0mYzf08kcGtpDcQ9nuy7yGgVcBzXPF6X/Rpn+ed+7dJRhD
	+kYGk12WpYauKUjH4ZX9TttftUiweOHls9bh5RXuV+wzWQTDwqHXp+l5zdrJqFyZHKNlONVdEgEA2
	xrjQBJG4L9WBNGDTMRL8FXY4KuIL1Q+sMOP59unPi7AaP+SNHAzOwuqm3IaUeh8hgqHs6FktWVaiE
	/34pFviIq2LjjULkfDhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7l-000000064yh-3kB7;
	Mon, 07 Dec 2026 14:55:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa7k-000000064xS-1AOf
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 14:55:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D9F840625;
	Mon,  7 Dec 2026 14:55:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392741F00A11;
	Mon,  7 Dec 2026 14:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655327;
	bh=c3SWbU2ZenIPefMKAdEfTCah7HPAtxqcasmM1euDS4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kkJpmH50VbHKsk67ckKCKQHkinoFonCByPcm9kiyIZalZfe5jjKkGk/GujC3I/FnZ
	 BTlon+pnv2eQvMBKTA5Y9XVLEEg77S82UqmSmPmvtvXgeAwrLJ1tRWkrRahrnLRwqx
	 7Kj78k3Rflkl/Ci8D2Co90z2pV2NCo0+TUIwO9qA1eW7G/DVNaq8xUBXW/Bg3sN/lj
	 2L+NcGK0R/nPxziMx+uxHXb0p9h6s/yo32dwAwRpaCmHJ/mV5zZ7O1kgTyQB6t7oph
	 gbG6d6OZf/srfpPtz5/k7XLFlzvRMYUqYQuyRBvGtirxxB85Nv771m1Iv32ln7nVuo
	 G08vh5n3lWXnA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()
Date: Mon,  7 Dec 2026 14:53:30 +0000
Message-ID: <20261207145416.3697979-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvme_tcp_alloc_ctrl() calls __dev_get_by_name() without holding
rtnl_lock(), racing with concurrent netdevice registration and removal
and risking list corruption or use-after-free.

Use dev_get_by_name_rcu() under rcu_read_lock() instead.

Fixes: 8b43ced64d2b ("nvme-tcp: use __dev_get_by_name instead dev_get_by_name for OPT_HOST_IFACE")
Closes: https://sashiko.dev/#/bug/linux-8edcdd49-7446-4c9f-86a0-f1b1561c3867
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/host/tcp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index cf3c98b188bd..5102ca33fdfc 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3374,8 +3374,13 @@ static struct nvme_tcp_ctrl *nvme_tcp_alloc_ctrl(struct device *dev,
 	}
 
 	if (opts->mask & NVMF_OPT_HOST_IFACE) {
-		if (!__dev_get_by_name(current->nsproxy->net_ns,
-				       opts->host_iface)) {
+		bool found;
+
+		rcu_read_lock();
+		found = dev_get_by_name_rcu(current->nsproxy->net_ns,
+					    opts->host_iface) != NULL;
+		rcu_read_unlock();
+		if (!found) {
 			pr_err("invalid interface passed: %s\n",
 			       opts->host_iface);
 			ret = -ENODEV;
-- 
2.56.1.915.g69d5ec7298-goog


