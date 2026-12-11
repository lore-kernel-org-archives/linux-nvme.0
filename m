Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6846606A31D
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2XiK6uN;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TLt4M4c3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=; b=w2XiK6uNxXqOy3
	dl4MNoVlkSKhRhHP69rESPKUiq19+YIDM7sBo67/ROqdtLFU8JG85zgE864culd2NsbNPJfmPoPuE
	OD9bVItYvrJuCf4Qj8lM9JTofeGf6gzbnJjigo/KLgG0Srbn0dVKx9YJuqZLg0TwetDlTAylUUhDZ
	xt9G/Z3sJxDf4K5KQ0eSZ6C1lrEGonrg46JAymsgUVjG+lG7CTq5il07Ai1gY7aBqpvMt1YENeL4V
	hK2WrMWvA7zaKAt9ATXJvZAyxaupSSPHb2CorZKh5L/1KKG6GrXpA+1wzFnnYTd49jfgdxpoH0LZB
	FBOmgWpLrvJB5QWIgDbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5wk-00000001kQX-0DgZ;
	Fri, 11 Dec 2026 19:06:22 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5wh-00000001kPP-3Hem
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 19:06:21 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cc758830601so1002063a12.2
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015979; x=1797620779; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=TLt4M4c3FnKkW97/kJu+WcpzFQrAHoXKf95bj31Vnn3+DOZTyZWESQrl2xirbbMMD2
         PCqUaSZ5N1Tk7QFRpBrlhISNjhm5g1duyNiykET6s5JxaiBvU9vDL3Gv1+NtVpyo4uOe
         BJwWjzCdJrIN0RCUOngZNPU7co9iD+tuBVWv+dh9LDt83qgAUzNy6UyiU+JKC7tepCBG
         vA9oCC0RneUrVX2A+zVPlBqDcv3JrBf6K0cGwuVpZsc6kLJBWB3MEiYIW7Pl7Ty6pqs3
         K68VK0LlidtIb6GWkBsoUZYpwaKuQ5ygm3ONoE5ccVlbPPyvfesGlBULqXub1D5Gr67V
         8ZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015979; x=1797620779;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=cQ1RvowHuYI9eQVRgDYjvzFf7Aphb3byaas2EPOgPNXNXxlxab1cfrbri3ybF+78Tg
         Q6bAQtdxS6cuV5SoCq5vLrt2Cf4V6FBa0cqRBGWLEhndcxzSgNJnfTK1b6m7afHshx1H
         aYD4XbUOk1CJtRE0cKhoLvqIKSqPrOCudWQOxcGsZB5glw0wcGZSp4a917GrFNL2jcIx
         sbgwTW3mDajGo5HzRV74GR1ynlmxvqdbYH4H5BzCkalqfI6TQqONAZ+AxxNNKAHWboob
         0iWsaGiavHpUIRYaGs7r3eazjYVUITPa+j/H/K5wInHOcUFHcYNOggceH3+unvH/sj+d
         XqaQ==
X-Forwarded-Encrypted: i=1; AL+hErGTAUHbmpzZJSn6t5bMX5TmfVGfSiVDAWFmo+DDWvMBLGC2wJOAzqUtVxwmfeDkmPdNGTSZ11aN2bk4@lists.infradead.org
X-Gm-Message-State: AB4q+uFfjGW7PGz2n2ynZjj5rAm5Wy8vDCH/XCuhep3vkyzEzgeOsJfA
	MyaCHoMXhZzpbQjw5dW3PNu2zXU7E1GZUOi2sh4hXd25HOSAyGr4GJIhXY/ersDIAn+UAuaBBky
	vHT0Ydg==
X-Gm-Gg: AZFdTZc51mr/EhyjVlzoIrlz1pI3oEO/vrLZbqyMuTOQO+mkahKDexhTmUC9IYwgT3i
	EyaQP9Kmw1c5Inc31Wy1Z/06nsnweFJ7mty6wEqq0ShnVQBOUCQPNZL6eALTCZejfaFzCSLkvmo
	EZfrbmWKQXFJm8/xRyxo41X7q++S9cWBlgxx4QAM9VyiDo8y4RcBFqTne5OEgnpcBZWJBk615CT
	qr5fwENTgNS4FqrO6WqhjG+XQwgngDVvnY5XWFqWJH/LDCMoF1qqLtZvURUTpgksfy39Nn5uM4k
	POv33bUYHQbIvYoI+qxFx9JCqxkzc6ejgmSW85bLPg7Ya2N08I22lgXPdVAWja1xgxsCBrDaSrq
	8oHmaDRNxFXw3CWdOx6ibyXirnfer8B5ZV7j9CTzZA20qPlTI+S9lvSlAR+Nvqz8N7OLB6RQvUo
	HxyCIRGmMCruAJQ9qWMZM0QGdF3qKtNPNgupD87nIjyy4MvF/IeZsAFOOA2LNGuhSO2Sj4+udmf
	rn/EwISRsbsMH0PuGLocdKcAGXtjqONIZtZjZz54vX98p/qWqfaFVOZCTuXCI0SMfKNTVjxNaG8
	ZJ/V/iASbJrLamH7VP96kH2LRLucpCeWC42Ezn00PJS+p7XJu7xhKU1D5cSdscUHi7ZCmuX4rHq
	90O++ALEDsQ==
X-Received: by 2002:a17:90b:35c7:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b8ba1c734dmr2801764a91.2.1797015978399;
        Fri, 11 Dec 2026 11:06:18 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm4899854a91.10.2026.12.11.11.06.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:06:17 -0800
Message-Id: <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>,
 "Josh Hilke" <jrhilke@google.com>, "Keith Busch" <kbusch@kernel.org>, "Sagi
 Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
 <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Jens Axboe" <axboe@kernel.dk>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
 <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
In-Reply-To: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_110619_824082_8DD3F672 
X-CRM114-Status: GOOD (  13.80  )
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

On Fri Dec 11, 2026 at 10:38 AM PST, Jens Axboe wrote:
> Going to agree with Christoph on this one, what's the point of this? I
> checked the commit message, that also doesn't explain WHY this is useful
> at all. That's where I'd expect to see it. Also puzzled why networking
> has added a bunch of those, but don't see that at all as a reason to
> proliferate that.

That's fair, the commit message could do a better job explaining why
this is needed.

The goal of VFIO selftests is to test VFIO, IOMMUFD, IOMMU drivers
(Intel VT-d, AMD-Vi, ARM SMMUv3), interrupt remapping, and interactions
with KVM. Basic tests (config space, resets, mapping/unmapping) work
with any PCI device, but PCI has no generic way to trigger DMA or
interrupts. To actually test DMA, IOMMU page tables/IOTLB invalidation,
DMA faults, and MSI-X delivery, we need a minimal device-specific driver
to program the device to issue DMA and raise an interrupt. The reason
we've been adding more drivers in general is to enable more developers
and CI systems to run these tests on the hardware they have, rather than
limiting to a specific NIC or accelerator [1].

NVMe is a standard PCIe device that is present on almost every modern
server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
Without it, most bare-metal machines, especially AMD and ARM64 hosts
without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
or KVM's irq_test at all.

[1] https://www.kernel.org/doc/html/latest/driver-api/vfio-selftests.html

