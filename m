Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61488606A327
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 12:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Js/L8YyZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr0EkbY2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EXRex3BkVX0qe4b6bihTKd0NTmfkidYkGAjHnVwi9rU=; b=Js/L8YyZjDsV1n
	5rcuw04MwKSbNcmoOzPeNENwUSsz2TGt5MGj3PUfu46VX7akHOWc8onbjnjkcm9J1xqBJ2cw4kc4J
	tjJOnoCf6CdYYW15ovjBGzoxyg8FYGo5XMI4oIitCPK55xQYPFjLtukXXbvruBpgVfJ/RjsKGL9ja
	joepUB6WgMbogRITLB7SpCxRMhzyLIcve96Dov4oqXPmaL2ILBerpPm37WZkbzvfsyEolOq3c5xR1
	i8fpKrCU2RglcOKcbGRDmqsffh7TS+PT9nXFwOfTcgCje4CeluOYM5RKIVUUtZwxoOR2Nu9L8ybpl
	lgwlt6pWpO0l2WXgsSdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoAv-0000000DjAY-0O88;
	Wed, 16 Dec 2026 12:32:05 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoAs-0000000Dj9t-0BJ7
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 12:32:04 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so16942125e9.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 04:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424320; x=1798029120; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EXRex3BkVX0qe4b6bihTKd0NTmfkidYkGAjHnVwi9rU=;
        b=Vr0EkbY2fonm435vN02T1o3Guqa3k4svscXdVCGrLPvsQBTtJ6iO+9y/oZn/0fJLz5
         UV1c0PW/R+1TCimMynVj9dcWSAOfMlDBB8GZAZSzd59/ZzE29MQI6cmtnb3dFItQgCyu
         aU3ogdePz7uPQj9BPP30/4cVa//MWcugKAWJTc5yqP0oaZjtSZOUC2hp7FabNjQP5ulu
         kYN3zgm5HJVenVxQfI9fZOkrUVyh2XSciZQM/hhMckyBDlPnqcb5+o69qieuPGQtQ2MM
         k4M2UaCVHbNaX4pHY46CL1pnOGR5zeC+BIxJVqZxNHljplQhwD5UXLk+N7KN5VtaiDX2
         zCYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424320; x=1798029120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXRex3BkVX0qe4b6bihTKd0NTmfkidYkGAjHnVwi9rU=;
        b=EBJQL8O26ZS5HDyi2UQrdRr4PhLeYw1Vdm8p8gJmYi0rYnAg/FKjkbQyn1YhOEtUrZ
         z7EAfqcoXzcsvAMmTQQxel+YyIRhzgcWVrLuHL5wIkz6FrTiIN3ijgVfWufngJMj75QF
         l5wuA6o6IgAYa8suAfEjpaJ7fpKQwRueGifcAfFUa7ookJSI0BuHOD0vtZxpbaNTuhzy
         4A1Gq4ST412bqvqGncIEynwUN3KrBaq3A38qB80HERWjB/TWCvqpwgfhfVMGaMmCEUwb
         7SQB9etUKYag/jaXT8SSsxcoRPHWKfZU7nuQrVdkFmmkVLQZ4kNk5sCzj5sB4mFgzNWh
         Zekg==
X-Gm-Message-State: AB4q+uEKRkNoftHBhOJ/lG9YbAj0YVfzwe7MysjwF4m9VwNPy8qWG8f7
	KNh3dCf09dxxMcV+XxF44qmnSGSPRCRIE5ttnXEjb96XxU+6s4/dF4LF
X-Gm-Gg: AZFdTZeoMVlHEAt+xAY5tMHTBclCyor5U4Nhl4LHE84yAHF3MOP6w/MhNZsT8W/qAuN
	rguLkHOMT/MnIDHxyPYGYKF8PnLLMjExZLLLQq2aCWYvYGuOOnDVm/GXy5TlhUo3odmooMA3HZK
	A1AlLkv2SnImdOsnaCVcSi52+7JUFF0d9gR4RYjbQGZ97usnUefa0Eghj0HbTFKAADSsKBwu3eD
	SUzWRTsKQ7J4iF6rvyZIgJlaqbIB5GlhGAe7e4wdL7ynahKtlkCjFJgiWPVNRFhw0CQ+K8tA6Pm
	UZ54EWJAIqFHCOCV8ZdQK3iIW78JiuDP7e8XUjHtCyTNj1yoRjrDeXlI8DZInL/Bg5melA2WrPJ
	HnoOi6SS3BybKqV9j9swfnQgxXoCWOV5jw40u++TYcAED2wuGTViGWpWy+2qigPPwvMFkT6Qm1l
	S5z0KrSf3DqACTHQTYhSUR/IvWvVsqBULOcep3hLTNwWUThLq+kOak6y3OfiOGm+O4cBYPMLFyG
	T+6zYpj8SzIOqJc3mo0kIYwSXwE8UDS9/YOTQjwF6cqR3BphlqTNpvpj4XwbMUJI2/ZxkwESYaz
	3gOnwEGVOPduEWktBzb3qZ/zB+tmWTPhviYIFA5rUGY9v3HEMENyNaO6IovgNnkonqZhfZMtVRD
	cxi/AQPwPEp2dxn0OCIuDM/ySWrOTkiFRZiEvI80gYMBoqlmyDVLRpLbPMVTpV3CFyZoiTe/asE
	OilyextWubpO3hegJqpFyDU2Y2
X-Received: by 2002:a05:600c:3e19:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd936affb0mr39823975e9.7.1797424319855;
        Wed, 16 Dec 2026 04:31:59 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm204185855e9.15.2026.12.16.04.31.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:59 -0800 (PST)
Message-ID: <ad27bf2f-d89e-4114-8c6a-b70094aee243@gmail.com>
Date: Wed, 16 Dec 2026 12:31:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvme-pci: validate dmabuf size and sg_table bounds in
 nvme_dma_buf_io_map()
To: Bilal Hashim <AeeSec@126.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <179610715173.42980.4278125034253504647@126.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <179610715173.42980.4278125034253504647@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_043202_111428_363E7B7C 
X-CRM114-Status: GOOD (  24.29  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 06:39, Bilal Hashim wrote:
> In nvme_dma_buf_io_map():
> 
> 1. ctx->dmabuf->size (size_t) is divided by NVME_CTRL_PAGE_SIZE and
>     stored into a 32-bit unsigned nr_entries without checking for zero or
>     overflow, and nvme_rq_setup_dmabuf_map() indexes the buffer via the
>     32-bit bio->bi_iter.bi_offset. Reject empty dma-bufs or dma-bufs
>     larger than UINT_MAX.
> 2. When populating map->dma_list[] from the scatter-gather table, there
>     is no bounds check against nr_entries. If the sg_table total DMA
>     length exceeds nr_entries * NVME_CTRL_PAGE_SIZE, map->dma_list[i++]
>     overflows the allocated buffer. Conversely, if the sg_table total DMA
>     length is smaller than nr_entries * NVME_CTRL_PAGE_SIZE, trailing
>     entries in map->dma_list[] remain uninitialized (kvmalloc_flex() does
>     not zero-initialize) and could be programmed as arbitrary NVMe DMA
>     addresses.

A bit of a late reply. The 32bit overflow is a bug, which can't be
triggered b/c block already rejects large dma-bufs, but it's bug
nevertheless, great to fix. As for the rest, 0-sized dma-bufs are not
a thing. And I can't see how the sg list can be larger or smaller
than the declared size, unless I miss something? Otherwise these checks
sound like warnings.


> Validate ctx->dmabuf->size before computing nr_entries, bounds-check
> each write into map->dma_list[], and verify that the entire dma_list was
> populated.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
>   drivers/nvme/host/pci-dmabuf.c | 16 ++++++++++++++--
>   1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/nvme/host/pci-dmabuf.c b/drivers/nvme/host/pci-dmabuf.c
> index 161e4ff..3bba66d 100644
> --- a/drivers/nvme/host/pci-dmabuf.c
> +++ b/drivers/nvme/host/pci-dmabuf.c
> @@ -22,20 +22,23 @@ static const struct dma_buf_attach_ops nvme_dmabuf_importer_ops = {
>   
>   static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
>   {
> -	unsigned nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
>   	struct nvme_dma_buf_io_ctx *nvme_ctx = ctx->dev_priv;
>   	struct dma_buf_attachment *attach = nvme_ctx->attach;
>   	unsigned long tmp, i = 0;
>   	struct nvme_dmabuf_map *map;
>   	struct scatterlist *sg;
>   	struct sg_table *sgt;
> +	unsigned int nr_entries;
>   	int ret;
>   
>   	dma_resv_assert_held(ctx->dmabuf->resv);
>   
> -	if (ctx->dmabuf->size % NVME_CTRL_PAGE_SIZE)
> +	if (!ctx->dmabuf->size || ctx->dmabuf->size > UINT_MAX ||
> +	    ctx->dmabuf->size % NVME_CTRL_PAGE_SIZE)
>   		return ERR_PTR(-EINVAL);
>   
> +	nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
> +
>   	map = kvmalloc_flex(*map, dma_list, nr_entries);
>   	if (!map)
>   		return ERR_PTR(-ENOMEM);
> @@ -58,12 +61,21 @@ static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
>   			goto err;
>   		}
>   		while (sg_len) {
> +			if (i >= nr_entries) {
> +				ret = -EINVAL;
> +				goto err;
> +			}
>   			map->dma_list[i++] = dma_addr;
>   			dma_addr += NVME_CTRL_PAGE_SIZE;
>   			sg_len -= NVME_CTRL_PAGE_SIZE;
>   		}
>   	}
>   
> +	if (i != nr_entries) {
> +		ret = -EINVAL;
> +		goto err;
> +	}
> +
>   	ret = dma_buf_io_init_map(ctx, &map->base, sgt);
>   	if (ret)
>   		goto err;

-- 
Pavel Begunkov


