Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60317606A335
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 04:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zOzsXSPi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N/Ab6fYM9GVnwUO4EwolY//HSWmJHfpZroDxZe4TP9k=; b=zOzsXSPi+XXQ2B3L1r8o4wcTaf
	+8gx+EmFRHBH1b2HIloJ8Mnct46NXoEF9vn40BYgsmOz5H6TggPgSrnv8ILtw5UnNmyBVzBZ20cjo
	YKJcii1z963+nWjSYxp5P8/59nmN5kfpmNcHXCwIi5wacvEOXIgWKmxsEdoS9eajLY+9qUKj1o8gS
	jcyYg5deezmlEs53FGIebb/Dm2wvY+iMHp6ZgkxXou4RAMmY3ThR84pnSFTLgNaNxc/zLs0i2SB4P
	42BzRsbDAvMByiufAXO0emNBUyO/l8+fWL+RaEZj8eFsz3CzI15Dk2wngEITV3avn7dkLpyrClFrL
	Lf507ybg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYy9H-0000000DU0w-1N4V;
	Thu, 03 Dec 2026 04:10:23 +0000
Received: from mail-vs1-f48.google.com ([209.85.217.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYy9B-0000000DTzS-3k3f
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 04:10:21 +0000
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2ccd3c7a2so4839192137.0
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 20:10:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796271014; x=1796875814;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/Ab6fYM9GVnwUO4EwolY//HSWmJHfpZroDxZe4TP9k=;
        b=kfAeY+nLpyNdhLXake9GyPL1vn1ox6qUZeX5gW1BqvrRVwZLS6VRPpalK/palVpZlV
         z6c1iic+37a+vIbSYNcvisfR/pbky770mmqYvGDu2rOf9egzAToAWJ1oyP22F1OU9UmK
         1VAvdpY8JagqLPL4HJSAWY7mQflhl9k/9jT4/+RRv4XBQRnDtm0H0iJ2w1ku6i9IxqdP
         gGVNlZX8BAuwx6Akg1X6qHUlJutfdDJoE0MDojWb/U43J2ZqiIf+tAjKcikKN+jIvTor
         iYZV73t9bl4Lkfuj75DbXmRJt0G/gGoVonqcrNsCKftg6CTV4sGX2sBNr1gnrxO0Bo36
         5DXg==
X-Forwarded-Encrypted: i=1; AL+hErFRcrXZKH8VzG6OOgz0XEHEYhHbWVLke6ondyVoAnGQqQUAiIIK6eqGZQ9tESDv4mH7j6bCIEqUgV6m@lists.infradead.org
X-Gm-Message-State: APuU4Z9Y3fTX5yOYGR4pygLExw2SyyIBdcZNUokyWK3LsAxA0XQN0/1k
	j5AUTMRuiiKC1LaUCvMh17YHdN9EpSSn/qUI+6ubIy4G/Phwlx5hwQn8cT09nmLW7eA=
X-Gm-Gg: AZFdTZeZ61zItyzx3Zhh+HTl7ra078cEQRID/IzRB0ytypjnQId5ij4ll4vKM0Rwxh4
	eQnv4w+RPTHoWJ/Vs+Xdje9xL9P4O3NFsNTi4GPziuUiIrXWzM03DueMHV2NbDjkrPU2EG/dxXK
	OXEEtOhmavXBEeKVPPLpWKtjJ5mDT2TtjX6D9wrtcC3Qyk5r42S2547NXf6HAsNjQDnFA7BGDDg
	pH6U1kBlFDK3xzFYh+ue1TPzLhdQZ7QAiFOogX8/zMHXDeHFp57lfMbpB5RvQUK08SY4W4+4pzb
	KijOhV8mO2qaz7Wtj1tJXhktSgPZDVAfq5km9SoQWcZ5sxQ8m2uit3uW5HkNqANysh3sU6FptHV
	BgP4ZwyMsVnjlbg4EK11jEq58R51kBHqpnVsORUPV0dGYjd5aw5HMWzYr8dTRaipB+CpKUq0IoU
	x/SJmLJW9jcw0lRhoyrcr702y7axIqH9lBe5w3a7epv3aVFQ55flJiFJfQwGOnjZL+o/+ezAsxM
	9ETkJaW1IDFEj7RNb5TnDIqUV1qIOx6AD2MCTLVAhoPFkoAnrmcpS+ZVrewHFCT2mY7IAf5z8Ta
	1VWxDvFh6Jd/LSOaUTF6lAjEqB9T8GMnUlXsPV9JsQugKEikFW+BEDIjXYfwaArRfTQilS6kYe8
	3NrCwwDUD
X-Received: by 2002:a05:6102:441a:b0:7a7:366c:92b1 with SMTP id ada2fe7eead31-7d73945feb7mr26883455137.23.1796271014584;
        Wed, 02 Dec 2026 20:10:14 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6df8a28dsm43174280241.4.2026.12.02.20.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:10:14 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <k@mgml.me>
Cc: Maurizio Lombardi <mlombard@arkamax.eu>, hch@lst.de, sagi@grimberg.me,
 kch@nvidia.com, linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] nvmet-tcp: report a bounded MDTS instead of "no limit"
Date: Wed, 02 Dec 2026 23:10:12 -0500
Message-ID: <179627101247.23804.6932840446662716960@idkmanager.com>
In-Reply-To: <8d84fe3f-1853-4ff3-99d7-72575f11672d@mgml.me>
References: DLJ4T2GRQSA7.1NN9YA9M8XUDK@arkamax.eu,
 178982875024.43804.2680537645505838340@idkmanager.com
 <8d84fe3f-1853-4ff3-99d7-72575f11672d@mgml.me>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_201017_968985_943A61B3 
X-CRM114-Status: GOOD (  10.74  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026, Kenta Akagi wrote:
> Would this be a helpful way forward? I'd be glad to coordinate with
> your plans.

Hi Akagi,

Thanks for picking this up, and for the report from a recent-kernel
target.

Yes, please go ahead. MDTS=10 is the more coherent choice: it advertises
exactly what nvmet_tcp_map_data() already guarantees since commit
4a3f00262a04, so the 2 MiB gap Maurizio pointed out (advertised but not
enforced) goes away without waiting for a core check.

I picked 8 to match nvmet-rdma, and because on kernels predating that
bound a 32 MiB command reached sgl_alloc() as an order-6 allocation.
A 4 MiB command needs 1024 scatterlist entries, 32 KiB, an order-3
allocation, within PAGE_ALLOC_COSTLY_ORDER, so I don't expect that
failure mode to come back with 10.

Please consider my v3 superseded by your series. Sagi's Reviewed-by was
given for the value 8, so it shouldn't be carried over. I'm happy to
review it and to test it on a lab target with Proxmox VE initiators, and
the offer to send the core MDTS enforcement as a follow-up still stands
if that helps.

Thanks,
Alfonso

