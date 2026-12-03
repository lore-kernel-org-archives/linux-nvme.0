Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACA1606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 06:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dEz1+Bo/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyXXcNQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=; b=dEz1+Bo/WhvkkSbyoJv6kBiwxr
	syZOEe3OqjJfGxZWz9o02NICjE4TgompMjtH6Vby5aGFYqLWOIYwTX/Z3G8Wy1N4i6ersN6zGQWch
	BmgcJOCcY3+lll1dF8FDAQJ1Yj9kGm51urkVEMP76SRS6y0Wy9yEFPGe22gIhLSZint1FtKL3tz+p
	+A821Ymz+PNrxJ8/RA5gpwiKOoSjeluWiQyHZoH1mew1ty9YQCGbmiW5F4DNiRdImKpP6VwA8u0nY
	5rCLzGRd7byGzrQHB4GlmL6XMnVvukrjYNu29tYbQFTURYuse4cyJZkKWjSG2Hk1aP8GtmiH+tlRn
	FsNbzxjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0cI-0000000Dgxg-2el6;
	Thu, 03 Dec 2026 06:48:30 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxkE-0000000DQNQ-08EN
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 03:44:32 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-921d556c05dso2736286d6.0
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 19:44:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269468; cv=none;
        d=google.com; s=arc-20260327;
        b=UWUFY2lQNdgO7XveOvHqGYguk6x6pnhSIDluwpS+5gIUWjg1eVczFRGQ8FMJRkK0el
         4B3sBOB0bCuZ8sp4fYzVhreXXf7TFoFkMHGwmZF5OV2zyQC6ev5DRM1fZh0K6ASmsFGi
         QFvx3cwtMDwIgxxckJtlUhamVYelSlMg94Ua8UpiZY8n4cMpxBJHPLU/IPvmC6P0z93/
         zTrYYYKG0Cx2BiALYypKnnG9xtflzOdgQBo8fnp9JF8eWSlEuCpgqVaLnGoeSy532fl2
         wXxPfKJYk4kmyTVCTEaxVm36kDXN3d3Nbaj6CNgjudDhErnSCB3Vvt5zGT2hQViIi/iG
         jgkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        fh=Po0BRYYoGnBNS/f0ad+Os89mwlNnKD9O3QXV3eYuXi0=;
        b=h+pQqdpuwASleOU1XNC2N7jIgH7yKx5f3lkFDqL9wq1ZOZq6Mkk3RJ4aOENBkCwozM
         B8Anny5P5E6DqIjYdTNSpRfOQx7xN85qqE7wbzHbX3hiy53gviLeWwnYA8yX1Nmzm+nn
         PtcFO3H32exohmqkSVGNoaYdLlTQ65Eyw10KKhp6Efs+1KdgRu1uXaovbcdj2B0dVP6i
         oDsAP8eBkQVq3/pjQAsRF6/me+7YYJEqM0wxWHZeyd+RKQOKsL4qkAUnwPzKmY72dR2P
         Ad+S4G9vVXr8qsl/m5fc43j8Y5huJtmne4rjw09SLFYNhQtViaO9p0I01FFkBV3ACS+3
         TyLA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269468; x=1796874268; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=fyXXcNQXn7JjLUIpRcFwYaZ5eFXMAn/FQPOPSaWXDWTzPUxq7teZl8ZchUXB39IUTk
         m2Mt84tUKnY4bajHfEAQMDopa0JndhLhgq2ctQMBK3AivR6r3EDB4H5IVF7UNRDjiRNz
         Qw/eHZ4urjDjl9ANutSmuNqYacr05x2FXl2HOqb/hHr4hrHY8uQ0mqteVZeOaUkAXLEG
         9c743egvw/Hnq9sTPMhqf1DAhMI7UjhglGB7msWCAdcreTO8ezu5UXpY0JiRokZBehoa
         2CagxEiLgLXaD02asXRWaKSIx65Tqi1gi0CG5qPz5gKhzaMLP5sjPtlZ00DCsAJYK3sU
         YIcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269468; x=1796874268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VVqdORFxp6EVp8R8uc0k4u8fKi8K7wPvnafODSrfYho=;
        b=aDCHGuRe9+tYe3Aa+3vUilABm1MKoAO8AjIwOHxxyWQuIOMQg3QjQWXboJzguWgWRn
         4gfeQ4elIp9207nkywq4b3Z7ADzTf/XDKUmKkiCaCyi7xnHbc2jlj3a6iuVzC5FW+6sy
         wvShuIvmBwX/n1lPxjaaNi7OUlOSHaBBNvtw1waydM9BT76BlgsW//2rxEIdtnzvaXlO
         lFH9k1ReE9S+IFulTDrhQEFtujh95P1Zco1ElASGqcXA2AlD1MuKjbKs4yYTEAXEZa/z
         dDJkt5oK7YU9RJiy+b0ti/CewH5FIlJsfPQr7S5kb/lFZD6PSV87RS3h0zWQLlQlPBpU
         XCOw==
X-Forwarded-Encrypted: i=1; AL+hErHfPyRRay0bmrTGbAOITObXWa33JJ75m7m0nZPUHwMSxhcmwgJul7NxWzRyA1KuBOWgyszT3FhLgatD@lists.infradead.org
X-Gm-Message-State: APuU4Z/r6eh/dStGjhaIn3HdJGFbBo2WOALYCshqFYbhmfOajLmXkmw0
	oK6baomO3puCLvu0qn+gHhMB8gAy/Slz+7f3lOLziU2HdbHLPe0Q8iEXa8NsBDLKb9VxpwgNLIp
	4I9+pZlEXTqDKwwgtM+2X7ZqCrbN5Nwg=
X-Gm-Gg: AZFdTZcbUrFXZfTg69l/WajmqDai6xXKZnpwTkwMJxfHBvz/vTX+rNEecTIARVwVCHu
	JBjuKMqiSkJ69OPj1b3Q6alFmi9uJVTxXuK/JbOAWxgv0pPSvpyxRD6ZvBGLwt+jIAxFaQnh4Pi
	CP9esdNdd3qFrzcjMQigQABVMKwkhDDmKlIrk1nb+Xaf5lN1XdYVph7YMY6GwaeaND+nBrexcrq
	q3JsjUHKituVUbjwO5Cd8MiANhGbtXLACz/dvHIE8f0K0LsH7Nhkq8Ilfmp004qAWLFsbgO8LdB
	q7kWTgS6EjUlE7sabf/B6SFZNcX9xUXNSSwtY9D5o/K48HVVZ6nrObususesLsHkIr3499holmw
	Q0amwf37GVwCkELYq2WBt5Zaa8l3um/pda5NBz1v+2NjUG8jITGWU0slxerP3d9XOJKf9RAl9/l
	LH2Sp2XYnS2hnpmmgvAQLO44VVk8gQE45na57fTNFqDdI=
X-Received: by 2002:a05:6214:5094:b0:921:d0e:3980 with SMTP id
 6a1803df08f44-921d4eb0151mr14429346d6.13.1796269468439; Wed, 02 Dec 2026
 19:44:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca> <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:44:16 +1000
X-Gm-Features: Aa3M54pUYf08fQcYa_D-J-OlVrO0FtdSRPbl9GiGWA6EOIuUbu92-VG2u9Mq6z0
Message-ID: <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Simona Vetter <simona.vetter@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, 
	Kevin Tian <kevin.tian@intel.com>, Xu Yilun <yilun.xu@linux.intel.com>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher <alexander.deucher@amd.com>, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev, 
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org, 
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com, treding@nvidia.com, jhubbard@nvidia.com, 
	chaitanyak@nvidia.com, Leon Romanovsky <leon@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_194430_092596_A15CCCFC 
X-CRM114-Status: GOOD (  46.22  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Wed, 02 Dec 2026 22:48:29 -0800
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 13:54, Alistair Popple <apopple@nvidia.com> wrote:
>
> On 2026-12-02 at 12:41 +1100, Dave Airlie <airlied@gmail.com> wrote...
> > On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> > >
> > > > I think this is clearly where the divide is. I'm with Christian here,
> > > > the exporter allocate the resource, then it owns the lifetime of the
> > > > resource. In order for it to have complete ownership of the lifetime
> > > > of the resource it needs the ability to remove the resource from other
> > > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > > should have all the information necessary to do so but traversing a
> > > > list of places the object has been imported and a method to forcible
> > > > unlink it from that side.
> > >
> > > If you change iommu mappings without telling the driver you will
> > > create data corruption as new mappings can fall to places the device
> > > is still doing DMA.
> > >
> > > The driver MUST be involved in any reclaim/move/revoke process and
> > > DMABUF already has APIs for that. Managing this lifetime is one of the
> > > main things it does.
> > >
> > > I don't like this notion we can trust one side more than the other, it
> > > isn't like the exporter drivers are amazing clean things either. There
> > > is a reasonable level of nannying..
> >
> > This isn't just about trust, it's about lifetime and ownership. If the
> > exporter owns the resource, the exporter should have all necessary
> > information to invalidate the resource and give it back to the system.
>
> It does - that is what the reclaim/move/revoke callbacks are for - to tell the
> importer to stop using the resource and invalidate any mappings it holds to the
> resource because it's about to give it back to the system.
>
> That necessarily has to live in the importer. Take for example PCIe P2P - there
> might not be any IOMMU involved, so the only way to tear down the mapping is to
> program some importing devices specific MMU (or stop work or whatever importer
> specific thing needs doing).
>
> > > Importers are expected to unmap. I think we have to consider any one
> > > that doesn't to be broken. You can't fix broken with more broken
> > > things like force DMA unmapping and hoping that there is an iommu,
> > > then hoping no corruption happens to crash the system.
> >
> > But we should allow the exporter to tell the imported to invalidate,
> > wait for a response and then have the exporter free it. What the
> > importer does in the invalidate is up to it, but the exporter controls
> > the resource lifetime and any things bound to it. If the importer
> > fails to invalidate the resource then that is a clear problem. But an
> > exporter can at least control all the mappings for the resource and
> > tear them down without leaking things.
>
> I think we may be conflating two things here - the importer contract and a
> method of enforcing it.

Actually I'd forgotten one more point, we are just talking about the
closing down end of the bargain.

We also don't want to trust importers at the setup phase, giving
importers the physical addresses had led to problems in the past,
hence we why make sure we remap the pages through their struct device
before giving them the dma_addr_t pages back, it means the importer
can't just go remapping the physical addresses and bypass any iommu
etc.

In the past these have been buggy importers but they have happened,
they weren't caught in review, who even is on the hook to review a
dma-buf importer in another subsystem, like I get Jason isn't going to
write a bad importer on purpose, but the number of groups that can
write a good importer on purpose is small, it's more likely we get a
bad importer by accident. The resource belongs to the exporter, bugs
stop at it and anything we can do to make importers not open-code a
phys->ANYTHING else is worth doing, because it's clearly been broken
before so we are just opening up bugs that we spend years squishing.

We don't worry about bad exporters because bad exporters will get the
bug reports for bad exports since the pages were allocated by it.

In that sense I do get the "Switzerland" idea. But I still think we
should lean into the exporter controlling what imports receive.

Like we have a flow of
Exporter - advertises a shared-buf available as dma pages or iommufd or whatever
Importer asks for the buf under one of those categories, hands the
metadata to the exporter (could be completely opaque), exporter hands
all the info to the swiss border patrol, it returns the necessary info
for the importer and it gets sent back.

I can see this working for the common cross-device ones, but I'm not
really sure what to do about transport specific things like ualink or
protected VRAM. Since who would write/control the swiss piece of the
library in those cases?

Dave.

