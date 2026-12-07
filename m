Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDAC606A333
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 21:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sRI0n6ZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XVud3irW58y5skojF+Gr9RDdZARoXnI3W9gZ+Ky/+Wc=; b=sRI0n6ZNYrr5or9EhuqokCPp2Z
	xVYJfozqceDPvtwrOO+TzFx6sqPCEPuPLd/XToSJn4cz3rz9qzpMHqbDf3+PDlaI7J0qaoOoS3Nul
	/H6Z5uh+Cp4kWGMoDojrUbqnMSch7NuEyo+v+uLi8bxyattH5dBxzYD3oqsGYQ02y42fB+bgJ4Vcz
	5M4gCKfVGTUXtFbK8UqthI3gWnI95QQTUts/XVEwoKfZFdYwZjwvHuAC4FGk5MHomj8IbalTo7/qs
	jK/23HPvYWZH1aE3NqFeygpHgXZDKzIHBML0cpya4OTkNIIWeNjHD39usA8fbP3CDJQnUuxelFOGO
	3gHCRucw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag1K-00000007Od8-1G8p;
	Mon, 07 Dec 2026 21:13:14 +0000
Received: from mail-ua1-f50.google.com ([209.85.222.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag1G-00000007ObW-3tmb
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 21:13:12 +0000
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-98301b325c4so1016818241.1
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 13:13:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677988; x=1797282788;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVud3irW58y5skojF+Gr9RDdZARoXnI3W9gZ+Ky/+Wc=;
        b=KmemiPZbKAdIocl9ABV4AidwPDw2pcIUnZQrH9qHcvdMLaJd5YKtHDUP9NvdHueGvc
         weC4Fb3Ws8WagafhEwxJDRCXeLXfL0E3+6JTkyg1wMEJCr44fuJr99daK/art7i72b0p
         c8ru3Wa3Vu3di5yUcg44KEBXMRVyBBw7f/ZY6j0I7018vANQ+iho+cflxDUd0MclPVmC
         231I0icYmk8TjNeSP3pqyCIy7fnAhOW/FBu/pvuMKeix2H2yjPovRDvOk+6R38JBSQR3
         iRNfoV9sqqq2ZC/JME11ApW1+8J3AldkIYVaboZp0imIwQT8CtTEcmZ3FzXRCW1iiVRi
         VfPA==
X-Forwarded-Encrypted: i=1; AL+hErETffGCz+X5YwESK0Nlstzu22E7pJzBsP+zjQuskF1j73ryk2xxsbMHgsAuM6HNGxnbIjlDa8FF5KME@lists.infradead.org
X-Gm-Message-State: AB4q+uH3mYrzahtytvzXahTZbIbay8WEldRjHHX3N7kqh2zgEGKr/TJ+
	xl7vKABFVRUCo23jRhBc8HOtXa7ZOewYOP3wYZOO6NhWVRa7tYzLjB/jkP4wHQtWjHY=
X-Gm-Gg: AZFdTZdvItg07QvXveej3HbFfSibiccgY4G0ItNfTvaE+mjKQVkJPrmE4M0KV1eTlOS
	teJpvw2kvf39Sp8ymT2MnbNABhf0QulzLZheQN/e/xqmVLe16t4XB1ZVYcTe75N/7CRKWUIsjfp
	F3gmJgftDgfvyfNR4yP/RzT7555jp500/XMPp/vCrn9JhvL010cSNB8+t+RqBnGlQTZ8WRtLvYS
	VUsDh04CqMQZB5C9U4HmIshv0t+CDWinznlP2zLPoOUC6397Qol3LJED3lFGZH4mSQ4F2f1RU+j
	2DL4iKtGegzBw5bm/KowMY+uWiVTWvHTDUzC++pEBUmjdVfoCA6n3m3TwKNaGbqh1lZzXCeY3ww
	j7DQBK/x6gOZISnxjsMddCyCG0xOTainej0ET0AA7WHfIYIlEQ/BEHgxEMvuegnkoJc02f3SpM+
	qMW3myJTxOWC9/ccmNlx/JAX1FDtfZpYsN8zh7F4fQ+G44CcHsAEpy5BaGNjDkzL8LdTqHWxiRP
	f6U6jmoWKwxQiKNFZ8usNFzqSs2o2maCiTBD1VtjG8Q9uQ0RcquJZ1eLvBbPoG0C6iIMdIMoGxE
	POVmt8i9kmDS5adMUbjzkiwbEiP98UenC1y5WK3sWkA6HaSDYU7BnJtV/UmJVtwwVsQ6klk2BKY
	DjB7Hfhku
X-Received: by 2002:a67:f744:0:b0:7db:e27:8a72 with SMTP id ada2fe7eead31-7db0e278e3cmr3836499137.1.1796677987686;
        Mon, 07 Dec 2026 13:13:07 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a0ca311063sm4804862241.1.2026.12.07.13.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:13:07 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] nvmet-tcp: fix stale comment on NVMET_TCP_MAXH2CDATA
Date: Mon, 07 Dec 2026 16:13:03 -0500
Message-ID: <179667798311.11076.9677961671772748297@idkmanager.com>
In-Reply-To: <20261207102116.70518-1-kenta.akagi@linecorp.com>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_131310_981895_7B40ADB0 
X-CRM114-Status: UNSURE (   8.15  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026, Kenta Akagi wrote:
> The constant is 0x400000, 4 MiB, but the comment next to it said 16M.
> Use SZ_4M instead of a value and a comment that can drift out of sync
> with each other.

Thanks for carrying this. SZ_4M == 0x400000, so the limit and its users
are unchanged, and including <linux/sizes.h> directly keeps the backport
self-contained.

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>

