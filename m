Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A13606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 00:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oGaIrt+9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlFiAoBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rXQixeDPs1Y/85l5tc6DewXBJzeF5HlI3/LSVHNuYi8=; b=oGaIrt+93YGXbDjF91PaUM74OX
	ZQEB1+eLnEJXyWP8TgR8Elrea4w21+xc8rL9qZcIOj9geOTny6rb1ynGZr2fueMAKnYU5j7Yd9+Zq
	09LRnr8Pmm11Dr2/u/BbjfMqdSRWrkTkHgCQBd+tfzgF9ng7gS1acDEueowQHE1nzm7yRkNB/atDE
	LdizMsdlSP+B6Sp0IBVV2Cj24OLFPy3Hdo+CYs6bHckQjfCxiCyRSsu23yuRHCpnbQpVBIHdYvimR
	0AZVyXe6o+4UAqRivO8agMUKYqSchML5BLYOhzKb/k5tq3s4iqtpNFMViY01I3wyJjx3kQvkuex2k
	fswc+0yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFWA-0000000GqSx-0yva;
	Sat, 26 Dec 2026 00:20:14 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhFW8-0000000GqSb-0WAS
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 00:20:13 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so3509980b3a.0
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 16:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244411; x=1798849211; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rXQixeDPs1Y/85l5tc6DewXBJzeF5HlI3/LSVHNuYi8=;
        b=GlFiAoBFxbRAjOIeyIvEdQKglGPv6WMR3uopUKiBZ8ZqnkX5Ix231Swtka0Xm0YK5V
         hbWRDPgns3sjxkBOWr3eiPwSlspYZ+L0+hIqQn540Vk0ff18cBqxSVfm6Ifrmzt/2NfB
         xNf1Ow4e7hZfU/Fp7uiXBVVh7HjLNlUgR+0dgyjf/yqb0ZOuv7prx+le6orsz8CptPgF
         G9RAF0VS9TVbAOmnMshrdLZnt4aFkSKIlKrvBw4Lnz3Kd+mM1y9x9L6f01x0HGyx6ggz
         i2iKJFSSunhk7D3pBrjqOieHcKWM2wpcJFGHKUbaivyiauc5og0ocvRikRv2ASEfNI8A
         9t7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244411; x=1798849211;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rXQixeDPs1Y/85l5tc6DewXBJzeF5HlI3/LSVHNuYi8=;
        b=T8q0jka8qYH9u0ti5YazzyalP0raPpVR34A+igDxMKtg1dGPFOZSX4R//MDIe0zqfD
         rZmUPNfnWaHyiToG1YPpbAJM4x2HicTdihOIj5ARUeQ5frCkpkymFnaoTTTnPJDTRdqt
         ehIfECNHouQlqkPSL8TkGEheWxQvWPMS+GsuQr19UN8Hz+n7Gill04P5OGA6U9i3bCeh
         UXrKWR6oyoSFPjKxyeKgLbsgISN6vzL7ul4HqN5s7zaDQ3mdBUBxiEr94nr9bHFwODU+
         qpptbDwyeQ7yLPzI174bo3GFMrmzY8C8m2mN+Iip8aL2ywfITE2Tz9QmyeZpUEIGG1S8
         2Txw==
X-Gm-Message-State: AB4q+uHAocFkRoy8FDuWHt/gLSV1cGJy/J7FnUwrEZtiqR0VCqy0sI4Q
	Abqpe5WzqOxd9pg7MW83pKEwHty/jqOf48yKdwdSvLQmkS7/vzgR6GwQ
X-Gm-Gg: AZFdTZcH6vX53gUy6/CAyF1sI1DFee34yLtDgwkSiKswE4TyNxIm9tVgKF9cut7u54Y
	t0lHZ9v3PNqiBd2NPhR3W0yF1/rqnuHAHwYC8oCp2gko2MXEXd/E0n7s2dLuOT5HYLaaJBgGlAC
	eeysRqy2GFbxR3bCV0ARo1Gw0r/u8QGMPp/svnMkak2omM61GC7ztgVNMqoa7+XWwtCr27riTq3
	dlRRKRvDjasxO2bWI7D2pwj4xAO4hkQN/inmFBQLuDrQ6Vuemb6GANJBfB3axvnS5gpZiOP7grK
	dSh21mDc8DdU617my+4PI8/+L/Pj51x8Z5PWztSIh8nsDjc+sBekZ8ggo9dgDYGcTkZWYhwdXlJ
	CTFFmFl191LyBJ9ljVfkjVJIWMBVk008euQo7fkTFCs24YU1fN+MeuPoPRsEFcvD3UfIJEk+1h7
	/MtKp24QktRFRBXiguC12Qan41OgvLivc+AXEh+vsEmSPTUFvhVZbQ+TKMx5J1xzrN23mFXOIrb
	zhcYnQBwiCC6CubOcPrE2thWdjKsky4117aEgfgjSfTUf7fCWAvYStrkeZ5bJcfLtCfnkXibXzA
	Ac89cCh1vnEht30zCXw3pDJccbTmvpM+yzMxrJQrWum1DvHPzsU1iN00IIi+veLiYRnnIRRXfdT
	5N7AhZcyTVpJUakHcL48X
X-Received: by 2002:a17:902:f684:b0:2f5:9ff9:5c57 with SMTP id d9443c01a7336-2f7722fd2d4mr111605515ad.27.1798244410948;
        Fri, 25 Dec 2026 16:20:10 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm111115415ad.63.2026.12.25.16.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:20:10 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] nvme-tcp: harden RX path against unexpected target PDUs
Date: Sat, 26 Dec 2026 08:20:04 +0800
Message-ID: <20261226002006.3608750-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_162012_189863_222F44EB 
X-CRM114-Status: UNSURE (   7.59  )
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

This series fixes two RX validation bugs in the NVMe-TCP host driver
that allow a misbehaving or malicious target to corrupt host queue state
or trigger a use-after-free:

  1. Reject unsolicited or duplicate async event completions on the
     admin queue before nvme_complete_async_event() schedules duplicate
     submissions of ctrl->async_req, which otherwise creates a self-loop
     in queue->req_list and hangs the admin queue.
  2. Serialize TX and RX on queue->send_mutex and track TX completion in
     req->state so premature completions, C2HData PDUs, R2T PDUs, and
     short successful write completions are rejected with -EPROTO
     instead of freeing an in-flight bio while nvme_tcp_try_send() is
     still using it.

Zong Cao (2):
  nvme-tcp: reject unexpected async event completions
  nvme-tcp: reject premature target responses and short writes

 drivers/nvme/host/tcp.c | 180 +++++++++++++++++++++++++++++-----------
 1 file changed, 133 insertions(+), 47 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0


