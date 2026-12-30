Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7BD606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 04:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kfMhne3M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UodMwUUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=; b=kfMhne3MKArU95GvwkZ1B4XoSG
	hlAuIdjCzkoCqSTqwJKXJWRFsSB5e0XtxtjAwXpe3gL9Yrb2fP8OHZlx1apGAYtRRfE3fwNbnQRpI
	4q8OBQbf7SG5kXkhugwP5HqbnhNe7pcMX/EDIyG/Ot5R0q1MtkwV1OaPrB+2f38ZWtNgP9UdT4Acn
	YnkxK4tkUf5N30xj1+8QwBIzB05YbHv4/zTyWaAoXbLZ83HunyF1AZtRxJJN8PIWoH47UJuoLLC73
	r9axdSO9QmYyy5hAGpPD7kKpbOvDxKs3DY/8XwKo+V5MO742ABRyaAhAYJBPDZCYFsXiLzI0maU8V
	VHpIPwwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xil8o-000000051wD-3bII;
	Wed, 30 Dec 2026 04:18:22 +0000
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xil8m-000000051vT-1JfH
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 04:18:21 +0000
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-9243e459b1aso86510136d6.1
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 20:18:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798604299; cv=none;
        d=google.com; s=arc-20260327;
        b=FfW9Wyoj+aU8l1Nez5c9O7DH4eN1qtrzlYTlLQsnjiRy0Y9v/hLalA5wKNcHg+QoJ6
         ENOxPHOfn/+z+l99mlgz8ZQ88jJuXlvOPMddQru5V5MLuMgWlQqHUy1XLjAzMUdLMJhn
         baS1Yx8e6feWhItxRBvIuxvBIxWmrK7oSgTN53SEtPfAomf9X0WeiJW3/2Gsfha4h8PX
         bd/3+Ga2sX+kEhFQFEVQHNSOpmPCk3DEu58FE8VZunfqLpnN9FmMjj2qFcf3EFalsiaJ
         4FgIsN6wCvdL35at9iVpBD/BaVx2XBuGwWLYRcdn9vQwNz2TPV6xaKNn7RQ1Eo26ZfJH
         /ccQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
        fh=RKyRpOqzVzezy51jdtaqv9T7TGsoz5403vb3O92kD8c=;
        b=ov3z9kxidVWTlCChiQBGXbpruQ1Uj7K8Zi9sk4L2p2LkY9eiEK4Zk+Skqi/NuqDhe9
         62hdEDJl6IMqbc7h42XAf3krPKJZz1aCjlK2O4He9pH+BGveFeJZoSrEsEqFJ5mtdmxw
         CkqtZCp4Op5OFQ9SlYS7tlK33H5XA6eIEPd7iJELgcyUdaOMEtq0NQmOSfHQhBRvj9xD
         zZ+hdnjZZf3aOJdtK5o3pw0qcyIq1a3S13u+/7njg0IgfmwV4ipVGIvY9gONnuA8IMKs
         49uVbtyc1fqAGIQ747H/KhYjjoSE9yjhjEFL2FfwHkvUqpGt1vEnxIc2D7Xop24BQea4
         skoQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604299; x=1799209099; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
        b=UodMwUUezZMS7fDzz3AZB1ZVYlpt3iTmk/duUgSGtiqrzhBRq+umGtousviTTFWixB
         ZT+zpcVszOqq57gSAhgfDTskuubkeVqu1gCGJZqeRbRAHulKeZ9nAOHqIyYpgUt+KJuV
         RhQ3OW0x8t6hI5bYAc9WhZLbEm5NAs60BCMkdC796ZVlLjmOV3BoL8WMAFSDKCjyFUuW
         zOYiNmUoomsa0Sh6RvBVsbW7HJe9ClIh7XpemaEpwuovasbiNZABPnMo6GM4L6C77oQL
         kuSdUOnv2dhARmSjaF7aiWDr27zhC9w+PX8BjVzGsB9IU3IlRqHgQQni2rJfKQiR1yIc
         VwBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604299; x=1799209099;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qo+2mZpU4vlSJ11bbkvjzARgQMSgJKnYr/k1OBS4qd4=;
        b=LZwjAPK2Jm9+8uHyHqTTrIzHFLk/Klt9ilYkukfBfOB3LBauTl0uIxGiL2GDOeJsa3
         57Y0Ga0B269LqxE8ZrwQYnlN3x+FD3GWno4F7exBrxXm7E/HOuiDGr7f+QvgzGYxM2Xf
         ldunK5MXmoWmJ1LLRfh16eeRnA/dxcbfrjDcAkSSWl+jUXPLPyAeD5FcgTkuDio+VVGV
         Gbw2IWM5akNtFtZ3NRt+Zvn69QNM3mROs8Vhc00ITnNb/EMHPNKBatL6yW7W9ZKzkPSN
         1sPywvHLi5dF/rPF13+bpF7HIv8AxFva5PbmYow97gJC1nX+uTBbXN6Xewc3LjO4Zjbk
         57Tg==
X-Forwarded-Encrypted: i=1; AL+hErEzP+qIHnGKG5tRkrPapW9k8LJWem+GLXiox1DC6FqLJVgJ0llGt1XvvpdA5BrK2GaWOYvRdvaIBv6x@lists.infradead.org
X-Gm-Message-State: AB4q+uEOmm4Ove0QHZwRK5Q2jCItWQNNqNGtcTOJ+8RjMSBUJvbe/fhU
	sxHhyN2B4VGmZBDwAh89gkOtCLZJdYijjkWZmX4pNlbO4aTrtJNEMGXrO9MRgGhSeh6v7wIexzh
	zff0RwhxnwZSjoVmJMHuXW4VaaoBKCxc=
X-Gm-Gg: AZFdTZcu+ulDKihznu+IhaKcJQaM9qVKp9vDdD5EmXPzDm82vQfIOOJyG60SCAmlawW
	PJ10h4v6lAAj7nQkCQRR36qUc0vWCnU2Cb7hxEJDfYiCv3CQP1i94yCqzhAvG0YmJzXaC3GBmwT
	/naCJK/lwfu8KrfkiuoqGnBCZpXrfqMcPA04OLTM3yKIpSqs26lJ7K4xhH3aTssAlvDpEXwV9oj
	MW+V495QcOfpa2O9mGYuIO0M74YcDrfwsYGACjo1kLWLlJ/zdgn6jSm4ffqirWesfzjFanO6CPh
	MxnmRqxtHZt69sMt1F813ELozcyL0YyCLKn9adWvvrQ/jMQnqDfntTf/QayKaNe86bXHM2ym/An
	jjhKvsC1usRxEsvLVezhoR3B0umqvwpUlx45JSvXitGZzjBoxsoe8tWs2g/DfeALvG5ExZi3EwP
	KKZLEdM0LwsNvk8LJE69+o/Rym/Eh16hvOGkDbLMSwqt3g7BKyunekA939cqe8Qdv9h6BFNsOXs
	WkYdLa4LdTpLb4h4Ccfnr8f
X-Received: by 2002:a05:620a:2247:20b0:961:e6ff:8ed1 with SMTP id
 af79cd13be357-961e6ff96aamr1159796385a.2.1798604298642; Tue, 29 Dec 2026
 20:18:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-289205@kernel.org> <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
 <20261229191618.GB1108563-mkhalfella@purestorage.com>
In-Reply-To: <20261229191618.GB1108563-mkhalfella@purestorage.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Wed, 30 Dec 2026 09:47:55 +0530
X-Gm-Features: Aa3M54qYh0dmY83xmIEvv-Ii3XTedAtrDzfool_15pbtmQabWWo9lL-HbMbZrmA
Message-ID: <CAF+NdqE0s5Ebvbc7_pNLjendXFXSxUatUPgSzGvf=P9wB_e1DQ@mail.gmail.com>
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in nvme_fc_fcpio_done()
To: Mohamed Khalfella <mkhalfella@purestorage.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org, 
	kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me, 
	nareshgottumukkala83@gmail.com, paul.ely@broadcom.com, hare@kernel.org, 
	shuangpeng.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_201820_361357_ABFEA561 
X-CRM114-Status: GOOD (  11.08  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026, Mohamed Khalfella wrote:
> Your fix is addressing an exising issue and it should be
> merged and not wait for CCR patches if it is ready.

Thanks for looking at it. From my side v2 is ready, unless Keith or
Christoph prefer the flag in struct nvme_fc_ctrl instead of taking
ctrl->ctrl.lock.

It touches the same lines as Sasha's AEN patch [1]. If that one goes in
first, I will rebase, keep his ordering and retest.

> IMO, a cleaner solution is something like ib_drain_qp() for LLDDs,
> which returns only after done() has returned for all outstanding ops.

That makes sense to me, and I agree that it is separate from this patch.
I would like to understand the LLDD side better before I take it on, so
I will write to you first if I start on it.

[1] "nvme-fc: mark a completed AEN op idle before it can be resubmitted"

Thanks,
Soumyadip

