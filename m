Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DE1606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 03:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OwcIlLUA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pbf7P9i+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=; b=OwcIlLUAcW9nm2wWFoijdspNpV
	4uviZSEn6Oc9z8nei6K1RC/MX23P2kGFEunkHdqh+UQqrlsXhfqL4trE/PWc9w1zZA8gb2wiD2UdF
	T4Xl/EZxZX/es7ULXyRX06uIrk1R0Ib9dkrPOMsVcPLRZUiwfbJARl56BDODQxVCzJxs7W2mDOfm9
	v4OKz+7ylOynJ6RV/GaYOPk9R1szcs50MEVQhetJfs/WXTjuCJFGj9A2xk5NiYsD3hT+c0+qbtLZI
	kVlxanVuiHBp/B1W8khbd/QeMogO+0lSGirv45wAyYdiHNw9Vq6tSQjNcsMoi6zSJBsBdrxI0O/hj
	vjd6cswQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiO4o-00000003MZc-3AcV;
	Tue, 29 Dec 2026 03:40:42 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiO4m-00000003MZG-0O03
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 03:40:41 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-96409406075so202186285a.3
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 19:40:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798515638; cv=none;
        d=google.com; s=arc-20260327;
        b=rbxndZcIi4Ei3tnnwj0pR6nhg7BRvXKiNk8kepyYBd0JeorUCSEjrFsCc+hMSKy/Df
         jPLl/8vLphHagZo5ikrsL9QsD4H92Nv85LcB8nIHXDbPTBnbAhLZ/CSgwrJRz4tTRz1h
         k+q7nN9w3B9TUn8jI+xKH5ZVr5FLQRPpan3xlB6rXKdOBVjgRLxFcfIaIXGFyKm0g2b9
         I30oH3PbFjkiRn1OZI1afS9SFKWr5sphL4FgHbHxJFWNC6dHMTwFURIw9t58upoSQf5K
         WNQNAj89bITqRYWKNWXwj7kI17iOVfMPGXa2CwEEW+ikMyiYwI9fOlzQ+d8wNCC8B05R
         GCaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
        fh=h48P4v1YLsFbyBHCqdblsLHaDd5zMoEsSGFA9nppJ0M=;
        b=Pec2voxc7+rCWbSWL2OonZp4Zot5z9mnQ9gal3AkF5/niYWRcThYFgWHs/BOGMzw+F
         O96/jXXnfv+LWkOV1v8ZCeTuMtD7w1rh0xwVcED6TO9GC3DMMzFn8rBbH/FjLKQ/35nR
         RV8oHLSs/FFOyBPcTNiZemYhLSfD++ZM0kbn9D3ioPaWXzQPrhvv9v1hNYgNHZ13Jw2Q
         jaQfynl/vcoJrtZ9US8elghB/gS3rBLy/S+BuluQDWBmT0pvF4y5ZJ4AEhEMGDhDM6WT
         glttcMG8z5FxmGaKbTlaR5iwRO7zGB1Etnntv/28Q3phCN/gEUgTon87JVSsyEcpDNwV
         LqmQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515638; x=1799120438; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
        b=Pbf7P9i+7XGnNh1pAen3pZB7Hhk/HtlcM7dmAoz9PF1im/xqb9zgLiLikMl8yPWqWg
         oWZS6AmEFaL4Gw7XgTqZhsJ7XSVWMFPIgRKpI8/GADGe+CL3pNDzeg8iWfHIkEXo9CLf
         2mnkLlQfnLSJU4OcZ1RXqgY+wBQkNZzHR2UQ1FOiBwiJ/Tv60qMHH0D72KykaQhAIdeG
         AQQA8vfz8SHqHRH84A9/ZfQEHVe5Znk99nTHIXNhBo3rgnnLv+yVs0oOU61loGxtCWkc
         wJVW1foY/ab540MbMkVePSc1qZxih7pFUkfbSt+QqXc3dPwDCTQbsMwFOZRwYdhAPIJP
         qSsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515638; x=1799120438;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EZ89Wf1+58CKh6Qo21zB+h+WtvAepTDWMpN9ZhtNZ7E=;
        b=umVQIObo5o4DXKeFcr/+17oq4lDIBfXE41F34NzAdzqrbvorkp90BNvxD1WswLzmlr
         OlSTrYcKhCVm+eXjotYF0cYiY25DT5QuTX7TGP5i5pZNLdfB9XofDLVAYaEoFh3ANT2C
         Tm2Qvr1KwTzVkHBUW/Ocxol0nx78EIdV78GdbO2o/GZlYUN/qvewOnXqu84BQshtLRXK
         UOWWyvLhr8mhw/84Q9cA+qkubFGQT0hOdk96n8PMcn68Bdl/0Bg1BLdeLoWYhm5mU5aN
         uzKeuW52ibpNuxWxu2fr9zkTHCg/ydw2hVFi3/xKrChlxv4YmXUGn3YD1En5xOQ6ZWJN
         NzYA==
X-Forwarded-Encrypted: i=1; AL+hErEY2BSMrdKK2PA+0xQB1eqnsf5inyC3VSRTmaXc2w+Am3BBzkDW2/sYMXys8jAaFi1Wkl+E0313TQe+@lists.infradead.org
X-Gm-Message-State: AB4q+uFQjuNCEL9aBoQ+NrucQKn7AznjVi3MtrUSLESLQglSOp//J/hZ
	eFwC5CBDV3ORX4A1gxW4h/BiBWBcJ72epmaEdBjY91NR6rDeXYbPERqPetOCGYam4TqAIEY5k0V
	dVmo8BmGDXl62vYaGrPtzdGfU1Vhnoxw=
X-Gm-Gg: AZFdTZf0d2BP07y5YC+dxwNGSHfyhXQk8zREAvfENbenk+WKamig21KOJcWHATAKR0e
	Nsneqr9eZ/JAgXlTUqcn6EvFVXmvUYDsoPxThSs7l8CgP1mosXn1XMt/a1sdMFGFQDqW4WtUi+V
	enuecnlqcozwRBCOqM4MoOaPqgjBOi9RJdzsbB7JKl7bPe6l7tNZV78YK93JmXsz+9ukwu3Xx38
	N7W6Webg1JUbhP22ZFAn2bcdOlw8Sad7bjna5kq47qAOa1A32/QIuSW8RfFNffFE9zkoR9oQsOQ
	ciDy4j068xzXTe1fwxXCJ/SMe8+JVTMkMu8K4qQp0azODMBQqczYGUyMyslsZ9BtawrxzEUF1F4
	nCbAN28305x1eiQwEV2E4bq4hBxLdJLmIlv6erFFh4lhDtHH6HbI9kZOEE2cpnaCqn+1nqjSl6Z
	4oQkzxet0y+c4UusjKaCguFb8LGEGqx832A1MxhjVgeA6ZBZ5cEIl0zOAa4eB3JZO9Jljyhl8m5
	gVn3lis7zndYOVYPopykTi5
X-Received: by 2002:ad4:5d61:0:b0:924:7eaa:2db0 with SMTP id
 6a1803df08f44-9249fe7af01mr420842166d6.49.1798515638261; Mon, 28 Dec 2026
 19:40:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-288693@kernel.org> <CAF+NdqHd15SswW130LUnnVTTjexj5JVcyi_WqAF2jsZ-HFub2w@mail.gmail.com>
 <943cf508-b854-4230-9e5a-253b3dba6174@linux.ibm.com>
In-Reply-To: <943cf508-b854-4230-9e5a-253b3dba6174@linux.ibm.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Tue, 29 Dec 2026 09:10:15 +0530
X-Gm-Features: Aa3M54qjr_OtICC06mgJNzFnI5accQ2boGIK668XlX5mALXmSS7jo_5GvR9_fEU
Message-ID: <CAF+NdqH9FRWOjCFgDabK+MGOeEzKpm0YCQxtte00_wBOwqGH8g@mail.gmail.com>
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org, 
	hch@lst.de, sagi@grimberg.me, kch@nvidia.com, kbusch@kernel.org, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_194040_144549_CED8B367 
X-CRM114-Status: GOOD (  21.47  )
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nilay,

Thanks for the review. I agree, struct nvmet_ctrl is the better place
for it. I will send a v2 with a flag there, set and checked under
ctrl->lock.

The PCI endpoint driver creates the admin queue again on the same
controller, so v2 will also clear the flag in nvmet_sq_create().

Thanks,
Soumyadip

On Mon, 28 Dec 2026 at 18:36, Nilay Shroff <nilay@linux.ibm.com> wrote:
>
> On 12/26/26 1:12 PM, Soumyadip Saha wrote:
> >> Can percpu_ref_is_dying() race on sq->ref.percpu_count_ptr here?
> >
> > Yes, it is an unmarked read that can run at the same time as the kill.
> > I think it is harmless, because both results are handled:
> >
> > - If the AER sees the reference as live, it is added under ctrl->lock.
> >    nvmet_sq_kill() calls nvmet_async_events_failall() after the kill, and
> >    that takes ctrl->lock as well, so the AER is completed there.
> >
> > - If the AER sees the reference as dying, it is completed directly.
> >
> > Once nvmet_async_events_failall() has run, a later AER always sees the
> > dying reference, because both sides take ctrl->lock. The DEAD bit is not
> > cleared while the request holds its reference.
> >
> > KCSAN could still report it. If you prefer, I can send a v2 that uses a
> > flag in struct nvmet_sq, set and checked under ctrl->lock, instead of
> > percpu_ref_is_dying().
> >
> Yes, your changes fix the original race. However, I don't think we need
> to couple AER processing with the percpu reference state.
>
> I'd suggest adding a flag to struct nvmet_ctrl rather than struct nvmet_sq.
> AERs are submitted only through the admin queue, so adding the flag to
> struct nvmet_sq would unnecessarily introduce AER-specific state into every
> I/O queue. Moreover, all other AER-related state is already maintained in
> struct nvmet_ctrl.
>
> Thanks,
> --Nilay



-- 
Regards,
Soumyadip Saha

