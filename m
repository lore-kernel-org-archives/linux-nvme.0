Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE483606A33A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 11:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lit4eZkB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HT03lLLp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hq2pNMwMrol0FrqM0r32AN8yx08m4TVpu6bvNRjhOnc=; b=Lit4eZkBAL4BAPXTPhlIlbwxwY
	Zqlxwtq3OWgTVw1O4ORh3qBo4sTTjOraalUcO+fHkAXO8mZQoqZG0EBz6De3+FbPqrg7tvYYLQO14
	Q4QLCBEti/9puRnmjSOkD/WjHlzGFUFPBnZ6x6yplmWvn6mmm+VHsn+EvPzR5rXPlJKeRB4AwBRPs
	Utb547MaBPyyDjRUjf1q2m/88pFvwcaLhzb1qBaHwneu3sC8cxpoeAym++V+bjmhB6G63ESTWKufW
	zWbOiJgdTJAk+UsVfXNGF1XUtVpNoVDfQ8Io8W2OmwUUPV4p9+kDfPOMC+bbr15AHTQfa5pt5N1vL
	QmIwMqZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcMW-0000000Emwy-47Gb;
	Thu, 10 Dec 2026 11:31:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcMV-0000000Emw5-2Mxc
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 11:30:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BE244044A;
	Thu, 10 Dec 2026 11:30:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 233661F0092B;
	Thu, 10 Dec 2026 11:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902258;
	bh=hq2pNMwMrol0FrqM0r32AN8yx08m4TVpu6bvNRjhOnc=;
	h=From:To:Cc:Subject:Date;
	b=HT03lLLptcqrmGuHAtI9WfGakh9jDv9GKFuuDWyedbTWBvPN0+Gd6qr/5+aJXd/a5
	 jlmbrSq88irZ8O3VY3hw53zL8u8v7vDMdAYLJC2biqpFbpDCYvI3UmZwtVrTIzZHB0
	 7/ThukV+SDvYHAVro93dGMtRLOGetUiYthjLyoPJ57/E67osy+ed50K0jDgfyYdIll
	 9AmQUmpandMNhu7jckePlBkzw+FjneZAnMoS/cKGTCXbWgiL7oUf4XufgLN8AYPaB1
	 2Rn1wKcQuv+go7nu/6lbZqEKUWLVwlTxHlTWAuA8C+w9yV4/IkRKpp5VGZltnEw87h
	 T8S2D4Jzfxmuw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2] nvme-tcp: Use RCU-safe netdevice lookup in nvme_tcp_alloc_ctrl()
Date: Thu, 10 Dec 2026 11:30:46 +0000
Message-ID: <20261210113055.2110235-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

v1 => v2:
 - Drop the redundant local 'found' boolean and release RCU directly in
   both the success and error paths as suggested by Christoph Hellwig
 - Rebase onto nvme-7.5 (adapting to ctrl->net and dropping the seven
   already-applied patches and two upstream duplicates)

 drivers/nvme/host/tcp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index df6670e0fd79..4a2f27a8b91c 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3452,13 +3452,15 @@ static struct nvme_tcp_ctrl *nvme_tcp_alloc_ctrl(struct device *dev,
 	}
 
 	if (opts->mask & NVMF_OPT_HOST_IFACE) {
-		if (!__dev_get_by_name(ctrl->net,
-				       opts->host_iface)) {
+		rcu_read_lock();
+		if (!dev_get_by_name_rcu(ctrl->net, opts->host_iface)) {
+			rcu_read_unlock();
 			pr_err("invalid interface passed: %s\n",
 			       opts->host_iface);
 			ret = -ENODEV;
 			goto out_free_ctrl;
 		}
+		rcu_read_unlock();
 	}
 
 	if (!opts->duplicate_connect && nvme_tcp_existing_controller(opts)) {
-- 
2.56.1.987.g2ec0ab4260-goog


