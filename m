Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BD5606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 16:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T8z4U7No;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDfYIyV3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t+BbyumH+TMnlMNTXxgA86Ym6scQhfuwrNAWTJDItH0=; b=T8z4U7No6k3PYWYXP4A9ZK4Fs7
	+gTXGNH62f53WOQfq6HvdCW1TlSpLEXNQtTh/IRww0x9m23KnN1HZLC8C7ZqsHHoLHEnNeW2bJ5RE
	N26y9vToZ7HUjjUkyQG/KpffcPhYi1zJxNe5+WKHziYC/lM1m1hkPHD5Chwx/vulRMXi/VkIycuR9
	0352ZTYVd5CwmQnOU3XMDgWenYaMZ5RUoatxxjx3bibJOEW0EdbdNWqFQ/3tfUPah2AGni7pKzus4
	/7KcavpNsMR5HnBU6Dw1cL7h3+6IrgjU0GPM3nsrNZ3EjTWRT87+3tAcMYBRCcK0kKIQAC6pZSFHn
	00gpH3cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4hc-00000005LQD-1wTZ;
	Mon, 30 Nov 2026 16:58:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4hb-00000005LPz-0e0N
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 16:58:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D56F43E60;
	Mon, 30 Nov 2026 16:58:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211E81F0089B;
	Mon, 30 Nov 2026 16:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057886;
	bh=t+BbyumH+TMnlMNTXxgA86Ym6scQhfuwrNAWTJDItH0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VDfYIyV3Fok22qfg8NJC1tKCNQgFzo576ZrgHt8/1iuE+YeJGRV6jLIX1fCaUd5cX
	 k/5K2e52GOWeVjzOyfeLKfvNTEDynXeItNQO4abV6C4+owdStVFkQ3dvwjWkid3ESx
	 sJ3b8gNujPhKeovNU8vQ2c5d7cP0Tg2ixiUy9ms3XVaa88IORoU3Aga/0ekHIrfTqO
	 tFoPnVlY+ARBQ5o0U9gGzW02v5Sdn6qHlNabVYxL0jvoQTMUZ2EqoFLLF8L8/zv/fb
	 Ikwxo/Z5QdFbe0QD6oHPQuSJxSCtkSCafovLAnHLA0pcSUnAp4tUTJn7KEFzbXcS2e
	 pEeIiySo76nRQ==
Date: Mon, 30 Nov 2026 17:58:01 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Frank.Li@oss.nxp.com
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	"open list:NVM EXPRESS TARGET DRIVER" <linux-nvme@lists.infradead.org>,
	imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v2 1/1] nvmet: replace chan->device->dev with
 dmaengine_get_provider_device()
Message-ID: <aw2rGXDTWCaWAsBp@ryzen>
References: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130165401.1970311-1-Frank.Li@oss.nxp.com>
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

On Mon, Nov 30, 2026 at 11:54:01AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
> 
> Use the dmaengine_get_provider_device() API instead of directly
> accessing chan->device->dev to get the DMA provider device.
> 
> No functional change intended. Prepare to make struct dma_device private
> to the DMA engine.
> 
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---
> Change in v2
> - correct tag nvmet
> - change to prepare to make ...
> - remove Assisted-by: LLM
> ---
>  drivers/nvme/target/pci-epf.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 4199fead04ff3..ffb42244cc233 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -281,7 +281,7 @@ static bool nvmet_pci_epf_dma_filter(struct dma_chan *chan, void *arg)
>  	memset(&caps, 0, sizeof(caps));
>  	dma_get_slave_caps(chan, &caps);
>  
> -	return chan->device->dev == filter->dev &&
> +	return dmaengine_get_provider_device(chan) == filter->dev &&
>  		(filter->dma_mask & caps.directions);
>  }
>  
> -- 
> 2.43.0
> 

Reviewed-by: Niklas Cassel <cassel@kernel.org>

