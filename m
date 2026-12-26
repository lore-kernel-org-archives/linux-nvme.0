Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886F9606A321
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 04:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BaAQjHAq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jxm8zHyw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Buo3ITypQVK7kxOTxg+ypNg4vAmyN57+xMFH1b+n/Nw=; b=BaAQjHAqFp2/y6PEUBrZ7OkPam
	Cmwitw/3MuDAGBQ6Rc45bicKJRRmVEOvVjRpVhf9S3obnm9KKBj14f5ZpUD82uHONHJKYFYy5y/TX
	Oohm5J0RV/Ug8ZwPPCmxH8E1jomOCxbyeRishAQ9yZxhm6IhwyP79dHDdZzXAEMahidFPljIrDai9
	Rqpdpjn5aMa4gUKrmd9CISu1c5mNqOMOTcyxHuRlREMJ2PwVXFqIHDn/kv3FF+VcREjfm/8bYORil
	6FV6limztBAg9qfayV0vH9szRYrvvvyyHDT5oyKsT1+7NQwTB1PF53rEUm0m9OyjnUmRH2i1C8m3i
	csRfC3KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJQe-0000000Gywh-11k0;
	Sat, 26 Dec 2026 04:30:48 +0000
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJQb-0000000GywL-2fL3
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 04:30:46 +0000
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-924840cd914so32490366d6.3
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 20:30:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798259444; cv=none;
        d=google.com; s=arc-20260327;
        b=Sxrk9dKHqV9N4mtVd8oNo+2i31pR48dh/D4RS/gsdNLmH+rFOgzGYGlp+bfW5mg53J
         EUuqjv7+NjEcnEaitNuY8wz/bebkMX5pVIp1BajBOA2nLPZYIDGV8KjyP/qUk4r2MX6z
         7C+4LXF8ycI3sHA5xsopHLSo+SIKeas+G6KGo0KtLKXBrGyQ3kuI8Zzns1Iv33gsmNGU
         QhomJ5w+OkacHjjGg7DTTHtjCNtaiJL9MBIvH+EC90Or/qu4BbD9Iq2N9wGYbEt2+V15
         D6CIWVzP0vSlhckAPygbsJNbe/3D0BxHJFP/emXpggjFalWkp0fURcbNfoFpol0Ghm+z
         sxEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Buo3ITypQVK7kxOTxg+ypNg4vAmyN57+xMFH1b+n/Nw=;
        fh=Ph4f9kltgyOdaHQQA3/RiBcoSOLGVXrhsRsdNwUUADs=;
        b=e0F7RfAT9/CeQ/KG4eQ192XPWxn/9DqKYGRgnrKCWZFDKBMXrI/2xshK3MUyuJbquh
         p8klRMBNwHkTnxHNpi7zpHxNg5BueQbjNA3g14v3g8Wz1HP1rIlY+yBE6TMtd+RTFzif
         tbM0NgFjpELB3F0Zl7ePSfrZY1YqNlRE/i8TAuXOqsnjJGhnrIBLV6HJwAj54xc8EgZc
         r1qXGDwErhLfaLaqnNumzFJDf5z7ntNfMbongCS4Uww3l8pI0LUyj4Of6e4XBuTD5GGy
         PSpGv8XTjriihYsfot2Xr41FAwG2AIccXFF++52TR38ec7xsc96cJdYrwPR0Ih0n780J
         j8XA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798259444; x=1798864244; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Buo3ITypQVK7kxOTxg+ypNg4vAmyN57+xMFH1b+n/Nw=;
        b=Jxm8zHywaUeuMbBvgqM/jkadPbfGEVL7VOPGkm5z8ezHx3K8bzv0rODvmy9nwmRcZK
         mRGXPBOY/bMFguD78XJxwkT4CZOxcDl0X+6KEH/RGDqiNHSYvTA9UKr1OBwvbg09LnBu
         PAxCLPmv126fYBY7C7wsz8h3NKKzfk0slYlD+I31eUyJ/QIoUS+bGojdyWQxDFZD9lVZ
         P+7WuGrW40sgnprPj47r2LeRWhNkdWrWLqtJ7Pnn//+fN9DCm2E2E2+rRw/0iEvzWgGg
         mzpPqGDT+NKqe2qPKHims41wA/43rzWOrSHVlWy9wgH1JTkZzt3bPUWVtG+JiVjARi83
         OUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798259444; x=1798864244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Buo3ITypQVK7kxOTxg+ypNg4vAmyN57+xMFH1b+n/Nw=;
        b=O/w5hAG/xbGw9vlzWJMRQ+yF5mDCTxroOMQx4xEFahd6A8uHwNsKNZZafL7Zk5W5YM
         kg+WJRFIPchfKaMnjxXcF41u82ajC9qg0PV53c047adoJU3RSVMq4txBWTYio5QYJiAN
         fNZXSy/dmKSfCc1IdY/IS1uwagVM+tB8qwbZo/2M8ZiLQJ0H7PcULWjX94ZUTKMaHwD5
         mhZIjlM/NkZKFIQYKKXGcEU+sg3LHuGvG7RfrsJesWesOsNgJsnCvBuKZY/efK/VIFLB
         h/W2kBdCSrGpxStMaXN+DgQih1ZwO33G4aBFGY46lAKn+330gCpKzKaWiR91Ng8zDq4q
         H05w==
X-Forwarded-Encrypted: i=1; AL+hErHVj2e/4RO1PTYW3HiXtjeBGFUFCsDwSUtAARkh4Vavt/bkZAdTOjjGiLsy1iW0fjKUI6u17QoeZXNR@lists.infradead.org
X-Gm-Message-State: AB4q+uGSRgGKh0llkLNzyqAENQf/zJT56kVwrCEsF6q0J1FPWjXB6q5j
	C1AL/XN8WvdhcgkQ2GocMFNr7+kgdnOkWY4vDs+Lc0YQ03xdl/1eebRIDpH1mTRi5uVUuqyoY4k
	O+/NZ/Otc+0sv7FdQ83sVXL3/xAkN5WMPaWevfAg=
X-Gm-Gg: AZFdTZeMCm6BJb61VNXgc2c0ErZlZF4gQl/ynjMpkngTRa53gdr91ppGcHjg7aqKlHB
	xCPwpfroTMZXhJpdH7Xk2fapQ0LJKNx/n/z9GWoTa7CGsMJq161QF7JiUHkwca0kIAZ/b8o0F1B
	gOXy5nIOgG5QbVqvIqAycTWdqEUTnN+D+bMoDeH7RnfEcbz+o1FpeCmJ5sunn6Vl0OiluhGgEz/
	wmpWyWX0FAYoHhL4F7wp56VQZjVPFJIR3zliQtmM9UEsL4QVM0sNEbj/x83ixxJLVvfcurZvX8/
	4jHg5HmuUxGJwo1UTx5pv3IBAhgK92jBB8ZB2Q1mJtIjr4yMGvSX6ee4w5UYrX515R1vk7XvgCo
	1SknyZUm0OvkvDgT+Qo4u8AnsvmF5s9Nfn/0mYkPcTTMIcBiSc5ZvTIDJ8bSwxJICxaLw690z2m
	1FhGoi37wMdYLEuyfZfVEzZsFzTYFp4MtScqI9v0WdkyNEgo7s9YDTNSFcErs=
X-Received: by 2002:ad4:5f8b:0:b0:924:8dad:9f49 with SMTP id
 6a1803df08f44-9249fc88c38mr231849916d6.26.1798259444215; Fri, 25 Dec 2026
 20:30:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222163222.277985-1-zhangjiayi1014@gmail.com> <CAF+NdqGn8C2JMjHLCzy49U8y_Bn2pnQ84COkKhwZK2KiwsGfwQ@mail.gmail.com>
In-Reply-To: <CAF+NdqGn8C2JMjHLCzy49U8y_Bn2pnQ84COkKhwZK2KiwsGfwQ@mail.gmail.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 10:00:23 +0530
X-Gm-Features: Aa3M54pafcLToa_1QXP-qwhC4F7yIJlEInr1u4JqKNgWRdsXxU7WIb5yQahtLRU
Message-ID: <CAF+NdqFG-QzJePqfj5GM_MX_Tfj5Osm6UeF0DbqVqa-eK0co=A@mail.gmail.com>
Subject: Re: [PATCH 1/2] nvmet: protect readers of the discovery NQN
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Kaixuan Li <kaixuan.li@ntu.edu.sg>, Rahul Priolkar <rahul.priolkar@asu.edu>, 
	linux-nvme@lists.infradead.org, nilay@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_203045_686226_9F5F66FC 
X-CRM114-Status: GOOD (  16.29  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayi,

Nilay suggested [1] that all the discovery NQN changes go through your
series, so I dropped that part from my patch and sent a v2 with only the
model and firmware fixes.

Could you add the nvmet_root_discovery_nqn_show() change from my v1 [2]
to your patch 1/2? It takes nvmet_config_sem for reading around the
snprintf(). If you take it, please add:

Co-developed-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

If you prefer a separate patch on top of your series, I can send one.
I am happy to test your next version.

[1] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/T/
[2] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/

Thanks,
Soumyadip

On Fri, 25 Dec 2026 at 09:16, Soumyadip Saha
<soumyadipsaha1990@gmail.com> wrote:
>
> Hi Jiayi,
>
> I tested this series on nvme-7.5 (aa83af9da4f6), on top of my patch for
> the show callbacks [1], in an x86_64 virtme-ng guest with KASAN and
> lockdep.
>
> For 60 seconds, one loop rewrote discovery_nqn while three others read
> discovery_nqn, created and removed a subsystem, and ran
> "nvme discover -t loop".
>
> Without this series (only [1] applied):
>   106 discovery connects, 39 KASAN reports from nvmet_alloc_ctrl(), and
>   a general protection fault in the task writing discovery_nqn.
>
> With this series:
>   214 discovery connects, 255437 writes, no KASAN report, no crash and
>   no lockdep warning.
>
> nvmet_subsys_make() and the discovery Identify ran in both tests, but
> KASAN did not report them without the series either. I did not test the
> PCI endpoint change.
>
> The test script was written with the help of an AI assistant (Claude).
>
> For both patches, except the pci-epf.c change:
>
> Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
>
> [1] https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/
>
> Thanks,
> Soumyadip



-- 
Regards,
Soumyadip Saha

