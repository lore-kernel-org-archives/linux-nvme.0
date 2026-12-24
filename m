Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45284606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 12:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MLwxAEAc;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kUeb425M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2PIh+8ZAQSwOToh0/SCtyomF4S+HufqoG8AiuQXU6Pc=; b=MLwxAEAcMELxL6
	J0qPRsrRGgf7scvaJLMTGWyHa78jO3bUW7qs8xw8zXWwPEvnW1hJcbRrOrBuia/SSdTxGZEHXP3DU
	00ZeWXYBGLd4j6kPAwJvVnFQ7eOdo+2gDuFxQpCo/MuCI8l8fHye747kd+8n0UI9VPgOTFCpAZNB8
	La7NQbGRMvc5+ubOPulRvRUuvrv5pyj0MeR08cZ6ah7TbRMmtqHzgicx9CSE2N9YIgLbCbS3GZ8AF
	Ia8pUtLYSksfgnzGSUm112KWNV1ljZ3urwUcwKpuusHAILYMddLicKtAOvlNTKNVksVbztHZWhHcQ
	zCzf9QsFnNPJkAjEszrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghvg-0000000F4ko-2DtG;
	Thu, 24 Dec 2026 12:28:20 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghvc-0000000F4j8-2vs7
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 12:28:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798115292; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=2PIh+8ZAQSwOToh0/SCtyomF4S+HufqoG8AiuQXU6Pc=;
	b=kUeb425MkErG5uoTwi2jXeqUAJNz1PlNsaqLtf7rEDOhvv+3GMd5cHt51fVnHuUICCx6vJHjz3uXgbyYnGp0uACJTU2USC8MN/i2Z28nrjXcDylcKi/Pt519R3ssegq6MCzDRzXD+yJElIlNJN+8Dm86N/RuuYMm+oid3Rh4Fr4=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XISJPaX_1798115290;
Received: from 30.178.68.101(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XISJPaX_1798115290 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 20:28:11 +0800
Message-ID: <df460acc-0ea3-4a8c-bc4e-63fddb56922a@linux.alibaba.com>
Date: Thu, 24 Dec 2026 20:28:09 +0800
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
 <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
From: Guixin Liu <kanie@linux.alibaba.com>
In-Reply-To: <b42dfef7-fb55-4c9e-b59c-3037b7ec90de@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_042817_205517_7201711F 
X-CRM114-Status: UNSURE (   6.12  )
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/24 19:36, Markus Elfring 写道:
> …
>> +++ b/drivers/nvme/host/core.c
> …
>> +static void nvme_sanitize_work(struct work_struct *work)
>> +{
> …
>> +	bool live;
>> +
>> +	spin_lock_irqsave(&ctrl->lock, flags);
> …
>> +	live = nvme_ctrl_state(ctrl) == NVME_CTRL_LIVE;
>> +	spin_unlock_irqrestore(&ctrl->lock, flags);
> …
>
> Under which circumstances would you become interested to apply a macro call
> like “scoped_guard(spinlock_irqsave, &ctrl->lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642-L645
>
> Regards,
> Markus
Since hch doesn't like this macro and it makes the code harder to read,
I will keep things as the are.

Best Regards,
Guixin Liu


