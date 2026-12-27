Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AC9606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 27 Dec 2026 10:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFFrYhbs;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=dWHJ5nRy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=; b=LFFrYhbsKMsVKKkGAU7E8QBucj
	vcI5KWqzm6Ty02vWUvoxrlh4z1cMuLYsTcI3VMaQbnc1mNBDPUg3QomQvZxQYPKzHzPjGja81nEPx
	Xq4t5/v9G7naHGdXqn7hjX7DaRIFJkUjdBWz8bQ3FZL5isgbVJ2cfZQWNljm2OuPrxpYAqwcIwWXt
	0QznUoLLwbPDhK3C6WHDVxm+4gWqz4nskm6T7PxVNk6WRr5O5Mvtd1FGmLo9VKmVCHA7kvpu1vifo
	qez+A2ZXHRir0XT0QcKE9Dl+1KbwMtKleGE1ma3sQRZJV/uYpA/1AzPUB3FrHUcMYNxTYOtKt/8CN
	eqp2+rAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhlXW-00000000ayF-2tTu;
	Sun, 27 Dec 2026 10:31:46 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhlXN-00000000axu-2eCI
	for linux-nvme@lists.infradead.org;
	Sun, 27 Dec 2026 10:31:40 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-96409406075so7105285a.3
        for <linux-nvme@lists.infradead.org>; Sun, 27 Dec 2026 02:31:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798367496; cv=none;
        d=google.com; s=arc-20260327;
        b=XQwSQdVujxB+Bptx0IAIcgz65TPhQDMKMMeiFpi/SnddDSDXXlcf69t3xbWIixTB8b
         RhDAelrmMfp5kKOkBsbGSte4At2qUICPhxC8O+ONBF7ze8UTmmTEsMWbVDfEd50GJOXY
         ldGqkILWatiE/E70g0FG3Yp73Jhqk8NQNYLMjFvEAiJmafwYoF/591m9OTydVUIqofkU
         qtPb/1ziU91h6Sz+ZEai7c+CvV/IL6YeX4Z8Vx206/PFHP3+PZ9z9vsfRTW+JlJYfExY
         UDdORXymQ5L+QadYT+MjarxwZybrxqhhvp71e35+tfHD5hin6VM7RHd3hxBL0KFG5Wnv
         owPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
        fh=vT1QrfBXSB7O+1fjUOs7Z7g8KCpm76qew9Xduw+V84I=;
        b=G2sdjdwutQ0K9AmEGj1SxZ/fcsGIMs8CvEw5ERDgBJUlLlQpH6Xw+180iQA7KCTqfA
         K2U/WLWtKqx+Wqvr34OgToxzWJBUnB96ZUChuufWfav87/JcPapI3SQEjHxv+VX6i3g1
         Z02tNZl7h2rtCbXAAZwg6HktNyojbVNtklPDn/7zdYk30f7urOCudwRGWZ7BuDrb/+TI
         vF9AysT33jnSEzo5tBn3W90uXdWQOM1FUNdYcfDdjYWcvcpwq0z+WWy1icX+f3Pc2cRG
         8Rs59Erx8HcWRNy4N3mzLPmfuR8TWv7pWEqrO0NAYrDwxAIKfP0gdIyJSQtUriSUI8N6
         3bzg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798367496; x=1798972296; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
        b=dWHJ5nRymlr76r2YLrGqqdHgyGctuDAZaC5L7fcQmI/z/PcXqFc0EpKsyOMuwxlg47
         OlMXjBMiztEWlfE0kyE6b2joWygQt3QmBpP59CggNBLn/nHYllW7xLDNDODgYdRDFWG5
         1IWazSX6fmyjmkTnhu+T7pS58fRxZumdXjQGP+updGyUwa8mF2Gu1dLIifS60zePtjpr
         vdRkM8MHpbbkubPM/ewYdoWn6E+q/DmaV6JaD10pAWUOsNYMTgY3315xp7LqQ/mMONV8
         h48eHMnQoUcK7NzJ6RHOXZlc8lzL6e5NadrqH8f7y3Y/EIfHaN65KeOI9ufXceaEe5CO
         m4DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367496; x=1798972296;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TACaWXa7RVr/nSQT0n9vZD8+Qbt+gLbtV2NabeHNEtQ=;
        b=FqfC2uiWMpNivVTle50XvyVKZx76M3QKQyIINP02HLpULDeJVxgg1BrT88Z5kAgQET
         MLpYxK/gendY4PKbo0i7aBi/mawnkBMso7lFVM63oN6kV0vB+s7xev1WxDZdPikB8N2f
         kg9ien7qLw6qOp3XOJ/n3d/ORG5f2Ak7L1+LjlX1Iv2+4gZT8XQPNBJaYTPcEzxh24lT
         roQtmNQ5I/o/Ibkrs8vaq19KdWPU8EMPbDWwjXdlxQ+JWBdVs/Xh3QJXlQNUhn3W5+BZ
         2OJ/28wZZTqfpaQ7ejdiQayKIUQGM/VHKQEB+vUUo2lDBnpgA6DexLQjrsYypdz0BfyP
         IK+Q==
X-Gm-Message-State: AB4q+uGvEDzfO7eB6BailwwJweaQGrvAoJtRlu9a+UTa2MhMoUWOPtEz
	TEt7vxdaUWvN9C2E2/tPqZSHDtUTwfLz8chjJ4fjomUlh0aVKvTI+mx0jpuVTRBKtVS5PxqbPTB
	gK4JCCUIfPaq8e4k/WSG3/iI9IJJwsYBbFDYx
X-Gm-Gg: AZFdTZc5brX21RlkdgSv8Qt0rTRTdwKSksfJvq7P0VCvDK82sI6bGCfKmb6WWZRm8G+
	XHZQ/2NC3TsEVNEG14wL/h1V2+r6RCtd7oewckVJdqigfz2GBQHXsxIaLoyH96SCaXdjzZKkgjA
	96PJm3mWjwwn98J6y+TZ9791UhquSaUelw3vt+eLXEHxlQB43d2lN2C7lVTL6BMyqpu6SRcUfvV
	ebYVe3gbIKy5w74AIIOIbN6sETYK2Lm5UptUzdwTtDCN+1qavMom7YxQiyR8yb0rr8stIgRmvVm
	ocLDu2ryX40rXLtJ1opM6K3fC8oF3XEqBzESpr9j5OaPgrbmJF6FKByc5R/eBvbrqS4bY2Y27bX
	3yYguN5BpkHn7QJ8S+iS9/l2P1kLswB907oMKpU+0ZkeQXkDga0T1NwIX3dinEYp20t7gL4an52
	+OocoK4QrjxxvkQQ==
X-Received: by 2002:a05:620a:454f:b0:953:e4a9:e36f with SMTP id
 af79cd13be357-9562a7bdde5mr3111719385a.22.1798367496000; Sun, 27 Dec 2026
 02:31:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "M. G." <matthias.g104@googlemail.com>
Date: Sun, 27 Dec 2026 11:31:23 +0100
X-Gm-Features: Aa3M54r7vIkXmloKzEEuukDL7PO4qf5JbdE98ouIE7Zj8rc6AHodhTqKHSTjqb8
Message-ID: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
Subject: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade G5
 (2646:502a) since 7.4
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_023137_709360_B2B9D568 
X-CRM114-Status: GOOD (  17.05  )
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

Hi,

since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi IO_PAGE_FAULT
events. 7.3.9 and 7.3.11 on the same machine do not. It looks like the
problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry in
nvme_id_table, neither in 7.4 nor in current mainline.

Drives (two, same PCI ID and firmware):

  04:00.0 Non-Volatile memory controller [0108]: Kingston Technology
    Company, Inc. FURY Renegade G5 NVMe SSD [SM2508] [2646:502a] (rev 03)
    KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, root filesystem (ext4)
  0c:00.0 same controller, [2646:502a] (rev 03)
    KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, data drive (ext4)

Results:

  7.4.0    9 faults in one boot of 3 hours, all on 04:00.0, normal
           desktop use, no stress test
  7.3.9    0 faults on 8 boots (Dec 21 to Dec 26)
  7.3.11   0 faults, but less than an hour of uptime so far

All faults of the 7.4.0 boot:

[   83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xffc0c000 flags=0x0000]
[   85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xffc0c000 flags=0x0000]
[  991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xf74c0000 flags=0x0000]
[ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xff99d000 flags=0x0000]
[ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
domain=0x0014 address=0xf74c0000 flags=0x0000]

Every address is the start of a page, which would fit a read past the end
of a PRP list in the last block of a dmapool page. max_sectors_kb is 256
on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests described in
the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the max_hw_sectors
clamp).

I could not reproduce the faults with a synthetic read test. I booted
7.4.0 from a USB stick, once without and once with
nvme.quirks=2646:502a:dmapool_align_512, both drives unmounted and set
read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=0 on both boots.
Results per boot, both drives added up:

                                      without quirk    with quirk
  fio randread 128k, 3 runs/drive     0 faults         0 faults
  fio randread 132k, 3 runs/drive     0 faults         0 faults
  O_DIRECT reads of 32 pages          582646, 0 wrong  581431, 0 wrong
  O_DIRECT reads of 33 pages          584199, 0 wrong  582676, 0 wrong
  O_DIRECT reads of 34 pages          582669, 0 wrong  583038, 0 wrong
  faults during the O_DIRECT reads    0                0

fio was --rw=randread --direct=1 --ioengine=io_uring --iodepth=16
--number_ios=1500 --iomem_align=4k --blockalign=4k. The O_DIRECT test
runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
compares each read with the same range read in 8 page pieces.

So this drive does not seem to have the 33 page read corruption of the
Micron 2200. An access past the end of the PRP list, as on the UMIS
AM6B0, would still fit: it only faults if the block is the last one in
its dmapool page and the next page is not mapped, and my short test may
not have hit that case.

What I do not know:

  - Whether the quirk fixes it. The test shows no difference, because
    there were no faults without the quirk either.
  - What triggers the faults. The test only did reads, each run was about
    3 minutes, and the faults in normal use were minutes apart.
  - I have not bisected.

I saw no I/O errors, controller resets or ext4 errors in the log.

I went back to 7.3 because this is my system drive.

System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen 9
9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
(translated, lazy).

Similar reports for other Kingston drives (2646:5028 and 2646:5017):
  https://github.com/CachyOS/linux-cachyos/issues/1263
  https://github.com/CachyOS/linux-cachyos/issues/1257

Does this look like the same problem, and should 2646:502a get the quirk
as well? If there is a better way to trigger it, I can run another
read-only test from the USB stick.

I used an AI assistant (Claude) to collect the data and write this mail.
The log lines and numbers are from my machine.

#regzbot introduced: v7.3..v7.4

Thanks,
Matthias

