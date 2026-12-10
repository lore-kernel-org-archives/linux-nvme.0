Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05183606A325
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 21:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhZm71kB;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=d9T0Hduc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G6Q0DXFAtOod689ExyE5YfeU6QHOLSY53DutYpSRUUc=; b=dhZm71kBMbu6uR
	pWimPCProluHbW/B8P6CazsXhheqd2XR7MLRkhXqeYX1i0Y/h37ubCE4YxCezf3ZyTc5lv4Ujj848
	3ORTmQZqrZdK4jW19KZ/EkIMvAa8QfeYrXWKPjffNmez41rKEVeTEV/yeV6/beKzNtHlqbV6PH6Ab
	8Ygt+/iwTIG0d0jXTUOb16fzyRpACPTuW3W/n88Tq74OTvB39QRGxpdIVpiPrTPCHhyNIDGg4vLQ3
	xnnbIw+1OQ4/ToXdZWBb+ICUb3l6rLvNRpdzohKEnEDYqhPcOR1UWMatjMR29CVuJjeU6n3v/c45P
	JiJ9mM05RBicLcL2thfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblGH-0000000Gcq6-3jBW;
	Thu, 10 Dec 2026 21:01:09 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblGE-0000000GcpQ-1J53
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 21:01:07 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386ab9ab619so232824eec.1
        for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 13:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796936465; x=1797541265; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6Q0DXFAtOod689ExyE5YfeU6QHOLSY53DutYpSRUUc=;
        b=d9T0HducOoV6Ow15cdrozcxrDXJEY5gysKS5uZiTVGG9c2z5odF9opw+k13cenjC2x
         ByZyUQ5E5+Cj4k/uRhrh24cwL/sZgAxLtZfmnrJr8TitaVOtARObKSeLi9nUTuZvMmbA
         qW8RXVntYDXweXei2MBk4/mszr+NgE8K+BpdheiBelH6WbT4gRJd8iE8AfZsKDyKmk/N
         fLtlBIUW4lT1uEoLQAaUFaDRZqdV3TYWDsH6GYFKhkdDeMPQYNzEyTZEnLDfpCvI3rRT
         Mry2wdj4iKNq/JiaI4Z4gwUDVNmWPZ3Rsb9rFU02Iu+4eBxN3qrlZla0QtNy5N37IJUr
         cQew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936465; x=1797541265;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6Q0DXFAtOod689ExyE5YfeU6QHOLSY53DutYpSRUUc=;
        b=geZORiEFr2JNImjr8bCpSsZ04+ZtOTllOooIIyr7N+Sj5Yf1+Lf5xQctW2+Br7qC9D
         CNcNSrKj4w+U1VqQv/b3PcaEl2cFLAZOfBQ16tdpkwvZKoJGn9bAKq00PVl3bkBi2mnG
         TZm0msY4G2tFw/F8yb5U3n5P3DBSji3x/oRx6SFiZHHv+gEAapx7itxXN2JR+LQRf1Nz
         Py10n1g0T+LBY6Oj3hi7GYeiix2e5e8m0yEBgWAPY5eG9Cp1mxjsJtD8U3bgB56DtyFk
         JkcFgFLHFhKQf7RKasUHZHJwHxsZCymE7e10VmpQfvoyqe7rMUxZzyJxGP7Hqj/lwK0V
         Z/Sw==
X-Forwarded-Encrypted: i=1; AL+hErEJFkQnrfA8aZU1MPcUKxRqZfwgqALTE6PHWYlrAv23g9QzTj8yB6rioOC3XAG7m9G8nUTULsGQ3yZr@lists.infradead.org
X-Gm-Message-State: AB4q+uGfP8+DhllOw/YXiLJG+vD8FCULYGHjiOXidkH0dOhEy/4iYafF
	bmdOlkTI+DEtfszvgIapzuuggRXZyuwfjqrYN0xMCQ1enROER/4vMrf+HjtsmRZi0Y8=
X-Gm-Gg: AZFdTZdGFY6SRZrb22jEs+r6TK9IUeWn7ZNSMxPbKhbiE6TOB2NWfKZsXX1O/4twd7W
	sg8v2AmolnD1bOGUvK5qKnIdgGuU+pvG250A3kFuPrbrmc3MjNi/KOEB20TrHgRDMR/kBoYZiBX
	Yj421tzFIaUMGQDRRGAUBnUhat8iI+cCzm7XzXvMDZo75+/y+6GoI1QOaGy+wfEuPOs9Nh4PHUo
	zchVjuBtl4HUAdo+t5+2hTirgCIbBuyJHCuAODMajrFpJFlimMg3M5C+O62nrHG2zk/dWysF4ag
	FY5Jr/DxnvMceFAiqlMrnWaMaFAeB8VJzpo5YLqgXSYgN/9y76EJuQ/dJTQaHqkdf6Ts38XPDTm
	LifFDUfExLCOWwcC+74Y0IG78SYiXjHFqWWWe6AXru5iCcuiFNi+xhO7l2SeRxxhLT+ykiENTDO
	zW8tp/i4/cxwH+gSeHUrU4HtiMaUxBZ5ZB6syBQraCcI0veFEgdzHvkMy4oklqpO9ZdbiQ5yUz2
	cWqZaXfqhgXPuyngGv4H/ty1OsLPFk9ff8a3yOR6aq3i4Pb+6GJbRBbqd8m7sGxPINKz2SX54ET
	+KJCYtTd0JQyUlv+QvXsC0P/OFxSU9BvMaDaY7wCT9cvFMBrEpLAHnmDCikqFVD62EfjnDy1WXo
	v1lviOsjAgJVMYeT+CDbYbJPSzMgQgVTy8nUIo6kBhUZikLmD
X-Received: by 2002:a05:7301:5789:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389e344647amr377525eec.4.1796936465123;
        Thu, 10 Dec 2026 13:01:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm117064eec.28.2026.12.10.13.01.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:01:03 -0800 (PST)
Message-ID: <03f88e83-2d59-49e8-a6db-5da8c6118e5d@kernel.dk>
Date: Thu, 10 Dec 2026 14:01:02 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] nvme updates for Linux 7.5
To: Keith Busch <kbusch@kernel.org>
Cc: hch@lst.de, linux-nvme@lists.infradead.org
References: <axrRqCAHpkBeLV6g@kbusch-mbp>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axrRqCAHpkBeLV6g@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_130106_617667_63360C22 
X-CRM114-Status: GOOD (  12.96  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 9:22 AM, Keith Busch wrote:
> The following changes since commit aa7014f8d7565cfea117eac36a5de0a05eba65a4:
> 
>   cdrom: fix brackets (2026-11-09 14:41:45 -0700)
> 
> are available in the Git repository at:
> 
>   git://git.infradead.org/nvme.git tags/nvme-7.5-2026-12-10
> 
> for you to fetch changes up to 23d20e47c809c0cdacee1f7950edb6f2cbc1591b:
> 
>   nvme: round physical block size down to a power of two (2026-12-10 07:31:22 -0800)
> 
> ----------------------------------------------------------------
> nvme udpates for Linux 7.5
> 
>  - nvme-tcp per-queue sysfs directories, with a configurable io_cpu and
>    the queue's socket addresses
>  - hwmon alarm notifications on SMART / Health Status events
>  - Report target backend transport errors as path errors
>  - Advertise the nvmet-tcp transfer size limit through MDTS
>  - Limit the nvme-tcp direct send path to poll queues
>  - DH-HMAC-CHAP negotiation and key handling hardening in the target
>  - Use-after-free and lifetime fixes across the target core, fc, zns,
>    passthru and pci-epf code
>  - Fabrics fixes for network namespace address resolution, host reuse,
>    queue count parsing and rdma I/O queue teardown
>  - Fix physical block sizes that aren't a power of two, compat submit
>    I/O padding, and dma-buf I/O error codes
>  - New quirk for SSSTC CL1 SSDs
>  - Document the multipath sysfs attributes
>  - Misc cleanups

This conflicts with master, would've been good to know, as well as
having your merge resolution. I resolved it, please check my
for-next branch. But please do that upfront next time too, thanks.

-- 
Jens Axboe


