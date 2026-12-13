Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D818606A31D
	for <linux-nvme@archiver.kernel.org>; Sun, 13 Dec 2026 16:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M2B7Ssek;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LSNs7Hg9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xXbToIqVwzEAk5P4vRMNTgqOZ1BNgxW8CMvnSSY50Ko=; b=M2B7SsekoJgLJJ
	T6KbPvCXnUexuPuC+w77oeMS9USI5b1d6IfMhIXuST55e1X8Vsn8CpNsuI1nfZxUCcw/lcP/N0/OL
	GeZznkm61FzjcsruMapn7YNX3/pY7I88XVVME8Z2na9ePGzohvvrq9edIw0H/3oA12NJlrWLj7WUi
	ULkpfVug05FYRzCgNhrpJdPS/1njVZZPcttSd/i5VbI43fIbAdFsvGaHREM1zOIP+5aoBjVJiFh81
	24dehWqLMgAWhn2QDC7TZiX0evsxC65bbh92x2qsecQPTEfjfOThrmmqUMD7SVvr5MXCsTauellKL
	YsK7xIGIee+ZI7BflakQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmfA-00000005Knn-1OGG;
	Sun, 13 Dec 2026 16:43:04 +0000
Received: from out-7.mta1.migadu.com ([2001:41d0:203:375::7] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmf7-00000005Kmg-46DQ
	for linux-nvme@lists.infradead.org;
	Sun, 13 Dec 2026 16:43:03 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=PpYa/vGGqdsx3DrnrJ0lel5ASN+thJbTsCCMHqHUfqU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797180177; v=1; x=1797784977;
 b=LSNs7Hg9z10jn8GTLY/T9sWyDMjMixmlQ7tYkRMcd8BLWnFbGa8tczeEL1ihoGh8Wi0QopAR
 hdhNLgQiyz6Yw4IrDkqvkN51Iw8zWFkAQ5yPSGlZxlbYALbFJyRk9T2Vi2z3K/5UbxFtrHqTOeI
 CtO1+yUZOXBj9610L13l09ok=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 46ca80eed22ec3e4;
	Sun, 13 Dec 2026 16:42:57 +0000
X-Mizu-Trace-ID: 46ca80eed22ec3e4
X-Migadu-Flow: FLOW_OUT
Message-ID: <53e234c8-4d13-40d7-9552-d6b2690b4388@linux.dev>
Date: Sun, 13 Dec 2026 16:42:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvme: log ignored AWUPF once per controller
To: Chung-Wei Lan <zwwe1f@gmail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 "Martin K. Petersen" <mkp@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Daniel Gomez <da.gomez@kernel.org>, linux-kernel@vger.kernel.org
References: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261212121003.325290-1-zwwe1f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_084302_162824_C3FB9D84 
X-CRM114-Status: GOOD (  30.81  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 12:10, Chung-Wei Lan wrote:
> Commit ac30cd304347 ("nvme: stop using AWUPF") stopped using the
> controller AWUPF, and said it would "log an info message per NS" to
> help users. The message uses dev_info_once(), so it is printed once
> per boot, for whichever controller is probed first.
> 
> On a host with several AWUPF-only controllers, only one of them shows
> up in the log. Under QEMU, with two such controllers, the message
> named nvme1. nvme0 had the same 4 KiB atomic write limit and left no
> trace.

Sure, but I think that in this case the user now knows this restriction 
and so can manually check for other controllers.

> 
> Print the message once per controller instead. A new bit in
> ctrl->flags records that it was printed, so more namespaces, rescans
> and controller resets do not repeat it. Once per namespace would
> repeat for every namespace on every rescan, and AWUPF is a controller
> field.
> 
> Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
> controllers: two report only AWUPF (one of them has two namespaces),
> one reports NAWUPF.
> 
>    Before: one message, for nvme1.
>    After:  one message each for nvme0 and nvme1, none for nvme2.
>            A reset and a rescan of nvme0 print nothing new.
> 
> Not tested on real drives.
> 
> Claude Code (Claude Opus 5.5, an AI coding assistant) found the
> mismatch between the commit message and the code, and wrote this
> change, this changelog and the QEMU test. I reviewed the change, ran
> the test and checked the results.

Please note that you are not supposed to be telling a story in the 
commit message.

> 
> Fixes: ac30cd304347 ("nvme: stop using AWUPF")
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
> ---
> Applies to nvme-7.5.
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
> index 1b6ca9fadbca..53a29f3db5b5 100644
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
> +		    !test_and_set_bit(NVME_CTRL_AWUPF_IGNORED, &ns->ctrl->flags))
> +			dev_info(ns->ctrl->device,
> +				 "AWUPF ignored, only NAWUPF accepted\n");
>   		atomic_bs = bs;
>   	}
>   
> diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
> index 3d24cd414714..131553226afe 100644
> --- a/drivers/nvme/host/nvme.h
> +++ b/drivers/nvme/host/nvme.h
> @@ -345,6 +345,7 @@ enum nvme_ctrl_flags {
>   	NVME_CTRL_SKIP_ID_CNS_CS	= 4,
>   	NVME_CTRL_DIRTY_CAPABILITY	= 5,
>   	NVME_CTRL_FROZEN		= 6,
> +	NVME_CTRL_AWUPF_IGNORED		= 7,

It is convenient, but using one of these bits for just remembering that 
a message has been printed seems a bit overkill. I'd just use a new bool 
and use cmpxchg

>   };
>   
>   /* event bits in nvme_ctrl::events */
> 
> base-commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b

Anyway, I don't have too strong an opinion on this, so - as always - it 
comes down to the opinion of the maintainers.

Thanks,
John



