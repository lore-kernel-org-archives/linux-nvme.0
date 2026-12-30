Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABC6606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 21:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a+16e72d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQhjOGDa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KaCXc3FCjGjj7RecwNdKlL8XSBjEp9+lsglI/ptFLeg=; b=a+16e72dn2YPmhRR40u6Zd10/k
	YbAiSSGz5R15xhBN/uc714TniyQblb/AlbXAIlwIZbDciMo1yBZQXIvQdhWJejamcaKkfo+AghEjy
	Z7IMd+RFCQggVpUkPI5fXmxHcrIWAeMSYD7wMv61wN+gWHY1nEaGN2ETOigmhaYFRAnmV351w1o8L
	+Z/vrbpwrcN9fkCDLSOV4xEH2xRR+ZOSa+el2DpjlcFcaW9armiiDu0HZ1VA6BqCH37HLa4zxrIyp
	2/OuRFWBLznyUgAGxRBu/8CwPdeRgTUl3T+EffXB6Kxm1UnZBMFA5A74TVeaIGNc8FY4EYDwzWDXr
	QPrVtygA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1Ev-00000006QLd-11Mj;
	Wed, 30 Dec 2026 21:29:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1Et-00000006QLX-3g5t
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 21:29:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B941A61A02;
	Wed, 30 Dec 2026 21:29:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E611F000DA;
	Wed, 30 Dec 2026 21:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666182;
	bh=KaCXc3FCjGjj7RecwNdKlL8XSBjEp9+lsglI/ptFLeg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQhjOGDahCIftpk5V+IuZAnY9FaftnvKFuO57wSW26kFoq7VG49G063szyWcWQkY+
	 unHqyDiP6USzRyCmec2V4O3LLOnL8FOyzV2ePSZe73LDnjyIYeSMXtqP0vt24lBlU5
	 7YtzOR3/qIRMlNfe6jfhRjR4NxOsICcNYTDv9vuRMlLZ+BffycsOU7BwgGbTL7kS7Q
	 lAasCp5T1v1TLMg05epQ2vu+V+H85bSicCpRkQokkf+4c5Pi4LBtZWnlltqxaRR6fI
	 IlMwJ9BazVlLq8TPJ2Lza64q0gRwxl1EADOYJk5J3G1cb8JhCTCJOBBM78WtGP1hX3
	 7hqHqJOxhlOQw==
Date: Wed, 30 Dec 2026 14:29:40 -0700
From: Keith Busch <kbusch@kernel.org>
To: Laurence Oberman <loberman@redhat.com>
Cc: Peter Jung <ptr1337@cachyos.org>, linux-nvme@lists.infradead.org,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, regressions@lists.linux.dev
Subject: Re: [PATCH 0/3] nvme-pci: align small PRP lists on three more
 controllers
Message-ID: <azV3xCW3bXCo47jd@kbusch-mbp>
References: <20261229092914.79885-1-ptr1337@cachyos.org>
 <azU994KxLUY8pdgr@kbusch-mbp>
 <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a9057d61d203b3895605f56e1aa6d692f37f34d.camel@redhat.com>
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

On Wed, Dec 30, 2026 at 03:59:04PM -0500, Laurence Oberman wrote:
> On Wed, 2026-12-30 at 10:23 -0700, Keith Busch wrote:
> Not using the last block sounds like a good approach to me, and better
> than adding an ID for each drive.

Yeah, I underestimated the affected devices, so your previous suggestion
really was the better option. I've got a couple of idea testing right
now, I'll post something soon.

