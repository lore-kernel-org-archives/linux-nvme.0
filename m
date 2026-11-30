Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3874E606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=05ycM9zS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMuL6pwn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VDZrCP2vWWGJmAJgf7R9jo9azHtFJOSrShSXl0XF60s=; b=05ycM9zSiC3fcEKDE7dmUWkmp8
	xdGvtY4h2GGVracTB3OZplhW/084jZXkceRUbEy6v8YKwtP58IGOfKUxZE+Xsr3gf0tRTkLeTxp/G
	Fy1kvRmpCmk14eFJSzBSvErHfK9uI7icn/mDR/xRD697US1yvkIFJxWmDYyAxCH7teT2cvRY4Jq4Y
	BUIlEzO698+NHksYjOtePJnu+TlyGAc/ps+cksZHD33durPmKRdh6ksV8EZSiOEzwntGoan5O63od
	qAPZr5CZhlIpldkJj6QDRsOVoqJiA31vAUR/HyArI/s7r6VI2pmez3VsoeYPbSyUXMP4UgLguH60i
	vqV/n9aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4WO-00000005K3Z-2KTm;
	Mon, 30 Nov 2026 16:46:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4WM-00000005K38-0iea
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:46:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87D8361351;
	Mon, 30 Nov 2026 16:46:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553A91F000C1;
	Mon, 30 Nov 2026 16:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057189;
	bh=VDZrCP2vWWGJmAJgf7R9jo9azHtFJOSrShSXl0XF60s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jMuL6pwniHhWlE6c65UjYZsBqi5d5n5WNierfjsBjE7zbtiUsvUk/nNK4z+rxUits
	 aV6kebjSJpCKsOhoCs8B0BMpz+C4NGJSnjqGPcZqhHp4H01ULDungt8j6p2TM6Ehif
	 wgIOeyz2JUkXkMyH8pK0YbOAAfpm+cljzykvaw+nx9GopRUSKvGY/qFiLWrKapC5IL
	 IdH5gRR4ED+/DTvtxkHgHZtU/Jvl6FKlSYWMIXjNRg0F/VxTszi+EIFQjPqV3B4sOR
	 porlJBcvvoLRuPRgtRDs+FNsV0pfm5TQzIkVfN8GSD1NART6itL22YZilWvUoyDEu4
	 PjbW2TA4W155g==
Date: Mon, 30 Nov 2026 17:46:24 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	"open list:NVM EXPRESS TARGET DRIVER" <linux-nvme@lists.infradead.org>,
	open list <linux-kernel@vger.kernel.org>, imx@lists.linux.dev,
	vkoul@kernel.org, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] nvme: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <aw2oYAi26Pc-jgAK@ryzen>
References: <20261103212837.1777874-1-Frank.Li@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103212837.1777874-1-Frank.Li@oss.nxp.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Frank,

The subject for this driver usually has prefix:
'nvmet: pci-epf:' rather than 'nvme:'.


On Tue, Nov 03, 2026 at 04:28:37PM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change intended. Prepare make to struct dma_device private

Nit:
"Prepare to make struct dma_device private ..."

sounds strictly more correct.


> to the DMA engine.
> 
> Assisted-by: LLM

Commit 1e035297ffda ("docs: remove Assisted-by references") dropped this
tag in v7.4-rc1, and checkpatch now reports:

WARNING: Non-standard signature: Assisted-by:
ERROR: Unrecognized email address: 'LLM'


> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
>  drivers/nvme/target/pci-epf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index a8df176c1a574..4a2def0b7cc3a 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -281,7 +281,7 @@ static bool nvmet_pci_epf_dma_filter(struct dma_chan *chan, void *arg)
>  	memset(&caps, 0, sizeof(caps));
>  	dma_get_slave_caps(chan, &caps);
>  
> -	return chan->device->dev == filter->dev &&
> +	return dmaengine_get_provider_device(chan) == filter->dev &&
>  		(filter->dma_mask & caps.directions);


Code change itself looks good to me though.


Kind regards,
Niklas

