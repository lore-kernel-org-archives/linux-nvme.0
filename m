Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0782606A31D
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 18:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PrgxiVr8;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S22Pns6H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To
	:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=; b=PrgxiVr8gv7RAN
	K+4c6lEAxGRGD83AKs6pkFsS5U+1PSc7lg1NrJr+sS9b4L7tWPE0Q24hTTiurMJQthiehTogRAfcG
	hHg769aJ0Lqczfxog05yxK6EVmeJRo4pLJ7SYpwW3jkTKXyNVaPNynfYV431bE3rXVg0B7FgWVHhR
	tFt/VU3qTEoQfC/AN+6/VEWwpW731UGPDTTZ0wxRURPvU+I30Q4Mpt9BoDD6WIRJ+zreQc3TzY/LQ
	laWK3eUAFym0jjJ8zgv2YVpFn93WzhgLRXosut2YlbnTP34HIPQ4s1b8j5BvI8WLzFnjikt3rR+Ww
	+7HNtFa5UDT5dHhVUnHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Qe-00000001hBg-12lt;
	Fri, 11 Dec 2026 18:33:12 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Qb-00000001hB8-3W3l
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 18:33:10 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f07a960666so11513335ad.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 10:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013989; x=1797618789; darn=lists.infradead.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
        b=S22Pns6HPa5FM3xYxBkdsPOLT7gmQ2qmBfj8ujCTTsdZJDko0SsGmEtFZHjtaW4cZ7
         sUUCON9Hx7hEJybUAgje3F5HlUaqO5CgxIB1zjoFR1OOKIv2ywLlsULBH2AQWrHgRNI0
         KnhIlnnIoJHnKT6uORVhDp3BMRrFrhct5ILd4qHq/wa6O6KYq90IQnMsz7KRIV9P5I/x
         CdQVGzgDUqLXl9iYzb5MMO2wj7+B0iDzgWYxzyGZR+SruUsQMr3nR2PaIozJBGu1ULJf
         n/hoaz+8tns/gYaATeoUS9qwobBdp43BwNpm+Gd0AJ0tMIPpLawFm0PKg80VE356kfhP
         vhDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013989; x=1797618789;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QRm3Ce5w9V9fFYOBImWgAQE+3A3qSIbWGB5kOv4IoE=;
        b=XiNP1GqZW6TKhqkK3K8Jh7T8/v3P/utu16Aq5ofg4KEI2jBCMNQvk6eWiQ+sqgkdG+
         9OzoEtj6hT4ifiJhe11+5p2EZyHx+aninSl2vmDA1Y5GBch2QZOr4eBux989yRKO3Nvi
         a1lVRuaQqJjqYmJz2y5YWSdapwqXUNy2rKi7GLKMFEO1wuvKx8Uy98fEB4TjVEqbliwb
         b4wQK8U1biB4FwjVFCYn2nVV75FFI0hTAwUJPnO86YjL3TK+0p9oa/OGxaWvX+0THrDq
         pFoLJ+PvRJ3n9ZGODQsW20vLksxfyReHxTfIUJOypb6BL9D85/HOyPvd2T68DPh1wnIX
         RqYw==
X-Forwarded-Encrypted: i=1; AL+hErHLe89Q74g+ZCmQ28Ed0SdIAgHhSR8THa92/aAzdR1pOvFeIyE5uz3XmHoBCsIwUWaQmGrxPkfEBmws@lists.infradead.org
X-Gm-Message-State: AB4q+uG+Mn8NJ1wgG7j6z/lHXIuSavut23uC1pkzEF0l+WFmfALtVEoR
	EolPJnlcr31PQNGjSAEySZ5UTXZPxu4Ur3e4/yXqG2Q1FWbT3b97OZjo6uiRDFYFgQ==
X-Gm-Gg: AZFdTZfe8VFkKcwmOzX9ftj+5ljBRdjS+wgUp1MdhGKtRilQAb6qRtKtyxRuGuaAkyI
	qJeupKSyBmVav46Afny73gFrhRMjfZ1Wf2yTfhRnST2vz4brpDVmUmjx155S9QUD4bDDhND3HFU
	NBA3++K+ECXB5rQI5pDE/k7brpngCt3O4xdnpitSR0JwxW/xr7FPHvpKMKnBVXLtz3k8AzbPJzy
	4wnMIzEqhouJEWYhmaxKieQGVeTR07ZUO78n0NRizDOZyYX11eg2kPxANEFK6JJI9Q08w2Tjed/
	QtynvqU7p6S6GKsOPOtcDJ5B3EYFHfIa/WuqcN3rZsebB9slGEIj3iLtC0ODqN11EbJMuiek4T5
	2fp1VRqJjHC2bCbCQzsGgsVBSKvJbJHRXZNirow6/f8TRL+nf+VdfphNk0hB7jQcM0gZAy2Hx5d
	LVreifsywA+QZSuHctu++D4Ip82vcNnX1//WkRu1JOWhGOPvaLKFixmLbhdVwHTygZwQEcAdf1f
	EkxVQlgRNUQsQ8y4XgOtW8H1Mb0HiKJS8ROm/XMC0xJmMv8E8+ZYghKc2Rd1LjJCvR2/Qm5w/CN
	nhNwUbPwwLSUISldOP/TuaxRMPBnJSarsaem/VM+7fzgUfPae6Otf6+r/t3f9puuvAeepVi5J2u
	xu6q1RfcnRw==
X-Received: by 2002:a17:903:1acd:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f47b9ff02emr38795255ad.40.1797013988309;
        Fri, 11 Dec 2026 10:33:08 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d991693sm23623015ad.38.2026.12.11.10.33.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:33:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:33:06 -0800
Message-Id: <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>
Cc: "Josh Hilke" <jrhilke@google.com>, "David Matlack"
 <dmatlack@google.com>, "Keith Busch" <kbusch@kernel.org>, "Jens Axboe"
 <axboe@kernel.dk>, "Sagi Grimberg" <sagi@grimberg.me>,
 <linux-nvme@lists.infradead.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de>
In-Reply-To: <20261211161142.GA26447@lst.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_103309_877016_CA58D1A5 
X-CRM114-Status: GOOD (  17.63  )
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 8:11 AM PST, Christoph Hellwig wrote:
> On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
>> This is a device specific selftest driver, not a general purpose
>> userspace NVMe driver.  We're implementing low-level tests around
>> DMA memory copies and interrupt generation.  NVMe is an interesting
>> device for this as it has the potential to support p2p DMA and
>> migration.  It's also ubiquitous.
>
> As have others using spdk.  I'm not going to force you to use
> any particular infrastructure, but please do not add a user level
> nvme driver to the kernel tree.

I'd prefer not to depend on SPDK for two reasons:

1. SPDK is a heavy external dependency (pulling in DPDK, etc.) that
   isn't generally available in distros, CI environments, or
   cross-compilation sysroots. kselftests need to be self-contained in
   the kernel tree so developers and CI can build and run them without
   external dependencies, across multiple architectures.

2. More fundamentally, SPDK owns the VFIO/IOMMU/DMA/IRQ layer itself --
   which is the exact layer VFIO selftests are testing. Our tests open
   and drive VFIO and IOMMUFD uAPIs directly (testing all IOMMU modes,
   specific backing memory types, intentional DMA to unmapped IOVAs,
   P2P dmabufs, wiring specific MSI-X eventfds into KVM guests, device
   resets, etc.). We can't hand SPDK an arbitrary VFIO device fd and
   IOMMUFD IOAS and ask it to kick off DMA to a chosen IOVA or fire a
   specific MSI-X vector.

For context, tools/testing/selftests/vfio/lib/drivers/ already has
similar minimal test drivers for IGB NICs, Intel IOAT, Intel DSA, mlx5
NICs, and NV GPUs. None of them are general-purpose drivers; they just
implement the bare minimum needed to kick off DMA and fire an MSI from a
real PCI device so we can test VFIO, IOMMUFD, and KVM end-to-end. They
sit behind a common abstraction (struct vfio_pci_driver_ops) so the
tests themselves stay device-agnostic and can run on whatever supported
PCI device a developer or CI machine happens to have.

I asked Josh to Cc linux-nvme on v2 because this patch symlinks
include/linux/nvme.h and we wanted to make sure the NVMe maintainers
were aware of that dependency. If you have any concern that symlinking
include/linux/nvme.h creates a maintenance burden for NVMe, we can
easily drop the symlink and keep the small set of NVMe spec definitions
self-contained in tools/testing/selftests/vfio/lib/drivers/nvme/ (like
nv_falcon does), so there is no maintenance impact for NVMe.

If your objection is something else, could you elaborate on what harm
you see in having this under tools/testing/selftests/vfio/?

