Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92EE606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 06:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OKHwQFr4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m05TUy1FbVpaF4ykChgL9WCsWKY706nihdbe7mzL1Nw=; b=OKHwQFr4EbV/5AnFOb+I11IygD
	jARQ4FWSvMsjgkjblRoSV8KCfRXX7u4t9zsU2YPUY5hRpEsDF3jhtt4n2fQW+5gjQ7vl+9FS63lTM
	wUfTUJfBlZKwckpCaHAI+IXjFxJ7jAhuVHE8qTjOZWTI10WlawT9ZJ5RKbiOw3farSAlcb3zxyERb
	jNqdBLzt61nLZZ4iWLZrchu3xjPMS1cvUHUueTStCtGlC1lW6Gix89XsGs7Kbu15P7/5FM8eLwpnV
	GQY3gn6NPwOt4jfoQ/p7wfhffG90LP/2ghZEThUddkf1kcTJNFCOeuLAy6DaVvMXeKnZqwqcfF1Np
	Lese5lcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdye-0000000AQKR-0Bdc;
	Wed, 02 Dec 2026 06:38:04 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdyb-0000000AQK7-2Hgr
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 06:38:02 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1034568C4E; Wed,  2 Dec 2026 07:37:53 +0100 (CET)
Date: Wed, 2 Dec 2026 07:37:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: kbusch@kernel.org, dwagner@suse.de, hch@lst.de, hare@suse.de,
	sagi@grimberg.me, chaitanyak@nvidia.com, gjoyce@linux.ibm.com,
	linux-nvme@lists.infradead.org
Subject: Re: [PATCH v5 1/1] nvme-tcp: expose per-queue socket addresses via
 sysfs
Message-ID: <20261202063753.GC3336@lst.de>
References: <20261201095146.510810-3-nilay@linux.ibm.com> <20261201095146.510810-4-nilay@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201095146.510810-4-nilay@linux.ibm.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_223801_756293_01A02BBE 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I think the Sashiko nit on the output format has merit, but it's not
really my area of expertise.  Can you look into that?

> +	if (src.ss_family == AF_INET) {
> +		struct sockaddr_in *sip = (struct sockaddr_in *)&src;
> +		struct sockaddr_in *dip = (struct sockaddr_in *)&dst;
> +
> +		ret = sysfs_emit(buf, "sip=%pI4,sport=%hu,dip=%pI4,dport=%hu\n",
> +				 &sip->sin_addr.s_addr, ntohs(sip->sin_port),
> +				 &dip->sin_addr.s_addr, ntohs(dip->sin_port));
> +	} else if (src.ss_family == AF_INET6) {
> +		struct sockaddr_in6 *sip6 = (struct sockaddr_in6 *)&src;
> +		struct sockaddr_in6 *dip6 = (struct sockaddr_in6 *)&dst;

And another cosmetic nit, what about doing a switch on src.ss_family
and then having a helper for each address family to give this a bit
more structure?


