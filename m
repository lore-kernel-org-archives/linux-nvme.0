Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EACE606A322
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yuOeofEp;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=aOBuDFC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=; b=yuOeofEpX9Mcn7upQE5PvmEBCQ
	VA58cLENVI2i5P3gpv6KZHbPOJIWtvZ42bNdeeZS7k+vEzm21merBHJgmtQ5R0Zw6yeL4K/eAZyKi
	RvJn4BRr4uGN4pczZtSH6FjCa13/N3xsMLvDoJNarICPWxGIs+rFcCrXcFM7ySKEu3XYknl/0SC7Y
	o7RfGp9YVbf+bmqinpif69Uk6p0R2mldscuttAM9zA2KxNSJCeJKhg664ayjvgtRxYO5TCwzKOM8D
	FSnvdStESuaTnrZYuCTqLDhnpL6GFEbqq6gk98yf6L9t+VNoszwRtYkyJlaHV1uTcuX6UTTDV+X/A
	+ssqokCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqG-0000000C597-06hL;
	Wed, 02 Dec 2026 16:06:00 +0000
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQcr-00000008ieH-1HxP
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 16:22:44 +0000
Received: by mail-qt1-x829.google.com with SMTP id d75a77b69052e-5366ae57896so121319781cf.3
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 08:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796142160; x=1796746960; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=aOBuDFC716RGT9hNAkTXaK3Vnfo3xzv9BXRprcHTp9ZAYvf+H2kXX5ExU/bdm2mNud
         Hl9rundOc2wCALWoQ4FK3I6CZ5bvfdqB9a2k4aFtxdw2EJ49sZeX/VVjPgc5N59jEQMg
         xlJuHbgviqvprCdEMVt/HbAR5chXLhovdtCwCswfQ7bwLNxHM81Brh3PyOiWbdqD1jDU
         280xOrSpvD4uaDrGD5kAI0ZccUh2zMhBy4EhB1dV73iOFX4/H09T8gw797RrfkbL8D1m
         oYF3ZmqUltn7S9Ksj7z6G6cRGIQwCCMdMGVDdS3jgiW0mLQoEdJLtm6ei7P5h9RD8Ea7
         5NuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142160; x=1796746960;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9inSyKrwlSVKzVmiPk2E7Zi2MK7JJbJKuOG2iZnuFwc=;
        b=2OyuWl5Eodsq5IFOs3cnlgs9DBTpSuyQBvQGZYgAqW1+SajEyrvgnuvXQ8gLM7aYGH
         rAgO84KfOIzzzgVQLAzNAqhyxus5yYoYJhl34dhIhLjuWZo+m5zvgqcGH11cWQ7l4RLE
         2o4ti1EzgwCp46AwqoK4Avr3Wqeu09lBGLuYN/sOUUIUS6GMrpRUq+jKYeYrJfG5AmWK
         23I3HGxcRTwiQch3MT3Nh6P0U18/v7yD1fyzBdCgefXvc+0uooLd2RpDWeNIaVzxNxkE
         pFLDjAoWp2KzSpvOdMrpG7XCbyv1d9fsZyjI7KeARmB0BNfwWK471wF61a++R97zOE0u
         e7TA==
X-Forwarded-Encrypted: i=1; AL+hErFcRr7zKv2+FxM8bLKu3/BoA9WbiFaDTwJUppZTgX9PNkYmSpmazDPwFu3zKfBrxFq/eNgDzodyp+EB@lists.infradead.org
X-Gm-Message-State: APuU4Z9lqHziZLmzU5G4vXVcZA2W6s74eVyR38LGLx14oMWhZM3DH0bP
	Vn+WVypVgV9KmS8pJ+KyBvfzWGkjMgqemfS3HAYk1gFcFgW7vPPlHM2+ulEafO69e20=
X-Gm-Gg: AZFdTZcJXYUduvc8bZlBk0vd15pKUx2GpbFvKBPF3U8ZaAsnaPuI1JsFc/qOzCbIHgZ
	n00yuoh998kluVeU23VAO76wIqSy6TdyZIXzthtcmglU93k/mKOvCpD0MQtHhD206x060yjXV+9
	1KEw5M7xebt5rQgWdlziG4+y1OVGGybEXfTh05Ns5KpzP34WmzBsjrA5yVSidQ/unKy1SDxmBxx
	sWcvE6I+rP9fj6s1c7u5oymuhjSMy/p7iuLyzYQM/e2Jo1QRljfShucnHhtzeJqWsuAelDGXqrV
	GtnhsFLW7gdhenax9Ml7zyeVPdQzlISyTPuDrwNKs/MUi9gqkTNsdYfDTRpTs/xxsUzcDgtVKg+
	KKOCGvIfg0QlHow/WWvEP60C0FFEMQhWOdJean8Ebhylo87yadqxOUHMxbz7DYgZTZ5ciZfHIyf
	UyBSk+EUvGLlkuoSrzzM8kdOSJnUPkQQZRY5sX862wg+SwkZEl6+l74JjskkwIlNeHgKo1yRn1O
	OrtAmbUOGywflaTA8kyCnXTt31ZlQvuIbNuOkZsHy6kaezIwqFydzg8T5BlmPc7tVtn4YL0Cdj2
	93XH75Gl/vF5grdpBI483OOByw==
X-Received: by 2002:ac8:5a46:0:b0:533:2ef6:d98a with SMTP id d75a77b69052e-55d76a518c8mr735735561cf.29.1796142159801;
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm309236071cf.16.2026.12.01.08.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:22:39 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYQco-000000019hR-2jDf;
	Tue, 01 Dec 2026 12:22:38 -0400
Date: Tue, 1 Dec 2026 12:22:38 -0400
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
Message-ID: <20261201162238.GJ1856591@ziepe.ca>
References: <CAPM=9txheaE3=fp7=n4fYh-xshxOm+Tv=eQn9wvHVAc-b1JKDQ@mail.gmail.com>
 <79d62f9a-cea8-4149-a673-7ef86942410d@amd.com>
 <20261127125753.GS246011@ziepe.ca>
 <eae24bcc-5d49-4f7a-a66b-164e8ff73bdd@amd.com>
 <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_082242_811514_56331B5C 
X-CRM114-Status: GOOD (  13.07  )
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

On Tue, Dec 01, 2026 at 02:24:49PM +0100, Christian König wrote:

> First of all a physical address is only what the CPU can see, but
> there are a lot of use cases where you need to access resources the
> CPU can't reach. For example hidden device memory or even system
> memory where the CPU intentionally has no address for because of
> digital rights management reasons etc... Taking a look at all the
> use cases I have seen I would say that DMA-buf actually contains
> more non CPU accessible resources than CPU accessible ones.

I think these cases are the private interconnect like "XGMI,
GDS/GWS/OA, I2C, I2S" you mentioned.

It is really clear any solution needs something for DMA API users that
must be phys_addr_t based, and something to negotiate the universe of
botique interconnects that cannot use the DMA API.

Jason

