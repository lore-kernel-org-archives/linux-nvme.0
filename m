Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66579606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 04:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C9RkROrW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4t9wQ5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=; b=C9RkROrWDRjzBGw+53isGMw3i9
	yAgznR9VcEGAZbT3ZBZEJwqO14VlpV+bpPfGfYUwPGupJOh6CjBRQLdHssRvVN2bi8pTxDRr8/uFB
	ofbWCkuCQZk0eRxaLEu8+bUQ8hT1CtAG8XrxzeuDjVf+6hbJ+mX78XLd9/loECdr17v+MX4hjcGHw
	YPwKTGTdUqJLRt4KyL8XgzKzZSGdJqKuO4pTHRcP3YkII1C/qgcZL5V15TApe8x1HdP9RiX9OORZ/
	IaZOO8OiZnlTf45/fuuuZyURZf0ZbmNxNAr7vyhW0CArv/4FaVU1dJjVoJgfZ5zIsVSF66nOjYoHW
	QiJ8pcfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFgp-00000006dOs-3Jja;
	Tue, 01 Dec 2026 04:42:03 +0000
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYF7r-00000006V1v-2pqG
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 04:05:57 +0000
Received: by mail-qt1-x82c.google.com with SMTP id d75a77b69052e-5495d549924so118199641cf.1
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 20:05:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097954; cv=none;
        d=google.com; s=arc-20260327;
        b=A4n0b48pYlXAJGXfjNeTJh2O4nuRfLzRYACtw15CRIuSe13Sj4D1la6HAUgPuHHtVr
         EYZFmP5R4Qu40A37nf/NNFGEcwIMTFUNHyT2yFBaONINo7Mxh1k5y/QbidTYpMc8gl6F
         km/1Nvfpf6cSyVns7+RKRKwY+bP1tGV/dc8neX1C0fc3XG6rmoWSJEQOtN3QBp/yS5SZ
         Svsh/Y5uYe9pK+GmwC0YJsBTspIKvkX6ivD8+0qck8zoX/kDwiMZ9EBOOkfSUlbXvdmZ
         s48lVNI/JJnZGdaOYEQC7gsIW4qBpvOOpvssMtFCTtcJ+MDEwqOq8xExE7jh4mhHfRb3
         h7cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        fh=vfuaytmDS3R44aDdYIoNS8dZyFHv8zV23PfKoU6H150=;
        b=WdVJQ/zNkrhISlm4OP33WKVRRTboAdWcWK5llaHDqnfgR+72YDHTuo3gPGaMA9DmLp
         xZFoI99drYiyJVMlEWxgJtM0goqEvZQ5m0bECGz/YNwfnQIrDCF78fbQ6Sir9auVN6Ke
         CZNCZGJj3i3BrHgCdeVmMuPmDOTvXXOV7pVUuOn92fygnFE+i2RahjuJy+6rn1mC9DwW
         sorqD7Z9PyXVZiaFI4xH6DP+0onvZBY2n06TfcnKxJyFO0JEqyrWBbpxIMRirSXlaptY
         UzmG4riXneELh1U6WO5IG6PmWNmmExI+n86inO0D8AHvZHn3ufP7QyaEFE+G0wJy7jOO
         WT1g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097954; x=1796702754; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=s4t9wQ5Knm+Ch1JbpXL1FM0FjRPRoo2ciRJaRHmztsZUACUEzURmidn3ULhXwOByUt
         Z6UcpFw3eHeqJaRKzvMGL21xWAI/CA3cKxKwQjmoVKSvVp3P+9t+xh+VqGXeCy7OH85W
         /9BaxbcoTy0R03wQfb0K6ZwFi4DIgTefiGoQp5jVcR/qcqwxLsNwA5b+hCS8qwOZDhJR
         RLOT5UhoVN1bHqulhC79jyz1pKOjuK6Ivz13ygaF15GOWigJOg+jXTDmX8tsWI4SzGSc
         AHhHZ2wDbamUXCr8yKJqRva28fxNFGYoVexqdd+vlVD4E5criK56zc8Xe1gvLdZnTDNT
         FcbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097954; x=1796702754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uRwI8wJfDpRdD+Mbk6LcTunwcJgGZCgxCWQ7WSvPYMA=;
        b=mlUxjlLUgzq8oehCFmvOf6W5i+6ylfulOXXMumli3Wgqyq6wAiBLDJoQBW60PD8g5J
         jlPKHW4SuKYNX6FGJpB2OnxNR9KBjE9KllApdGR3e0gwo8Q+uP5Nq1bdmv9XwlUGLsjt
         uyz/W7t+rw3n4pbTOK/UE0U4ziy8h0DVwhflJ2lwvwTptQw6OVeWnLAU5PaGoiabfgla
         xxHrPxP+baUQ+bIBp95ABgrZCJ2qWqBHkZ6MPpu5F57yoM9L+henfC+zmLo4yjUgZHaP
         BT5Ez9aHjG+/axapyVy11gnQuYJ/5FU5TzvWbe+/7rDqfHhRvEMdpEwp+L7l+adwhwMe
         CI2g==
X-Forwarded-Encrypted: i=1; AL+hErGI1vAKqk4KOujGIPwuAfI8x+Sqs7HdJrQ0VQqYnxkwreKJL/SiZOveUHv6OXqqtbztnBQKCHc3ewxy@lists.infradead.org
X-Gm-Message-State: APuU4Z8h0rERqiUg/OjBIiSDKDlsyYWE69jnP2QxWUrd/AP06jlUNEKk
	ue+TowR5pr+lPoi3pl4LfDMO4LJFAIvuscEH0B6MQqjhk3Qzx70rZh6akzZeSEOQaPzilnYgpyR
	IWZA0R+795MF4aFkuHDlizaIxGKHyEaY=
X-Gm-Gg: AZFdTZeOvFENXFBpCyYqf0p3hdhdW4YZBYx3ou6TcRrK6cjy209vUt/fOBbgLrdA7oo
	/5DoFw5OPRm4obzcXyOev2yVBWFmBRi9GnkMpXAZvTg+rldW5zh4jw3UKhBf78nprY6f1AJgUQ6
	KGBSybv5C2buE4nT/0PvENlX4eYadofeXoG0fIsmITke3eiOhSN4z+rRBDBuhY0vB6+U5LQSfjx
	NPeom7hGuTKJtOx5XWfPWEir973aU2xituZ4euT/Mfh7aPcxymWcQbKJovHAKJaJpShsUYnBsvy
	1BROtNW2s8qnVes49Ky8TXokPCICg9t4nnEhDasQ/LfviYW8TlFt17shp7EsBsvO2u5odPpBuVJ
	78jY1biuWWSlvVe8eisPKYiQtb49JOoG0r6rcVvTCx6ThOLS4e2zCB3C6TNR1iM1Yk9MC0hp6fO
	k+kRFSwTivG1c8PfiBb6ITTZ8YtGkCCOQ5cahK0MwAo+4=
X-Received: by 2002:ac8:5d09:0:b0:536:8f5a:64a with SMTP id
 d75a77b69052e-55d76a75b90mr682137301cf.63.1796097953659; Mon, 30 Nov 2026
 20:05:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-dma_mapping_type_v4-v3-3-c0183a409bdf@nvidia.com>
 <ad46d60a-189d-4dd5-9ad8-ecfd3c90f9d9@amd.com> <20261123165716.GM179082@ziepe.ca>
 <7ac7edd0-5c38-440a-b26a-21bcbb6f4702@amd.com> <awT8prWsj11TBdmP@nvdebian.thelocal>
 <63eb7b6e-e0a8-4443-a434-0301ed59beae@amd.com> <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com> <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com> <aw1S9_aGYflXPzjU@nvdebian.thelocal>
In-Reply-To: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
From: Dave Airlie <airlied@gmail.com>
Date: Tue, 1 Dec 2026 14:05:40 +1000
X-Gm-Features: Aa3M54o-bpGWoABen3axD2pNW-sj4XReU30jcIVFfDxKi4ZFUmwsn4f55BVrQiM
Message-ID: <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
To: Alistair Popple <apopple@nvidia.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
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
X-CRM114-CacheID: sfid-20261130_200555_731367_B9F6E4CF 
X-CRM114-Status: GOOD (  27.53  )
X-Spam-Score: -1.1 (-)
X-Mailman-Approved-At: Mon, 30 Nov 2026 20:41:58 -0800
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

> The problem is I can't figure out how to build that low level API.
>
> The current low level DMA API can't correctly handle PCIe P2P, or IOMMUFD, or
> the KVM/confidential compute use-cases (I'm less familiar with those). It can
> only handle creating a DMA mapping for system memory for a specific importing
> device.
>
> So I assume you are talking about some new API. Following Dave's lead lets call
> that shared_buf_map(). That would need to take some importing device context
> so that it could dispatch to the correct mapping code and a list of physical
> locations the exporter needs mapped.
>
> At a high level something like:
>
> struct dma_addr_list *shared_buf_map(import_context, location_list);
>
> Where the import_context is some importer specific struct opaque to the exporter
> and the location list is a list of either PCIe MMIO or system RAM physical
> addresses.
>
> Every exporter ->map_dma_buf() should call shared_buf_map() instead of
> open-coding their own mapping code, as I think we all agree we don't want that
> open-coded.
>
> Placement selection can be dealt with as a separate topic, so setting that
> aside means passing in the same location list regardless of importing device.
> shared_buf_map() then has to dispatch to the correct mapping generation code -
> either DMA API, PCIe peer-to-peer API, IOMMUFD API, KVM API or maybe some other
> importing device/driver specific API.
>
> I could see how that could be made to work, but it seems more complex than
> a dma_buf exporter op that returns a list of physical locations and a helper
> library that importers call to do the mapping into whatever importer specific
> context is needed. Instead you would have to add importer specific callbacks
> that the shared_buf_map code could call along with plumbing the importer context
> through.

This is where I got to thinking it might end up, not that we have an
export function that actually exports anything, but merely advertises
this provider has an object with this fd and it can export it in these
ways.

Then on import we'd have to go into the exporter and setup the object
that gets shared between that specific importer/exporter combination
and not always have a singular export, but one per import, that I
suppose could be refcounted per export if lots of importers wanted the
same thing.

Now maybe we can't call this dma-buf, but I think dma-buf is a subset of this.

Dave.

