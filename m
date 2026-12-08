Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C878F606A330
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k25CFBPA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fs3q+dSF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o8EFuU7je9fLwUCBqKe7WQ7LIjFeg0Qv+u3aktpVFNw=; b=k25CFBPARTrNwuBK8t/Rwr70B9
	MICKf5ABkH3x/9Ee/jaulvBjXbKZk7lKtZnUY3QkI9IbqME4DOSuxRNpgXDg7KPNFFkfeB6pI83dw
	ViGIeNEF3B/pQ9sCXyXbqeQ/6LIENaAjGfUJGkCsJ+jRY8prmMbYh865XoloSiXLf60L6CpmmBSfB
	vumqP3HpF1euyTQKeTP6DZzSLkj+SQCDK5/CxFDPmixWIgULsBaxZs8E2/BRwBHwR8REwMeinNROB
	rotOEzphVxLtq77oxetcCHJABYAiAqf7RJ3OK6jyC7xWQTUyuAveboFkXsRV14Y+Y5sasaNM2nRSk
	VTkFUm/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarxf-00000008gwq-2BIX;
	Tue, 08 Dec 2026 09:58:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarxW-00000008gvF-3zTK
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:58:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6349F43CF2;
	Tue,  8 Dec 2026 09:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3867A1F0092B;
	Tue,  8 Dec 2026 09:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723885;
	bh=o8EFuU7je9fLwUCBqKe7WQ7LIjFeg0Qv+u3aktpVFNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fs3q+dSFtNqS1AP55h9ohyvkyQEGuLNvnvf/xFl0NZ+39DXKTsIcqiaPnObwAq6KF
	 YWrE/f8M7FOm6THf+0AHza6Dfhh39cR6Qqvoi1teuYE3XubJqayN/9pD05agZd/1Xq
	 E3hfjSOXA+EWBedvwbyltJAEZ4Fcr9GjR0X2nGBOAFGk/DRF2fpuINJTXeiARgrs1C
	 hsmW0zCykbMRQlf/TbTnOCafAfJwK6a2xXecC1XuP4HXx3ZX+qoi6QHhLmmqhaa9+P
	 OqOXk/FMQWs4V+xs3D3z7VBsLkM72b7dNRkQbfdSMc8tW8XcWGpD/o86zBwW7wbxdD
	 qv7pCiM9OURsg==
Date: Tue, 8 Dec 2026 09:58:00 +0000
From: Lee Jones <lee@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <20261208095800.GQ12361@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-11-lee@kernel.org>
 <20261208094325.GI2592@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208094325.GI2592@lst.de>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Christoph Hellwig wrote:

> On Mon, Dec 07, 2026 at 02:53:30PM +0000, Lee Jones wrote:
> >  	if (opts->mask & NVMF_OPT_HOST_IFACE) {
> > -		if (!__dev_get_by_name(current->nsproxy->net_ns,
> > -				       opts->host_iface)) {
> > +		bool found;
> > +
> > +		rcu_read_lock();
> > +		found = dev_get_by_name_rcu(current->nsproxy->net_ns,
> > +					    opts->host_iface) != NULL;
> > +		rcu_read_unlock();
> > +		if (!found) {
> 
> This is basically a hlist_for_each_entry_rcu vs hlist_for_each_entry.
> So yes, we need it.  But the extra NULL variable vs just two separate
> rcu_read_unlock makes this a bit verbose.  Care to respin it for that?

Yes, no problem.

I haven't seen any of your other review comments yet, but the same goes.

-- 
Lee Jones

