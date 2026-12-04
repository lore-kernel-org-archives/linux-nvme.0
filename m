Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED5606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 13:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lfrhKkNy;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=QhoVP6sN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=; b=lfrhKkNysFak3egYgNk67ZhLZb
	HrxQZ5DYWgenfxBavjCUgpzcxkwc+22qsG58HH5Y08/x6tyIIEvEMlN1AIXk3eA2pACC8DpVAeVMK
	XSN+eJkMRIpd6E3Qcd2apekcXTa3+FG9ZnxkD8tT7IARKZVdB7UJM7lFycIvKdfY3IHNHeiumCiti
	gRe9aYE7t4NNtNXJX9DFADn1j4K6aIhUFbY6P83zs9TLmnHDr5seYuRnQ3YExRUHgyc72qvRNDrnN
	HCqQSV/Vcez0LdlLyg7sZeKSHPmCBnAuMT4MfLHIvfgfNsQzFyqUc25CiFZ4dID8fxc3QKXnmkwkh
	uCb+R7WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJN-00000000O8D-2VOp;
	Fri, 04 Dec 2026 13:26:53 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSub-00000000M0O-2yWM
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 13:01:48 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38699cf08dfso1113713eec.1
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 05:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796389277; x=1796994077; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=QhoVP6sNcmSbeWws86x2mEa+EeNTr31jAItfgTBJP0LgLLaUcOM9ZAZoSr2cU/tdeX
         /uXvJRBG84cdbG0pddEB2XPbcQlU1KJIztrz7lCmEVyW26C96ERT6RCk3zCG5UmfUml4
         Hnp6nTSMXsEBk5+tuejBvT5qrEAU3M+JQ4tcWHTW31CNNcO3Z2zdOdgN5wAw24VbZmds
         2Ry8YUdV5OlAyCqJXHIXgT2ort5YXglTe4yFBhTfpz7xHNbxdM7xw+XrNr7z2e63F9Jw
         rxLe7FhKP2JUqDY8hDpQTjxqRz5UHx0LFwaIvYj+88Y/6pEL2jWa3NmUkB5ZuTcQkUAf
         Y2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389277; x=1796994077;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yd5PEakJaClM1sJLupQknvybx5XemHEAS/Az6KdGVKM=;
        b=pHGBN4XENyJ3DtExqRbA+WMFu7DmS2nr0SwNBebhrphKzG/yqMfyxzPzPD7AD4AgOQ
         hAIv/pwX3vN2QME9CTKokgxsdflD+3OFMk+TXIOZY138+KIRiNwdRlDZBYLIDNhraden
         sWBNKxr1AHGZHBSeDAenU9BHq83aa2MeH6atBwrsI50fhsgSuEcy9Ms2yz2T1KVEf5zd
         HiKRvv6sHLtN4PjLymzU/dsp7TwLIWp3A02EF2u1Q+qNj64LetJDoZ8YcGC+0P6/HF4g
         3uTOa+R+J89CCoyLuVj17sIHT1wobexYkKb/RHHerN0IwzbS0lDaHiXNpe9k4o4LwDJt
         eWoA==
X-Forwarded-Encrypted: i=1; AL+hErG5n7LOIGf9GIr0tesCm5REiw8m1hVGMNLpCD4sLKsOKFC7MZC3k/bpW0iklEUPsk+JqewxP6GKoxxO@lists.infradead.org
X-Gm-Message-State: APuU4Z9/pbgyxePoOOFijP+n3urEEbBUIYRqacB5NsN7Pe7rDd5Z8iC0
	KnyCqkfexpB/qIPBLXYNNUaWk5o1Vp2EXG/n7TZuwQeU3iOvHE6jti/6NwzQ/5ivsOI=
X-Gm-Gg: AZFdTZentPaIlQ2f5ZR72cb/B3hPWrLZYpVMj45kv/6BfmyBWWVBv9d6o20/4b0PmgO
	1JBtmWAMj0CJyq0MZDYj5ogdO8fstP0rWFeL/URLAzXN4L9RDTow8OQqtMqpb5Q0oKtMjm+cwzh
	Fvz4R36Z00oBzm3te7g9mxjmoe0HiVa8pVACEx6L9y8WRhEczMpKLQkerBHzvzo2NMUHnQSwL91
	16GH/e4306BvGEZOWAtfrPM8G5Hd8uUjyeEWkZMcP4aCt5POa54y4QLoEli9CTEpK78j02KQejW
	dd1ConFym+Iq2+djkE/QNRUnhALsoWYHDIMTQ3E4dyNY49LhpyRQijFyKbTqTp/x37RXBP5qmso
	M4XHeFpSKXJtQlmduNRiQqoL1Naql3TAZpShu80uCT3VsQk1jwnLChjL8qe1uk2img6QR/Hm0SZ
	JC2xH+3iCGij9G1wmKnDcbxRyql1oSEF95FjaVmHjeDLe5lbHowBO1QSJbpFGMkJiO8KfEhrIqP
	93K6s6pDuCUCm6TAv+ItCmei5YSsCmIfWld0JWJRpM9Oz9KHbd/vNjYRj+pjJ7BdMJUBhZbh/zn
	Vv4=
X-Received: by 2002:a05:7301:1a11:b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-38751e585ddmr1912937eec.0.1796389276099;
        Fri, 04 Dec 2026 05:01:16 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm8031675eec.20.2026.12.04.05.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:01:15 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZSuY-00000009FUI-1gIH;
	Fri, 04 Dec 2026 09:01:14 -0400
Date: Fri, 4 Dec 2026 09:01:14 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Dave Airlie <airlied@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Simona Vetter <simona.vetter@ffwll.ch>,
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
Message-ID: <20261204130114.GI1074888@ziepe.ca>
References: <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
 <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
 <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <c9fbf0f7-bc4b-44ed-a1dd-093f43bf1f70@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_050131_694334_5AB5DBD7 
X-CRM114-Status: GOOD (  10.41  )
X-Spam-Score: -2.1 (--)
X-Mailman-Approved-At: Fri, 04 Dec 2026 05:26:24 -0800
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

On Fri, Dec 04, 2026 at 11:29:13AM +0100, Christian König wrote:

> In the meantime we had a call with a couple of people and that
> helped quite a bit to exchange the different views.

Personally I hope we are close to a breakthrough, everyone has put in
a lot of effort to understand each position in this last few weeks, so
thanks to all for that

Waiting to hear the readout from the call..

Jason

