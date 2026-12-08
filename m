Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E60606A333
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 09:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yq0AVRDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V2wrvXyHKJIMRv1wxqVJNnUV55VlgytghchrV1hATG8=; b=Yq0AVRDCYeWieQIpcLoIwfEIER
	V4YsZqXIm3EmTNQlRkAIpnhF/PYsdD0lbnK7//tzUAmCJbRadzKFbUCtrbGshRW9v8WTm3zn4LZ7z
	I41TGzi48Nn2IP3xSFayUXXOhIQ0r93WSBJu4goE6ZgJWTJb2/BTRjm5TvfsrRDXDmyaDcEew3peH
	gU5qkGXhAncK+Vw1zp3pdAB81oCOfNOj+djbJR0C5fl36KUPyx8CM0nrb0FP4uibKxQ0nFBNimJCn
	ijnQKi6HP9qbbOmID9tYy/M5mY1hi4jupryPArsZ2Ra2TUHLhdN9CY7V0cjLW0ZU5f12q/ptWu6g5
	/RIO89vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarfY-00000008dXG-3aaz;
	Tue, 08 Dec 2026 09:39:32 +0000
Received: from verein.lst.de ([213.95.11.211])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarfV-00000008dWZ-2hXN
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 09:39:32 +0000
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3563868D07; Tue,  8 Dec 2026 10:39:26 +0100 (CET)
Date: Tue, 8 Dec 2026 10:39:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] nvmet-auth: Reject empty DH value when DH group
 is negotiated
Message-ID: <20261208093926.GE2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-7-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207145416.3697979-7-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_013929_847261_E5CA9B9D 
X-CRM114-Status: GOOD (  20.83  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This looks good, but unless I'm mistaken I've recently seen something
that looked very much like this submitted already?

On Mon, Dec 07, 2026 at 02:53:26PM +0000, Lee Jones wrote:
> nvmet_auth_reply() only computes the Diffie-Hellman session key when
> dhvlen is non-zero.  If a DH group was negotiated (ctrl->dh_tfm is set)
> and the host sends dhvlen == 0, the DH step is skipped and
> authentication proceeds with an empty session key, bypassing the DH key
> exchange.
> 
> Return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD when dhvlen is zero
> and ctrl->dh_tfm is non-NULL.
> 
> Fixes: 7a277c37d352 ("nvmet-auth: Diffie-Hellman key exchange support")
> Closes: https://sashiko.dev/#/bug/linux-7531dbf0-44f0-49fe-9d48-917996e69355
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/nvme/target/fabrics-cmd-auth.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
> index 34c2e14d0bd9..f2e479c23fdd 100644
> --- a/drivers/nvme/target/fabrics-cmd-auth.c
> +++ b/drivers/nvme/target/fabrics-cmd-auth.c
> @@ -179,6 +179,8 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
>  		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
>  					    dhvlen) < 0)
>  			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
> +	} else if (ctrl->dh_tfm) {
> +		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
>  	}
>  
>  	response = kmalloc(data->hl, GFP_KERNEL);
> -- 
> 2.56.1.915.g69d5ec7298-goog
---end quoted text---

