Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2D9606A323
	for <linux-nvme@archiver.kernel.org>; Sun, 29 Nov 2026 19:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aiNTZIVH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Elt2kXGc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HtB+tFiNtE7q7YcO+qMtsr/rWWR8lpMumxcAJbVxkuA=; b=aiNTZIVHHA8v2a
	pxjReEubnSsbkjisx8dhp+I7FVZ5jU7DemVVFw31D+JTXil7qsFnp3s6Eb6XS5EemJEoHp/Ix2Vx2
	2x5IAVZveBG2QmogviLKqLCA7WZ4QDeR893tkO+ia4Yi2+JkewfmOcFqBOrrNZTylN+kfqIGa6DPq
	oTzPzXZY+uEf0Z3kKf+2VeYOAil3Ykl40OCan0gKVc6lAUZVU/fd1ssCmDBXeMJGBzjotbkyo8Wgc
	i3DkLliTpwqfhwCZKACbXtFNuDQpehpH45CvRu3z1lq/meknumQGQwem8t9VwvBjCZXbns+c73KJl
	3HW1zksToDC1Il6eE+zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXk8b-00000002N0G-3j76;
	Sun, 29 Nov 2026 19:00:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXk8Y-00000002Mzm-1WZ9
	for linux-nvme@lists.infradead.org;
	Sun, 29 Nov 2026 19:00:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 15CD8448B5;
	Sun, 29 Nov 2026 19:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B118C1F00899;
	Sun, 29 Nov 2026 19:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978833;
	bh=HtB+tFiNtE7q7YcO+qMtsr/rWWR8lpMumxcAJbVxkuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Elt2kXGcqCGBm3ZXuHZu/TzadnSEoRczClgQ6YQ8mSfICd/RlLyZHuiGhto4Igcfx
	 fO0cobmgHbiep3jdOh0UqjdzoybrHA5kHcort4NGMG0/R+pyF6dohVHiMrsZyquxfk
	 XyZa9Ref2hmYwV1DBbvrE3PBcVB70b/rPefXcfrmJSOgEwp7X1Ku26bg94TSJmvz3F
	 S4Y/v+7hD8BvMemlYUm/+WXQn11Eorvzf01nXBzksfGR0u5l2uI0pQd4I9VPc3NIrR
	 WfM4VQ8elIYpSiwAhorevSBXQs8+kLKkCXxyizyJuA+9zbE1vExXQtrngDKcaOp1pj
	 O5NwY8/ng3cjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@fb.com>,
	linux-nvme@lists.infradead.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] nvme-tcp: sanitize request list handling
Date: Sun, 29 Nov 2026 13:59:50 -0500
Message-ID: <2026-11-28-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com>
References: <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ adapted to 6.1.y: open-code absent llist node helpers ]

Could you send the 6.6-style backport instead: d6b3358a2813 ("llist: add
interface to check if a node is on a list.") as a prerequisite, then
0bf04c874fcb ("nvme-tcp: sanitize request list handling") unmodified,
so that 6.1 matches 6.6? This one open-codes init_llist_node() and
llist_on_list().

-- 
Thanks,
Sasha

