Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFEB606A31F
	for <linux-nvme@archiver.kernel.org>; Sun, 27 Dec 2026 21:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xt3K7h7L;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mp+zv+jR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Cc:To:From:Subject:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fcppmVVASR9flUY+EYagm3IYuO7VoNQ0k0l/K6DSlWM=; b=xt3K7h7Lx4TYvV
	AwILoXKxARrs0Wckw5NZTF+Tozyn42j7qq5a1JTCuQk8icFeB7PcVGLqL69ZG20SbOBbcOQEYAQwq
	bBhOwsiQwUuFA7V1HUFiaXevpoeuqd/S6zTG+zlKuSEDAeunsKg27QP37jNKHrE4vNFDQYCH7i/et
	6AGWtdfaClpjbgqfD5xqG1EMu2FtJu7FsLFjMgiZsQobCnB19OMxRdYnQM4rLtDFUNYw2KP30Xp0c
	i/5TDJbhxmzwEUmtY8lo5UUWXvpFxyuEeI6dodTFW6/6SRbz7iGc8c5RfW/ddYeV5JJP9J3B9ru/M
	2HcJfIIMT6jxNHLq5sVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvMW-00000001IfX-2WnF;
	Sun, 27 Dec 2026 21:01:04 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhvMS-00000001Iej-37GM
	for linux-nvme@lists.infradead.org;
	Sun, 27 Dec 2026 21:01:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798405257;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fcppmVVASR9flUY+EYagm3IYuO7VoNQ0k0l/K6DSlWM=;
	b=Mp+zv+jRlxhe4E7uChhb5wsvCG8kP7r9TLMhvTkPCjjOqyVWcucP/li3Fzht1tDldQjAG/
	F/3UVxk47SYRP9RCBhzt7kERFLJ+K1QKyXmFY+w9n1a9mZvWtO70G55QCU2uTLFJZBZojE
	UavL/42FDG6a0m1Vm/tzpEkwQv7JigE=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-ns585On6P3GFqVxyPsQM-w-1; Sun, 27 Dec 2026 21:00:55 +0000
X-MC-Unique: ns585On6P3GFqVxyPsQM-w-1
X-Mimecast-MFC-AGG-ID: ns585On6P3GFqVxyPsQM-w_1798405254
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602505b32aso34087931cf.3
        for <linux-nvme@lists.infradead.org>; Sun, 27 Dec 2026 13:00:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405254; x=1799010054;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcppmVVASR9flUY+EYagm3IYuO7VoNQ0k0l/K6DSlWM=;
        b=mjM/Zk1J+snsDAs6BKSO3TFL0Oe8g24d3UdYZ+5IpQ//3k2jlQrpmrC8Sgw9n/xDMo
         W2+NeyWc/vMK6Cgvjo9pMKHWF0dKpeezd0dV2UcaQ4fGio7LohHlS2HP/GwhuuFij0/l
         EZgXiddNO6ZkL8Xd8rchV3rqok33AJvvClMU5+NYCdTLa+miGqmb9Hun0fqlefpB1jua
         5jCy1NQYcKy5ExFZDIG3WJiI9F+Lnr67FUbdL7EUpovyPozYsNMKcTLeP1BPygkzhzAO
         mimeN4YYcFyX6kRa11/lFRfpm80fLi554V60eaipuXetsrppDjA4fbFk9v051kMh/O0j
         XAQQ==
X-Forwarded-Encrypted: i=1; AL+hErGY54vKQga/hjUxZINAZVaYUtPImshZmwiriMnXC6W7nsxfXhXXHu+W7oq6+1yYnDffHA+z5lqWtHSL@lists.infradead.org
X-Gm-Message-State: AB4q+uERyHyzXlromu9HaGlxTt8rUKvjbx1XeYL04ksvqchrlXFPz9bh
	d05EsJW16DlOLZkV61rJ8ED1RLLpQnQiNepjsIQvqP1XfS4kCp4N5OckAAcaZUbciEBadCgYKlX
	PeWLgiDsPnN61WuDhM7yHE5wvfUlpmYb+tzlFc/C+xMRI4D/ByPQCMGlZpBmhIRiKX1fjAsMJoF
	lQ
X-Gm-Gg: AZFdTZc6krT13xFzOAG1mNr0AAr8FoiMPGLZLQ0XJNqBK7t7ihJlfyS1S8QKxwmuz23
	af4el4/aBG7HpSUXwctwhVVCHCytXq4HpEkaU4OgfMVr12m2q/NQ28co29H9Bb5SPZxb/0lBA+t
	rj26x0lC6eb784qJmilpPzu4ZP9ACaVMKVNzYR6FOi+4ce9DnEUWwbesqoBWSzSoLhGCuW4lwLw
	HNY0PwZlyQbapkKW1JKAcRZB223iXe5CL2zBQad8ggxZ9FXPVYloH26y8+eYjOfIFrtLI//7saU
	8HK4Z2X7WCa9TDNoUhmsVBtP4mFJvgqrxysEMEBwjeHwRRz0kQCOUkOFaS4sgHlH1BJmAInfEbG
	QdmEpFd9xgUVAmmCq2MYtf/kkK/hOiiYlXTkDziLpwNytWZQvuUEwgWdcvnEtGWLow1FIaBRf6K
	Ruy0ZMzheHmvrWu+DLgMauTB8C//Nc8LQfS/V57mr2l2yPoufpMqXXJquojOaeFbgerB7cQMQ/p
	A==
X-Received: by 2002:a05:622a:34d:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-5608f4a1b0bmr315262741cf.71.1798405253890;
        Sun, 27 Dec 2026 13:00:53 -0800 (PST)
X-Received: by 2002:a05:622a:34d:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-5608f4a1b0bmr315261941cf.71.1798405253276;
        Sun, 27 Dec 2026 13:00:53 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm215899936d6.27.2026.12.27.13.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:00:51 -0800 (PST)
Message-ID: <7454e09cdd94b71d6ea4e6186ac97e82a829c980.camel@redhat.com>
Subject: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY Renegade
 G5 (2646:502a) since 7.4
From: Laurence Oberman <loberman@redhat.com>
To: Peter Jung <ptr1337@cachyos.org>, "M. G."
 <matthias.g104@googlemail.com>, 	linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	regressions@lists.linux.dev
Date: Sun, 27 Dec 2026 16:00:50 -0500
In-Reply-To: <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
References: <CAEF3JwhDPySQxRozqwHBB1DiAXzn6ULMpFrPBZzfP7DiTUs--w@mail.gmail.com>
			 <12b37283-4300-43d1-86de-16431369d010@cachyos.org>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EQZoW1NPV-gLHZTh-OGrwHZTEVr94o7-EzbLrQVdGbw_1798405254
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_130100_991654_07A8FB7F 
X-CRM114-Status: GOOD (  53.71  )
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-27 at 14:53 +0100, Peter Jung wrote:
> Hi Matthias,
>=20
> We're seeing quite a few reports of this on CachyOS since 7.4.0 as
> well.
>=20
> So far, we've received reports for the following drives:
> - Kingston NV2 (2646:5017) [1]
> - Kingston NV3 (2646:5028) [2]
> - UMIS RPJYJ1T24MML1AWY (1cc4:6c14) [3]
> - Intel 670p (8086:f1aa) [4]
> I'm also seeing this on my WD_BLACK SN8100 2TB (15b7:5050, firmware=20
> 830ZRR0A), with 66 IO_PAGE_FAULT events in about 23 hours of uptime.
> All=20
> fault addresses are page-aligned.
>=20
> We've already added the alignment quirk downstream for these four=20
> drives, with positive feedback from affected users.
>=20
> There's also an interesting investigation from an Omarchy user [5],
> who=20
> traced all 60 faults on their Intel 670p to PRP lists at offset
> 0xf00.=20
> With the alignment quirk enabled, they observed zero faults across=20
> roughly 243,000 reads.
>=20
> Given the growing number of affected controllers across different=20
> vendors, I'm wondering whether it would make sense to default to=20
> 512-byte alignment for the small DMA pool instead of continuing to
> add=20
> individual PCI IDs.
>=20
> Are there any performance concerns with doing so, apart from the=20
> increased memory usage?
>=20
> [1]=20
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8059598=
070
> [2]=20
> https://github.com/CachyOS/linux-cachyos/issues/1263#issuecomment-8049493=
302
> [3]=20
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8078315=
322
> [4]=20
> https://github.com/CachyOS/linux-cachyos/issues/1257#issuecomment-8081114=
913
> [5]
> https://github.com/omacom/omarchy/issues/24182#issuecomment-7977169910
>=20
> Regards,
> Peter
>=20
> On 27.12.26 11:31, M. G. wrote:
> > Hi,
> >=20
> > since Linux 7.4.0 my Kingston FURY Renegade G5 logs AMD-Vi
> > IO_PAGE_FAULT
> > events. 7.3.9 and 7.3.11 on the same machine do not. It looks like
> > the
> > problem that NVME_QUIRK_DMAPOOL_ALIGN_512 already handles for other
> > drives (e.g. Micron 2200, UMIS AM6B0). 2646:502a has no such entry
> > in
> > nvme_id_table, neither in 7.4 nor in current mainline.
> >=20
> > Drives (two, same PCI ID and firmware):
> >=20
> > =C2=A0=C2=A0 04:00.0 Non-Volatile memory controller [0108]: Kingston
> > Technology
> > =C2=A0=C2=A0=C2=A0=C2=A0 Company, Inc. FURY Renegade G5 NVMe SSD [SM250=
8] [2646:502a]
> > (rev 03)
> > =C2=A0=C2=A0=C2=A0=C2=A0 KINGSTON SFYR2S1T0, 1 TB, firmware SGW00110, r=
oot filesystem
> > (ext4)
> > =C2=A0=C2=A0 0c:00.0 same controller, [2646:502a] (rev 03)
> > =C2=A0=C2=A0=C2=A0=C2=A0 KINGSTON SFYR2S2T0, 2 TB, firmware SGW00110, d=
ata drive (ext4)
> >=20
> > Results:
> >=20
> > =C2=A0=C2=A0 7.4.0=C2=A0=C2=A0=C2=A0 9 faults in one boot of 3 hours, a=
ll on 04:00.0, normal
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 desk=
top use, no stress test
> > =C2=A0=C2=A0 7.3.9=C2=A0=C2=A0=C2=A0 0 faults on 8 boots (Dec 21 to Dec=
 26)
> > =C2=A0=C2=A0 7.3.11=C2=A0=C2=A0 0 faults, but less than an hour of upti=
me so far
> >=20
> > All faults of the 7.4.0 boot:
> >=20
> > [=C2=A0=C2=A0 83.621013] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xffc0c000 flags=3D0x0000]
> > [=C2=A0=C2=A0 85.598025] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xffc0c000 flags=3D0x0000]
> > [=C2=A0 991.113034] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xff99d000 flags=3D0x0000]
> > [ 1746.010067] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xf74c0000 flags=3D0x0000]
> > [ 2723.930043] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xff99d000 flags=3D0x0000]
> > [ 2985.051043] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xff99d000 flags=3D0x0000]
> > [ 3280.084013] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xff99d000 flags=3D0x0000]
> > [ 4505.691010] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xff99d000 flags=3D0x0000]
> > [ 5678.170042] nvme 0000:04:00.0: AMD-Vi: Event logged
> > [IO_PAGE_FAULT
> > domain=3D0x0014 address=3D0xf74c0000 flags=3D0x0000]
> >=20
> > Every address is the start of a page, which would fit a read past
> > the end
> > of a PRP list in the last block of a dmapool page. max_sectors_kb
> > is 256
> > on 7.4.0 and 128 on 7.3.11, so 7.4 allows the larger requests
> > described in
> > the UMIS AM6B0 commit (2e8e30b3cf9f, the revert of the
> > max_hw_sectors
> > clamp).
> >=20
> > I could not reproduce the faults with a synthetic read test. I
> > booted
> > 7.4.0 from a USB stick, once without and once with
> > nvme.quirks=3D2646:502a:dmapool_align_512, both drives unmounted and
> > set
> > read-only, max_sectors_kb 256, sysctl.vm.mem_profiling=3D0 on both
> > boots.
> > Results per boot, both drives added up:
> >=20
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 without quirk=C2=A0=C2=A0=C2=A0 with quirk
> > =C2=A0=C2=A0 fio randread 128k, 3 runs/drive=C2=A0=C2=A0=C2=A0=C2=A0 0 =
faults=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0 faults
> > =C2=A0=C2=A0 fio randread 132k, 3 runs/drive=C2=A0=C2=A0=C2=A0=C2=A0 0 =
faults=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0 faults
> > =C2=A0=C2=A0 O_DIRECT reads of 32 pages=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 582646, 0 wrong=C2=A0 581431, 0
> > wrong
> > =C2=A0=C2=A0 O_DIRECT reads of 33 pages=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 584199, 0 wrong=C2=A0 582676, 0
> > wrong
> > =C2=A0=C2=A0 O_DIRECT reads of 34 pages=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 582669, 0 wrong=C2=A0 583038, 0
> > wrong
> > =C2=A0=C2=A0 faults during the O_DIRECT reads=C2=A0=C2=A0=C2=A0 0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 0
> >=20
> > fio was --rw=3Drandread --direct=3D1 --ioengine=3Dio_uring --iodepth=3D=
16
> > --number_ios=3D1500 --iomem_align=3D4k --blockalign=3D4k. The O_DIRECT
> > test
> > runs 8 readers for 30 s per drive, fills the buffer with 0xAA and
> > compares each read with the same range read in 8 page pieces.
> >=20
> > So this drive does not seem to have the 33 page read corruption of
> > the
> > Micron 2200. An access past the end of the PRP list, as on the UMIS
> > AM6B0, would still fit: it only faults if the block is the last one
> > in
> > its dmapool page and the next page is not mapped, and my short test
> > may
> > not have hit that case.
> >=20
> > What I do not know:
> >=20
> > =C2=A0=C2=A0 - Whether the quirk fixes it. The test shows no difference=
,
> > because
> > =C2=A0=C2=A0=C2=A0=C2=A0 there were no faults without the quirk either.
> > =C2=A0=C2=A0 - What triggers the faults. The test only did reads, each =
run
> > was about
> > =C2=A0=C2=A0=C2=A0=C2=A0 3 minutes, and the faults in normal use were m=
inutes apart.
> > =C2=A0=C2=A0 - I have not bisected.
> >=20
> > I saw no I/O errors, controller resets or ext4 errors in the log.
> >=20
> > I went back to 7.3 because this is my system drive.
> >=20
> > System: MSI MAG X870 TOMAHAWK WIFI (MS-7E51), BIOS 1.A82, AMD Ryzen
> > 9
> > 9950X, NixOS unstable with its 7.4.0 kernel, IOMMU at its default
> > (translated, lazy).
> >=20
> > Similar reports for other Kingston drives (2646:5028 and
> > 2646:5017):
> > =C2=A0=C2=A0 https://github.com/CachyOS/linux-cachyos/issues/1263
> > =C2=A0=C2=A0 https://github.com/CachyOS/linux-cachyos/issues/1257
> >=20
> > Does this look like the same problem, and should 2646:502a get the
> > quirk
> > as well? If there is a better way to trigger it, I can run another
> > read-only test from the USB stick.
> >=20
> > I used an AI assistant (Claude) to collect the data and write this
> > mail.
> > The log lines and numbers are from my machine.
> >=20
> > #regzbot introduced: v7.3..v7.4
> >=20
> > Thanks,
> > Matthias
> >=20
>=20
>=20

Hi Matthias, Peter, Trying to help and I also took this to an LLM for a
review.

This looks like the same problem to me, and I agree with Peter that we
should consider 512 byte alignment for everyone.

On why 7.4 shows it: 7.3 limited max_hw_sectors with
dma_opt_mapping_size(), 7.4 does not (2e8e30b3cf9f). A page aligned
128k request needs 31 entries in the PRP list, 132k needs 32, and that
exactly fills the 256 byte small pool block. 7.3 could already hand out
the block at offset 0xf00, so a drive that always fetches 512 bytes
should have faulted there as well. With 0 faults on 7.3, I think the
trigger is a completely full list at the end of the page.

Matthias, I don't think your read test rules this out. The dmapool free
list is LIFO, and a new pool page is handed out from offset 0 upwards.
With 8 synchronous readers there are only about 8 lists outstanding, so
the block at 0xf00 is probably never used. fio with iodepth=3D16 only
gets there when all 16 are in flight. The Micron 2200 test had a mixed
size background load on top of its 8 readers, and it saw 5.65% bad
reads, close to the 1 in 16 blocks that end at a page boundary.

Could you try this from the USB stick, with and without the quirk? It
only reads:

  fio --name=3Dprp33 --filename=3D/dev/nvmeXn1 --readonly --rw=3Drandread \
      --bs=3D132k --blockalign=3D4k --direct=3D1 --ioengine=3Dio_uring \
      --iodepth=3D256 --numjobs=3D4 --iomem_align=3D4k \
      --time_based --runtime=3D600 --group_reporting

Please boot with nvme.sgl_threshold=3D0 for both runs. If the drive
supports SGLs, large contiguous buffers may not use PRP lists at all.

It would also help to repeat your 0xAA compare test at 33 pages with
that fio job running on the same drive. The Micron 2200 returned bad
data with a good status, so no faults does not prove the data is good.

Peter, on the cost: it is 8 blocks per 4k page instead of 16, so at
most 256 bytes more for each outstanding small descriptor. The pool
selection does not change and there is no extra work per I/O. I would
not expect a measurable difference, but I have not benchmarked it.

Using '<' instead of '<=3D' in the small pool check would also avoid full
PRP lists in the small pool. It would not help drives that always fetch
512 bytes, which is how the Micron 4100AT was described.

One case neither change covers is a 513 page transfer, where 512
entries exactly fill a 4k list. That needs an MDTS above 2M, so not
Matthias's drive, but it may matter if some of these controllers treat
the last entry in a page as a chain pointer.

Would a patch that makes 512 the default be acceptable, or
do you prefer to keep adding IDs?=20

I have an RFC patch

Regards,
Laurence

