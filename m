Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04F7606A327
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ryxPWZaQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZx55n6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ngXnVyfSa5+Hk+MO/RO5/2px7kJre+fFA1ftczxPpF8=; b=ryxPWZaQ1mxM25
	oixpej7rQzGbANdbAVoT3td3qKpDi7DyEJj58SfBqKKruugC9sBIC8qP22vyF/ckdNfrPwV/YHNMq
	5v8hUP6GRY3gywfxpuDvACmS2EomajbNY9dZluoz5sE0AHogYa3Ydtil9dhuk0MKIw8wy7QUoGYUR
	Sc2/vJys9VanPN+5LWsmUKdRl/Qu5N3wMQ9jXWmb4vDEhl37M7WM9sO5ZSgyKInjM/N9ILn0u+4aZ
	hATPBcayUxb3LpSHKJYmnjH95K8fFBaCgLlNUelGUj+DPL69DIcodSHSmwtdYZXLKQqMogel5VIrJ
	b0miFJBsD7Luzr/2EDRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo1B-0000000DhbC-15Rq;
	Wed, 16 Dec 2026 12:22:01 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo19-0000000Dha3-0TXd
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:22:00 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13427155e9.3
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 04:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423717; x=1798028517; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngXnVyfSa5+Hk+MO/RO5/2px7kJre+fFA1ftczxPpF8=;
        b=qZx55n6d/hyQKRqr6YoFrsMsAWQ05eNqfEbAjHnLVzKLKM2+X+MKdjdltlgJxkt4sB
         OWsVa6X9vm2weADO876oHojmSsEdEy+8Scnnxgq1d5FO4/4XBo609hC29fULlALXqnQ0
         IPIVUAyb45gWPR6JosBfL8xLMh4gPmLVXwje3gxK7y0l+j4Fot3uE4RH3EJC5pf6udEw
         8Lgo8G/E/+vmFhQX9OWWGAN/g2JKi+Y5YSymlciGsDPm45Gdh71xgHpeXGrdRbo0N3cU
         Pa46f8lCOwJyNAOH9pQrHMM/JqMLH5Z2yK33hDoEEhhPjk8jNKoPI7MXgroJK/neePDO
         lHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423717; x=1798028517;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngXnVyfSa5+Hk+MO/RO5/2px7kJre+fFA1ftczxPpF8=;
        b=ykGCLdVdpaGR8SGPPNEYVYam/p4tE+yG0y8atMhHT9GKOMmI0KKRzBasqB6oZGcDRJ
         KpwEIyo0p1A4J27guN0M4NkWfFXDt0ugBZqMAkXy1K8uHCcBJfi3xzyImS3pOjDaMpSw
         IplfLPuhXE6uxNszUUqYrMcNhCND8MVRT1mHUma3DRYtvXfPwf7egndjXPEX0Cc1qagI
         XS9oYKWIyEZJMHjgPb/rdfADKooweb9+tcHPQ7JxRaX0X0wmRI+Vq5RtAHQNCU5xMew7
         JPc0vHRnXWolAbOESmR3UkYsZlVypOb9xF+7hVwPELZmy9ijRLAoBOX7ZxDi5xd8FjMF
         h0vw==
X-Forwarded-Encrypted: i=1; AL+hErGDvPgnrpGQ5nVCsjtCu/NWM0x4vK6FoK/Bx0kafAEtc6CJ0SUmjJV86VeqvFlIHq9GsX/gQvlKLoRD@lists.infradead.org
X-Gm-Message-State: AB4q+uGo8W7vhyWh4VhnuHkhC6c8MT8gYdvHAWSy3BSHYzZkRYiGepyH
	RTQYKIVLaAvThc17KY9uZwMXCgZApWtxGL6hsuMipCLUrq5tcAGgXj2Z
X-Gm-Gg: AZFdTZe5ZKe8XsWmmagpjU57PnjMjAKf5beWjc2EOKeLjvbhMtLPyXvb/N/UNK3QUt5
	jP2g7AryHGtG+T2SWQvLDLZfSAXxEMVT18CX3/s8U9o277BTHW2xw3R9Nmiwmm11CBDVf3EEHET
	wQDw0UkK662KtV+ur3H9OcLsfTyJt/Z0hK+9se3kQh70sekp0c6hRBl+V9COsO+TooPvkTQOGyi
	Ulg5YTK1Wh8/x3rjssW7JewgfX78GaT2AV4L1bFhkipIj3MZ5dTEmLf+RmIOzX+tXl6HlW5pGEH
	O/qfMA82YUY/G2AgLKZxH2T02jWn058BmpQbheyNOpsCu9Qd/oEOWKPqBtP4WAJ6JebsF15AX+4
	ZDD/OzOU4vSRIkNGI5zJ0sMFvLhP1oLIdVg6gXFW3Rxv0D0NrpS0QG9AuY5TaP9ec1kZr8WjSQx
	DhXTNLjKIgbB3xEu6L/00AzhAMxzAkijby5kWDSvzTaQT9YwMS/HjSqxlnOv/avqKpeKat6YCq9
	Hhprl1MkPH8eg3fMs5vbfb2qcHTgzjw+LysJ8t66bPKjlA+NeJMoaQrirMSYW8ScfJFfWtAvstN
	1xD/Z0e8eJilbjEhzHseM3+KwXgr924cNAM7eFXvVoeGKHGzZYbrHajdTEmZWxaBBvdgwNZnRAb
	a+8zNxjZ/fHV3ri+8ZvnSDuONiUZxzWc8pPId3bykKvT5Y0YijTyvXD5alOEBlUvAZu7yAuwANy
	E8aLHTnDPWtoXDUNwhJp7B/mqs
X-Received: by 2002:a05:600c:64c7:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd936c0edfmr36857645e9.34.1797423716982;
        Wed, 16 Dec 2026 04:21:56 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm54145685e9.0.2026.12.16.04.21.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:21:56 -0800 (PST)
Message-ID: <4f86a5c3-6a77-4baf-aa9c-1b21d1f5865b@gmail.com>
Date: Wed, 16 Dec 2026 12:21:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvme-pci: charge dma-buf map memory to memcg
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>,
 Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Chris Mason <mason@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261207005219.2228793-1-hang.zhengyang1010@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_042159_169583_1758E39D 
X-CRM114-Status: GOOD (  12.18  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 00:52, Hang Zhengyang wrote:
> nvme_dma_buf_io_map() allocates the map, an 8 byte entry for every 4K
> of the dma-buf, with GFP_KERNEL. Each dma-buf I/O context creates its
> own map on its first I/O, and io_uring creates a context for every
> registered buffer slot, so a dma-buf registered in many slots gets as
> many maps, none of them charged to the memcg. For a 256MiB dma-buf, the
> map takes 1MiB with the struct header. Registering one in 2000 slots
> and reading once through each took almost 2GiB, while the cgroup, with
> a 64MiB memory.max, was charged only 5.7MiB.
> 
> Allocate the map with GFP_KERNEL_ACCOUNT, as io_uring does for the
> registered buffer nodes since commit 075d5837bafc ("io_uring/rsrc: charge
> buffer arrays and nodes to memcg"). The map is charged to the task that
> creates it: for io_uring, the io-wq worker doing the first I/O through
> the slot.
> 
> Found, fixed and tested by Claude Code, I handled the review process.

Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>

-- 
Pavel Begunkov


