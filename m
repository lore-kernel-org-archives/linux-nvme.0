Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3302606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hpvXDDfJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CIgLKVJD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=; b=hpvXDDfJXb27GhAiWuoq4X1cS9
	4Lifnj82Es+/hnwinfisocWZZs11yPy537MUUiNWNsnaiiM6Tq+xhJZkTJ1HF0FR3pUodDEeuWm62
	6wYyNChvitLS7SQmC6WiF48hYw9xQf/zfvj1LUPtynYHqs0L00VFl1/CgeFJH8ouqRnXwbmQ7Rgbi
	rxRx14XO6NIAtHiJtiA0woAdEaFS02fADR9G5dIQZVd7JhtqQGf7oVWLXBZBehZUgURMaDNEZJNLF
	+iEm/ASh9r90JqfliR+gVxInvHzUncrq4k8oYHRdm/SzOmccY6ZM63oiM02OI/oH+R7rTb633pWFl
	Bw/qT7Zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqG-0000000C59j-3DJA;
	Wed, 02 Dec 2026 16:06:00 +0000
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZM9-00000009u20-0ias
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 01:42:02 +0000
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-9211efaca89so70421476d6.3
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 17:42:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796175720; cv=none;
        d=google.com; s=arc-20260327;
        b=XVVq6Sa2Ssf6lWMmrSiWZL1fRaBPJYC2JKu3LSDKcyNw9mohNAIV1mddwyBGQ5BAAA
         qydivfSqlaQWwDn1F3LvT7DRisIBdUYaaJJ8aKGR7Jcrfs/rva6ToQPx9ExUAWprXgaB
         5pOCaQ4l1tOlCFBABgpvtzFokw1D0keBZrHt948Nv/PfVEVek5P4t9uzjU4yANplLNGv
         oUQ9bWJv0F6xh7qaoo8w6A4ByO2TCB+F6gR5KsAWrwCnbGoMJ8lP+GJbtMb7hzuZEgWr
         hrHUluvtJMHLdRVAxK2ZNHjZUNtOdrWVRq2PuwfcvQqjkx8ESmVPFH4ezSZEkPorUubY
         JqvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        fh=hlaWnPMRTY1DA9iQMcs8cAk3qnpKwg4wXr3xqOZXeXU=;
        b=n9tIQ1BYIryNFXgaXWj67zcUWJR5nZgAMhrS/UzldH9Jp2u1L1OBgzd1a/BIIjVCjj
         A76u1IUSJcvoeZYRtFyPiPka+mbSRrFxOPyXXhHx+ZTS2jiK5rU8bbV1Zu/o7GcOw9yC
         pB92tbxamXTlr6jQ0Td5EgbT4+d4wrBEOD4Jq+naMdtAlbEMqqHh9ZObma5VXL+AC44x
         gYZzqLbBqg3wqtA0mFrY+jUWRX5C0UVkgV5Mfopx4jFf15oUsr5drw8z8lvazXba3fhl
         hmGHIxBSgNY54AnWlFEuGlZ5toO841q531uaymkFD9TcdDtKw36ab+KRrUA2oa3OOgZI
         kunw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175720; x=1796780520; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=CIgLKVJD1XCemQrXB2oOt7WWrofINcN/m9j1vt3uC4XeBnVPbk07IqTivX9etp4eCB
         xb8Rw5cO+sBhFbamt8wJRG/Ap8qW0vMkrgWP9MpDNQuBXonUOwnQFqUPwDNaiMBVGZev
         HXCL8A51PcBcIrDpqZjdagl58nf1pXpNgekxjq/X634l165lSUQPiu8fdxrQDArF6bTK
         WVgLo5QOJy2J4LfyfkaeLN97ztHmiKSZlzqc54/KpvdWxnn8ihtySGHlklp9JA9o93X+
         86y3ld2cg8xPqkc8QW3vkoNaSHde76kwnlzzlASgk3UnlkxiJ6EeWjjbNANrGkewIg2D
         KWDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175720; x=1796780520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IVIj/eWSexhNXzsSLGSpREi6blQ4IZ5dDhQMIg9eZdo=;
        b=D815mS4mSKmJZZGgvapBNDzuQYIuv8PUucgCjdiHN7iULHTRACveE5jcdqmfOVnjMH
         45K3T1aeJ8ayW3pBUT+UCExa8qS3OFVaxBpKXz4uhjmB3z5gfw5DU+zQyd3JHP0NOtga
         yCka5wv+/6JigF14O6AOXMzaZ0ivKWWB0JyIv6KoETegvXVIowuGNx6CDUvWdFL+ppO2
         aVB378yVjYXG5M8dno83bKHPhBrZhnMdOAee6q+Fw+Im2vmsaxoU0h9fi9CozSwPhMET
         0iW8rCbeKqzAFVi8Pi7+FVUgAjsBIhnjKHa056v3VnX4d0lwJYeSsumqMDptfSahwi/3
         TNpw==
X-Forwarded-Encrypted: i=1; AL+hErHWKr3mfSvN4jynZEDriDYJ4xlWAIXjlI0xghdNGFbHd0ZR3D0sOLdLBQIntnTxaTEdwcsg69o9k2GC@lists.infradead.org
X-Gm-Message-State: APuU4Z8rijSOeavXi3hRfgYBhNirM+Jw4xo8vQ3hdATWCDi+1SXQ0Hml
	BAomSR8IVkODKKilexCq+5HP4g9jq04ibTSRIG4DeABto7NboIG+YhqmytRbJmIZAVXNwGN55WY
	J2nzi/RGYmMf2l8HWEV96f0pyg75HfoI=
X-Gm-Gg: AZFdTZcRwqcLeyKwKC9jEkGd9V7LE9RMSEHqMWAbzld+aOzZhAxJpCgazevSxy9v9yH
	APBbOVnGOovxNAaZKM0JOwXw8VL9Xj8nF++hj+7qkhrKpZ5ZEw2Zq5D/U1C1vdfsCWgnBTKnwZk
	1Z+DTjQCNA8F6tXzQ7mxz1BtWdp2owWP0hBT+YnGVK2VyaSfKnYCiThiaeMUNDla8o7DSti00Dw
	vxf2fgmoiCo7H1uixbJ2SzEZ/rx8WxXROYm7mYzgZ0O2LRQpu8kkrMjzJ3HmKD25UYPOf1X8TUX
	4bAtBMSh8hfKbqq9AVlC8Su5Pqv5Q4x7ZRRYwlfsb2TzswxLauYdByTvQ/MDRsRUGNh9gZRGeJW
	U9xQfrHFZnjhVvfAmEDd4hAFS1t3wrPt05OEIR3JmN8PP+6MrsaY6JX3vpgCZZwWuChK33VCPvy
	ojQO6EqkFF5ffgfwkBAS71EQ==
X-Received: by 2002:ad4:5949:0:b0:920:a7c3:669e with SMTP id
 6a1803df08f44-92134af7bdemr721104176d6.37.1796175719727; Tue, 01 Dec 2026
 17:41:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com> <20261202013043.GC351887@ziepe.ca>
In-Reply-To: <20261202013043.GC351887@ziepe.ca>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 11:41:46 +1000
X-Gm-Features: Aa3M54odhkQNsBt0EDBRQFJ7hlBehml-tWvzhsMJ1epnsVBq1GlpzSa54ARCfe8
Message-ID: <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Alistair Popple <apopple@nvidia.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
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
X-CRM114-CacheID: sfid-20261201_174201_239283_43F0A8E4 
X-CRM114-Status: GOOD (  48.47  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 11:30, Jason Gunthorpe <jgg@ziepe.ca> wrote:
>
> On Wed, Dec 02, 2026 at 10:47:28AM +1000, Dave Airlie wrote:
>
> > I think this is clearly where the divide is. I'm with Christian here,
> > the exporter allocate the resource, then it owns the lifetime of the
> > resource. In order for it to have complete ownership of the lifetime
> > of the resource it needs the ability to remove the resource from other
> > users (i.e. importers). If the exporter wasn't to free some pages, it
> > should have all the information necessary to do so but traversing a
> > list of places the object has been imported and a method to forcible
> > unlink it from that side.
>
> If you change iommu mappings without telling the driver you will
> create data corruption as new mappings can fall to places the device
> is still doing DMA.
>
> The driver MUST be involved in any reclaim/move/revoke process and
> DMABUF already has APIs for that. Managing this lifetime is one of the
> main things it does.
>
> I don't like this notion we can trust one side more than the other, it
> isn't like the exporter drivers are amazing clean things either. There
> is a reasonable level of nannying..

This isn't just about trust, it's about lifetime and ownership. If the
exporter owns the resource, the exporter should have all necessary
information to invalidate the resource and give it back to the system.

> Importers are expected to unmap. I think we have to consider any one
> that doesn't to be broken. You can't fix broken with more broken
> things like force DMA unmapping and hoping that there is an iommu,
> then hoping no corruption happens to crash the system.

But we should allow the exporter to tell the imported to invalidate,
wait for a response and then have the exporter free it. What the
importer does in the invalidate is up to it, but the exporter controls
the resource lifetime and any things bound to it. If the importer
fails to invalidate the resource then that is a clear problem. But an
exporter can at least control all the mappings for the resource and
tear them down without leaking things.

>
> I just saw someone in drivers/media do the most insane thing with the
> new DMA API, unbelievable. No matter what we build someone will find a
> creative way to abuse it.
>
> We need to have a 3rd party "Switzerland" if you want to keep this
> direction that limits the exposure of either side to the details.

If I had rust for this I'd be happier, but we don't get a switzerland,
but we should at least be speaking in terms of ownership and lifetime
of resources and what can reasonable be defended against.

>
> > I think I'm still with Christian though. I think you need to export a
> > "dma-buf" with a list of supported both platform and device specific
> > types that it can be imported into.
>
> This was the entire idea behind the mapping type series, it came out
> of Intel asking for support for ualink.
>
> > for dma-buf the import meta-data is the struct device, the output
> > meta-data is a mapped sg for  that device.
> > for PCI P2P, import meta-data might be just the PCI address of the
> > importer, snooping, atomic access?, maybe we validate it can be
> > reached, but then we return PCI BAR + offset/length lists.
>
> No, the output is always a dma_addr_t, the dma api natively supports
> P2P. You have to decorate it in a special flow to make it work.
>
> Also nothing uses PCI BAR + offset/length. If you want to make that
> you can in your own "Switzerland" <shrug> but it is an unnatural
> interface in practice.

Okay maybe on that one we can give in, I do think path + offset/length
lists might make sense for things like NVLINK/UALINK though were there
is more arbitrary path to the resource than just what is CPU visible,
but maybe dma_addr_t can encapsulate that, but for some things it
might still make sense. A lot of this ends up being just "path cookie"
+ offset/length pairs of arbitary address that make sense for that
path.

> Even the P2P permitted placement selection shouldn't be open coded in
> drivers, this is a bit tricky to do well and none of the DRM drivers
> get there.

Because nobody has written the code to do it?

>
> > for iommufd, import meta-data is the iommu_domain, the exporter maps,
> > and hands back the correct table of addresses
>
> FWIW it is a huge pita to make things work like this inside iommufd
> and if it gets messed up then iommufd will explode in a bad way.
> It is so much easier to feed through phys_addr_t since we already have
> this infrastructure.

It's easier, but you don't respect lifetimes then.

> But if that end up being the only thing that we disagree on then fine,
> but no giving it directly to any DRM drivers.

Most likely DRM drivers or any exporter will just want to add it to
the mapping list and call a generic iommu interface to do the work.
The big thing being they can control undoing it later.

Dave.

