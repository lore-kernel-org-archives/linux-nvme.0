Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFD7606A680
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 08:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UOqXyf5A;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nPoGA2Qu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WnqZHUVfLlN7h7Cd6BscX4mqSUEinMwbu7GrqG+S9B8=; b=UOqXyf5Ae6VPSdfMgoZDz+gCCB
	EDQ1tiRavVkCaTn7K9rp8DDyWYqDYbHgeVOTeC8k2WSqtPE6Jj5zufhAtFy8PnAW/qJ15p0SxZjDU
	beF//dsmXXB2V49lLWbumyzNNfUwlvKSVW+Uh3j7G49UIyVujLb8NzskTWO7/lA7tb2yDPhKeQZ6M
	D1XCYit/1F9qWgevkC5CPmqMLOi3bBE9R5ok71/p1CGO6zkU5ZlNzPhjZyufIC+A/SslHk5K277vD
	FKNuuPt1Spwg59F5BNnRTIijGXEsOxOUEnWkBiug+tDgdPrmVqL4ppPP70JC4iUHfgEMpRs2v/htm
	cTWTMQNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70g-0000000G5MN-3VBH;
	Thu, 17 Dec 2026 08:38:46 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe70c-0000000G5Kq-2Anh
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 08:38:44 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b439e37813so292598a91.3
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 00:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496721; x=1798101521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnqZHUVfLlN7h7Cd6BscX4mqSUEinMwbu7GrqG+S9B8=;
        b=nPoGA2QuH1w8Z5MF3W3bOH+sOY3oG8D0Zyj1w3KY+QSPbOGrbHvsfPdm2MnAcNNCZQ
         dCA9SjgCPR2DXctAb8NbbnLGB3aLZ8AytJOIMl/UTKmKTTu2PkKUAveIdg61REWIoGwt
         v1ITNmbF02+SAme2gjS7QhcCB6VTglvWsb7JNtf4wPT2tfG06clHqaqCpEx4mek2Atm+
         nZSWTYQh6yFKmEOvIYgtYV8mEsLBdwnrLuMNk0AZwR75mf6Ep+5u6xjt6WzOEDdm3McH
         1WbEJRAFfseudHyTk7CbWpg0XHOm8ME6qPMl8Ma5/64w9IRYiKcG4n8VMWUQVrFjQVle
         CUuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496721; x=1798101521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnqZHUVfLlN7h7Cd6BscX4mqSUEinMwbu7GrqG+S9B8=;
        b=1UH7l7LBDuQ3L3TaV237RFLqBJytFt7Fpq4hmrJMX3ECCOMVGSS6Tiw1nOyCpvSIkg
         gUvjvj2va1IF1fW6/ifiO7+it8gDA7tRfUpAOc1a+UsyV60LNfB7rWxYWFj2NGvZSM8X
         H7d/H+BlgcnNyO/sxUDJi5qJc2GgvxU/vImalmk7t5Nyx1mGucXEVX0dAFbYjgDkCx1o
         BIqr0v++OI+eHmzC+BhTCyPs3mP1hp6BTtZ1XWGmwl6MUeXql7j4IxTuFsjdBgFKvm+H
         gKw4D16xrSumZ6fEYemlRBlR7qIvh6KuHkHobMEVJbZPM8uT2w5RHcTJUuEOMeJJXmWT
         umIw==
X-Gm-Message-State: AB4q+uFRiAJ7SxQzvMV0l8aObcuUGU/q2t9PlmXqsqmAecHm/6MByagg
	CnWk4TKc8Yojqs2QWvWWNm71bll/7H5x8XlnbyslMfNw3wYxMbzMt9t/sAzBqh/hUjU=
X-Gm-Gg: AZFdTZc8OgWinC9for+qAKyOLjDm7p7SobTEf32Rsf4Fe0riRns1HFT9sSpRjMHYdpe
	/Ql3cNIx8Ml1fNIKsfxkdyLKaYFpqAAjlpn6z6JVERLJ3S96nqMz9V7cIE2eduUD2S21Hhhd1rD
	qPNnCTqSs5Zgamj7CgX3D59L11OHSYKL+6VfKbV/T97lD/Q9BtrTlQsltKxTd69ORvbPCVwX60/
	6VVpvDf2EjzGBWv78xaSQWqoiEn61t4qg0novt//OznFHklHKrBo5QlraQcum9sTNirhLxXZ5oc
	BWf4iWp8H0tuPUxFERFxQYJEceMec0RkgmkTmUzDQZpnBi2vrZc5RQH776/1lwBTNIyqHros2nW
	289Rx/4ak8VNJB8iGxcSKomNRcs/hv12kWGc/N0QIrAvtLD1Vz5k0sLCh4v9aufU09rsfIWhEtL
	Po4GpJ6WUu7/XrAln6DPr+MlBVUd2FzGfJq5X0zbS3V78Qdex1pesWrWqQGKjdJLAbJOEYa6p1N
	cYT5Hcqg9uguq5J86kQ+GyHKp5Jt9C978z6XCiUgCaVuVAgcgZb55IXSIkC9PiG8mMNH2GrpnS3
	88ZntS3QUy6PiLYnhE/uTY31vvWGeeuAo9LxckBpo2b2jGszjuVp9nfV5kkBdw4Rrb8d/71xrcX
	9
X-Received: by 2002:a17:90b:52c6:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b96ffdb5f4mr688977a91.48.1797496720971;
        Thu, 17 Dec 2026 00:38:40 -0800 (PST)
Received: from Ubuntu.netapp.com ([136.226.244.164])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7459410b3a.11.2026.12.17.00.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:38:40 -0800 (PST)
From: Martin George <martinus.gpy@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Subject: [PATCH 0/2] nvme: bound ctrl_loss_tmo and clarify its show comment 
Date: Thu, 17 Dec 2026 14:08:20 +0530
Message-ID: <20261217083822.8174-1-martinus.gpy@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_003842_970784_B91C750C 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Martin George <marting@netapp.com>

ctrl_loss_tmo is accepted up to INT_MAX and converted to max_reconnects 
via DIV_ROUND_UP(ctrl_loss_tmo, reconnect_delay). nvme_ctrl_loss_tmo_show() 
reports it back as max_reconnects * reconnect_delay, a product that can 
exceed the int it returns; the show side was recently changed to clamp 
that product.

Patch 1 rejects such a ctrl_loss_tmo at write time in both the connect 
option parser and the sysfs store, returning -EINVAL as reconnect_delay 
and fast_io_fail_tmo already do, completing the bounding of the fabrics 
timeout options.

Patch 2 updates the now-inaccurate nvme_ctrl_loss_tmo_show() comment: the 
store-time rounding it describes is rejected by patch 1, so the clamp's 
remaining purpose is to cover a reconnect_delay raised after ctrl_loss_tmo 
was set.

Martin George (2):
  nvme-fabrics: bound ctrl_loss_tmo
  nvme-sysfs: clarify ctrl_loss_tmo_show() comment

 drivers/nvme/host/fabrics.c |  5 +++++
 drivers/nvme/host/sysfs.c   | 22 ++++++++++++++++------
 2 files changed, 21 insertions(+), 6 deletions(-)

-- 
2.53.0


