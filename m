Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3539606A31D
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 08:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2DW6iSB;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b4KxDl9C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Fg1pFQGCfDn71+7eqO4uFylg8D71RwBIjnckCIpwsOY=; b=t2DW6iSBiR6lWw
	ZgcOzZHrMYajSlSgrwXrH3pP7Ku3VbR6/JHX/f9+YJ4u2BJYKnmx3EqxJDM0xHVWDwcPfyJI/L7GV
	I3eNt9zRU1WL3ds3LTT5tVX3mWTbS+hW0cuxcMKYABXU+V4WGRhYVmu4zElcsWWodk6d7z6QOyacM
	S92bkDfO9RrL+pqw4+tr7EvyZrXGVOAcceSlwHqrDdXoWqkbfwowYq9nAz/dEsW88gxql+vo3lNZT
	Rd9ek4xqYZ6Dn0qRBJ8ecwzz5X4Sjd47fhwuNFewqr/mIiWsPZKCyy7/vcdyXQ7fcwQ84nLSUaPRr
	66dImV2v2bqZ0pVnTWzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1EQ-00000006eCr-1X3y;
	Mon, 14 Dec 2026 08:16:26 +0000
Received: from out-93.mta0.migadu.com ([2001:41d0:1004:224b::5d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1EN-00000006eCP-2iB4
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 08:16:25 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ncoj6qYuifVapQKB+sYDuPsgximtrpXk9Q5iGyKUjoQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236179; v=1; x=1797840979;
 b=b4KxDl9CtJ7hU7YF8xGgrS2rFn9ByEBWqOwWAXdVL7YtbBTmby6IVX1hRo5/2RdvwRgAe4oV
 3OPaCG4PNfHxiBJQ82mYE/25ICZWMZHnsTCEbbcl6dvgzvhxClfA4P1Wv7MBfgnEran/v2QX1rl
 uPJJue6J7ypCFHhiFitri5iE=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 5b615941c5aa06f0;
	Mon, 14 Dec 2026 08:16:18 +0000
X-Mizu-Trace-ID: 5b615941c5aa06f0
X-Migadu-Flow: FLOW_OUT
Message-ID: <12f7f014-4999-49ac-8669-71bd9b601854@linux.dev>
Date: Mon, 14 Dec 2026 08:16:13 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvme: log ignored AWUPF once per controller
To: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 "Martin K. Petersen" <mkp@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Gomez <da.gomez@kernel.org>
References: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261214-nvme-awupf-v2-1-cef9745f09f1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_001623_830352_48753ECD 
X-CRM114-Status: GOOD (  28.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/26 21:36, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") added an info message so
> that users know AWUPF is ignored. It uses dev_info_once(), so only the
> first controller that ignores AWUPF gets the message. Other controllers
> that report AWUPF but not NAWUPF get none.
> 
> Since AWUPF is a controller field, print the message once per
> controller. Add a bool to struct nvme_ctrl and set it with cmpxchg(),
> so that other namespaces, rescans and resets of the same controller do
> not print it again.
> 
> Fixes: ac30cd304347 ("nvme: stop using AWUPF")
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> v2:
> - Use a new bool and cmpxchg() instead of a ctrl->flags bit (John Garry)
> - Keep the commit message to the problem and the fix (John Garry)
> - Drop Nilay's Reviewed-by, since the code changed
> 
> v1: https://lore.kernel.org/r/20261212121003.325290-1-zwwe1f@gmail.com
> 
> Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
> controllers: two report only AWUPF (one of them with two namespaces),
> one reports NAWUPF. Before: one message, for nvme1. After: one message
> each for nvme0 and nvme1, none for nvme2; a reset and a rescan of nvme0
> print nothing new. No new warnings with W=1 on arm64 (gcc) and x86_64
> (clang). Not tested on real drives.
> 
> Claude Code (Claude Opus 5.5, an AI coding assistant) spotted this
> while reading commit ac30cd304347, and wrote the change, the changelog
> and the QEMU test; for v2 it applied John's review. I reviewed the
> change.
> 
> Daniel Gomez's "Support for Multiple Atomicity Mode" series [1] edits
> the lines just above this change. Whichever of the two goes in second
> fails a plain git am, but applies with git am -3. Both orders give the
> same tree.
> 
> [1] https://lore.kernel.org/r/20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com
> 
>   drivers/nvme/host/core.c | 7 ++++---
>   drivers/nvme/host/nvme.h | 1 +
>   2 files changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
> index 1b6ca9fadbca..487f9544b049 100644
> --- a/drivers/nvme/host/core.c
> +++ b/drivers/nvme/host/core.c
> @@ -2077,9 +2077,10 @@ static u32 nvme_configure_atomic_write(struct nvme_ns *ns,
>   		if (id->nabspf)
>   			boundary = (le16_to_cpu(id->nabspf) + 1) * bs;
>   	} else {
> -		if (ns->ctrl->awupf)
> -			dev_info_once(ns->ctrl->device,
> -				"AWUPF ignored, only NAWUPF accepted\n");
> +		if (ns->ctrl->awupf &&
> +		    !cmpxchg(&ns->ctrl->awupf_ignored_logged, false, true))

nit: try_cmpxchg() may be neater, not sure

> +			dev_info(ns->ctrl->device,
> +				 "AWUPF ignored, only NAWUPF accepted\n");
>   		atomic_bs = bs;
>   	}
>   
> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index 3d24cd414714..6fb169f9178f 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h
> @@ -518,6 +518,7 @@ struct nvme_ctrl {
>   	enum nvme_dctype dctype;
>   
>   	u16			awupf; /* 0's based value. */
> +	bool			awupf_ignored_logged;

There may be other bools in this structure which this could be placed 
besides to improve packing. pahole could help prove it.

Anyway, my comments are not critical, so FWIW:

Reviewed-by: John Garry <john.garry@linux.dev>

>   };
>   
>   static inline enum nvme_ctrl_state nvme_ctrl_state(struct nvme_ctrl *ctrl)
> 
> base-commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b


