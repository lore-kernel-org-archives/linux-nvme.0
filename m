Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0F2606A31A
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 16:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VAHUNS6B;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=L8o5Kfto
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=; b=VAHUNS6BKEnJPtL0bEgzh6+88R
	CTnV9mM93kfHBTXfXbfhjLOIpNCA5ht88kwk1WSku+cbCuxGZHImt/Y5Z0F2zFM1sMs/RoJgeuExt
	eZkTst1ioDfaeWzx4uJK9Sdq4VhO3/K2jxQ1oN+RdnBRX/5XIwNOct2JgVu6Dfc1cjC6HAW+1tpxT
	NvXsun/yrs2vTwfdO9tETdcUsCoiYpfL9OO37Ams4dCnsfWSzQYvI1fJy77wxMT0LdjpdzRN1wP1s
	3vTMejX36n2tpzULnh1QQDkDHexvyxevisMcPsmUn9agDpUvR6Nl60uOMeAzWFsJv3icoGsp7EALY
	+QLPr3OQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmqI-0000000C5Cl-1EVr;
	Wed, 02 Dec 2026 16:06:02 +0000
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkNY-0000000Bavq-3gX8
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:28:14 +0000
Received: by mail-qt1-x830.google.com with SMTP id d75a77b69052e-55d2d380f6aso138513531cf.2
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 05:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796218091; x=1796822891; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
        b=L8o5KftoFT9b+iRuPc8tJMV+r0Lq9eVbXzay8JjErjL0s2S6ZGOMrgrmzAX3Fnk5Qr
         cn3oDxnuEXU/FK2rkNc+k3ge4LVZd7Jcr3kALWrVqdp4xqjNnrSCv5eEn4QRUvktiObQ
         YbTKXfhYiwWynHPY6AtKUgau9HR+MIB/RtyaHVjPM+/d20sIxf+2rkjlNtAanOM2XIci
         D909M7vutcaFCKl2xT/n4ZFJzg7zwG6Yixl3O+YpRue9TbU2mAvqunVGmwJIF7ASvAMU
         tdu/rdZjrGO1fOHkcsjkYnb9dItHSxMkqnYKn+P6JVmeQiwT0UlC0tlkeTTK2a3DW9hZ
         DWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218091; x=1796822891;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fw6jEzbZbdyE6MN41EU3uCeE2CwbFcW9gtBfk1fjTvY=;
        b=OlftDYqotxSJpexfmoaDcCPsYusY7ksJ/ZmEnOcHWvNK7GgTJbk8qBR7v3N7kz0/b0
         /IJhCKnBPeunlrnZ+wY2ufpAQdiqM2LiSmmQ20wnw6ZeRvj0jPHwr0fOfbtS0JVLGqL+
         WHgWSyuw1MKkDKxSiIwQtwSHlDzzW05HSz1bf2zUaX8QhSHYh2BJda8hTGp8hrOQP/Vz
         5HQnHqkxGcj9FOXH7Z1FIr7mkzctSdeT19uY1CuzEMhZpJUPDYAvsBxtX626Hjwokasc
         qHYg8mQi3mxfoNb46PzqxBxRsjXRJAUQuV9BtQsKVLB6jwyhZ9oAmWx7cMcDrp5kH2sT
         tRVg==
X-Forwarded-Encrypted: i=1; AL+hErFxYYc+ipMu45EXa1lBtCyK8DEla7Wu3rL5SyHk/1COYi7swknJeCbeLI1IA/7+6tteHZj9BHEdnSPW@lists.infradead.org
X-Gm-Message-State: APuU4Z8LjXblxOlGtmdk2s0vnrX75hWg07nHe6czGapZmAWYsNZ2KBn6
	ClAI8gcYQuiuxOKWpGn6QTSnGcXp1VBnKTK3BQrQ1G67TFLkmdl5sF/T4id0t3c13Yc=
X-Gm-Gg: AZFdTZet5sZKRZUOk8oh1BZy3owrxPPAl7MXXW1956lER7lwdmMilcT56n56sjLaBy2
	jILH+r9AJYuIZmeALoz/Mru1Px0oF+iUeHIPcthLf/hZhO672rUj6k/zw6kr05A2vm/p4EWu0lc
	59zX9tJaAdfM1d4BEZwtmOO3GTNU0GP3l4Djg4LKV2vtvZHCJzMIQkbixg/Ec48WxYsVJqpOHCO
	Sv8Vp22+z41s4SSZkGid3+NwqMyg7Aw6g2bpyshN+w4Xxfj5dZi5Gv71+qwMuNupmhgi6yis8sY
	xjtwwIKck86liHu7TS8iG2VlGByK5vewXAYJik074dtelm6xTY94yFxKaN2ajFUt8iuhSOSH/6S
	8xK+Wc0Gne+wJtqJvBdlY2OMbs4KL9G/8y0keft9aUhUk3paj5+OHjSctMY+a0pwTgagRdXMq6V
	S+aaEwvxmgnxHSLeCAOd1Qq10QntsOsdVacj9tTA5QqgUz0OJJ6j/OAOVeM9g/RK5MpsDE7/sDI
	vnsqOiJuZYPkmWTPMmRzNVE18zo66ZhLR4ppdst6FtveRHvqZxYtrRTNiNBqnPCZ4QstvnfGQvR
	u3mb
X-Received: by 2002:a05:622a:8413:20b0:55d:8490:b561 with SMTP id d75a77b69052e-55d8490bbb8mr532300271cf.62.1796218091635;
        Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55da87b3ba8sm237111041cf.1.2026.12.02.05.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:28:11 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYkNW-00000003bp0-0chd;
	Wed, 02 Dec 2026 09:28:10 -0400
Date: Wed, 2 Dec 2026 09:28:10 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alistair Popple <apopple@nvidia.com>
Cc: Dave Airlie <airlied@gmail.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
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
Message-ID: <20261202132810.GE351887@ziepe.ca>
References: <aw1S9_aGYflXPzjU@nvdebian.thelocal>
 <CAPM=9txfgbKW9BN1Uwp0A6a-J35a=uzJf8LwsJ_j3i6nksqtcQ@mail.gmail.com>
 <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw-FM7FiJvl3R0El@nvdebian.thelocal>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_052813_245105_EC928E31 
X-CRM114-Status: GOOD (  16.24  )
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

On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:

> So what I'm hearing is that the exporter should be unmapping as a defense
> against bad importers. I can definitely understand why that might be useful,
> especially as some kind of debug thing, but I don't think we should be basing
> the whole API design around the concept we can't trust importer to implement the
> contract correctly. Especially as that defense might not actually exist in a lot
> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> trust the importer got things right.

+1

> I also sense there might be a deeper belief that the mapping of a resource
> (ie. the IOVA) is something owned by the resource rather than the user of that
> resource. 

Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
API is owned by its bound driver. In the kernel it is *never* owned by
the memory object being mapped by it.

Jason

