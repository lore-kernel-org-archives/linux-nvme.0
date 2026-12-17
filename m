Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF74C606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 05:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PKbUev8f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMMHvt4/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nOMUTvpUMwGYv3RQ/l1+EThzwbgx4GrQu2m+WhRrMhk=; b=PKbUev8ffoWMD0
	9MePohXBfjGM+VpeUo2x1a54VBf8bkRgCD57qOhdAj/0ORpcBl3KCE/gI5DZd9PqpsY7NYCCWKj1Y
	VMmp6ucdVjneeLWl37KJgcSnj8vBnSffn6je+hZ9B9PJ/47KB6B/JyNw7IotSR43gRW99WI3hcWV8
	lG2AdQCx5lV7AzhibsOKM6yU9u9rh9CPBHq7qAdFUwvK88GDqLxEkucC4vsj/aQSs6p68cDG6T/SK
	7TAJ3d62iVzeHG8HMZCWPHGCsnrxwtJOIaHnUoNbMzqjm34bd5tBsxulzgo2mjhyAJWz9XJZxZOKL
	Zol0xb6O545e8CAuBPsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3i2-0000000FiCF-0iAM;
	Thu, 17 Dec 2026 05:07:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3i1-0000000FiC9-0kb3
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 05:07:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07D8C601E4;
	Thu, 17 Dec 2026 05:07:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC74E1F00936;
	Thu, 17 Dec 2026 05:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484035;
	bh=nOMUTvpUMwGYv3RQ/l1+EThzwbgx4GrQu2m+WhRrMhk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZMMHvt4/b/ISBv5nQCzZiT8WiUTBMpZdlFC8X3p66L1H/Em2JEmcf31Izy71kLrFz
	 RMIwnqC8BTVr1yCl2pWICOpCCiKpwFuTjRRNte55XG2atSBqI/d7Rr0B5RgoPpSZcA
	 CVQgChZhUAJUA2opeTEVz9HY8VySGqtBhZsuXMKCG8vlKOFeA6plb1cE484P5ItEsZ
	 tZJotjHDmYLmm1ce4BSoTCluURyDvYViKJ/TwBB/ew8w+wWZ5G5LoEcCg4+OfTbGWT
	 PWXT+znGoyT+dS6SHKIc5tcA8xOvaW3zNN2h6sZxUKR7EZgGFQ/gpIDgKZnfrbpE1I
	 fC56ArEqaY1AQ==
Message-ID: <2804cf78-a59c-4ee7-b525-1a737c9843ca@kernel.org>
Date: Thu, 17 Dec 2026 14:07:12 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: pci-epf: bound the SGL segment walk
To: Andrew Stellman <bugs@stellman-greene.com>, Christoph Hellwig
 <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261216151918.84169-1-bugs@stellman-greene.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261216151918.84169-1-bugs@stellman-greene.com>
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 00:19, Andrew Stellman wrote:
> From: Andrew Stellman <astellman@stellman-greene.com>
> 
> A PCI host can send an SGL segment containing only a descriptor that
> points back to the segment itself. The parser keeps fetching the same
> segment with no limit. Limit the number of segments the parser can
> process to 256 per command. Commands with longer chains now fail with
> status 0x400e.
> 
> The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
> Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.
> 
> Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on nvme-7.5 c39d0347ad6e in arm64 QEMU with KASAN, using a test
> module that builds the pci-epf.c SGL parser; no PCI endpoint hardware.
> 
> A reproducer is available on request.
> 
>  drivers/nvme/target/pci-epf.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
> index 8bc660937a92..f29fbe8d29c1 100644
> --- a/drivers/nvme/target/pci-epf.c
> +++ b/drivers/nvme/target/pci-epf.c
> @@ -32,6 +32,7 @@ static DEFINE_MUTEX(nvmet_pci_epf_ports_mutex);
>   * use 4 times the default (which is completely arbitrary).
>   */
>  #define NVMET_PCI_EPF_MAX_SEGS		128
> +#define NVMET_PCI_EPF_MAX_SGL_SEGMENTS	256

The actual maximum that we can and should support will depend on the mdts set by
the user when setting up the endpoint. So we should not have the maximum number
of sgl segments as a macro and instead...

>  #define NVMET_PCI_EPF_MDTS_KB		\
>  	(NVMET_PCI_EPF_MAX_SEGS << (PAGE_SHIFT - 10))
>  #define NVMET_PCI_EPF_MAX_MDTS_KB	(NVMET_PCI_EPF_MDTS_KB * 4)
> @@ -1020,6 +1021,7 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
>  	struct nvme_sgl_desc seg = cmd->common.dptr.sgl;
>  	struct nvme_sgl_desc *sgls = NULL;
>  	int n = 0, i, nr_sgls;
> +	unsigned int nr_segments = 0;
>  	int ret;

...calculate the maximum here I think.
Or even better, since that maximum does not change at runtime, have it as a
field of struct nvmet_pci_epf_ctrl, initialized in nvmet_pci_epf_create_ctrl()
together with the mdts.

>  
>  	/*
> @@ -1033,6 +1035,12 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
>  	}
>  
>  	while (seg.length) {
> +		if (++nr_segments > NVMET_PCI_EPF_MAX_SGL_SEGMENTS) {
> +			iod->status = NVME_SC_SGL_INVALID_COUNT |
> +				NVME_STATUS_DNR;
> +			return -EIO;
> +		}
> +
>  		sgls = nvmet_pci_epf_get_sgl_segment(ctrl, &seg, &nr_sgls);
>  		if (!sgls) {
>  			iod->status = NVME_SC_INTERNAL | NVME_STATUS_DNR;


-- 
Damien Le Moal
Western Digital Research

