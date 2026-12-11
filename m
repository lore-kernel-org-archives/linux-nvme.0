Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3115F606A327
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 18:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d0QCAUAa;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zWD+EKj0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=; b=d0QCAUAaDgwtyo
	W7F21YCXCT6MTv4IlGONN7nQ1ahseRMF4FmWYX69vTjWxAzTUYC8/iYmVmbAEjeB/oBQECd2dEsBO
	Vpkp0sjUgjC3sSRvRG3gVPCpFVsX2exUl8nsxTZnOP8Vn3hb9R8RHbaydmaeXSUIITmNfriPETds1
	ehpqCf020OudUNBMylIcTQRF/x13AY8xys8fib9XfCKVL2NVUioskphdWgdxBOdvwDbfMULX2JWNi
	ZTPVHcsFuON7mLVjeuaP7cj7/mRqvTC8pGgNmNFM/QQdzgJ1LyxrkT+2SbfzQoy/qCdtAJ1bT2SPH
	pFrLuGnuQxmqepts3IRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5W6-00000001hqP-1B6d;
	Fri, 11 Dec 2026 18:38:50 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5W4-00000001hpl-09fy
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 18:38:49 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f05b465cd1so7720055ad.3
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797014327; x=1797619127; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
        b=zWD+EKj0yaYJQKWVeyEmF4MCVMUcleoJjN6WjbrEc43Hu0P4l7RcDxO+99l3TMJkF7
         9xG1v3Q6x1qD4Fm0KzJ+qVO+Xiq6UvumVI5N/0p4zobpekzBHHm/D8iyWvMgpkgwyYD/
         wDCyUbwo5g/cWG1HBI+QD2RRps5Akgg38Illb21CriWhSRzccXfVuexxkcBzQa7ehkDF
         js7pTBfih9f4HgHIWVSFZzdpZ/mqZXAH615c5KWqTnBXtd8F5pT0rF4nIStPJO+EplAh
         tpJTTDQPTeYM9vpDEvAsmcK8wOtsiBefuHttscGqezfSfxl+RLHynCUCmmMavlVJ04A/
         DMLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014327; x=1797619127;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
        b=VczUQXpYbEUq/jcUc9Wn8cgWMGQyGScs9UVu9gSeb5MWzL5Mv/Miidd6N8t+560rNZ
         E0Mi0/V20IgDe/g3OmsIsl87VjCx4heTvHEveJ/VHVQ0AYpzMJs/7j68YuBKlTamfKPW
         39Qm3h24iT5MmS3YeruzEOptnTbnBJ42BXIWbowcCUWoaPDQZhJ442XFoCRZUz3bDXxS
         pDIhVmwAK6B5Ct9Yes6VfhL/1Du8Ij0rA3CNXfbyKLMfm1M5CBpaRSEP4L51DcnwCVaJ
         Bj4cqoQ/eorYufjSfjy9TzhG6WLtaON7u/DIqHmPSloinYwTThcxukTR6n4ITdeJv+71
         h+XA==
X-Forwarded-Encrypted: i=1; AL+hErHrS5HL7Kmdl9ymvA/XJqT2XjkhgLxfCaaWjU2oRFbJ7i157lFJr/dwNYF0rMOKMgZ3Wi/09p27hr0t@lists.infradead.org
X-Gm-Message-State: AB4q+uE/2XgnNEe7NyKPF20E5FrFrUSw5KadRb8eGwve1EJWwMG2ESKj
	wntZ/jGHt9cy9o0Q5QDnRpgN04/j/odZMfJA/18vR7AQ3uxyqsAVMqaYm0cfzbiMnY8=
X-Gm-Gg: AZFdTZcV0SfenQDhclR1o5H023mqD5NpDbvFjD4ulYhMkcS5x3KYa/YOotgaoEHoZc7
	w1plAhTUeCPpUbpV291jWucNaYUtR3ZAPvSJcX1vyPO+ETKKkDVcB93kXgyO6PoIP6Q7j3+E/Qm
	j7Cwk9Lgj0vQDFKVBbgT+mlSvWXchYtQFHsOBtZkCDSfVmm/Tda37Ib62F+SIBDQt+/jxx1QYHN
	jSJxUSwyW9yPs4P/ZeHS8ZDxxF5J/YpjqaKETrxc+cYOn+DJGkmcMHtuAvu9Zb7cuHOEP8CyEJa
	gmCgPjJCiuZhr/CwxcJ68qJgyYhnFbW4Tue33hY8HRPWnGEvkkuss2UF8JE4K+Osw5baRmAty2M
	ZxPeSxNTXjHABjpQ1qWzNsTa4ctunPN1hHZcfuuO0q3yiwZR4I0gqMul9ez4/sSy672NK0qnWPR
	O07YQIMPqytHwooI+YiRzOYT6yXuj0zTaI3pedcDMRcc1wGt+p53NcCYmHxKvB7JlWDyCqlS6N4
	RVa2l4tsvye4KlJdlyauDm+hk4uwV9Hy2QIF5NMYpOBttJZjitCW1mzC50yeH3lUChyXuVI8VKz
	tjIsqZlauEkECO/8eBa9aW3iibVlcBf0yYPV6rg2JH2p1evWSj/v2HPxE6d6SE9rFFugdR/1yov
	JeuKa+kWUbILXbsQxjZBS1ua7KWZlz4vJCHIPL9OxEDehnS4I
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr36872125ad.9.1797014326722;
        Fri, 11 Dec 2026 10:38:46 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm23549165ad.75.2026.12.11.10.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:38:46 -0800 (PST)
Message-ID: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
Date: Fri, 11 Dec 2026 11:38:45 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>
Cc: Christoph Hellwig <hch@lst.de>, Alex Williamson <alex@shazbot.org>,
 Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>,
 Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Content-Language: en-US
In-Reply-To: <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_103848_143247_7B359004 
X-CRM114-Status: GOOD (  29.36  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:33?AM David Matlack <dmatlack@google.com> wrote:
>
> On Fri Dec 11, 2026 at 8:11 AM PST, Christoph Hellwig wrote:
> > On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
> >> This is a device specific selftest driver, not a general purpose
> >> userspace NVMe driver.  We're implementing low-level tests around
> >> DMA memory copies and interrupt generation.  NVMe is an interesting
> >> device for this as it has the potential to support p2p DMA and
> >> migration.  It's also ubiquitous.
> >
> > As have others using spdk.  I'm not going to force you to use
> > any particular infrastructure, but please do not add a user level
> > nvme driver to the kernel tree.
>
> I'd prefer not to depend on SPDK for two reasons:
>
> 1. SPDK is a heavy external dependency (pulling in DPDK, etc.) that
>    isn't generally available in distros, CI environments, or
>    cross-compilation sysroots. kselftests need to be self-contained in
>    the kernel tree so developers and CI can build and run them without
>    external dependencies, across multiple architectures.
>
> 2. More fundamentally, SPDK owns the VFIO/IOMMU/DMA/IRQ layer itself --
>    which is the exact layer VFIO selftests are testing. Our tests open
>    and drive VFIO and IOMMUFD uAPIs directly (testing all IOMMU modes,
>    specific backing memory types, intentional DMA to unmapped IOVAs,
>    P2P dmabufs, wiring specific MSI-X eventfds into KVM guests, device
>    resets, etc.). We can't hand SPDK an arbitrary VFIO device fd and
>    IOMMUFD IOAS and ask it to kick off DMA to a chosen IOVA or fire a
>    specific MSI-X vector.
>
> For context, tools/testing/selftests/vfio/lib/drivers/ already has
> similar minimal test drivers for IGB NICs, Intel IOAT, Intel DSA, mlx5
> NICs, and NV GPUs. None of them are general-purpose drivers; they just
> implement the bare minimum needed to kick off DMA and fire an MSI from a
> real PCI device so we can test VFIO, IOMMUFD, and KVM end-to-end. They
> sit behind a common abstraction (struct vfio_pci_driver_ops) so the
> tests themselves stay device-agnostic and can run on whatever supported
> PCI device a developer or CI machine happens to have.
>
> I asked Josh to Cc linux-nvme on v2 because this patch symlinks
> include/linux/nvme.h and we wanted to make sure the NVMe maintainers
> were aware of that dependency. If you have any concern that symlinking
> include/linux/nvme.h creates a maintenance burden for NVMe, we can
> easily drop the symlink and keep the small set of NVMe spec definitions
> self-contained in tools/testing/selftests/vfio/lib/drivers/nvme/ (like
> nv_falcon does), so there is no maintenance impact for NVMe.
>
> If your objection is something else, could you elaborate on what harm
> you see in having this under tools/testing/selftests/vfio/?

Going to agree with Christoph on this one, what's the point of this? I
checked the commit message, that also doesn't explain WHY this is useful
at all. That's where I'd expect to see it. Also puzzled why networking
has added a bunch of those, but don't see that at all as a reason to
proliferate that.

-- 
Jens Axboe


