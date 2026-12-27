Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C03F606A31A
	for <linux-nvme@archiver.kernel.org>; Sun, 27 Dec 2026 13:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sEs1Wl1Z;
	dkim=pass (2048-bit key) header.d=cachyos.org header.i=@cachyos.org header.a=rsa-sha256 header.s=dkim header.b=GzGVXdmM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hfEp9iR+5IXnrToeX+VYHV/zmyPFS7XRDrr8aVhoUGs=; b=sEs1Wl1Z6hns7d
	hGUzGx1hGhgBLB+gpQGBP4Y4GDyOJkB6uu2s6r8RnAmNTpAg0uAXWsJNqOqIYvE1tsurrK0jXg6pE
	siNwzqo84yugUC5NoqeInFxd2MJcq4xyEpEFPSJenNmRLvtqx1vQ7CigGal1Brehqyp2Eb3s6Pzsw
	Fgls3Z1OJXArx5Iq/9fA/4Ak6m2WzdLOBprq8QXzY2McS0Ut8eJF+hAhGJbiljSrYI6yxuUwwqjkO
	90B1mGOR9xdZHyIGvMUMRzu23gRF76rlPAw57S/Yia70gCFOGICWAogMRQ3g6RffUxp05vOrs1JKk
	wQvnP2ew7GQhu1DUGhvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhohA-00000000gx2-0nbe;
	Sun, 27 Dec 2026 13:53:56 +0000
Received: from mail.ptr1337.dev ([202.61.224.105])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoh6-00000000gwY-2Auq
	for linux-nvme@lists.infradead.org;
	Sun, 27 Dec 2026 13:53:54 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C33EA2815C0;
	Sun, 27 Dec 2026 14:53:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cachyos.org; s=dkim;
	t=1798379624; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=hfEp9iR+5IXnrToeX+VYHV/zmyPFS7XRDrr8aVhoUGs=;
	b=GzGVXdmM9o0larEHWUCx+bity0951NEMi/XygUSWKu1pv6HuaN58oOT6mK1IkSJPTKk2g7
	+eOis3LGddU2PkyM9odwAVjuB+1Ww4NDT9PckQsLGgmjyR09w6dK3ajT9jbNiSpl8s8P7q
	P6RXG0QgbpsgKQMDtAfiaxoTxTzcUUcN+I319Di8Q6G688AmdL0qgBclrOipKhfCdILH7f
	OqCwP3i73zzNSf3DsXrkbaPA4Dljiwm/nW8zgCZDdRDv1a/vG5DGyEWdtMfLNjdAr/et7+
	gjQNsJNgtqb6HfjnRV8HhfZ943XHMeBcS1CUV7HCukvJuPM8I+khB6Iq65GfZg==
Message-ID: <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
Date: Sun, 27 Dec 2026 14:53:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade G5
 (2646:502a) since 7.4
To: "M. G." <matthias.g104@googlemail.com>, linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>,
 regressions@lists.linux.dev
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
Content-Language: en-US
From: Peter Jung <ptr1337@cachyos.org>
Organization: CachyOS
In-Reply-To: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_055352_925975_F832DC29 
X-CRM114-Status: GOOD (  32.86  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matthias,

We're seeing quite a few reports of this on CachyOS since 7.4.0 as well.

So far, we've received reports for the following drives:
- Kingston NV2 (2646:5017) [1]
- Kingston NV3 (2646:5028) [2]
- UMIS RPJYJ1T24MML1AWY (1cc4:6c14) [3]
- Intel 670p (8086:f1aa) [4]
I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware 
830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime. All 
fault addresses are page-aligned.

We've already added the alignment quirk downstream for these four 
drives, with positive feedback from affected users.

There's also an interesting investigation from an Omarchy user [5], who 
traced all 60 faults on their Intel 670p to PRP lists at offset 0xf00. 
With the alignment quirk enabled, they observed zero faults across 
roughly 243,000 reads.

Given the growing number of affected controllers across different 
vendors, I'm wondering whether it would make sense to default to 
512-byte alignment for the small DMA pool instead of continuing to add 
individual PCI IDs.

Are there any performance concerns with doing so, apart from the 
increased memory usage?

[1] 
https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598070
[2] 
https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493302
[3] 
https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8078315322
[4] 
https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114913
[5] https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910

Regards,
Peter

On 27.12.26 11:31, M. G. wrote:
> Hi,
> 
> since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi IO_PAGE_FAULT
> events. 7.3.9 and 7.3.11 on the same machine do not. It looks like the
> problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
> drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry in
> nvme_id_table, neither in 7.4 nor in current mainline.
> 
> Drives (two, same PCI ID and firmware):
> 
>    04:00.0 Non-Volatile memory controller [0108]: Kingston Technology
>      Company, Inc. FURY Renegade G5 NVMe SSD [SM2508] [2646:502a] (rev 03)
>      KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, root filesystem (ext4)
>    0c:00.0 same controller, [2646:502a] (rev 03)
>      KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, data drive (ext4)
> 
> Results:
> 
>    7.4.0    9 faults in one boot of 3 hours, all on 04:00.0, normal
>             desktop use, no stress test
>    7.3.9    0 faults on 8 boots (Dec 21 to Dec 26)
>    7.3.11   0 faults, but less than an hour of uptime so far
> 
> All faults of the 7.4.0 boot:
> 
> [   83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xffc0c000 flags=0x0000]
> [   85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xffc0c000 flags=0x0000]
> [  991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xff99d000 flags=0x0000]
> [ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xf74c0000 flags=0x0000]
> [ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xff99d000 flags=0x0000]
> [ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xff99d000 flags=0x0000]
> [ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xff99d000 flags=0x0000]
> [ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xff99d000 flags=0x0000]
> [ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
> domain=0x0014 address=0xf74c0000 flags=0x0000]
> 
> Every address is the start of a page, which would fit a read past the end
> of a PRP list in the last block of a dmapool page. max_sectors_kb is 256
> on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests described in
> the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the max_hw_sectors
> clamp).
> 
> I could not reproduce the faults with a synthetic read test. I booted
> 7.4.0 from a USB stick, once without and once with
> nvme.quirks=2646:502a:dmapool_align_512, both drives unmounted and set
> read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=0 on both boots.
> Results per boot, both drives added up:
> 
>                                        without quirk    with quirk
>    fio randread 128k, 3 runs/drive     0 faults         0 faults
>    fio randread 132k, 3 runs/drive     0 faults         0 faults
>    O_DIRECT reads of 32 pages          582646, 0 wrong  581431, 0 wrong
>    O_DIRECT reads of 33 pages          584199, 0 wrong  582676, 0 wrong
>    O_DIRECT reads of 34 pages          582669, 0 wrong  583038, 0 wrong
>    faults during the O_DIRECT reads    0                0
> 
> fio was --rw=randread --direct=1 --ioengine=io_uring --iodepth=16
> --number_ios=1500 --iomem_align=4k --blockalign=4k. The O_DIRECT test
> runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
> compares each read with the same range read in 8 page pieces.
> 
> So this drive does not seem to have the 33 page read corruption of the
> Micron 2200. An access past the end of the PRP list, as on the UMIS
> AM6B0, would still fit: it only faults if the block is the last one in
> its dmapool page and the next page is not mapped, and my short test may
> not have hit that case.
> 
> What I do not know:
> 
>    - Whether the quirk fixes it. The test shows no difference, because
>      there were no faults without the quirk either.
>    - What triggers the faults. The test only did reads, each run was about
>      3 minutes, and the faults in normal use were minutes apart.
>    - I have not bisected.
> 
> I saw no I/O errors, controller resets or ext4 errors in the log.
> 
> I went back to 7.3 because this is my system drive.
> 
> System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen 9
> 9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
> (translated, lazy).
> 
> Similar reports for other Kingston drives (2646:5028 and 2646:5017):
>    https://github.com/CachyOS/linux-cachyos/issues/1263
>    https://github.com/CachyOS/linux-cachyos/issues/1257
> 
> Does this look like the same problem, and should 2646:502a get the quirk
> as well? If there is a better way to trigger it, I can run another
> read-only test from the USB stick.
> 
> I used an AI assistant (Claude) to collect the data and write this mail.
> The log lines and numbers are from my machine.
> 
> #regzbot introduced: v7.3..v7.4
> 
> Thanks,
> Matthias
> 


