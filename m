Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3A7606A683
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 05:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJtvS1nF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xc7NoDSi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=; b=bJtvS1nFioT/ucUF1XOxZi/cry
	oJL2zbDNesWfW5G/pzFhAJ43uI4k9B8fbXeVizo+vVge+TjUOv8+lrawDc+ktUU5uKm569agJJF58
	9AXtW1IV5DL37ErjQTAKQUgp6dOxGtNSaE3keJpd/auPd5V4BsLSxHrhJecD3l2qAzF97VCmyaR6m
	vcGLsEhrjzmtSB4W2SAbCq42NiQnqnooo4PgmC1bB4qk20SGtelanHlybi0bKsYZuJuKAzIkqpkgf
	bsX/4BOMF1Np0z9RgCbsORPNnkvy3edNvAHffW8MiNFZPDcuKKIuDsuIkj1GuK3GDn1ZeFopMAOXc
	Po3N8qWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8K3-00000006tMI-2yQi;
	Thu, 31 Dec 2026 05:03:31 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8K1-00000006tLf-04Uz
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 05:03:30 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3bd0f5f2336so189706a91.0
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 21:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693408; x=1799298208; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
        b=xc7NoDSi5OIr64HZZxZ4/qtVcBWF/kEunXJnV5dIZsO5C/yYtHA9Z5jMGGxiyfxMnz
         zJKrtAVNHyMd3wRhamZHx0RKAloslQrwSNAmP6KFX2RVo/DgZjaxiBwpFQDGpKF1FEGM
         m8cYmElMzdjGMs0SGe35IGk+DQUtxzvR9omaqUrHX4hnnmZrWO6TvuPPaNadaan7ov1x
         QNSdrFzu5s1Itmb5EHHJNX1XbGErNcdraEx+KXrbDyI0uU+2Ex5YXLhO/7GkOV65oWc1
         NNYPKccAzAGvsAEm9Q6aGcCN+Wxcfp7vCwVYpGOGhzclkjZuIvJKh3/7lOFR7a85tese
         YOBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693408; x=1799298208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Al3hu9jqBre+1th/ipiAgz6MFBrtyPNl4WaxUU8fGm0=;
        b=tQiCKTmMq/BTZN/2iQ4WxAvYhrc4MPotMWnZsbPwxHyeAmRwYXcTcAcGfv7xvO1hTE
         Nt+XglFYHFQsUPgwfj8qDoCAY4PyypNZnD9E9RsKbhbfowgcvBxBHpc5qIaj+chZvIb2
         3cdxi42Z8xita/dWVLtM+5HxebdIqqxW4FN0qQ3qjbHG8oiM94xJzBSqgkaUGVnTMi3O
         oFdyOhwxT8MWgHYBHP/rcH+1pnI/fqvBJ4oF4JR2rn1N5QJNkdZThIxMltK079Tzo4d5
         lC54PZszdbEkU2eiMZ4mbihR7rt/fKCPLwdFufuTTI1CEHvKYCbJNOFYx0tfsvn3KxRz
         IfOg==
X-Forwarded-Encrypted: i=1; AL+hErHDPC5Nl9wB+Z2lZOOgylEWaPXMHhRtCOJTMFP41CikMM8kCqd26+9z6c4DjdI3N5qznBmNKgIxF+SB@lists.infradead.org
X-Gm-Message-State: AB4q+uG8ZOPJ1J6MydqCvvjCR5ZXcvdoZxfvtN6vytL5iE5GvCZiDPOB
	BKPz/89rl/4JAaSkCkodpxTdRaJxHlOrU93+h6l9Ur6pwjn/35X5cRRz
X-Gm-Gg: AZFdTZeVYGLAmq8YEMC/ttkRVFVwjK3DbzmBOaVf5+paqOXdPqN6UR58pY5GDoWgW0q
	AezS5OnuFz1GJO4Dn+UqjLIhIvn9sG3CNztFUr4msPycYuKoiJ3/ejJ2uaBX35C1Huh510oas1U
	Fi8EyaaEONflCqj4YMKQvs4v0gJa+H1uMTyytwfJ7jxNf7ZiTsvzUaqc5DbkXVTJRjkkjMLk/Jy
	eeXZg0xpXbY7lbkhUgYXcv5JhyxA61rlAzY8AeXITzOBaZu9SkPihxmc6YZZDApk8gbAr+k2nKQ
	tNDqqMnOgh0v3aAmjKsHf76iSZgxMe3zAhj52JxZEJGzLAzONfkRI1I5FIcU2BF9p8qLjKxcv/p
	iuQLs+PGMwY4LOqCF9KiWkRWv/f5XyVx0Egyb8RPEd25vIV36C0FmO1ymXeM95dOolpHVVDdl/d
	azgU4pP6KtBx0AxqkQyY89o5o8t0GlKca+b81JaG9/GWYj65+q4uocnrqOJ5ATstbCCzIKnU3jR
	I345p3q+UpXYFpBZd+yKdgKLRB6E0+jzkvfFNTTARw33A10fBP85KgDp83YdrQavks0SDTvcpuR
	+4yIX9JtQuPETakUhYJVgnZXdaiFlzJB/IfEg36uxPLVBIA8MvabRAT5JKH2GYsOmz6ykyf/NJY
	mDqzw9piAAgoD7QsUQXCIq42SMg5tu3VBDYOb/W/761HIYd2DR5ly0rmIlV90SX0ulQxE+tVesr
	4AN/FTM6PNNXjgsJrQOZvkCCaa11/OwhEPFlf8twNY3dThUVrAO12LtB1kHVrP3pJGTo1xMUMgV
	1gLVjNwpmVGKzTy9z8NLpjKhC91F0eTyA==
X-Received: by 2002:a17:90b:3ec1:b0:3bb:a714:b459 with SMTP id 98e67ed59e1d1-3bbbb7ca3f4mr20917563a91.33.1798693407718;
        Wed, 30 Dec 2026 21:03:27 -0800 (PST)
Received: from desktop-ukjw9at.dns (ec2-18-136-141-157.ap-southeast-1.compute.amazonaws.com. [18.136.141.157])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm25463690a91.1.2026.12.30.21.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:27 -0800 (PST)
From: Bin Luo <luob87709@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	cel@kernel.org,
	kbusch@kernel.org,
	hare@suse.de
Cc: john.fastabend@gmail.com,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-nvme@lists.infradead.org,
	kernel-tls-handshake@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/2] nvmet-tcp, net/handshake: fix TLS handshake teardown and module unload races
Date: Thu, 31 Dec 2026 13:03:15 +0800
Message-ID: <20261231050317.452-1-luob87709@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_210329_064469_C05A555F 
X-CRM114-Status: UNSURE (   8.43  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes module unload and teardown UAF races for nvmet-tcp
queues waiting in NVMET_TCP_Q_TLS_HANDSHAKE, and pins modular TLS
handshake consumers in net/handshake across asynchronous tlshd
completion callbacks.

Patch 1/2 captures THIS_MODULE automatically via macro wrappers around
the tls_*_hello_*() entry points and adds an hp_cancel hook to
struct handshake_proto, ensuring all modular consumers (nvmet_tcp,
nvme_tcp, and sunrpc) stay pinned until ta_done() returns, cancellation
succeeds, or socket teardown destroys the request.  It also updates
Documentation/networking/tls-handshake.rst, kernel-doc return values,
and net/handshake/handshake-test.c KUnit coverage.

Patch 2/2 cancels pending TLS handshakes during nvmet-tcp port removal
and module exit, checks tls_handshake_cancel() before releasing the
extra handshake reference, holds a local queue reference and checks
queue->state under state_lock before arming tls_handshake_tmo_work,
serializes socket callback installation with lock_sock(), and waits for
nvmet_tcp_queue_list to drain before flushing nvmet_wq on exit.

Changes in v3 (addressing Sashiko AI review on v2):
- Patch 1/2:
  * Replace opt-in tls_handshake_args.ta_owner with macro wrappers
    around tls_*_hello_*() that capture THIS_MODULE automatically,
    covering nvme_tcp and sunrpc in addition to nvmet_tcp.
  * Add Fixes: 2fd5532044a8 alongside Cc: stable@vger.kernel.org.
  * Document module pinning and -ENODEV in
    Documentation/networking/tls-handshake.rst and net/handshake/tlshd.c
    kernel-doc.
  * Extend net/handshake/handshake-test.c KUnit tests to verify
    hp_destroy on early -EINVAL and hp_cancel on cancellation vs.
    completion races.
- Patch 2/2:
  * Fix post-submission UAF / live-timer-free race in
    nvmet_tcp_tls_handshake() by holding a local queue kref across
    tls_server_hello_psk() and arming tls_handshake_tmo_work under
    queue->state_lock only while queue->state == NVMET_TCP_Q_TLS_HANDSHAKE.
  * Propagate the nvmet_tcp_tls_handshake() error into ret in
    nvmet_tcp_alloc_queue().
  * Clarify the commit message and nvmet_tcp_schedule_release_queue()
    comment regarding nvmet_tcp_tls_handshake_timeout() and caller
    socket shutdown ordering.

Testing:
- W=1 compilation with 0 errors and 0 warnings across net/handshake
  (including handshake-test.o), drivers/nvme/target/tcp.o (both
  CONFIG_NVME_TARGET_TCP_TLS=y and =n), drivers/nvme/host/tcp.o, and
  net/sunrpc/{svcsock,xprtsock}.o.
- scripts/kernel-doc -none: 0 warnings.
- QEMU KVM (KASAN + PROVE_LOCKING + KUnit):
  * KUnit Handshake API tests: 17/17 passed (0 failed).
  * nvmet-tcp TLS teardown / handshake_done vs. rmmod / timeout /
    concurrent connection regression suite: all cases passed, 0 KASAN
    or lockdep warnings.

v2: https://lore.kernel.org/all/179828528297.375.18240648583500908070.nvmet-tcp-tls-teardown-v2-0@b4/

Bin Luo (2):
  net/handshake: pin consumer module across TLS handshake callbacks
  nvmet-tcp: cancel pending TLS handshakes on teardown

 Documentation/networking/tls-handshake.rst |  7 +-
 drivers/nvme/target/tcp.c                  | 63 +++++++++++++--
 include/net/handshake.h                    | 29 +++++--
 net/handshake/handshake-test.c             | 55 ++++++++-----
 net/handshake/handshake.h                  |  1 +
 net/handshake/request.c                    |  6 ++
 net/handshake/tlshd.c                      | 93 +++++++++++++++++-----
 7 files changed, 200 insertions(+), 54 deletions(-)

-- 
2.43.0


