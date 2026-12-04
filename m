Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A0C606A32C
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 13:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hcnAaaPs;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J+tugIyR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=; b=hcnAaaPsDkunV+bPOLu7/80zb9
	htYtNnT7RULnuqBF1CVA6VyMdAwmWp9sfL91i6cZTP605RR6XBCa3nCcgDw/Jac62kuQv3wcUThCw
	J9R1AtA5Az2l/TAEqsOXgnyhbpNQyNIO2rPghs8acaD17oggYqsxJkxTnqDPE4BAjEcIcZH5DyRTt
	Qd9pX1qBotK0OIrxBJEuINTUw3yd99oc98zoCSUoETpLD+4V7+NzWuUtxIH/5ubSIa9rUyODd439R
	kOFZXSgoBqKOF6jLztYoF3/tjYigy/ia512EFGy1dXVjgRvJOWXWOtHcGw9Hw5FXgmo/uQWbdgiV2
	MqHehW6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJN-00000000O87-21sU;
	Fri, 04 Dec 2026 13:26:53 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZStX-00000000Lo3-1PtE
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 13:00:16 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so943099c88.0
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 05:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389210; x=1796994010; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=J+tugIyRAb1vnwAKAjo3tryJtSUMpckZQng5GoQH4TkX7TNPisG5y47RYoCeN08bEL
         UPKDR0Jcy2W3INLBmnT57qM0YEzUjLnJpIpbUGcOqis3qWPchfOZZ7U414fH06C18TEy
         fEZxE/bhph05fG8yObhV1Cb0Qd8r2vu78hZgrTUZjeeoqcmn4bGgCsXt7XBL0ysJq0ig
         /p0xoT79fNrqwHavtsdOvED0QPnez+1B/lmcA6rL70wEbB1xj7QTaj4dCa+p73r0podK
         stKyDOJzj2dsb4KRTMk278darOT/M+Bb9qJOsLtN0x4r5lUiLaZkOfCUbnncbQ9PIArX
         nZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389210; x=1796994010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9yIobABxybaDA0tbm7o4X5wztbwv4p/JcnrWQh58Dk=;
        b=fLGUiUDvIRkA55S9zJ9pYNedstjCotx88IMrmc2JcY+iwtqOUmhMN5sj2JPWnNZqO/
         y/KBc9bxDX93YHzx4JfDrv49fGplOMkti4+6GCMo9s+fRbveHE6iHNwK2PEqlKap5EID
         9wlumoz3AQafd1AzU4bYqNVaK6sAqpGAWtgwKjSZxX7cmMbih5nxHfer7c0Qp6tHagaz
         ZV3WR91ZpLWjQhE6mWZFc+IFJAQAs3WlCMgPD5U6Jd9weXCaN1JgZYZbDFFuxYT6ycHS
         ASk1f7LfxjJwSlb3RGTTx45Hj8rJ6/+CDOjdKRhVc7e6ZhLDZsE8jaaWUI2zyd+0FIV5
         vwCg==
X-Forwarded-Encrypted: i=1; AL+hErFh/o0+XYoGy4iyyKXwwGPDeVPMuOyHOHMRNNClNz3eJPVLOm3fuLvpzwwmLA+ItxoCcURdGFccwtZL@lists.infradead.org
X-Gm-Message-State: APuU4Z8p+kETyNOMk7GkZhphv2CX+u2G7BExkFwyj6gvrWHC9jMDcok7
	jxqaJPPpQooxas2kzFu5RNa9nmp+6pcjDXM4Tezip35cJmkH6l4oUx6M2JBv60GWMcY=
X-Gm-Gg: AZFdTZeW3rZjXZT8BtkQ3P1HHHddQIcwS6gyc5cTQxEbdyS0MEAevD0CIVS6xt5nGJG
	OS7tNjNlPyq+oO9BdVNwpTPsoEfWwq/N2jzxJlO/5J/mpLdbChM6tqVvegBo2TPkOXPVc992a/u
	FA1iYGKYjlwPaJK81chpnY2/CxRLoDtoFUHtbZn6Pp9+v7kzYmrMIBIWy9iERelnaUfjdoBa1OF
	vSvFpD8b62+B9mMod32WyASycxW7kRZNwY96o10Ozosg8u38DCoWPDNe5mcqrdBe4bf73mQ7/Uy
	iw2MhsrLpPJnkdYd2hhvyg5NUcXIqZd8ccmJZMvxxaBQw1gJGYSaItJKSWb4I4j/nPWh81SCgJ1
	kP6FyklQ8b0ly13xdhhrLyWUmQf56N/uonacCXW7J2ahCguWXioeXjf2lIIU1nr1wTLz9T9fCXQ
	lixPfG/i35do6fDucfHvGKsieU4Jz35PWD/QkG/wpsLmRmN8IPeQnEkp1HDmOfiYtne3nhqLeAN
	K2Icqj0Qn+BYLJrlRUIji4PRNTlFoeH/fcfNWfSYYcsRleYvAjfQ3NkkQZPhM1Ac/8oCUcFEk+m
	EMY=
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5d705e2d9mr1965389c88.5.1796389209725;
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm9263297eec.14.2026.12.04.05.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:00:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZStU-00000009FGT-0Sit;
	Fri, 04 Dec 2026 09:00:08 -0400
Date: Fri, 4 Dec 2026 09:00:08 -0400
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
Message-ID: <20261204130008.GH1074888@ziepe.ca>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <CAPM=9tx41X+t4u1xPM6Z_EYg0DBRYXLB0Z5sZdi0LRPx1HMTCQ@mail.gmail.com>
 <axEBLdsRSxIauygL@nvdebian.thelocal>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axEBLdsRSxIauygL@nvdebian.thelocal>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_050012_286597_E2824A7C 
X-CRM114-Status: GOOD (  15.28  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Fri, 04 Dec 2026 05:26:16 -0800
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:33:54PM +1100, Alistair Popple wrote:
> > I can see this working for the common cross-device ones, but I'm not
> > really sure what to do about transport specific things like ualink or
> > protected VRAM. Since who would write/control the swiss piece of the
> > library in those cases?
> 
> That might come back to what Christian was suggesting earlier - separate those
> cases out and for them dma-buf for ualink/nvlink/XGMI is really just a way to
> hand some opaque data back to the importer.

They probably have to provide their own swiss library for their own
protocols.

A library for phys_addr_t, a library for ualink, etc.

They have different opaque types and there is clarity when they are
being used.

Jason

