Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1021E606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LjbV+EsJ;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=OUZv1ao+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=; b=LjbV+EsJojuSxYRvZFfGR063gS
	tDsvrEDoydD/2u8xskNk/ff8h+tVr6cGfGFKGwLTuvVNFG0dHBBKKnoPpSreGXuTygT0RggDlGCLt
	p+RIXBtKbvmNOKDyM/pxkSkxvjjGM/cRUuhBMmtkSeARUEM1QN6lvb0SGKzPESgx4t9LCfRkXv16b
	ax2+dhgOkuJfYFzGEE9LF/c9TirvNN0UkcaXL7s9yhRk0CSoawUNkt3W2iLmZJsxA9QldJqNisPUd
	aC6QVJ/Ygcdh1OUKiS65cRidcIm0DR3jO4lUbqabCPCqWUqQnAv7aequO4BONIcgBVDRFd/SZ2GeV
	QEgb4b4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqG-0000000C59Z-2dNM;
	Wed, 02 Dec 2026 16:06:00 +0000
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZBG-00000009sOq-09WM
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 01:30:47 +0000
Received: by mail-qt1-x82f.google.com with SMTP id d75a77b69052e-55d2d380f6aso132169241cf.2
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 17:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796175044; x=1796779844; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
        b=OUZv1ao+X5EKzQkhpsg95PoBwBRbR6JE6m3WXNkdLtCmSXzbOUKpBYwF1e5v+Nv13f
         JJAcLUc5F4JTzDxNGAhbTZaBN1RpbnJxesq72ppaghONxjUMH+lVlvLleRxIZQ6pue6y
         MenF543QvjILJ+M8G1IojdQ1PqzMBpCgLNXApEEsjCGwoO42tZ4CdAZEsgaSlowHm1vL
         Yf0TYzRbPcgDx9Y5cwvkSI74nnyTTA5KEbDaYdYU5BlEY/JLDlxjPr1gBf/v7XMjvi1o
         zeLJgPn9Cso3T3Y0Q/MeCTNK6RlqWigm9OOgLERveiUg8ncqCMK+hQxXXxiWfW5CFja0
         l/NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175044; x=1796779844;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VcUZtXBpZV3hq1xptmeqiTmPBPnOG37CB0gnMZjEpPQ=;
        b=H5yOg56XIuKOZ9JIfxrbfkZUlKzXpSAPqI5pSfpLYQVzywbwWutZz4rMgCoBVdWEhh
         PbhUevyuyMTN280NgTaDXrNvn0tbic+KvVZQIf9WxkutsMqwLJn+FWVR7jpkxikx7Z6W
         6WkRZUXY5gwtg4ttgvIic5T5bvG1cW2meDFUw+v5SUAlku6Eaa3aa8e8e07VyP9xk5PJ
         9C03l8kCAtjjnH22Sx6fSxGwkNYMWV9f6q4229/7Rno9D1K5CikUDNoZ9kEp9QOIAtM0
         0DJ8vYpYtCZuu2Rfb0bwqH4EZxg+Nbf+i+DU3GMSi350Fww9kuL62rVULFl2kPptYQN5
         jzqA==
X-Forwarded-Encrypted: i=1; AL+hErF/GSNZrfH4kz0ssSTyEPKm1z9EssRFTY5+7pmM1ff2BV6riNcJgp5JJ89tbqQ9E5Gu4YGfOkYCxSIS@lists.infradead.org
X-Gm-Message-State: APuU4Z+X3OHUZI7McWHnjPVnFbNa3XJTmOPiAV206vXOatl6XkoncMlC
	ywD3hCuEXYVKeqOvN310kHO7QX/nRjSXK7lU/tMUX+r8uLBdklVvai7LT6I9VYq7qpA=
X-Gm-Gg: AZFdTZftn5fIhikwQZ3tGHmF2KKobpGe5QIL4KrvBILwcPKUDdwQuQ4/1qVoqx/6omb
	2NqTtfNiXYD/Sg5E1+RimD6VBo2Kv7TW6PYmW6ZbqKxLD5K33rkEH59CKrxJUcCpo8DhBcTZ+C+
	ezzf/4IzVFwrjgQ+ZO0xC8pwuJcq3fRct7ltt4TTSfnQ8OZ/hC75RpADS/i7SNFqqdZHEMMo7ro
	1XlnxmF2V9jVrYfWCWgiLY4ttayaFavElKSWjOM7aKmaOGH/7m3e55DqfJ+4XBFlZvKl2D+QxpA
	WdlN5sbSrZH38IuYO2idLiybK7kExQn6im8V0B3xQ5BhlFhpZRMQxMHdIit91O5jrqsAf/McV1J
	wrrE7Uvf0zLrUBOOyjs8BNlHOxOgs1oZRpfea2rC5GpoeAqelyNbQExO9y7AT0jxfAfsUcgWCyN
	mJvzTT1MnR85EpMT3DOg7bC2EX2ZJKM+y5DXzhprhmsN7vLYsjoqGpI54sfgF6+gX2fEw1oNrDU
	irl74LbWdgTtA6phKlJzfZNPuLbMdj+1KU//BUD/bzs9rYE84heCDkPLwwQ7wjp2Un8OtbNEGXd
	9v+qeqnbKzTzNAF8MhWuyU2Dsg==
X-Received: by 2002:a05:622a:ab0a:10b0:55d:bd82:16b3 with SMTP id d75a77b69052e-55dbd821b79mr299151141cf.77.1796175044341;
        Tue, 01 Dec 2026 17:30:44 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217efd0637sm181779596d6.42.2026.12.01.17.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:30:43 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYZBD-00000002Dzt-0J13;
	Tue, 01 Dec 2026 21:30:43 -0400
Date: Tue, 1 Dec 2026 21:30:43 -0400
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
Message-ID: <20261202013043.GC351887@ziepe.ca>
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_173046_383369_439DD09B 
X-CRM114-Status: GOOD (  30.95  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Wed, 02 Dec 2026 08:05:58 -0800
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

On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:

> I think this is clearly where the divide is. I'm with Christian here,
> the exporter allocate the resource, then it owns the lifetime of the
> resource. In order for it to have complete ownership of the lifetime
> of the resource it needs the ability to remove the resource from other
> users (i.e. importers). If the exporter wasn't to free some pages, it
> should have all the information necessary to do so but traversing a
> list of places the object has been imported and a method to forcible
> unlink it from that side.

If you change iommu mappings without telling the driver you will
create data corruption as new mappings can fall to places the device
is still doing DMA.

The driver MUST be involved in any reclaim/move/revoke process and
DMABUF already has APIs for that. Managing this lifetime is one of the
main things it does.

I don't like this notion we can trust one side more than the other, it
isn't like the exporter drivers are amazing clean things either. There
is a reasonable level of nannying..

Importers are expected to unmap. I think we have to consider any one
that doesn't to be broken. You can't fix broken with more broken
things like force DMA unmapping and hoping that there is an iommu,
then hoping no corruption happens to crash the system.

> This directly conflicts with Jason's idea that I'm not giving
> exporters the importers iommu_domain. I think we have to break this
> deadlock to move forward.

I just saw someone in drivers/media do the most insane thing with the
new DMA API, unbelievable. No matter what we build someone will find a
creative way to abuse it.

We need to have a 3rd party "Switzerland" if you want to keep this
direction that limits the exposure of either side to the details.

> I think I'm still with Christian though. I think you need to export a
> "dma-buf" with a list of supported both platform and device specific
> types that it can be imported into.

This was the entire idea behind the mapping type series, it came out
of Intel asking for support for ualink.
 
> for dma-buf the import meta-data is the struct device, the output
> meta-data is a mapped sg for  that device.
> for PCI P2P, import meta-data might be just the PCI address of the
> importer, snooping, atomic access?, maybe we validate it can be
> reached, but then we return PCI BAR + offset/length lists.

No, the output is always a dma_addr_t, the dma api natively supports
P2P. You have to decorate it in a special flow to make it work.

Also nothing uses PCI BAR + offset/length. If you want to make that
you can in your own "Switzerland" <shrug> but it is an unnatural
interface in practice.

Even the P2P permitted placement selection shouldn't be open coded in
drivers, this is a bit tricky to do well and none of the DRM drivers
get there.

> for iommufd, import meta-data is the iommu_domain, the exporter maps,
> and hands back the correct table of addresses

FWIW it is a huge pita to make things work like this inside iommufd
and if it gets messed up then iommufd will explode in a bad way.
It is so much easier to feed through phys_addr_t since we already have
this infrastructure.

But if that end up being the only thing that we disagree on then fine,
but no giving it directly to any DRM drivers.

Jason

