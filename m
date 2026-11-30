Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856AB606A329
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vK4QEjXv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlMCYq28
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kKCzgaC25lTG0m6yLL23fIvQKkYQXeu5MVPZr6eXHDI=; b=vK4QEjXv2UBXGxPiE0e/G9D16w
	gac13+m20l94fXoZgyXNpk4cPSlfrIcnL0tU1hERxi6oowIJxJzQ9cdVymUiArihs8m/qhoMOX60L
	xJgzQCHyjrt6qn1Ok7Rhjr/QKq0f2gT5IYXeABdVYr1Vn1NfvN4koSxmwNokQq3c2WHFHC2geru2I
	c+pvmwOpwBpOVpSgxVQLynCzlKsqjY+1wwRhtOSSjod4OOac6i40t8vVaplcKOwylLaBPwhn5DqoS
	DUOJZ7zdnpwNgvokPPwzsVrSL7t/Q/ucb0w12lTBtVt78MwNkGMyXTXtqHIRqZZhBJa0OQOafUatX
	TSA4q+lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ZC-000000054YV-0oDs;
	Mon, 30 Nov 2026 15:45:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3Z8-000000054Xy-0LrX
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:45:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83C39447D3;
	Mon, 30 Nov 2026 15:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB811F008A0;
	Mon, 30 Nov 2026 15:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053517;
	bh=kKCzgaC25lTG0m6yLL23fIvQKkYQXeu5MVPZr6eXHDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AlMCYq28xWbllEcG24e36lFwo4/yLIkO3LPX7UFWx5zDWSkwoHjL2ZgpG9SZk0nlO
	 r5ggskTOvuSUuKlPcywsTI/fEiOhrBQ5O6KW3ve3xy86U9gQ/2t+0bd7wr0a/Emtgi
	 3fCxp59PzxLoMwUYS03LpHtbOkhKWebxmQbO/jP0tZa2KLS5bqeN+njFZc/BZkZmi5
	 k+USsUlNZngxBQUlVCzpUMQ3eQPjA2Uf0izKnoy4DfkGua8j5AFu3lqkPODlKcRzw6
	 Xy0d5IB7bvDrxxARqtGrCFVh1/WkZPVqbjqADzdoGw4iIe9IF9lhktU07a4HaqtsS0
	 yC6BE8EmcterQ==
Date: Mon, 30 Nov 2026 08:45:15 -0700
From: Keith Busch <kbusch@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	linux-nvme@lists.infradead.org
Subject: Re: (subset) [PATCH v2 0/2] nvme-tcp: fix the R2T send/receive race
Message-ID: <aw2aCy_9Ttcpo_rv@kbusch-mbp>
References: <20261124051041.3099796-1-zhenwenliang@google.com>
 <179554149285.3972980.13710554314293175293.b4-ty@kernel.org>
 <CAE3ZW7uKLR-MU7taHU+SCTHjWn_NDx22Xf_wRsrezAt3y8F3GQ@mail.gmail.com>
 <CAE3ZW7tUK5CSccxMPv8kFc=m3gBBYcT_+hmkJq+OPZxEvth9kw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAE3ZW7tUK5CSccxMPv8kFc=m3gBBYcT_+hmkJq+OPZxEvth9kw@mail.gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 09:53:22AM -0800, Zhenwen Liang wrote:
> Sorry, I see now you only took 1/2 -- please ignore the 'drop 2/2' part.

I think b4 is a bit too subtle on flagging the "ty" on a series as a
subset. It looks like it only has a way to modify the subject, but I
think it'd be more clear if there was something in the body to indicate
only parts were applied. So I sent a proposal to the tools here:

  https://lore.kernel.org/tools/20261128203718.662862-1-kbusch@meta.com/


