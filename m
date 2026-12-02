Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7456606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mehEhVVs;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAU3TyTO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=; b=mehEhVVsSuifYr30rrW74qdXdV
	9puwDglaqwxq71nTR8XfjcfU0gnv18qVhoCy1vDFcPDXq22uLFzOSYwFq+YESJl8Kob+IQ4Tk4uuP
	CQjQz7nuVXzR7JAfV1Ox1gjntzyv/fZWeBaEZzW5GwWKDEADbpkIbncWo7x7GKkDxH8EcUIevDskO
	XfJh+dcJGZqU9loYYcQBAO9ON0PWYHqRVNzxlo/4QmL90AItQtn1Aj8GB6npOt1m/VianpoBP3J63
	UMMzNKmilUsOSlK5iB+tmcSJ3Mqvx7O/h9TusjcEHjLA2YC1/1tIEruzLLONIq+Wskbin1eHVVqCs
	FmEoLc9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqJ-0000000C5EB-15Kj;
	Wed, 02 Dec 2026 16:06:03 +0000
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYknn-0000000Bez9-3MHn
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:55:21 +0000
Received: by mail-qt1-x82f.google.com with SMTP id d75a77b69052e-55d360ca878so110637881cf.2
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 05:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796219718; x=1796824518; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
        b=pAU3TyTO4ooVkfEXKmr8suD9pzYbmyr7vUn8QBSWmwUbqEatuiVdDa05y+U1fwso7/
         eT6zCBo0khDiXSbOKHEAOusJr0SwQPJRO8xKfE+WOfGgvSg0VnLPJUHYAF/odTlhXPfL
         UEm1Seeur/xTWjy1OpXAlVLwQVVG6IQzloUlBpe0qPRbBJcNVxpk85rdeSUArSqVJyzd
         C1SXNDYe0AILl/hnvgeQl4wyppOX1RhBj3CySUWP8g3STC23myPm8/WHaXmXfXVFzebu
         D9Bd+WTL5+CCedQJE9EnIpZVuX1viJzeL20d+1yId82QRlSXYdAaHhLjhOgrEQhJ2NRN
         mw4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219718; x=1796824518;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pJeAp1VPeFadO8P6pmmzoViAn+qqZmuD47U4FofTomE=;
        b=u53psjeU6PY8zYT2DPhs/P0lWNIuKsA0c20XsNJnTHC/0xnqpFZQmgfm53WomVA5Qd
         svMtYpvfGROgl52H/tbzqNVJo4obahzpHcXZSnGh64CAN6h+Ha3w4FCkwXBmPoHEyYnr
         rAvGWwVoYd7uJGm/3caJKfmhAw6r1NQ6GUY7NHv27eNGreqXvJlhD/kgy1dpmZGo2XsZ
         qiYWJASrSLNaiEmdoPPEyrhq9OffDlyMyVTi9LTJQrNtRE9iGyqctQ6FgJa3PeuSjTvG
         1bfCL6PqQMx8Gm9GJlHNiMYJNHfRBj6i5sFw+qenWCQMR9+v8FZEJJSwWJDLTZALUy17
         zQBA==
X-Forwarded-Encrypted: i=1; AL+hErFjZpyKoVw103nZUlw3pIf4Uf51zbpYBXHsohgp/iBKcUYFZ0jqYfqUnbe9N1p9j0hXkS261MGA4RmB@lists.infradead.org
X-Gm-Message-State: APuU4Z+WDgIIo3TUmCCKRxaeBa3+yqikgfja1aePUSJ1GVb3+hU7Jkli
	prg30q8b3zsDccpzVXuya9uTwDEkvdmtWhHmG98rn0AS02rug3olh9ZCJBcTZFZZpqI=
X-Gm-Gg: AZFdTZdjywoeAUyn0BnTENxs7ZbBmBM4XI5sbyQMnNwLK/TZwl5xsH19943qIC7upPh
	jXOUDV8fF1mdnEkoD7YDH3gXEpr2wjNznSSBxAHe5bFWpBgaXaQLJ3BKpP/O64BODjsZSrJ6b2B
	Z7Vf+vSxIJZgjiXU9M0PIMNwWlUOOI1/cp7UHNxyQw+CkvYcwtj90yC0UHpEiS6dAfj1f5llMY3
	0bTjg4JN8bffBQnEXz/DY7bTLHjnbnPQCwqEuuzj9+zdRSKUI0uPHPDT0kso+XnnlfsZDf596k8
	psSh54ESy+Y0OmhvefAODmUVTPaxKgD2GDbT14lGW/nvnzEE9K/hn81vkA3/V8c+zmiTkpKF15f
	UKQrdV3i6rFC3gtMVGboEKU32+0JkyJiqsLkRWHbpyVsXa8LjQZtXEau/O84aSQFUs475fhXSPe
	RbPEHh7vNqEIlynSJGNyzYUkxlYZn0dQnR6egra2tWNqx8FVHuWfIdLBSxWWv17MAkSb1xKYXQs
	W2cNiAs6oB1IIdI1eoGDRsiy6f+7P2hneKa+xTBu1QxVDSJOHGZZg3TsXRo3hqWAWO38wreSXQD
	1M3J
X-Received: by 2002:a05:622a:2609:b0:55a:df3b:38d4 with SMTP id d75a77b69052e-55d76b5b9b8mr723301701cf.75.1796219718275;
        Wed, 02 Dec 2026 05:55:18 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889f8b6sm342462761cf.28.2026.12.02.05.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:55:17 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYknl-00000003faS-0UWv;
	Wed, 02 Dec 2026 09:55:17 -0400
Date: Wed, 2 Dec 2026 09:55:17 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Dave Airlie <airlied@gmail.com>,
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
Message-ID: <20261202135517.GF351887@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_055519_870032_2462CC7C 
X-CRM114-Status: GOOD (  28.79  )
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

On Wed, Dec 02, 2026 at 02:47:54PM +0100, Christian König wrote:
> On 12/2/26 14:28, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> > 
> >> So what I'm hearing is that the exporter should be unmapping as a defense
> >> against bad importers. I can definitely understand why that might be useful,
> >> especially as some kind of debug thing, but I don't think we should be basing
> >> the whole API design around the concept we can't trust importer to implement the
> >> contract correctly. Especially as that defense might not actually exist in a lot
> >> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> >> trust the importer got things right.
> > 
> > +1
> > 
> >> I also sense there might be a deeper belief that the mapping of a resource
> >> (ie. the IOVA) is something owned by the resource rather than the user of that
> >> resource. 
> > 
> > Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> > API is owned by its bound driver. In the kernel it is *never* owned by
> > the memory object being mapped by it.
> 
> Yeah I think that pretty much nailed the disagreement.
> 
> IOMMU was invented in the first place because both HW as well as
> it's SW driver is not trustworthy.
> 
> So for system memory the IOVA should be owned by the core memory
> management and not the SW driver who wants to use it.
>
> The same is true for P2P mappings where the exporter who provides
> the backing store should handle the lifetime of the IOVA for an
> importer.
>
> Letting the importer manage the lifetime is like putting the fox in
> charge of the henhouse and IOMMU pretty much looses its purpose.

It is a valid perspective.

Obviously it is not what Linux implements, how the iommu subsystem is
designed, or how the DMA API works.

Nor do I think the difference in a monolithic kernel is as large and
important as you are making it out to be.

Jason

