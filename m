Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03488606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8CzZA58;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNlR+aWc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=; b=z8CzZA58Fv/OzT
	9i8e11re2PfD63sITklQdfBDF/Q/fwNjjPbnQY3gZWOOtjZCt1gsf7d6XGarxQOpA4eTUeBiQJjKa
	gjPJfSmhGMNZKOnU7pQpyMJmg4ZW2SYRsodEsUUU/8OM/PXrxhmP6j72z7FbPCv9gYryEaErRQIqH
	H1770sLXGUZhdFNy34u2h4sforf+Yzx/XATkVYsck14p2o/c4M7gBLnKhcGOHVU32kwNxbOStdAwh
	bjCY7zUurRS8HgmI2XiV4vhwd6lflh3ikyF451NB78jxl9I/5pAlQvx37KnZg12lUMZrIZj9dixTn
	jhCEVO2OKA0QFOyKX9mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqG-0000000C59M-1gJA;
	Wed, 02 Dec 2026 16:06:00 +0000
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYVb-00000009pFV-2AVX
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 00:47:45 +0000
Received: by mail-qt1-x82b.google.com with SMTP id d75a77b69052e-55d846e884eso78187881cf.2
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 16:47:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796172462; cv=none;
        d=google.com; s=arc-20260327;
        b=O5+93dNSYYle2Nbq8OKjriOZU2EKSD9j+VgB2Nrqceves2jn++Q/47qLW1F6/qiVac
         Tm2FmlKeN2jLg6q4NidDp+eEqJF5Q6b7T+JHYPwKIJKOBjTP6LmOWtunXu8pjMQr5BnE
         6GKSQE7QtkyeOtWc4DIXU5l0c4tVCg0tBGLibpRZFvFb03gfALOtgIWPBibxl5PozRkf
         7Txx9wD2FeH4R3yyfDVWde2G8cImbZXfPOvvz7qf4QnL6BbO7jXhG3A3nApCbkGFNZF0
         +y8r8pcIIiwkubFd9agoiiB4a/Z3ZeofYxs0TVVa1IGC+RFoPnqv8osmZ71QLsrRVDOh
         Jiig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        fh=mMLI5SXIy0wojp+ZcILOUrw5To8dQUzQN0y3tUN4R50=;
        b=JDop8U9hngUxva5IrmmDdzfVpMD0/bMVOSZaCtD8ZX8YKmXjQGvQTwfcuWB0W9OEi7
         Nz2ppJ1fILZCnOxBVOyVS7vfDLVhqO0SAyeUiCXi7GwStGhHskZaJ7uMtx8WT3+b5Nwh
         F1fzuvCPkGMntDDEtwzycIfRGMdjAz8SibqIcIcmq2w+I45+jWqHgVvS5C4F60JmDvOV
         xCKdDXYcNF71pYasTDpHoc36B9MpPpZUFCTZpoD9tmAWuIaSwGPiQbPYeSfpblnIczIJ
         MQ37aJ9X5rseJIz+rxO90xxtPhmRC+f2iO2Y7lKtC5y6W8dmmirC6qP56qT3WXPmy6rS
         5oTg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172462; x=1796777262; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=nNlR+aWcwDPsJBylvKChPs2asbVMY9yuhJv8ctUQ26M+8UGWM/IgmJweEd73QV1VO3
         u/S7t1i8160P/3zK/9DcH/b2wNdsgkMeie72qUlfBbV4dwCMCmvFWCjPJ3hmC/GRGUFB
         SlqVUwO6SIxg+qT8ZGVpr/i5xu/t0v6mAb4zrfBqZhilwF2HwiIb4P01aNQ/PNtxkCp7
         Iwkfw/2kPWcWARbImaIwfDS+XZcOqhQ1bMrqM+uF1uEOrEw1ngB4KjJ75dqBLnfylf2l
         W4cQpi/X6smuC18paWwxaBgTFVnp/TMTG4ZIbkhj+PqETOe4dCG9vsb3xcDQABKGY49B
         lotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172462; x=1796777262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llJhTPL6z2c1LttEehaDMUJcS2Du3M5DHNEi8f+xCLM=;
        b=x0bBEsKMrarhWf9ERjo+sMGqeWEdlQN8/Hdg9Irt1IAv1mf/IgGGpMv+FqVlWLwUf6
         7D4+0V2wbDllsDJ00vrPlj06ZmBNH6kAxFQH0qMhYMwVxTWiIm1D2R9VwocbcU72pSck
         3rRN7A/X40HhjGnwI7mIbVo6wGIa7lv4N302kifb5zo9eB4KcQKH1VUgVNWJwWhrdCzI
         QxbQ1g1171kfTSHO3WHx9we672hGNhgJxzI7abLfUM0oVmzVhBaZp+WftEj1y2dUQocj
         mg844R1KdGkKE/DDycNq4omdWOB1u2gbzKUj6XIx0jL9Tqc62MqQM/pJZx0DatF44aEs
         pFXg==
X-Forwarded-Encrypted: i=1; AL+hErHAN+SePOVfV1TumzdT1JYmpyrUd0804/5zM1fPf6uz99OQXlV7yOyHZwFW5yzKWHGcNuAIvYbN/VkP@lists.infradead.org
X-Gm-Message-State: APuU4Z+g+i6438qVu+dcPgDtNVBGLjY1hNZuy40wHDvOAkrf5FnmgMSs
	psbcYXYodc6G1/k5+oG9VuxTdv/QG3J7zyocEbs6/j8keybPt9KYHqNAulclmSvVx/kCp9WfiTh
	sCb/fBikNXMnA42FPTtSsvvl0wRtQxOQ=
X-Gm-Gg: AZFdTZcNigfpBM4KZFkXONgsKRG76m59ycNRsGDPMveRLBDdC+u6k3oksfvvNaj45rD
	2Lpa9gfygftN4FaPZdF73o36074G3y55RC4xx1/S9SohIoxticctLmoTAVpuKyRmdxKOnBS1kHh
	ykbdpbetdEDYtP/V7cXr+8eRwnZqNjMKXM1b2iPLoEDnbx7HFX/hbW01kyJQjzMSaBulLPTre3t
	Q7/AYuwgN46OXYgzlU+19emMa8NDyO+Mk3lP8qKJ2I7Y5hMuZ6c8rjHCpdQpkBTNo0yGMGALv8E
	GlX9WQB161N9zmVTjdJc+cLZam8jTzo+yae6o6rJTG4fgP0CqJNK2PA+FRq+0daxnxP8clUred1
	9gU93Vf37Ba1pPtT5xAt6douJ9Hw/X2KjCoBqXDkmMX/+InNTXvwvDHowcTPLp0PXu6WyIcoDqU
	g1cMFcSBmNIBHNrEf+2jLBlA==
X-Received: by 2002:ac8:6906:0:b0:551:53f5:7e4f with SMTP id
 d75a77b69052e-55d76a269eamr645222151cf.22.1796172462067; Tue, 01 Dec 2026
 16:47:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <awT8prWsj11TBdmP@nvdebian.thelocal> <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com>
 <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal> <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal> <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 10:47:28 +1000
X-Gm-Features: Aa3M54qmUPEoBGH-IsZUx4oBESfv_rPJJ2QJl1jfdsOqORh1OzgdLVC_fx7cFcA
Message-ID: <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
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
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_164744_000737_D913E3D4 
X-CRM114-Status: GOOD (  36.84  )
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

On Tue, 1 Dec 2026 at 23:25, Christian K=C3=B6nig <christian.koenig@amd.com=
> wrote:
>
> On 12/1/26 10:33, Alistair Popple wrote:
> > On 2026-12-01 at 19:11 +1100, Christian K=C3=B6nig <christian.koenig@am=
d.com> wrote...
> >> On 12/1/26 08:13, Alistair Popple wrote:
> >>> On 2026-12-01 at 15:05 +1100, Dave Airlie <airlied@gmail.com> wrote..=
.
> >>>>> The problem is I can't figure out how to build that low level API.
> >>
> >> Seconded.
> >>
> >> I can give you quite a bunch of requirements based on what the high le=
vel DMA-buf API and uAPI has on functionality and based on what I have seen=
 on use cases in the wild.
> >
> > I think a bunch of requirements would be helpful, because they've kind =
of been
> > scattered across threads at this point and I concluded it was kind of i=
mpossible
> > to build given the constraints.
> >
> > In particular the one thing that PCIe P2P, IOMMUFD, KVM, etc. all need =
is the
> > physical address. That is the vendor agnostic thing below but providing=
 that has
> > been consistently NACKed and I can't see how you can make any low level=
 API work
> > without having the physical address.
>
> Yeah good point, let's start with that one. There are multiple problems w=
ith using physical addresses.
>
> First of all a physical address is only what the CPU can see, but there a=
re a lot of use cases where you need to access resources the CPU can't reac=
h. For example hidden device memory or even system memory where the CPU int=
entionally has no address for because of digital rights management reasons =
etc... Taking a look at all the use cases I have seen I would say that DMA-=
buf actually contains more non CPU accessible resources than CPU accessible=
 ones.
>
> Then especially for PCI a physical address is only halve the information =
you need. The importer can also need additional info to stitch together the=
 TLP, like SH, snooping bit, atomic access ops etc....
>
> Then there is the reason that we have seen a tremendous amount of cases w=
here importers abused the physical address and/or struct page pointer which=
 was unfortunately accessible through the SGT. To be honest I can't count t=
he number of CVE entries given to such bugs.
>
> There are some use cases for KVM for example which need physical addresse=
s, but to be honest they look like corner cases.
>
> Ideally even the exporter shouldn't work with physically addresses I thin=
k. For example even when you have a PCI P2P API which fills in your mapping=
 it should work with PCI BAR, offset and length and and not a physical addr=
ess into the BAR.
>
> > I know in the past you've suggested passing all the importer context th=
rough to
> > the exporter, but that is also a complete non-starter. It lets arbitrar=
y drivers
> > implement the mapping wrong and likely get all the life-times, which be=
long to
> > the importer, wrong. So until we can solve that I'm not really seeing m=
uch of
> > way forward here.
>
> WOW, wait a second. With the exception of the old interface which pins th=
ings down the lifetime of the mapping belongs to the exporter and not the i=
mporter!

I think this is clearly where the divide is. I'm with Christian here,
the exporter allocate the resource, then it owns the lifetime of the
resource. In order for it to have complete ownership of the lifetime
of the resource it needs the ability to remove the resource from other
users (i.e. importers). If the exporter wasn't to free some pages, it
should have all the information necessary to do so but traversing a
list of places the object has been imported and a method to forcible
unlink it from that side.

This directly conflicts with Jason's idea that I'm not giving
exporters the importers iommu_domain. I think we have to break this
deadlock to move forward.

I think I'm still with Christian though. I think you need to export a
"dma-buf" with a list of supported both platform and device specific
types that it can be imported into.

Then the importer has to give the exporter the "dma-buf", the type of
import and a set of meta-data about the type so the exporter can
create the mapping and track it, so it can clean it up later no matter
what the importer does. The exporter owns the lifetime of the object
and all things created from it. The exporter then gives back to the
importer a result of per-type meta-data.

for dma-buf the import meta-data is the struct device, the output
meta-data is a mapped sg for  that device.
for PCI P2P, import meta-data might be just the PCI address of the
importer, snooping, atomic access?, maybe we validate it can be
reached, but then we return PCI BAR + offset/length lists.
for iommufd, import meta-data is the iommu_domain, the exporter maps,
and hands back the correct table of addresses
for UALINK, import meta-data is some ualink handle, and the result is
some other ualink handle.

The common theme being the exporter has enough information to always
be able to clean up anything it exported.

If neither side gives on this I think it will continue to be stuck.

Dave.

