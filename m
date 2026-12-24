Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD71606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 16:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lwOQUETx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsnnpS8e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y6p8gOOcvpvvCmUjq4nCKFyH5TmSzAKe2apEhrxk1G8=; b=lwOQUETxNwYdMvyKxaWWIgRELF
	L3V3Se7xe8eutOWwBJ6eQBp7WmpYo+UcdMevlPGZsCArhyQeoIHWRux+fVQgtjkWWQNxOQLHfwd8w
	LzLXUdSfkq2omhW0KH7Sl62DmAKwKJUm01Mj7dWxelvK/ulnOGsVYUi94WSqlmv3pY++0MnWt1fS0
	tcFflBzP9qfeFbJPx5CnIGrC1ZIQ7QheVEFP1XlGgI97DObJEWIEMIkfB6ESpNEUfkQcqh9p+ewKB
	5yTm46FAM25uQZzq0ENsXwipIYWSXj79uLFbUA9IggYugpW7BJIJQfldZdwwGvvUT+j5DZ382+IHb
	+xpJDXUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglyK-0000000FWPH-37XE;
	Thu, 24 Dec 2026 16:47:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglyJ-0000000FWPA-1rCo
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 16:47:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4CF560117;
	Thu, 24 Dec 2026 16:47:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2312B1F000D9;
	Thu, 24 Dec 2026 16:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130838;
	bh=y6p8gOOcvpvvCmUjq4nCKFyH5TmSzAKe2apEhrxk1G8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hsnnpS8eH+SYhl7OxYZcJcN5O4vLqgKqrv1TlZ87ErECtLkQnuZs3P5dL5vfgMmPa
	 QdJmvY1dmVN3b7zQY2jU7a8dAopKWvlXrRjv9kfh0iq9fAfGOvDS8tQLCuU6aYW1VM
	 l0UvcUrAMT7TCod9MMLLRy1gjWfzfwaboOuHg4dcEUXcOaZvoQ1RlFK3mimTisJ0SW
	 bOC2UqkTg18OtocWSBjBPwdsGO5cBLO0stqa9oyDIA8xzcdXLezn7cguWpyvVFlpCP
	 ImenHwBUeptfxHN09r86YLzKRkFb0iXZw5TyKM+JHGF+D3OR4REsblWaznLDSkyVA6
	 DOWhXIXY1UiXA==
Date: Thu, 24 Dec 2026 09:47:16 -0700
From: Keith Busch <kbusch@kernel.org>
To: Guixin Liu <kanie@linux.alibaba.com>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>, Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>, linux-nvme@lists.infradead.org
Subject: Re: [PATCH 0/2] nvme: handle sanitize asynchronous events
Message-ID: <ay1MlBQ7Uw832RbV@kbusch-mbp>
References: <20261224094732.2312887-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224094732.2312887-1-kanie@linux.alibaba.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 05:47:30PM +0800, Guixin Liu wrote:
> More and more NVMe drives and storage devices support the sanitize
> operation and need the host to handle the sanitize asynchronous events.
> Sanitize completion is reported as an I/O Command Specific Status event
> (AET 6), with the sanitization target NSID in CQE Dword 1.  The driver
> currently treats CSS events as opaque and never reads the Sanitize
> Status log, so the event stays pending and the controller keeps that
> event type masked.
> 
> Add the event and log page definitions, then read the Sanitize Status
> log page with RAE cleared from a dedicated work item and report the
> result.  The completion path runs in interrupt context, so it only
> stores the NSID and queues the work while the controller is live.  The
> work is cancelled in nvme_stop_ctrl() before the transport tears down
> the admin queue.

The driver already re-arms the AER and forwards CSS events to userspace
as an NVME_AEN uevent. Reading the Sanitize Status log and clearing the
event belongs to whoever issued the sanitize, so a udev rule or libnvme,
not the kernel. If the event stays masked, the fix is a userspace
handler. I'm not planning to take this.

