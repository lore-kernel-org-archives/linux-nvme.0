Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A4B606A32F
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 16:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpBVzL8Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lc1G/Ejm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6qr3B7Bm1kiNMCLqIoxBVvXzR8zj12su2trmekgT/ms=; b=PpBVzL8YeaG7f9
	heJY+hgvYP8P94V0Rw2e7zkFVnphwW4u1m61ZBMdXUD1AZAM85mq/dHVR9tOkNkU2hgrnf2gcPRcT
	2BKOu7mWV3SZU+O1fVyrGuBDpAXwTBZShmSNs/h5G9dstL43xc8KrH9+q9b5L391oHBRuTU2WrIwZ
	glfwiy53hQSsA4Z9XUD1ozg25jhStR4jWvhTTV4SZ3GObBJHDyNiyTE6vfwBj+nj3d2w2xDiKS+gx
	lf1WDc0AmryNiyg0DsBecbbVru04d904SgRMap87NDTbY1/Ms7iQUWCCNWU8XHuF2u4nA2B/bOsWZ
	kfrggH26HULo8rbHh27w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexD7-000000057Dc-1oUX;
	Sat, 19 Dec 2026 16:23:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexD1-000000057DD-368X
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 16:23:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1DEE541913;
	Sat, 19 Dec 2026 16:22:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0861F000D9;
	Sat, 19 Dec 2026 16:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697379;
	bh=6qr3B7Bm1kiNMCLqIoxBVvXzR8zj12su2trmekgT/ms=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Lc1G/EjmcKH1ER3BN6cHAxt4lcfhYlrvxNb9biF/mcqTJ01aAXPSuKQowcErhPAbt
	 9dCEvXjSxHVqauGmwewIlnjEWdYT/NcoCWKU266US/X+hoc/Oc20r7OgPns7QpfxF5
	 4ppS63GMERjYhEyOIe6f9J+Y2fJPRpMt5QRaO5R47KM1C8VE7Zs0hqeB7VKOXbSNXA
	 LC70IVisxSH1dO+f4l4v4otjhlt3+JxVqG5tp20uw7nTcgM8V449cjY0Ul3Xr2/A0G
	 u0F89BYWNld9/V4LqNSiTb4oU91UMCReKnz1sVoS2MtTC53PyDYj9mkaAkMFZbQ6qM
	 Me+jTfdegD+tw==
Date: Sat, 19 Dec 2026 08:22:57 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chuck Lever <cel@kernel.org>
Cc: Donald Hunter <donald.hunter@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, John Fastabend <john.fastabend@gmail.com>, Sabrina
 Dubroca <sd@queasysnail.net>, Keith Busch <kbusch@kernel.org>, Jens Axboe
 <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
 <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, Jeff Layton
 <jlayton@kernel.org>, NeilBrown <neil@brown.name>, Olga Kornievskaia
 <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey
 <tom@talpey.com>, Eric Dumazet <edumazet@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org,
 linux-security-module@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
 Hannes Reinecke <hare@kernel.org>
Subject: Re: [PATCH net-next v4 00/10] Deliver TLS session tags to
 upper-layer consumers (NFSD)
Message-ID: <20261219082257.1864d693@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 09:48:01 -0500 Chuck Lever wrote:
> NFSD controls remote access to its exports today by IP address and
> hostname. Neither of these are cryptographically secure. For
> instance, a MitM can replace the response to a server's plaintext
> DNS query. As a result, a malicious NFS client can pretend to be a
> client whose hostname matches one that has access to exports it
> would otherwise be denied access to.

Hi! Sorry for the delay, I went on a long vacation shortly after
responding to v1. Came back this week and didn't get to this in
time. Now it's a bit late, Linus may be displeased to see extra 
lib/ code and uAPI that never hit linux-next.

I kicked off the AI review (was gated by YNL bug):
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org
We fixed the YNL problem so hopefully next time it will just run.

Let's revisit / repost after new year, please
-- 
pw-bot: defer

