Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F67606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zbxf1xOw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uUPvyz3ihTv0vbXDMPNY8BwBXVBbylPzSGrBWP8tiRc=; b=Zbxf1xOwk7xYgaB0hCGMuhGbhC
	3HxfeYfNu88wXJq8vJ+bETMrADQPpFYkEyXIW0UZK98etAHTEmAgBaOsKxvgjqQsXPs7Gl0BWygRs
	gJUd3JUzfFoFoS8RRvUuoL4tIcYrWa3eUJCj+svEm4aJ6cWQKAAkTXV0zVRto27GVYRQUDiEeabY+
	ba1FmSKKY1i6GKlqCNGhDgXMdJehD6BcdYQaPq7v49GV4F508LK/5SQSgioWfZxGlMLMcyOK0PeXv
	B81QNUVCkMzLpPvji7He0hdIqL/o7l9QG8M0bz3O2wk8sBgTbHJFqTkiHNjYo52Dyc64m1wWo4I0r
	4zS36D/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarjR-00000008eMG-0bmF;
	Tue, 08 Dec 2026 09:43:33 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarjN-00000008eLV-3BsM
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:43:32 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 841F568D07; Tue,  8 Dec 2026 10:43:25 +0100 (CET)
Date: Tue, 8 Dec 2026 10:43:25 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Prabhakar Kushwaha <pkushwaha@marvell.com>,
	Omkar Kulkarni <okulkarni@marvell.com>,
	Shai Malin <smalin@marvell.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] nvme-tcp: Use RCU-safe netdevice lookup in
 nvme_tcp_alloc_ctrl()
Message-ID: <20261208094325.GI2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-11-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207145416.3697979-11-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_014331_103002_E2BB8D26 
X-CRM114-Status: GOOD (  13.44  )
X-Spam-Score: -1.9 (-)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 02:53:30PM +0000, Lee Jones wrote:
>  	if (opts->mask & NVMF_OPT_HOST_IFACE) {
> -		if (!__dev_get_by_name(current->nsproxy->net_ns,
> -				       opts->host_iface)) {
> +		bool found;
> +
> +		rcu_read_lock();
> +		found = dev_get_by_name_rcu(current->nsproxy->net_ns,
> +					    opts->host_iface) != NULL;
> +		rcu_read_unlock();
> +		if (!found) {

This is basically a hlist_for_each_entry_rcu vs hlist_for_each_entry.
So yes, we need it.  But the extra NULL variable vs just two separate
rcu_read_unlock makes this a bit verbose.  Care to respin it for that?


