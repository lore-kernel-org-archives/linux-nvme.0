Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE6D606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 11:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fCjYno+9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTUeeY02
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:From:Cc:To:Subject:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=22JM3e0k2qmJW1agTh2SiU/0Mo6fwW9hSuf5z2Gbmek=; b=fCjYno+9LTIo20VlUD5uTO8cLw
	a3nj9qNpYSheqc9r+cA/GuSkWjYlskbu1WxnAdddj1REhEoTkX4aAoFOTUvSQix1kiSDcGJnRFEy0
	71jRTN+Ao6AOAOSYgm5eCb8/c6galIdR74PHehXIjgWqVBua3tYdSf3aNsmTeodljZLJH/utCojkd
	kgRbCErLLGDl7s2g6BTyGG8QKHb17TIguobwbHbangHJV16cUyevs1M5MQLLOpNfFxX2TGIIvHQfM
	jvi+IxMZJVhWmzYkVWrvhaCgPMTR5Yfb8chZLBL/Et3wnKHZxctWPJ7atBVbNqnkow5CEvGBFuEw5
	UiDAa3Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Ap-000000028tu-32oR;
	Mon, 28 Dec 2026 11:45:55 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9Ai-000000028t8-2RFY
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 11:45:49 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso34346395e9.1
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 03:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458347; x=1799063147; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:from:cc:to:content-language
         :subject:user-agent:mime-version:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=22JM3e0k2qmJW1agTh2SiU/0Mo6fwW9hSuf5z2Gbmek=;
        b=nTUeeY02VPYPFk9xUCFBa1G27lUNJzchXZrAuDdKymkOC81DrV0EXqkNbo86niILOW
         4YQr5J4cG4iG53Fb/4L3pGXCJFpcrMUm4DBlWOGnfJJte540GmDx+XY5SKKXhb4AEpf4
         pXVgSpQgz95ImDkYzUagaFyMzOqzgZlk76tNuRgmaJaPkbDd2OvPGvXQWC264hVQPIzs
         Rndq/VL+UmvowLAVeM6wjmSI12EnJl6yhJkdYTI7w9qV0mWuzYFPvXiiRnNfnlEXojBf
         POVFVg5gdeGQUiyaBmCp9WgmydkRV13SqUypVnzweA2OHoq+eS+A4TC9qvZ6GHZ5A/rh
         qpRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458347; x=1799063147;
        h=content-transfer-encoding:content-type:from:cc:to:content-language
         :subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=22JM3e0k2qmJW1agTh2SiU/0Mo6fwW9hSuf5z2Gbmek=;
        b=D05f0Owr4I2+F/RN45Rj3Z7pjbwnmA7Rpu0RzD9+2zQcgtEJq0CHJeqMLNJmqmmjzf
         i8s8EuBeCaHukCPaTf8kv0I85caN2I1HNO0BLIaTYB547gtUxcHqYWipULJV/PQk+D9I
         H2mP8NIGHCkF07UHR4iG5CFP0iBGUIeea/DID9jl8KBqe5cK2praxUCqja6kS+/uXo9N
         aGtzXHA60+CJ020ko9o9CDO9Eq1NpW7EuL461lg/8elof1zN3qkCOeBrynf3ikRqs7Wh
         4ZDUd4txczx2RfYFBCJ3khQwumoKWkzsGNxiVVBS7vUi3GySBpoB84jG2kO8+UvpN/q6
         7Ckg==
X-Gm-Message-State: AB4q+uGRnTs//qaVgzoKdoKYBPERux/TFGYpLJ72s/TFFs8savZjHR7Z
	Rokxu3DAA0SM4kB+aUGOE9uQQI1vHJo5v5NPixc3zCNWxhutnq8WxzsRm/ohK3FJ
X-Gm-Gg: AZFdTZcXcYDizRY6hUtkZQH2rYnq9wXkRjKJvc0SBTzbCb1X6zJ3dWxzaGEoZDeLPgl
	tdXfKPoB4qtdCiQNRlJGAONWcrrA9B2tCg56o5zdIFMGsBkexytO2MG8pwxRF6vNri4jvl4mPnl
	N8L9ySiheoD3lFUsFZCS9fkyAbOgrjwDqtX7Yc4C2R63nI0LptFIpbiAuPKNkHjpxVqQu7CgAh+
	Ty82IuG8TzNuOw2FZpbIgsQ3syd2AhHwvQNyftiVKqA4BVyKf1RcimqGPJ15loUWJErKB4cYA5a
	e+URk77vdbztrICMGLobczQgC0Kf5VjJt4BtNtPhzlAo4nmSlDCdDcw0WViDGe7/U3RRXVT44UO
	3d6QGkKDrNQOJN6GD1PferTqzRitZUEzMiOZLlVFM8u1fnTFzQcfP9CyTzEFZSdmPr+/zF4WwrF
	hb62Jf64IMzZ82bT9licdXMltpiFZ4kk6YJ/g/4HF1Vqa4yTKm830QHjkLTFsohomU0W1SVEZBB
	VvDWX4E7A5VwZgYH/NajEsgJ1CmIYopunzdDx388mIL3iB8+Xs0sOblSzfims6hXiC9zWjoGNkZ
	xcu1WhW/7sJ0RWr7roMltr2arkYURcUFQaILNK4b0JXrw1AOfUA=
X-Received: by 2002:a05:600d:2:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdcf8b7642mr240599705e9.5.1798458346530;
        Mon, 28 Dec 2026 03:45:46 -0800 (PST)
Received: from ?IPV6:2a07:b944::2:2? ([2a02:6ea0:dc0e:6209::11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm52639250f8f.27.2026.12.28.03.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:45:46 -0800 (PST)
Message-ID: <21a33116-9886-426a-b1d5-89859abf25dc@gmail.com>
Date: Mon, 28 Dec 2026 12:45:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Fwd: Re: [REGRESSION] nvme-pci: IO_PAGE_FAULT on Kingston FURY
 Renegade G5 (2646:502a) since 7.4
Content-Language: en-US
To: linux-nvme@lists.infradead.org, ptr1337@cachyos.org
Cc: kbusch@kernel.org, hch@lst.de, regressions@lists.linux.dev
From: Kemelvor <kemelvorkorp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_034548_652220_D4B1A107 
X-CRM114-Status: GOOD (  10.53  )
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I have another affected SM2508 drive, this time an Acer Predator GM9000
2 TB. My logs are in the flags=0x0000 group, and the kernel A/B result
matches the request-size correlation described in this thread.

Drive/controller:

   0c:00.0 Non-Volatile memory controller [0108]: Biwin Storage
     Technology Co., Ltd. Device [1dee:2508] (rev 03)
   Predator SSD GM9000 2TB, firmware FWX1222A
   Silicon Motion SM2508, 2 GB LPDDR4 DRAM (i.e. not DRAM-less)
   Logical/physical sector size: 512/512
   Root filesystem: Btrfs on /dev/nvme1n1p6
   IOMMU group: 23

System:

   CachyOS rolling, x86_64
   ASUS PRIME B650-PLUS, BIOS 4016 (2026-11-22)
   AMD Ryzen 7 9800X3D, 60 GiB RAM
   KDE Plasma 6.8.4 / KWin
   Two NVIDIA GPUs, open driver 620.85.02 on both test kernels
   SCX scheduler disabled
   No NVMe quirk and no iommu=pt used

A/B results on the same machine and root filesystem:

   linux-cachyos 7.4.0-6:
     - One short boot produced 3 IO_PAGE_FAULTs in 84 seconds.
     - A later supervised light-desktop boot produced another fault after
       11 min 51 s, without a stress test and without Basalt loaded.
     - Root GM9000 queue: max_sectors_kb=512, max_hw_sectors_kb=512,
       max_segments=129.
     - Second NVMe (Crucial P3 Plus): max_sectors_kb=256,
       max_segments=65; it has not been named in these faults.

   linux-cachyos-lts 6.18.69-1:
     - 0 IO_PAGE_FAULTs during 6 h 08 min of normal use, including
       desktop, browser, Vesktop/Fluxer video and Basalt inference.
     - 0 NVMe timeout/reset/I/O-error records.
     - Root GM9000 queue: max_sectors_kb=128, max_hw_sectors_kb=128,
       max_segments=33.
     - Second NVMe: max_sectors_kb=128, max_segments=33.

The latest reproduced 7.4.0-6 fault was:

   2026-12-28T12:24:02+01:00 cachyos-x8664 kernel: nvme 0000:0c:00.0:
   AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0019
   address=0xff392000 flags=0x0000]

The three faults from the earlier short 7.4.0-6 boot were:

   2026-12-28T00:48:05+01:00 ... domain=0x0019 address=0xfd7dd000 
flags=0x0000
   2026-12-28T00:49:08+01:00 ... domain=0x0019 address=0xfbed2000 
flags=0x0000
   2026-12-28T00:49:29+01:00 ... domain=0x0019 address=0xfc6ab000 
flags=0x0000

All addresses are page-aligned. At the latest reproduction there was
about 52 GiB RAM available and only 1.36 GiB VRAM used; Basalt was not
loaded. There was no NVMe timeout/reset, NVIDIA Xid, lockup or panic.
Btrfs corruption_errs remained at its pre-existing value of 5, so this
particular fault did not increment that counter. An earlier 7.4.0-4
crash boot had 35 faults on the same controller; the counter had
previously been 2, but I cannot attribute all of the increase to one
boot because the counter is persistent.

NVMe health currently reports:

   Critical Warning: 0x00
   Available Spare: 100%
   Percentage Used: 0%
   Media and Data Integrity Errors: 0
   Error Information Log Entries: 0
   Temperature: 37 Celsius

This looks consistent with the PRP-list/dmapool alignment mechanism
being discussed here, especially the change in allowed request size,
but I have not proven the mechanism on this controller. I have not
tested dmapool_align_512, a vanilla kernel, or a bisect. The NVIDIA
module also taints these vendor kernels, so this is not a clean
vanilla-kernel report.

Given that this is another SM2508 with flags=0x0000 and a large
7.4-vs-LTS request-size difference, could 1dee:2508 be added to the
list of affected controllers? If useful, I can perform a supervised
A/B test with 512-byte small-pool alignment, or with max_sectors_kb
limited to 128, after backing up the root filesystem. I will not use
iommu=pt because that could hide rather than fix invalid DMA.

I used Mistral 5 Flash to collect and organize the measurements and 
draft this message as I am not a tech person, and I apology if it's 
unwelcomed. The log lines and numerical results above are from my machine.

#regzbot introduced: v7.3..v7.4

Thanks,
Kemelvor

