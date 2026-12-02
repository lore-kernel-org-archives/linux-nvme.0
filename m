Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8513606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 13:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0aHCkgVB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCxpyywv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q4Ho/tgiqMj1FdzxU/TWY5ltIggSobNLL6DhM5Itkso=; b=0aHCkgVBq/Xvup
	W6To02cbI+D67pdtMvXminkjw/AwPmuBnhDLPo5kQXk10Rpr6tK1jBGg8orPickbGoyhCohHPXmxk
	WjWG39xCChmVMcvZ6Zh2BV9kGY0KWjW+CtPgqxadt1RnUUbtTtu/qWXeVvtO0LiAoQLgwhDS05LVn
	dwINkN21JqRQJfNkmBuQQVAxWNBY8GRXLe0wZrfbJKQMTU1On3MKAKmVWLxlE0uXNcWcc3ay7IDpQ
	XOZPBZm2PkDGQMLZm3iu/zL0mjqOGJWpz0zTfdz8wRGSkmIwd2vJFF5JPmq8yGTE+XP9Pg6VLqhzE
	XD7i1Dbbz3jA898MGzeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhW-0000000BdCc-2CJA;
	Wed, 02 Dec 2026 13:48:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkhV-0000000BdCO-1NNe
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:48:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04A8F40BD3;
	Wed,  2 Dec 2026 13:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A131F000C1;
	Wed,  2 Dec 2026 13:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219328;
	bh=q4Ho/tgiqMj1FdzxU/TWY5ltIggSobNLL6DhM5Itkso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eCxpyywvCH+ufbHuddJhh34LEbPPqIR706Zz9BxxBmQwnhzsZyyth/hJJftbjSB5l
	 5EHzykCXpHkBHCcW+sF/27ch4bSB06Fc985AQ69I4U39ph0ip42yQAgTt2rOMQZTvF
	 1WjH+FbH/QlT9zJ+9+R+FJFi+IQibt9JRUCLv3HAb3dX5GKQYkd/59sZ/nKHCSW1D3
	 zbNFr7Y1kyK7JB1jlCU8fllIlxJTVu57IryDjyYDSHpXqGPJaNznTQNuVN8N/0gRB6
	 hcJI1f5W9C1mz7T4q+opWtUaBsFpZjMv+o0JLyejyz5zYuNEt5me1UnR7deAwO8neE
	 4z3B0tTtONyVQ==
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
Subject: Re: [PATCH 6.1.y v2 0/2] nvme-tcp: sanitize request list handling
Date: Wed,  2 Dec 2026 08:48:14 -0500
Message-ID: <2026-12-01-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
References: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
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

> This 6.1.y series replaces v1 at
> <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com> per Sasha Levin.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha

