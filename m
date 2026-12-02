Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A92606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ggjE1P/2;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=W/o/YJEC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=; b=ggjE1P/2h55phX3N8Fcgz8Wld1
	YfQ/Y3JsIWYLF/Z+8zCPEYQcZO1mMrH2wDGs4cRpwMMDPgxXFirIzp8+XUUMMzkvJxKhfI+lF2qMn
	Hp9GJMFSxnVKdUCh8ZtKQ2k8TxTtofNd7V5QcNKCMNYzPUpuBIHKlTcCtx2NN1BNKTeljPck8pOmA
	jw9rzOphCcJ/24z4RvwVgaS9IgdiHQUXlPFtWZDuPgf4baLe3M4ljBL4PuuMrsgPnCk52NmnxyDGS
	H9g/C4ZTsZZEkvZFDaxQpKFEKEfNYenzULL7hmTkNqNVW07bceTEA8L3mLmS/x4W2ZD7GK3j3mlF2
	h5QpwPbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqI-0000000C5C9-0IJ8;
	Wed, 02 Dec 2026 16:06:02 +0000
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkKY-0000000Bacz-3U97
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:25:08 +0000
Received: by mail-qt1-x82d.google.com with SMTP id d75a77b69052e-55c35262674so95117401cf.0
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 05:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796217905; x=1796822705; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
        b=W/o/YJECbURRwEE7airRvJaC2jUvr5TGzuFpyVtC4j9KJ2vyQMWzI9bDWaPU06zJLo
         xIKwr2CEvHN5yaUGBeGofBb9CnnNAw/H2cHGQPpQUm6cuTM6tZyplsE8GS9OCEDu97nb
         3iPfhKXx8RM4VBjnhqJqibaS/B5FhDTp6hmPierJ9tzyR9LD749nNdHScCMqpY+mw6aC
         zH/kbWhtw73/RItlM8IuTUjYRJuxudpIZUwyFm1sUJFcJV0zS8hw47khRTN9hW08s/xs
         akKe4lTTqIYKK7dQG1+BV2GVod6DngD0vIYAvMb9p1gHz7KWT8ShQMAKxmc1srzHuvm7
         UyXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217905; x=1796822705;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYQVqavuCfL5wFvo47NMU+wKB2fF1B1zjOz6Zqblh2o=;
        b=fbJlheX/CX7tcQZd+C4Gim5iWeW3QMeU7GZ5ITa57ewJnxvhvuAzaBtDDlB20W1ept
         jSopA7tbqXZQsPCta3yCndLRWHwYOzJAKrDRZzKsoURD4iOZMI/rx0zYpDYLaeT7iclC
         1qRx6X1Dsfl4M8Zdgbs11KO0l9p60jZ3i3065IZT/WuRY1EDFdV2O9vMeKPvNQg4x9Ao
         Ur6YW9GrUt9zh3wbLnTrF5Rh3K7hayje86papqB71nyx1X5fP2fV+jythjP9k/K27sjC
         rcEU8xrosCC2q7DVsXgiMFnIrVXxS0UCYFrJ5K55oRHxgBGTpXf67qozA2Gqy46MR88C
         b8vg==
X-Forwarded-Encrypted: i=1; AL+hErF0wcljuocic7dSihKV+3OFICL4a3hjzhsuCq8kTv8ebJ7gAQ1I9mhhLirJAhQ7/iq+bM9QFd6qImRr@lists.infradead.org
X-Gm-Message-State: APuU4Z/FdycPgodE6myU0EElyLBK+D7QzpSOkOKvrylRHihWSyUgZR0b
	+rrsNp9dnS0fLwhY/eYmKi5KlyQ2I8DVWqFvFIJeXfoxYEOKErwRmi7X+Vgotz9rwTs=
X-Gm-Gg: AZFdTZdXv5k1rzEBC0zYhRzjcQATU/HD82QOiUyFgNuOs7BsvIxdkv301ggTsrcMLDq
	ANCh577JtGdu3LVtTAneudBfMR6IO1VP6mlT7tQj/l/lX4pHH6324HmiTcxJ7LajQDEXHDX0/P7
	YSOLKIOHv5yg0maz84vVuxun+ZKQd0gj4Ps/C+EiKPmJOdhI6OHkZY6mDTvipa5EQBnwT44Ew5w
	NEeEVIXcCXvIRZJOn2jscADYiu+1VfSS5k5kSy5ZKMtbm5dbBH/BU+Bzcw9nV0QG13bgZCbAFR5
	O/0FM6KjEI10UXd069bLL1KNOJ87DtAXz5uKjX28VZRi0YeK9EZLFLQsZPVF6H/YT3kJVykj8fT
	rChSWlsThzrw0JuhkxZmRMDX7qqRt+d9HNT8qmIT0vjG1Ayq3jdZpgE2M7i5h8U04Gj/YKYvs5Q
	GC4K9/g4oz9NvnNIgF+Mc/S6UryFFtPVEuJVY/RJRIcCbG+TE0dbAO4/41RSPI1YWjwr/zckky1
	/vXp2kPodEqmaQo48I7m0zf/7wxfRpI8RdoN/usb8cO48gyLdWX1DREuq4WVhIEItko9pFjYt2B
	dXv7gA==
X-Received: by 2002:a05:622a:428d:b0:55c:54f1:a9fa with SMTP id d75a77b69052e-55d769e7ea5mr761514001cf.30.1796217905063;
        Wed, 02 Dec 2026 05:25:05 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm237044791cf.1.2026.12.02.05.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:25:04 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYkKV-00000003bBw-1j1e;
	Wed, 02 Dec 2026 09:25:03 -0400
Date: Wed, 2 Dec 2026 09:25:03 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Dave Airlie <airlied@gmail.com>
Cc: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Alistair Popple <apopple@nvidia.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Dongwon Kim <dongwon.kim@intel.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-rdma@vger.kernel.org, iommu@lists.linux.dev,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Mina Almasry <almasrymina@google.com>, netdev@vger.kernel.org,
	Alexey Kardashevskiy <aik@amd.com>, zhipingz@meta.com,
	treding@nvidia.com, jhubbard@nvidia.com, chaitanyak@nvidia.com,
	Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <20261202132503.GD351887@ziepe.ca>
References: <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_052506_956113_8703047B 
X-CRM114-Status: GOOD (  51.38  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Wed, 02 Dec 2026 08:05:59 -0800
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

On Wed, Dec 02, 2026 at 11:41:46AM +1000, Dave Airlie wrote:
> On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
> >
> > On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
> >
> > > I think this is clearly where the divide is. I'm with Christian here,
> > > the exporter allocate the resource, then it owns the lifetime of the
> > > resource. In order for it to have complete ownership of the lifetime
> > > of the resource it needs the ability to remove the resource from other
> > > users (i.e. importers). If the exporter wasn't to free some pages, it
> > > should have all the information necessary to do so but traversing a
> > > list of places the object has been imported and a method to forcible
> > > unlink it from that side.
> >
> > If you change iommu mappings without telling the driver you will
> > create data corruption as new mappings can fall to places the device
> > is still doing DMA.
> >
> > The driver MUST be involved in any reclaim/move/revoke process and
> > DMABUF already has APIs for that. Managing this lifetime is one of the
> > main things it does.
> >
> > I don't like this notion we can trust one side more than the other, it
> > isn't like the exporter drivers are amazing clean things either. There
> > is a reasonable level of nannying..
> 
> This isn't just about trust, it's about lifetime and ownership. If the
> exporter owns the resource, the exporter should have all necessary
> information to invalidate the resource and give it back to the system.

Importers own their DMA mappings and are the only things that should
ever be touching them. That is the way we expect DMA APIU to be used,
it is why Rust has the DMA API wrapped with the bound driver concept.

It is an extremely abnormal lifetime to suggest that some driver
should be operating the DMA API of someone elses device.

I don't agree at all that having exporters operating the DMA API of
importer devices makes any sense from a kernel lifetime perspective.

> > Importers are expected to unmap. I think we have to consider any one
> > that doesn't to be broken. You can't fix broken with more broken
> > things like force DMA unmapping and hoping that there is an iommu,
> > then hoping no corruption happens to crash the system.
> 
> But we should allow the exporter to tell the imported to invalidate,
> wait for a response and then have the exporter free it.

We have that already.

> What the importer does in the invalidate is up to it, but the
> exporter controls the resource lifetime and any things bound to
> it. 

Once the exporter asks for it to be invalidated it gets to assume
nothing is touching it anymore.

There is no reason for it to operate the DMA API of another driver,
and doing so doesn't give more protections or a better life time
design.

> If the importer fails to invalidate the resource then that is a
> clear problem. But an exporter can at least control all the mappings
> for the resource and tear them down without leaking things.

It really can't. Without an iommu the dma unmap does nothing. If you
unmap while DMA is still running you risk random corruption from
future maps.

Choosing to unmap without synchronizing in the HW is an extreme
dangerous action, and IMHO, accepting this buggy choice should be in
side the driver that is doing it, not hidden in layers of software.

> > I just saw someone in drivers/media do the most insane thing with the
> > new DMA API, unbelievable. No matter what we build someone will find a
> > creative way to abuse it.
> >
> > We need to have a 3rd party "Switzerland" if you want to keep this
> > direction that limits the exposure of either side to the details.
> 
> If I had rust for this I'd be happier, but we don't get a
> switzerland,

Why not? This thread had several offers of some kind of dmabuf related
mapping library whatever you want to call it.

That's a fine Switzerland.

> but we should at least be speaking in terms of ownership and lifetime
> of resources and what can reasonable be defended against.

IMHO most of the problem here is the push to make unreasonable and
difficult design choices because we have to defend against other
drivers in the kernel. While somehow, against all reason, insisting
that the exporting DRM drivers should be given the most sensitive
access of everything.

> Okay maybe on that one we can give in, I do think path + offset/length
> lists might make sense for things like NVLINK/UALINK though were there
> is more arbitrary path to the resource than just what is CPU
> visible,

I think UALINK type devices you want a VRAM offset relative to the end
point. That gets converted into a fabric address through the fabric
mapping hardware.

> but maybe dma_addr_t can encapsulate that, but for some things it

No. Do not abuse dma_addr_t for things that do not come from the DMA
API, I think this has been said many times over the years. :(

> > Even the P2P permitted placement selection shouldn't be open coded in
> > drivers, this is a bit tricky to do well and none of the DRM drivers
> > get there.
> 
> Because nobody has written the code to do it?

Lack of abstractions in dmabuf to help manage all of this, IMHO.

> > FWIW it is a huge pita to make things work like this inside iommufd
> > and if it gets messed up then iommufd will explode in a bad way.
> > It is so much easier to feed through phys_addr_t since we already have
> > this infrastructure.
> 
> It's easier, but you don't respect lifetimes then.

Ridiculous. iommufd can be trusted to honor the existing invalidate
callback. Far more than we can trust a random DRM driver to operate
the iommu API correctly.

It is completely lifetime inappropriate for any other drivers to be
reaching into the iommu_domain object entirely and fully controlled by
iommufd. It breaks the encapsulation, complicates the code, and
invites creative abuses from the GPU drivers.

Do not use lifetimes as a justification for this backwards design.

Jason

