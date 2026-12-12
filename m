Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6097A606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 06:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xEibtvkB;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fXIxE9j0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p0yo6GmN7uAfprSzanqrjwChvdl/j72kmi7JNR8xglk=; b=xEibtvkB73DuOb
	H0W2dDysbV+EXO87d3Q9RNpq/CUVnkNJwNlsO2LQcVPfYXn/7KViV2Au4o1dfn9sZpGS7N8VBXS7u
	vUVObr6GPPqcCBWUYMMu68qrcBK1zYzaCMa4OZe+Ja1cPGYcPKhgy7Nzi8rsKTIMKTZZqyJVkythQ
	OqDmSSo25iS3wcvGnbE5P0tsYGKV7roQJPewxRPWvTht5giBA/YrU5LsCGW6TUY1+e+R23OgPGmAn
	P0tNP1FCaopnZOY+j+TmK1ByLxQKGr+EI6ac1/AwlshOhJ7FXpuj5zko6kf6ENs8gMRd49g3gWRLY
	ETN1JI/QZWnzFWjxbwJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGBy-00000002Zbt-0JRu;
	Sat, 12 Dec 2026 06:02:46 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGBu-00000002ZbX-0w7o
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 06:02:43 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-9213922de73so29644456d6.1
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 22:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797055360; x=1797660160; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0yo6GmN7uAfprSzanqrjwChvdl/j72kmi7JNR8xglk=;
        b=fXIxE9j0TjaM5PwrJ3xOL1QHC9/9CLYne/X8H2E7r05QYHllYpP1MrAc7eXqjBqFyB
         wrW4RtB96VuZKuTec78U8LCbO47LAPq/MOoeaoKr9EmEsdtx27C37WuWWIYMzCQeLSrj
         1nXWsxnUOul5p+18+vkFZN7Vru4pZ22GIDGI3pKAGzwWUk3v6TpwCizT5Yx3ftTZIjSQ
         iDALVL3IXdGTdEifdf1zmn2lj9BVDga07uQN8tqtpuCRuCqmvygOdX5oZgNB0v6wZ/5N
         q0FAgH1PJL6oDYc7QrY5lvrbRYt0fHf9mTsO5pAMA1Br/JiotonACQmSvnznDVwmQ26a
         2A6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055360; x=1797660160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0yo6GmN7uAfprSzanqrjwChvdl/j72kmi7JNR8xglk=;
        b=KruiaRZOYtIM6L9+5sP6qhhmbKH9gdLq71Z8aB916HUqHmxALg2ssGmHVPIF1cJQ1U
         tAe0TjF0lV51heyu6Vv1BG9lsamIznrSDDvJx2hsAJmsrmIq6I7G6/f9Pppi2N2jCoD+
         bZ/xKAVJQm9vIbQHMnc4+TR02L7Uix0+YTao/X+UjCUNa40cyrkHONGaYZUPWpYKkWdq
         pnZD5qUkAVyNs0vZvSFsKOnE1aFut9HhGK+Sj66BdjC+QYlCrziTm1xt1Jc3/x/LplRz
         IkQAi+Ta6T1fqwn+qoO+oa3sTrCORor2snOJrKr6iZXV5zMzcDGLE5xv9gCQsoksN4i4
         rWnQ==
X-Gm-Message-State: APuU4Z8/f1/GgaTGR62iMxZBBW+TKYCSk1Lr7yfqYAH2ah3DdSoRCf6j
	jkiJx5HMwdON4qTc0R3dN7Q0LmT+7rl7MRW04tgCTknOwnHPkYe3G7J0/yv5gxxkOtU=
X-Gm-Gg: AZFdTZc9dRIkqw9qojt7UXquD6kfTtmDyJv8SbWXkBgfISHDdu7ci+y7r7he0KBvnr3
	OHcFr1waBU7yH+41JilrLcrFtGy/tM0IPff5fQTWBbzEwaKGxC9l/r4+yIniGPhxqDu87LrtKkx
	K8taRAzfRvsAysdI7tnSETs0XSJA/cyIaiQx2rFIh/eR5PryhOqqI9fHC6qMLqXbujPk6TDaHv9
	dxYU/CGr5iAVu9KI/J3zdMiav3shieLmsU1K/+uvGIxlL2oeQ2+QRqIbwj07gmvh01GgIQXfDcH
	8YPqXEV8VeHbF813qqajzjUq9vPt7+ZDuJ/hE6kNikU+uybD8+C+RW7nRTquhftJn63C4EfdaSV
	Z4IqRmD3ddAMERdBj8rzW0upzq1xCxrXq9Rr4Jwlng3xY9Mlt82GcDI4nJOl6iZ9+yPr4VQoYSa
	RFCTpkg5mo2RFOAA1/igyuqOwaXEAX8gs3kgaccnqRDkOTW3442WQ0MDkz2/xKXoFAeUIAfRdcU
	JpUl0DGYLZzOXykNFO866vafrLqOZgOCKdkw/mHs0WRD4/Uq64NL4Ft7LXOZ2nmp2XXF8B5WyAu
	MR5WQs14L5yn0EP8F9JpvuD5kpHPLbRhgEW+HG0giy0/GyNnoXwRsbQVMSS2IuFdKi8y6y5Crru
	NYA==
X-Received: by 2002:a05:620a:c53:b0:949:e399:dc04 with SMTP id af79cd13be357-94afde8c371mr93170985a.27.1797055360734;
        Fri, 11 Dec 2026 22:02:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4a4ac14sm400764085a.6.2026.12.11.22.02.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 22:02:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Keith Busch <kbusch@meta.com>
Cc: linux-nvme@lists.infradead.org,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Josef Bacik <josef@toxicpanda.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH 05/19] nvmet: accept I/O queues on the controller's port only
Date: Sat, 12 Dec 2026 01:02:39 -0500
Message-ID: <20261212060239.15834-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261029155252.2332266-6-kbusch@meta.com>
References: <20261029155252.2332266-6-kbusch@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_220242_610125_7D35F153 
X-CRM114-Status: UNSURE (   7.09  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested this patch alone on mainline b3b75d4f18c4 with one subsystem
exported on two NVMe/TCP ports. Without it, an I/O Connect on the
second port with the CNTLID from the first port was accepted. With it,
the Connect is rejected, and a same-port I/O Connect still succeeds.

Tested-by: Andrew Stellman <astellman@stellman-greene.com>

