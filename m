Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2447606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 07:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4WAbs9j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LZPUa9oJLasS03NV2TEi2wWMCSZ9H2GS4WP2vGRC9Uo=; b=D4WAbs9ji1zYeDB78CrLQFE3Pm
	of43xvM1hpI9KEGkMg8r0FNVAEuI8MpBY7q7V07uB+xZFyqkT1S0Wa3xs8qtTMaItGobIB7uCSKqI
	JHTj/9+dZL59Mnk0SmLHEEiWHlivDzROu5g8jlkgRZW9fKQ3wpWHwJQJ6INlbil1PZOTfT79/9F38
	JQcc2OcXPEAAOwh04YoSPl65GCLu6oKYNO+A5JDJuH/LhHXDEdV2BmHe6POevKYxFqT7vJPKPF8Rh
	2AMbcYLXCn/t+VIt6j0AsvoQhpZFOp+TmvOGrOPm+7kAdJqt8VMJ52H9by83e/2D07/CsGKbFYNy+
	/4Jw0gXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftvE-00000009roC-3iBh;
	Tue, 22 Dec 2026 07:04:32 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xftvB-00000009rnm-16Vl
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 07:04:31 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1E07B68D1C; Tue, 22 Dec 2026 08:04:22 +0100 (CET)
Date: Tue, 22 Dec 2026 08:04:21 +0100
From: Christoph Hellwig <hch@lst.de>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-nvme@lists.infradead.org, hch@lst.de, sagi@grimberg.me,
	kch@nvidia.com
Subject: Re: [PATCH] nvmet: reject DSM commands with too many ranges
Message-ID: <20261222070421.GB7845@lst.de>
References: <20261222063007.1681655-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222063007.1681655-1-shawnq1@163.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_230429_459924_4B56E790 
X-CRM114-Status: GOOD (  20.45  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 06:30:07AM +0000, Shawn Shao wrote:
> nvmet: reject DSM commands with too many ranges
> 
> The NVMe DSM range count is zero-based, but the target accepts values above
> the 256-range limit. A 4 MiB request can therefore make the file backend
> iterate 262,144 discard entries for one command.
> 
> Reject an `nr` value of 256 or greater while parsing the command, before
> mapping or processing the range list. Keep the full 256-range request valid.
> 
> Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> 
> ---
> Tested: Current-HEAD x86-64 QEMU NVMe/TCP target test: 256 ranges accepted;
>         262,144 ranges rejected with INVALID_FIELD|DNR; git apply --check;
>         strict checkpatch.pl.
> Reproducer: The deterministic NVMe/TCP test source, config, and QEMU logs
>         are available to maintainers on request.
> Patch summary:
> https://gist.github.com/shaos26/beca88e965e7e49e48c30d137b20d5ac
> 
>  drivers/nvme/target/core.c |    5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
> index e31d65228c119..509dea46cd814 100644
> --- a/drivers/nvme/target/core.c
> +++ b/drivers/nvme/target/core.c
> @@ -1134,6 +1134,11 @@ static u16 nvmet_parse_io_cmd(struct nvmet_req *req)
>  	ret = nvmet_req_find_ns(req);
>  	if (unlikely(ret))
>  		return ret;
> +	if (unlikely(cmd->common.opcode == nvme_cmd_dsm &&
> +		     le32_to_cpu(cmd->dsm.nr) >= NVME_DSM_MAX_RANGES)) {
> +		req->error_loc = offsetof(struct nvme_dsm_cmd, nr);
> +		return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
> +	}

nvmet_parse_io_cmd is not the right place for per-command validation.
Please move this into the command handler.


