Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC6E606A320
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 12:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2vnSkt66;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lm0c22wm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m195Iswz+LddoZd4JpyyxJz1WL1Mpeere8qS5d9f34w=; b=2vnSkt665BEp9/
	jyna/HHVOvLzYfeuLBBQ2Oxjf9/J36PhBJF4oByBp2BYBs1DuHPO58pRFWN46FZlsHzzf9VLiMZlA
	guJgnP1Miq5bezyPaNhqyf7L9NgLvA8tyRm8RCypJuFXunLOj1HxcnO7pRX+yZQriV8G3KMI8kWR+
	MycSN+YzXOPbaZuIWs4TWdnaeFpl1jpfVkeKR48rx7CJsW7RyQK0CJQNodedumqlTIOcCurqdGrdV
	SWxwf6rRceDpeohVSlyYySVFt0Hg7T0spYNKFxln4Tav+YUyFhUyV6NoTp70jjJw7gu93nvUNZdAe
	0WtiHhHx42ZHCSI/8kvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghxI-0000000F50h-3T7A;
	Thu, 24 Dec 2026 12:30:00 +0000
Received: from out30-131.freemail.mail.aliyun.com ([115.124.30.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghxF-0000000F501-1Pdc
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 12:29:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798115394; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=m195Iswz+LddoZd4JpyyxJz1WL1Mpeere8qS5d9f34w=;
	b=lm0c22wmYIrz68Z0chh0q7l308wEHQ6AsR4JctILzAlsoHLg23aAD0oPeIjTFtGUgd97KMt1x3pzcQVaS5Rt5Ynq9XDU+54DKp9413+4Xhvy0NZ5QDWCv0FMkFwEgLV5i2E5IDUgffd8h5slpEWT9yob0N3afGjpSIQVkyAXBPw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XIS51hu_1798115392;
Received: from 30.178.68.101(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XIS51hu_1798115392 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 20:29:53 +0800
Message-ID: <495b78c9-3cf7-44a1-addd-2024e405f046@linux.alibaba.com>
Date: Thu, 24 Dec 2026 20:29:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] nvme: handle sanitize asynchronous events
To: Markus Elfring <Markus.Elfring@web.de>, linux-nvme@lists.infradead.org,
 Christoph Hellwig <hch@lst.de>, Daniel Wagner <dwagner@suse.de>,
 Hannes Reinecke <hare@suse.de>, Jens Axboe <axboe@kernel.dk>,
 Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261224094732.2312887-3-kanie@linux.alibaba.com>
 <dea7dcd2-7bc6-4529-8c7c-f4f236cca51d@web.de>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <dea7dcd2-7bc6-4529-8c7c-f4f236cca51d@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_042957_564834_C6771732 
X-CRM114-Status: UNSURE (   7.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-21.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/24 20:00, Markus Elfring 写道:
> …
>> +++ b/drivers/nvme/host/core.c
>> @@ -4865,6 +4865,84 @@ static void nvme_aen_uevent(struct nvme_ctrl *ctrl)
>>  	kfree(envp[0]);
>>  }
>>  
>> +static void nvme_get_sanitize_log(struct nvme_ctrl *ctrl, u32 nsid)
>> +{
>> +	struct nvme_sanitize_log_page *log;
>> +	u16 sstat;
>> +	u8 ssi;
>> +
>> +	log = kzalloc_obj(*log);
> Under which circumstances would you become interested to apply the attribute “__free(kfree)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/slab.h#L599
>
Sure, changed in v2, thanks.

Best Regards,
Guixin Liu
> …
>> +out_free_log:
>> +	kfree(log);
>>  }
> …
>
>
> Regards,
> Markus


