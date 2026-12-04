Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F9F606A322
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 00:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LIkXh6Hs;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=daxjxA6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NCH6sZYozN/RvhxoKlEl+sDFEvOpWgr9BeHxMHvy+iw=; b=LIkXh6Hs3Z8Ufm
	gTtCuMSgg7FBsaRL6nlQjjWifWsCgODlJK4P5NxzxK15aRzyISHgROtdCSTlXqif2zlFwCDO4FF0Q
	zjDwuGM/SQmrqMoZNpNJHZOep48vsmvqknxRdS7AvCgQD6ehbIpppD/7g8BaKiKhCOrWxp13DpQI8
	naIk593POzMluRnB3Jhb62MEOhbUIBhAhPMpujJ/s/VWTFIoS24W6vGsEhiUqcGsa8xh57tWy/ydf
	APW37YP2DAbnIUtLAOTCSbabL0hwmd42RmLhHT1NNjNfilfSPJ40aBZwhmgT32rz0QQNwlcmPb+/U
	qEBDvmlD/n6vV1CEbvcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGvJ-0000000GDRM-2cM9;
	Fri, 04 Dec 2026 00:13:13 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZGvG-0000000GDQo-2W7a
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 00:13:13 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38431138772so471092eec.1
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 16:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796343187; x=1796947987; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NCH6sZYozN/RvhxoKlEl+sDFEvOpWgr9BeHxMHvy+iw=;
        b=daxjxA6d13WjdyuBgXytuS+L8AgJBEFmLdhU1sDmb80gAY0doEb4JDdAa0mnymfjs3
         5xHXzhsboCwUdKAKOqSLVsdeTlVEOArebsxvJ+P4V/IFxfl8RZVYA7ORxTW4dcbJRMDQ
         0dMy3ScgUfQnae7Mb8x0eM5b/DExyFwfNvvQ93inJdUN2ZhCX0/gnUrpuaTZ2BOrYzSx
         TBRgNFOp1+fQRjAt0X2L+wL7S+dnGU7utVBtYxnAjw+NA0yVj2gZp1wJQ/pXzFS0Zu20
         TaroyF8kNN6abGguS3e715CSv67I8UUyxcmxBfNXVJvESbscMaBba0Xno4G5iPl/lB5u
         RWDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343187; x=1796947987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCH6sZYozN/RvhxoKlEl+sDFEvOpWgr9BeHxMHvy+iw=;
        b=155usakGI1K5LI9OPkWFm13+09bv32aKGdGBxfBkCz7XEENRFjBgnDwixQ7pgQVONp
         Q5xwB3AEYUqty9VDzg/Uthp9dh7z3PVMNbnL/91qg6FqaCRAzBDxwYmR/qeT7XQdCE5k
         NUueETvqtOpLXIz/3K6qpe31duvA1o2cBhVQE1E/dh0QovKBYB9h5i7703qZKYOtR5nj
         DI1PmcyGExj/PkXCF2CxQyUJSoKIruE5gZB91gvApevwBhRyRynrpZfbk7wpw8nx6i1H
         2qo8KzS3Bmg8kHroTs6SE6cXIsvLrKOzk8tagIJWJEYhvQXMCr9PKMETZLTaiSUfAVxe
         rfww==
X-Forwarded-Encrypted: i=1; AL+hErGtqnM+vxpgSy/iOm6wxi1hI6kUzrzazcOVv67Ko4mLWUZ1jPbkifKME2uYVOvBVHeuHSpaUOUYfmFt@lists.infradead.org
X-Gm-Message-State: APuU4Z94IkM0SvxoHfZshVa09KaKibA228VUcTRzJpXs5pQeLRlnjscs
	NKwK+Bxn2/zvzzCK+XpOjGdWR+dpf5a16PsvMR9Xb1S9Kut52jF3LgxysXtEBq8ed5jC7aJLQKU
	DwrhgFPc=
X-Gm-Gg: AZFdTZeTBbx25Az2j095kohn1hhKTM0DFYaj92aeF2F970Sz+JoR5v1m4Q6eM5R/CGW
	mafFzZpydfpHVtrjZ4SlZe6zajNTYK23a/bh3kSDSB0Q/1CGUywHHR7I9j+YtLzpF+VntreBhjj
	BEfxdUSZ41aocehnikoURHSxZOunWLBUu9nHTWNiIt2KpqSAmRPJEsuWk7DFHMjlteJI0fNCxUY
	3ZnGMcFhP1dlmDPAPhLzatiO3s5P6BqitQCqbQi8Zf6mLdAI35cUHSlycORKMTg89RLhjn8lMtm
	0Yyz5PFToMLkXO21fjWhL3ZabgOL9PuMU3sPyOIeKxhwVpi1WTpgyjSe63fn7XQoXCkEx/DxAOl
	a88YfK3h2PNQH9rV3Y9O1swYPJ4byJ1v6s2rwKYyEwsQ2XS26UGnnpcai25Jy4y79xaSdD1OdpT
	Ne32oRnWbf5X4ylKOQTd2IEgLMxugFVp9mXdzGgiv0lc/hKONhcvtI6OTTYNU7D4OTNdpPG9LTO
	WDINFg2tDxz1N88FLjLSeOUKpURjcQHgiGCk36d2NER0uTExkkVEOfe/+cUnkPIikp+w0+em+6l
	mG3j6p2Z6VFsFjAFYPCiY0qhdojawrHlmpRKZoY3KWAWT8kTNVfyrVikyHPcIOYQ185QcrOh3dd
	KQC1+9jGtlUzE1Aa9hLS/CpLnqG0YqZGiabkLDygkUb1xF/0=
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr396992eec.18.1796343187127;
        Thu, 03 Dec 2026 16:13:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm1289925eec.14.2026.12.03.16.13.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:13:06 -0800 (PST)
Message-ID: <cf57e131-9b80-412d-b82c-3697f30775f2@kernel.dk>
Date: Thu, 3 Dec 2026 17:13:05 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] nvme fixes for Linux 7.4
To: Keith Busch <kbusch@kernel.org>
Cc: hch@lst.de, linux-nvme@lists.infradead.org
References: <axHe9XzdY9nOR5ok@kbusch-mbp>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axHe9XzdY9nOR5ok@kbusch-mbp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_161311_520002_3A8C0B1B 
X-CRM114-Status: GOOD (  13.37  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 2:28 PM, Keith Busch wrote:
> The following changes since commit 68099cf27253a8c89d703a282d3d811446d9453b:
> 
>   nvme-fabrics: use kfree_sensitive() for the old DH-HMAC-CHAP secret (2026-11-16 07:42:49 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.infradead.org/nvme.git tags/nvme-7.4-2026-12-03
> 
> for you to fetch changes up to d647c9807cc0b0d3ae6fc4258ee473bb326603a7:
> 
>   nvme-hwmon: clamp threshold input before Kelvin conversion (2026-12-03 13:22:02 -0800)
> 
> ----------------------------------------------------------------
> nvme fixes for Linux 7.4
> 
>  - PCIe quirks for Micron 2100AI/AT and UMIS AM6B0
>  - Fix PCIe resume when MMIO is slow to come back
>  - Fix a missed doorbell write after passthrough requests
>  - Validate dma-buf size and scatterlist bounds
>  - Fix nvme-tcp socket use-after-release in polling, R2T length
>    overflow, and target connect header digest handling
>  - Fibre Channel host, target and fcloop fixes for reconnect, teardown
>    and error paths
>  - Multipath fixes for ANA timer teardown, delayed removal and path
>    activation latency
>  - Bound fabrics timeout options against overflow
>  - Serialize DH-HMAC-CHAP secret updates and validate DH value lengths
>  - Reservation report fixes for retry bounds, report tail data and
>    legacy fallback
>  - Target fixes for zone append size, passthrough LBA formats, CRTO,
>    configfs and debugfs output
>  - Limit Write Zeroes to 65536 logical blocks
>  - Reject a controller type change on reinitialization
>  - Misc fixes for tracing, hwmon thresholds and string handling

I pulled it, but this is getting way too large for 7.4. 90% or more
of this is AI findings, most/all of that can go to 7.5 at this
point. If it's not fixing 7.4 issues, then it really should go to
7.5. I'm assuming this has seen all the testing etc?

-- 
Jens Axboe


