Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2D2606A683
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwUCBC55;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xhucAVL4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BsfjifJGTWrlgS+KASYXxVyfDrcy6hIajcvq87EGIR8=; b=SwUCBC55R3vINmcyRxwShaAFIa
	tRxIoqwfV8gzC34LA7vTpX6s6Bg/nMN/GEiN2s4uSDpmDWMTiCmtQy8DQdbSnqjNdsZx9sdpZrtwL
	Cacln7xDsJVXTI7w5PrX4QGstlB9gDiTJD1pesOd6Aya/ggNuz/b/XBTjEN97pHuYp8y2AlWYc6Zx
	L5J9kZbRyeletmD1iqbpL86k+XAH2B8Rc55TD+k4PbmgmJghzbZSnxhZwzMMjDSWl3tcEyLfMTKEM
	egZ42ZSVgcUwfZSZD7pawdJoSVetL4imF9dIeJQrjoiTu2y7OvyWfAeOaGwuYz7PUArKh2mVhm9oo
	dXEkQfjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVc2-00000003rlW-1xkb;
	Tue, 29 Dec 2026 11:43:30 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVbz-00000003rkk-1HEK
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:43:28 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2739913b3a.3
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544606; x=1799149406; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsfjifJGTWrlgS+KASYXxVyfDrcy6hIajcvq87EGIR8=;
        b=xhucAVL4RsJlT/46sEr8InbeqBr3rJJEKa8PIACy/2MDOQ803T7YQyA+NcRJyzJRor
         lv15qG+PjewYvJo6FVVPjzI85F6ME0sKQW9PmO0PKhOufmU9geRD72FNBDe3sPazZf5+
         9HWNVZ8x9lRHtLQjED7GBnZ07Fi99tFX+qIw6s6Ee+QnZ1bzGN4GkDG7xYw1E7hVtcAV
         0786m4hLhm6ix9eQQVk2HBbWd8wXjTh9GwIDm4pc4kIkO6r9h95/N68mfikeeK7GHzgL
         YNlx2aO9qy27xideY+bsvIrHREmn2LmrI6a0CQEW/ScoFbp5N8lK12itjCsOhxUjJXcy
         3xnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544606; x=1799149406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsfjifJGTWrlgS+KASYXxVyfDrcy6hIajcvq87EGIR8=;
        b=R/4Bpe9gGtoqHPuh4hsJ/vBPs1E9Q2qYIruBPE2VaYEVwXCUBi66QxUA6YwKKWSC8r
         TXVXv80KnwZEQNa+13C0Geal8Z8azTPTpA0LBBSPhIvsN5Z87htr183gtZgo5AFfr84U
         TCHNQB6K/XuglDEXgS6+XiGD5gFTh7gciLO5M0dCapU8yKqldgEG/ROkCMARBwIi6Kio
         I765e8Ao9qOUytj2HX1cubcwrtAnNC7blYuYp+wrE0jHPKOwXgqfWH3tZcvCFFlMrT2o
         UKazO/XXws/5P3pPknSiFj4bWPKsVaFMawBKXRfroJ2vkEfdQ9T3MukI9pyjcjG/ka6X
         bk0Q==
X-Gm-Message-State: AB4q+uH/qcjrhgIuUrB1kOkDw50m7DnRfK4MgMOB5618vGnoXxblME/7
	Qlwf5LgPsBV4gxJfZvQ42Ir+Y1h8DxC7vGLqjESao7an36Ak0Kzxc5sY
X-Gm-Gg: AZFdTZd+2yx9Sy4qD4gwvNVQushHotWotAm7bXVTZjwtFEvwOq3BM0p6ZXxnwjG6FJv
	vorOl9IYi5f5+iwdS2XvEZt/XcrI63yb77BsuBQujdkYLAHN5cg9kdB5LhUAE7om+JhE8YAVDbl
	pF82uT/6z3OdJtArsAKWQNecJCfu+ctMpQLTouvDS/bAe+pE6F1kZI8JSiMQEBC1yaKo5V6QIuk
	MR+bc3ITkueTWXp2JLyilkk5WeBg5/+1Kqc5lCgHJKHrhA5w1Ew3WbGvO5alcg5rwKeNMeVqLbn
	g6CmyhWkFKoh+aCh07PIRRU61t2MDS78NfObu5oOTygLejV7sDnXRND6TfUJasIfbBdYFCgZZB4
	pnynLIxui+aYnmPVYXdIweK7nZNdyyC2S763+51JcorSXhy0QAtYxnoAt5s+Od1SuEWP2U4kMYR
	rbuFsmb0O5mrrcolIemtDFE7fUbEqiIFSgg1zIJ4t+JpvVNnsbUei7TKhC/vg2TjeepS8sZt1BB
	iLRdtSLUiPv11jktz3uozx7Sj1v2FrcuI0jfKNRBPea4dGj9SV4ONhQEXsNuyBNNZfF7TrZ14AF
	sPPY2adx0LkyhAoA4IZeBrbh8BXwLVeBijIwn2+DhXk6HwIuS/FjyLfj0/SCinXWIhZ8+otoIFQ
	=
X-Received: by 2002:a17:90b:2686:b0:3bc:a88a:5b99 with SMTP id 98e67ed59e1d1-3bca88a5ceemr2521364a91.35.1798544606138;
        Tue, 29 Dec 2026 03:43:26 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm8113895a91.4.2026.12.29.03.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:25 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] nvme: unquiesce admin queue on teardown and failed configure
Date: Tue, 29 Dec 2026 19:43:18 +0800
Message-ID: <20261229114320.694475-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034327_391752_EBE5AD63 
X-CRM114-Status: GOOD (  11.09  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit e7832cb48a65 ("nvme: make fabrics command run on a separate
request queue") moved nvme_unquiesce_admin_queue() inside "if (remove)"
in the TCP and RDMA admin queue teardown helpers and added an explicit
unquiesce only in error recovery.  Subsequent commits also added
out_quiesce_queue error paths in admin queue configuration without
unquiescing on exit.

As a result, ctrl->admin_q can remain quiesced across reset, failed
reconnect, or failed initial admin queue setup, causing concurrent
synchronous admin commands (such as nvme_scan_work or ANA work) to
block without a running request timer and deadlock controller deletion.

This series ensures both nvme-tcp and nvme-rdma quiesce admin_q just
before starting queue 0 (preserving the guarantee that no admin command
is issued before nvme_enable_ctrl()) and always unquiesce admin_q once
queue 0 is stopped and nvme_cancel_admin_tagset() has completed.

Zong Cao (2):
  nvme-tcp: unquiesce admin queue on teardown and failed configure
  nvme-rdma: unquiesce admin queue on teardown and failed configure

 drivers/nvme/host/rdma.c | 8 ++++----
 drivers/nvme/host/tcp.c  | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0


