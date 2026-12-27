Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D55606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 27 Dec 2026 19:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DgmZWu5t;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=eLTG6XgC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=; b=DgmZWu5t8oMFI8srK8Xaf9hMNJ
	XcVMFkPbGFSSvRdPUf/H94cHlezrEfs7E8KWRXbF4LVFWuJyLZ+9UoJb4K3uEhYqrUHddQHz/Ux/D
	66yG70MLFzfySwPJJQb9MVnyWF1GlIet4l+rrN0Xwv6alilGeCXdvMkvt+CvR5dBPc6rWZ99oBEXS
	g+GRztMkhKpaAGgQmORGUkyRM4O2PI9mAW/Ed7BqAJGbf4QlYB5KdKofh2het5JinQb6ZEGibhcUh
	v2i6IbVd29LXsx4ucEweHv5AjQ/x2rQxkHWkzoUl33nerXMYw55Fis9OhMhkS23j72MynxwKk7HZ9
	Yrw2HEYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtZl-00000001EiY-1zAN;
	Sun, 27 Dec 2026 19:06:37 +0000
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtZg-00000001EgS-3KVo
	for linux-nvme@lists.infradead.org;
	Sun, 27 Dec 2026 19:06:36 +0000
Received: by mail-qv1-xf29.google.com with SMTP id 6a1803df08f44-91f0274f88cso61455546d6.0
        for <linux-nvme@lists.infradead.org>; Sun, 27 Dec 2026 11:06:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798398391; cv=none;
        d=google.com; s=arc-20260327;
        b=ULyCUk0vHrOl+iR+60x1n/leXEH3j9qsHUmOVtv6RkM/Zc6E7JsrexvUIgTq9o6jql
         yyf5lZJHC4DjHEvz4HrW37PWMlrTcWq5igzFNb68+7tmYxrmWwewM0t7txPKcVj9rnvr
         FQQX0QvWkGt06S4w4ytPPY2KzsbJGp2eXixR0ttRqDyS/fPBRScJNeR5kKdqdErwhbfZ
         /aBlw1i9ciA42QukPV6aH01cc6C9GKKBO91Pj5ObdlkSnjYrqS0r4SvPASUKajUsOAtF
         i1ALZXWcrr9Uyt+fWu/c2Z3ZH8/19PJAkUoV2uQH+am8eRySmKvM88cFOpRt/P6LNuys
         8Dww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
        fh=mgBi2LkFxOh3foU0ZIUma58J2Y3ZAcWs7NZyRP4HnPk=;
        b=SksRwkkvXiE5ycrgy+SyWAlEoM643/XkNegA2JIJHwhmz+on707fF56ZK/IzO3Mhlm
         Ryp70qvjFq3iG9nUzvdqpZYbwCpLdqn3Ph0wtMbUDIIP56UQMURLobx26kIR6v0IYld/
         bYr7i87o0K7lumugLawVbt3ivKe2VEQYshoEJiHv0WMGEPqCRAFGLAz8ROJng1pTGGpU
         UDS9NtupPgMYo1mPzyH/VhPhU51ulNXjvy1AwPwMRxnhnIqixtvnXFc2dOUqw7lOGR+e
         5n6Ty5P46Mz4wiaUSDo7kO4105rLHtPjq3z8qxIKx6KkHq9HHdvpp3Gzgvalyvc1ZaDI
         PQTg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798398391; x=1799003191; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
        b=eLTG6XgC67F2Y0ZS/I/I4CSDW4yikJmJhHf0SEHK/4RoLDubuiOsKHXjp9pAGhxB2L
         CjfsTSX1AxadabE8PwCrMksaGrsTownkQZ3SUwtpZk770wcVOdO1Y3/f1dZCvo4mOP/b
         WS+abkv98/fFWX1HgMebMiZcDBhH5ZzMIjXz4muN7LkPJjuVHgEKmamcWX5F9xEYsJB3
         d5RiU68uwHoM8HMRoL26gq3qiRse334BxIi1KRtqs9nUA4L0YD59WAgtr0B0JH8T9u18
         2+aYsfM5mZ/rMgAaAO96TBFuWkJc3kQq0kVzdmpksiZiyQ1V2M+giM4TK/ErSZtxFv3V
         KlQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398391; x=1799003191;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xhOg8UNWP211rTmN0317jHRGyY+NnrRkmWTpfL0vkqY=;
        b=xcnR4GTZwkiCsqC/kAhBO6OGpCo5t4cFSvcohwuvJpIIkKLWQ8NJTklBegTOLGmeyK
         zBQos3+hpEh3fsRegFBVaWVhu9vN6hwKEB6jFIGzxNdUiFaE5eI92lgYj74OE5rvOMb/
         97hFD16gYP/nPufKAL8roCdFCYSAi27F7F6nJzMSxG0HGg8VjW2GgOlNeJ5rM7N+WTly
         OKUvwYCiZKqmuLK8XdVsYfXS2mIR4b3fv+8kuo6mUNRAZoQb5qXd2fKaJoI3Dt4VuyOm
         jmGhP6uVxOMgTpgcSut6whua5WkIEZ/5STB1n6xCdhH1kjx//FyurXqXZuebnO+I9h90
         JfMQ==
X-Gm-Message-State: AB4q+uHrUTXVu2wqKJLhU1ujfvsK/YR9R2SDevvq0Rs+vo5nckm1kwGB
	4Y15J7tskhRh0dZ/Xo7fWhYZK/Zk4kuN8KmQXotFqXwwqTPwZWbvYtM54sRbEExazU4LtFTnEt3
	4sPsdLJUZ2qXWeFWu44NrM3uCJvMq7xm0Z2nq
X-Gm-Gg: AZFdTZeabJ3nB7KaQtRxdV2GWDErOtGI2gT1qQlqyuJCYUfD1x/dtAN3WRQvN5TPBxx
	K+PxDHF9/NqCmb+Fog54QAIfHIOSbJbSLL1ENG5qCXOBsVW6qMMEy3nTeMxCtZJqPKDXGmUnbIU
	FbTxDkb3IYRKvGXGJnvY2X3TuTUSOeN1PZP6ZUqigxIBO1g/5i+qdLaInN9EZQQnkzDvJjFoPUB
	VomTT85LDFVZ3qn9XoPuNhtFJLLHjVCWQemSYkAqd03NrXMFKAB0Nu3ztSB6bR16EfFnOBpdSOD
	d6Tj/9eUm5YYLf6GFYKvY+0nohSrmVnDZp2HrW8B8+fo0mUrZgA3xPkLhj3IFNuqq9l63FY+gcQ
	xFwUS18X1STTieeKtsEhsgSDt03WGAKGNzmOWNqiRUxuQo2Tl5fbFQd8uBKhTT3xPeNZLaw6yzy
	lAoEIxPuK3Pi/cGMeokYhz8dE71BNm2AlGha8mVwoMuFoxkLEC1T1KoFr08xyoALk8hGED564=
X-Received: by 2002:a05:6214:509d:b0:921:db80:45e1 with SMTP id
 6a1803df08f44-9249fba21dfmr334097666d6.8.1798398391158; Sun, 27 Dec 2026
 11:06:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
In-Reply-To: <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
From: "M. G." <matthias.g104@googlemail.com>
Date: Sun, 27 Dec 2026 20:06:20 +0100
X-Gm-Features: Aa3M54rcCHoywtKmi-Y1yP26vC_0qNp2j08DPvTwXPdcq4uIfTXK9T9j8ONfgH0
Message-ID: <CAEF3JwgvCRkSv9g5T51TYg=01VxRPcN4WgLmQfnyqeuA46J7oQ@mail.gmail.com>
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade G5
 (2646:502a) since 7.4
To: Peter Jung <ptr1337@cachyos.org>
Cc: linux-nvme@lists.infradead.org, Keith Busch <kbusch@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_110632_891662_39E99F18 
X-CRM114-Status: GOOD (  49.44  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

thanks, that helps a lot.

> I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware
> 830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime. All
> fault addresses are page-aligned.

According to reviews the SN8100 uses the same controller as my drive, the
SM2508. Do your faults have flags=0x0000 or flags=0x0050? The reports seem
to fall into two groups:

  flags=0x0000 (page not mapped)
    Kingston FURY Renegade G5   2646:502a   my report
    WD_BLACK SN8100 4TB         15b7:5050   [1]
    UMIS RPJYJ1T24MML1AWY       1cc4:6c14   CachyOS issue 1257
    KIOXIA BG6                  1e0f:001a   [2]

  flags=0x0050 (page mapped, but no read permission)
    Kingston NV2                2646:5017   CachyOS issue 1257
    Intel 670p                  8086:f1aa   CachyOS issue 1257

In the Intel 670p trace you linked, the fault address is the last data
page of the read, so there the drive seems to use the last PRP entry as a
pointer to another list. My faults look more like a read past the end of
the list: only 3 different addresses in 9 faults, none of them mapped.
That is a guess, I have not traced it.

The quirk is reported to stop the faults in both groups (Intel 670p and
UMIS 1cc4:6c14).

> There's also an interesting investigation from an Omarchy user [5], who
> traced all 60 faults on their Intel 670p to PRP lists at offset 0xf00.

This may also explain why my USB test found nothing. They got no faults
with only 4 reads at a time, because offset 0xf00 was never used. My data
check had only 8 reads at a time. The fio runs had 16, but only 4500
reads per drive and block size. So my 0 faults without the quirk say
little.

> Given the growing number of affected controllers across different
> vendors, I'm wondering whether it would make sense to default to
> 512-byte alignment for the small DMA pool instead of continuing to add
> individual PCI IDs.

I can't judge the performance side. It would cover 2646:502a as well,
which is not in the mainline or CachyOS table yet. I still have not shown
that the alignment helps on this drive. Has anyone tried it on the SN8100?

I can repeat the read-only test from the USB stick with many more parallel
reads, with and without the quirk, or with a patch.

As before, I used an AI assistant (Claude) to compare the reports and write
this mail.

[1] https://github.com/omacom/omarchy/issues/24182#issuecomment-8073211582
[2] https://github.com/omacom/omarchy/issues/24182#issuecomment-8116459380

Thanks,
Matthias

On Sun, 27 Dec 2026 at 14:53, Peter Jung <ptr1337@cachyos.org> wrote:
>
> Hi Matthias,
>
> We're seeing quite a few reports of this on CachyOS since 7.4.0 as well.
>
> So far, we've received reports for the following drives:
> - Kingston NV2 (2646:5017) [1]
> - Kingston NV3 (2646:5028) [2]
> - UMIS RPJYJ1T24MML1AWY (1cc4:6c14) [3]
> - Intel 670p (8086:f1aa) [4]
> I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware
> 830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime. All
> fault addresses are page-aligned.
>
> We've already added the alignment quirk downstream for these four
> drives, with positive feedback from affected users.
>
> There's also an interesting investigation from an Omarchy user [5], who
> traced all 60 faults on their Intel 670p to PRP lists at offset 0xf00.
> With the alignment quirk enabled, they observed zero faults across
> roughly 243,000 reads.
>
> Given the growing number of affected controllers across different
> vendors, I'm wondering whether it would make sense to default to
> 512-byte alignment for the small DMA pool instead of continuing to add
> individual PCI IDs.
>
> Are there any performance concerns with doing so, apart from the
> increased memory usage?
>
> [1]
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598070
> [2]
> https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493302
> [3]
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8078315322
> [4]
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
> [5] https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
>
> Regards,
> Peter
>
> On 27.12.26 11:31, M. G. wrote:
> > Hi,
> >
> > since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi IO_PAGE_FAULT
> > events. 7.3.9 and 7.3.11 on the same machine do not. It looks like the
> > problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
> > drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry in
> > nvme_id_table, neither in 7.4 nor in current mainline.
> >
> > Drives (two, same PCI ID and firmware):
> >
> >    04:00.0 Non-Volatile memory controller [0108]: Kingston Technology
> >      Company, Inc. FURY Renegade G5 NVMe SSD [SM2508] [2646:502a] (rev 03)
> >      KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, root filesystem (ext4)
> >    0c:00.0 same controller, [2646:502a] (rev 03)
> >      KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, data drive (ext4)
> >
> > Results:
> >
> >    7.4.0    9 faults in one boot of 3 hours, all on 04:00.0, normal
> >             desktop use, no stress test
> >    7.3.9    0 faults on 8 boots (Dec 21 to Dec 26)
> >    7.3.11   0 faults, but less than an hour of uptime so far
> >
> > All faults of the 7.4.0 boot:
> >
> > [   83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xffc0c000 flags=0x0000]
> > [   85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xffc0c000 flags=0x0000]
> > [  991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xf74c0000 flags=0x0000]
> > [ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xff99d000 flags=0x0000]
> > [ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> > domain=0x0014 address=0xf74c0000 flags=0x0000]
> >
> > Every address is the start of a page, which would fit a read past the end
> > of a PRP list in the last block of a dmapool page. max_sectors_kb is 256
> > on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests described in
> > the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the max_hw_sectors
> > clamp).
> >
> > I could not reproduce the faults with a synthetic read test. I booted
> > 7.4.0 from a USB stick, once without and once with
> > nvme.quirks=2646:502a:dmapool_align_512, both drives unmounted and set
> > read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=0 on both boots.
> > Results per boot, both drives added up:
> >
> >                                        without quirk    with quirk
> >    fio randread 128k, 3 runs/drive     0 faults         0 faults
> >    fio randread 132k, 3 runs/drive     0 faults         0 faults
> >    O_DIRECT reads of 32 pages          582646, 0 wrong  581431, 0 wrong
> >    O_DIRECT reads of 33 pages          584199, 0 wrong  582676, 0 wrong
> >    O_DIRECT reads of 34 pages          582669, 0 wrong  583038, 0 wrong
> >    faults during the O_DIRECT reads    0                0
> >
> > fio was --rw=randread --direct=1 --ioengine=io_uring --iodepth=16
> > --number_ios=1500 --iomem_align=4k --blockalign=4k. The O_DIRECT test
> > runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
> > compares each read with the same range read in 8 page pieces.
> >
> > So this drive does not seem to have the 33 page read corruption of the
> > Micron 2200. An access past the end of the PRP list, as on the UMIS
> > AM6B0, would still fit: it only faults if the block is the last one in
> > its dmapool page and the next page is not mapped, and my short test may
> > not have hit that case.
> >
> > What I do not know:
> >
> >    - Whether the quirk fixes it. The test shows no difference, because
> >      there were no faults without the quirk either.
> >    - What triggers the faults. The test only did reads, each run was about
> >      3 minutes, and the faults in normal use were minutes apart.
> >    - I have not bisected.
> >
> > I saw no I/O errors, controller resets or ext4 errors in the log.
> >
> > I went back to 7.3 because this is my system drive.
> >
> > System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen 9
> > 9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
> > (translated, lazy).
> >
> > Similar reports for other Kingston drives (2646:5028 and 2646:5017):
> >    https://github.com/CachyOS/linux-cachyos/issues/1263
> >    https://github.com/CachyOS/linux-cachyos/issues/1257
> >
> > Does this look like the same problem, and should 2646:502a get the quirk
> > as well? If there is a better way to trigger it, I can run another
> > read-only test from the USB stick.
> >
> > I used an AI assistant (Claude) to collect the data and write this mail.
> > The log lines and numbers are from my machine.
> >
> > #regzbot introduced: v7.3..v7.4
> >
> > Thanks,
> > Matthias
> >
>

