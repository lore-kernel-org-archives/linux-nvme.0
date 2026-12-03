Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70516606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 17:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MiBQ/U9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DQ7AHwZ7ofBIFr40kk4gmsE621wch5CLl4e7aPh77lo=; b=MiBQ/U9u5WU/Ac3E1zPTc5QiF9
	lqWTWE7bDM7pYHZj9pqlr3wf9YQdZ+Tw65Em2y+W+gmGqMQRy6rewXHdJEcu8kx5eY2XZMDwpLLOD
	z5Q9SSJcLHRiX2lTjFbn2r9jbiEWMWVgXndJaFc40H4iHtwOVLB2OX/wpxveQTUiewsctqpMiALcS
	B9IqlipKJJlWvQ0/xGJzbjsK+9Oh6D7cnWSZgjlFS/5UVqMT7MBscdjmfBeHpkracwk7jo/45omNZ
	AX2iLIuOA7SGg45myDNzhdsQhmSkYiydbaGhs/Y2BC11c7OCoo+NQ0mbebZtsIsGo1UoNP0RykBmj
	/62KKPuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAw9-0000000FUiR-0qnR;
	Thu, 03 Dec 2026 17:49:41 +0000
Received: from mail-vk1-f174.google.com ([209.85.221.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAw2-0000000FUgZ-1MHt
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 17:49:39 +0000
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5ee2ad94713so8958227e0c.0
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 09:49:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320173; x=1796924973;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQ7AHwZ7ofBIFr40kk4gmsE621wch5CLl4e7aPh77lo=;
        b=TCx62Ez6aw6BvbdJrywd+hTZ2ot1PqcWbEncLIdGKN08OTALwi5vvFmLnpbF9HwFbf
         EdBx16eRsGODEAPQjBZDDDk1ri5qEBuUDotjoZ3mKixgrPDDL/2NST0t7VkkSJYkipqx
         ukyVhk2SKt59uX3XZ0B3ascc82r8Ft5Koir8q5gMq51LagmBCvXVyQNnlrfJBRPffXkl
         1WoVl9dxnw+Agq+nw4/v0Fe+VMPzasP+7+BihAQagyioSZ+Uf57fe50/2ppUxLXzQItQ
         i3BeEkRqJdELXsqTfLI3NRttUKNQp4E+jjTu9EATdOq64ebs+Q1QsbHvA7TmgORlobwu
         Y2lA==
X-Forwarded-Encrypted: i=1; AL+hErFFU6l83CoO6diEObAUxMwEAPNvGR3sd2jAs97mx3XdE/TZiH5tCRUXYam6lYRv7gVlY0OD3cVT1cg0@lists.infradead.org
X-Gm-Message-State: APuU4Z/7L1Ro9Nmny3mQEehJGM/m6PA2sBXpg0BZ5acbUrDX9HaKs7nE
	Aq3kVy5m5PCPYmzH+39B6yXHGSV2QmupftzbjQgdJcjMhxK18A0UQhCMrZPtSH8Ow3g=
X-Gm-Gg: AZFdTZfn+mryMaDbVkenQJFv+zCD8lbrxCcEC8oommCxGaK0yR1d0Z/zqQuuX5MZarZ
	66HdEKEy532Q+XHm3vYkucH626UYf0JeN1uHejN6URVOKoS5W2wTmc+grTR5bTNDHooN50WLoAK
	ku3pjiMM5jdxy+q0YUizewpEQZsx+40cONF0k3J7K14Kr6JyRlBz9jlQqlezLzRZkeJII5cCxFK
	I1MWkGku5eWP1tiyUES8cpK/WIc7XMd34LnkCxcCH9O/KspLIlwYwzw9JltMXlWjg6kC7OzIIGj
	zmU6Pm+6HHK1Z4ETmf3qz+LSxLeEo1FUOvhReNYoYr+9acPA7ABoK4uthzFnVOD1Vyyb77c2jIo
	jQZHN6JFRJtLHUwiIf8QG38ZW9nGkBjgaofeGBWT4dRyDIX2cuWjn/pVqR8a7VGIa5hocwckWFT
	jeEnWabDu6xcq6guW+zmErBYiMDIRdLKQDEFsBCIbxDqF7MBXiutUTI3X1SPYz/0KCOdiljvvUD
	ZoqJ4Ih3QttgfJ4WtpnFG0H0yBFK2k6ltH0Z7cZdPTN8CPDCfhbTd8bFcL0LK9nEZPQeAg3Gq/W
	2gRC4+rwUwUVJoRs12BkrNWZ9zLQgZhS/J66BR83H7h8TTQ46V9gmlga3YAcolHh4MZjnWFy1ZV
	9Cn/ege0R
X-Received: by 2002:a05:6122:2224:b0:5ea:d03c:f0cb with SMTP id 71dfb90a1353d-5ee8ad120d0mr30964252e0c.0.1796320172950;
        Thu, 03 Dec 2026 09:49:32 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10430879e0c.10.2026.12.03.09.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:49:32 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>
Subject: Re: [PATCH 1/2] nvmet-tcp: match the MAXH2CDATA comment to its byte value
Date: Thu, 03 Dec 2026 12:49:30 -0500
Message-ID: <179632017073.66064.10837154566890371388@idkmanager.com>
In-Reply-To: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
References: <CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_094934_383479_FAB056ED 
X-CRM114-Status: UNSURE (   6.83  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026, Kenta Akagi wrote:
> NVMET_TCP_MAXH2CDATA is 0x400000, or 4 MiB. Update its comment to match
> the existing value. The constant and its users are unchanged.

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>

