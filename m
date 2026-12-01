Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7AA606A338
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 12:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0h2S7V91;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gKPRZ9XK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B1gJGuacL52wq7GGZyxE4ATjeUCvSaH/tdxpaGeo23s=; b=0h2S7V91q7RVFi
	kvE540nmFvPzofHaJWuRSv4OnbUUmPk5BK8TFEEkHZpVqfqrwySinBnxdJghnQO/5JptLKwS3axAX
	bbeou1BZjqQVP44i6EtQ+EDAdK9nyRAtZk4stbQcD7gmB/OJQZeWCv6VmXqunuoSxldxLOClid47b
	m3YyVyGWHkaw7/TcC9n4yt4wcrzgMer5ySMDgrX/QP8eq8T+0lfSIAJnNNhY5nHMlRqE91C4My5W9
	Ym8WNreAIdm+z6lZeJWoJO9Sgh09EKaR45KLbFH9mILuPL+XooZs0IQMDVXQh1L36OPcA/afhI1bD
	ZTe8RDWf+lfUL67r2q6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMko-00000007jVA-1L1v;
	Tue, 01 Dec 2026 12:14:38 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMkl-00000007jUJ-0MJr
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 12:14:37 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1b59dfe466bso4883756c88.1
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 04:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796127274; x=1796732074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B1gJGuacL52wq7GGZyxE4ATjeUCvSaH/tdxpaGeo23s=;
        b=gKPRZ9XKXlK/MaUYHnG1gIcXuM93H7JIQFDafIN7b2vqb8O7NyStKwnke3Cm2+rSHF
         F5R3kb8lfBeMTloDc8UC+BOX4A6dIm4ciP6zBbocCOO+Sq7P5ynQWiwRrat2FFCV6mPf
         MX5q/S/bea9WHumVL78U8Nev+v28l5+13tsgnK74HNpqBAZ8AU/IMrdJa+qw2oO0f8OB
         quUVgvMFhyd4dy+ppJjGDC+vt+V7tYo4XVbTDug0lst3HbUvfZOBpTxpqMlV5X9gPKj7
         siZnbmfbA0D+/5Y6o/SOoNm2Wjw+cs68uKGE+nmaYKJ44hkOCPJceKf43BTLJ2uIoU+H
         trpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127274; x=1796732074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B1gJGuacL52wq7GGZyxE4ATjeUCvSaH/tdxpaGeo23s=;
        b=bENFjd3Hk2vekJElWkrqMAjVl6ka0VHAZWPS/D38yjvFM+KjyUWuVYI+clsJlrFxhr
         W6rek1LMr0v3vl0wA6ZpoKzwLiD5Yti3MQylWxna4a2iTypx0kvoaLKoMbbJ+imb7E2D
         8O9gmauaeiVWj9wEgAWPyT3zJOiCJYh8QcqhlVnLXoasrNZdPqqOYYTpyvvv5WVpZ/WI
         Uy+ow4nK2SXrTCMnoQsn/dJvTEcb4mk4KTvdPwIdS7N7IlM8oJxXza6KdOQrkcih8WVF
         Ikgn3CrzvyMaiyznJwvZASDYNBgwM96nTUu7WNT1yUwbH4qkq8Gk56xjOnejLzb4Q3Xi
         Op4Q==
X-Gm-Message-State: APuU4Z+UsBTm7TCamcAHXypPuiSmKu+pZ//JZN0gf1Pp5xOHX+rocNBn
	hSr+m5TscvHyAiQk1n+7ddC0klBu4Vg7uFPYzIlDNoUJ2A+5y0BCEbhqLRLEPUqx0t3y50gSCdV
	HRjXd/p0=
X-Gm-Gg: AZFdTZeS3rrwf/0Z/7tAVlYNfhzcjbMFqWE23reVyPWZ5LmK3W2x6YnvBMkT9s5ZfLB
	GNYbHAL4QMnSnkGRTURiaH9uwZzJkqTntfXLVt8wSE7QZIae9N1xcWYp58sbWv4MuI/guKtaPJ7
	TNMe7x5PSKCGuNn71IkG9HxJTPZgVF38detSf8RaITRbqdeLBwHGKjSJCLz53Ylmh719camOnn8
	ntMMATN30/fqyxZQUx3hJ3VvTEJzv4byHnfTMBHgUDbpy1PZWGyQ7lHPH0frBjUXFwycO5gRb8o
	cLBiKtIeB1q1tdpbvR+VJAN9VSOasfDvsUlgxYS4df7RqvwovP4wEHcSt4aiL55gDwCiFUZTZ81
	YoPzfJ7Eoz8TrpA6zZzF6fAe2eFSduyNEuxlUQ6jkvwiwsXC6FSPP9KjtXv94/r7XkToT9d2Zn+
	/VHylwrRSEmN3bvula6bBYoaO4X2a8pQMPqQLXcUwpmD9FTojYZmd7iY/XCu9diGSdl1BsPvFah
	G4jeUoB5pSrABlhHnAKr3ZUeUOSfJHkOsRZ69D411Kz53wI+gkzo0H6ztJSodT43rGPn8pKAyiG
	9OaFCwyQSFQsoj9duVI8OUYy+27m/BGmXViM7demx1GRJFIVafpfRQx+42FKMJPgpffNtWAH7m2
	BB+RQMUTRdJHm7sKlGX2us365iJIkx2+88iyioA==
X-Received: by 2002:a05:7022:ea8d:b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5568f3c7bmr31965655c88.25.1796127274246;
        Tue, 01 Dec 2026 04:14:34 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1c6a:9ff2:e8ec:1ba8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm81548324c88.4.2026.12.01.04.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:14:33 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nvme-tcp: drop the queue's reference to a timed-out request
Date: Tue,  1 Dec 2026 21:14:22 +0900
Message-ID: <20261201121422.2330695-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201080300.GE26508@lst.de>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr> <20261130104901.2140780-1-yhlee@isslab.korea.ac.kr> <20261201080300.GE26508@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_041435_772655_6DFC30F3 
X-CRM114-Status: UNSURE (   7.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 09:03:00 +0100, Christoph Hellwig wrote:
> Please always send new versions in new threads.

Understood, and sorry - I had already sent v3 into this thread before
your mail reached me.  Every later version will start its own thread.

