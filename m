Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E34606A334
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 13:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SD7oSEH/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvJribD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aNBLEkcNFN5rnv+gtorYv50V5WkMLPnhQ1yKlu4wGdA=; b=SD7oSEH/LVGNWY
	caUhWRSUj1yF9D9ojuoUR5FfJSxtPcT4Pr7CsQ0fxrVaGTnRQFjWdI7IEAZgAivDEG5uWMjBo9sp+
	USX4F2x7WBW0/raKg/5EcuvW5zd1evC+DtCDmyu1OaG9F0J1H0tH7SyoRQzGvFb4ZmqqVLuphIrCd
	W7dn+WS8c667TqvsHJYLUKI/RCsmAbRSIRjDg6D2rg9qLLJgznEDRBLL5C0QRgX0XWalRLNWMIsWb
	BO5CimIhS0AK++LVPo2B9OGXPvQh/I7cdUoSVP/o2kc1NWc5vqb6CA+yZ3sWdRRozZXhCBYuWGIOo
	mWVEz7E59kGFMbiEyr7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKK-0000000866i-3E3T;
	Mon, 21 Dec 2026 13:21:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKJ-0000000864v-1aqx
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 13:21:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 274DC4406A;
	Mon, 21 Dec 2026 13:21:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147FE1F000D9;
	Mon, 21 Dec 2026 13:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859279;
	bh=aNBLEkcNFN5rnv+gtorYv50V5WkMLPnhQ1yKlu4wGdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OvJribD/VKu+taLZDQVX8gmhnBYaYR9+vKelVdoo7dmrYa3Z1n/j923kfu5kS6wsx
	 sBcrH4yEoZmNvtuu14u9odk4V13vDanO35vbkgf+l/p7eiYSMwdKemgoluhZTV5lme
	 mtjB4j1WRYvYTWiuXZZiN4MZacQ6eul75TVeR5+/Cc2Y48TyPw+2k1s/OQ5YCgMtPv
	 t3jjdELB6HxI9xputp7YByleTLGQew2jD4hUdKAhSW6hlP8GdCTHA1pGonqsC7rEG2
	 4mgcRy0Ut1FyI5AmyYWcJtiKbEfCYj9NX9FlVbw5YWz7PFkP6GDM9xUwLT4mlLQsDn
	 8IJw1Hsf8SGhg==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Cc: Daniel Wagner <wagi@kernel.org>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 4/5] nvmet-fcloop: do not clear nport->tport in fcloop_targetport_delete()
Date: Mon, 21 Dec 2026 08:21:12 -0500
Message-ID: <20261221132113.1887818-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221132113.1887818-1-sashal@kernel.org>
References: <20261221132113.1887818-1-sashal@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When nvmet-fc releases a deleted target port of nvme-fcloop only after
a target port of the same name has been added, the new port is lost:
del_target_port for the name returns -ENOENT and rmmod never returns.

fcloop_targetport_delete() runs on the last reference to the old port,
which can be after nvmet_fc_unregister_targetport() has returned, and
clears nport->tport whatever port it holds by then. Both fcloop paths
that unregister a target port take the port out of nport->tport first,
so the clear can only hit a newer port. Drop it.

Found while reviewing a fix for a report from slockdep.

Fixes: d6c40d87e7fe ("nvmet-fcloop: track ref counts for nports")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fcloop.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/nvme/target/fcloop.c b/drivers/nvme/target/fcloop.c
index 0dcc4f028e744..2eeb249ad62eb 100644
--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1137,7 +1137,6 @@ fcloop_targetport_delete(struct nvmet_fc_target_port *targetport)
 	spin_lock_irqsave(&fcloop_lock, flags);
 	if (!test_and_set_bit(PORT_DELETED, &tport->flags))
 		put_port = true;
-	tport->nport->tport = NULL;
 	spin_unlock_irqrestore(&fcloop_lock, flags);
 
 	if (put_port) {
-- 
2.53.0


