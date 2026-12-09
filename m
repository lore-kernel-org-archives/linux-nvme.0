Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00858606A33E
	for <linux-nvme@archiver.kernel.org>; Wed,  9 Dec 2026 05:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f40idF7I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJBq9aDt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CKx32CXwvUtaIYU29CbEGZLL/+57vTEvWKLkMj2+ReY=; b=f40idF7ISr3NSp
	3p3v/LboPad8VMdMbIlTOFhtS4lfFit7SzQAmJVxBQk/gER8LxbSu5UDIInHsKwBpEEPP0NeD7vMA
	KqapXuChaURDrFtwGnmM3HYNHNpDqIO3bX5EUWGQvu2S6KTrqa4r6bJDxxFTSLPHMP+IUq7rhP2zy
	ctkOveuhEj/SEEvOrPpZlQApNA94oo0smrqwriCjbtFeiwXMFtVjNN0IAEJv/IDhCy8/oeuRQQt4Q
	2W9GuZHAWt1mHKYCWgBkk4Gmw7qeGeHZGPz5s+iFTM1NpURmNVP5hHwB5FgXrkRxwAWI0SV9cKCl/
	TTWm7P5pc7UDI9gLSN0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAgz-0000000AuoP-0lBW;
	Wed, 09 Dec 2026 05:58:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAgx-0000000AunX-02BY
	for linux-nvme@lists.infradead.org;
	Wed, 09 Dec 2026 05:58:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2341A60DED;
	Wed,  9 Dec 2026 05:58:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9B81F00A18;
	Wed,  9 Dec 2026 05:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796795892;
	bh=CKx32CXwvUtaIYU29CbEGZLL/+57vTEvWKLkMj2+ReY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SJBq9aDtFwgXa9qiuNkkxzDidP8jLda0cKYA42/kkQJGCcN/YH8lBdlg0iqzRij/y
	 pV+XOlAubo9F21GOPxwqeo2S+nSr4l2V6h/Sv6FtccocjD3qhpHw1TOu4yfoiMbF4x
	 hYj8rPculldKxNRgNv7Upxo8DpQRFiUWoHgAtjf42H/jghRZb0vBHTOu8k/Hv6iVFW
	 kTHmFYyYDDyKQRHRy47g4daJLoTdwc4Gq9vgDP7qdqoMsYQUol32pV/m7FQF4ZC8TJ
	 4OTRpK7GIbefCdW9ihtaLaQa4RiQ63c/BqZ8gkRPMnlmCk90OAzYGtiZKUbyXPSyOM
	 AQLljmEQ+WyUg==
Message-ID: <cd473f3b-ab09-4019-a396-cbf2a5ede8fb@kernel.org>
Date: Wed, 9 Dec 2026 14:58:09 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/10] nvmet-pci-epf: Fix deadlock and use-after-free on
 failed read commands
To: Lee Jones <lee@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
 Rick Wertenbroek <rick.wertenbroek@gmail.com>, linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-2-lee@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261207145416.3697979-2-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 23:53, Lee Jones wrote:
> nvmet_pci_epf_exec_iod_work() waits on iod->done whenever iod->data_len
> is non-zero and iod->dma_dir == DMA_TO_DEVICE.  However,
> nvmet_pci_epf_queue_response() completes and frees iod directly without
> signalling iod->done whenever iod->status is non-zero, leaving
> nvmet_pci_epf_exec_iod_work() blocked forever on a freed iod when a read
> command fails after nvmet_req_init().
> 
> Remove the iod->status check from nvmet_pci_epf_queue_response() (failed
> nvmet_req_init() calls already have iod->data_len == 0) and skip only
> the data transfer in nvmet_pci_epf_exec_iod_work() when iod->status is
> non-zero so execution falls through to nvmet_pci_epf_complete_iod().
> 
> Fixes: 746d0ac5a07d ("nvmet: pci-epf: Do not complete commands twice if nvmet_req_init() fails")
> Closes: https://sashiko.dev/#/bug/linux-4a7ecd8b-3e40-4577-8454-a188f26fef21
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Looks OK.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

