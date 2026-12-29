Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B25606A335
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 11:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qxgsjzHy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=foZhkJ2U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLrAZ3Nn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=; b=qxgsjzHybY3WGOgsRZdbk0K2GI
	l3Qeiak1w1ORbVtojBb06caCMPLE4XH5R4kcqD3LhhIELY1oCmNHRvdmkIyUWxxgO1T12hN0A6lf8
	7aJUZSq83bx98fR67r8mUX58FvGCfixSE4KPcQX/lusm0K/b/zdL0jjuhqP3ZsaiUQGAHBCt4h9H8
	cTZEpROH4lyxrhpfTctKV/erirneS/ugsTXZsTOOgBI59yhpm4jtiVmdKeF4pSh0k3cTKdnNyus9L
	YyTDSxKG12UuJyM2X6hC1Z2UbVohkhMX+gLtXV/QoyRymiqE560FOLB6jo3uwpJDEq8jZ8p62R4bR
	tLGmYJ2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcJ-00000003rul-0aeR;
	Tue, 29 Dec 2026 11:43:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcI-00000003rtX-0xlt
	for linux-nvme@bombadil.infradead.org;
	Tue, 29 Dec 2026 11:43:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=; b=foZhkJ2UudYDkEaa6sV928N/5u
	ga/FH0grlr2SCiWY4xxTNEVptsvBktLN5v2b/aHS9txz/YczXWLAwsC7AjkJZ36Wx3NzSim3udb4z
	WlYGKL3WYt3uzTEmWMb3RgdZDlgvhLSibzz6sGfOVBYBoSrwSrfprzg5FxroCLkZSKMxCOP5k26J4
	KWtTpLvuNbU5jreoEOVeyHUp7j0IvwiNSPB6dPPgX0BKxA5skScDe7YFlLQ+cv6Bf18sKSK8aiaSr
	8qG7nmEtY+WmW3LDY4gE+gIgcshymj8pSoKNF/UVW3r+DxrAETnZpOO9O0ysrYkkHWYrD4LhAI6c/
	D18f53UA==;
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcE-0000000FZbr-3Frw
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 11:43:44 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6562140b3a.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 03:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544620; x=1799149420; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=;
        b=sLrAZ3NnHQTLN8LKxY3IqVpclz23GRHZYIvHSm3L9IYIm5vJ6CnLYoyvDlFvickwZV
         hYl+lLy9mQb13eoqBJISb6aSwq1ejhuFndpCItYXQ2/1bGAWqi4ngNiQfBIlHEaZQ1k0
         QuJXNXit/KhsHhq6Haf52LZaPGduAM7e2WhvsfKJi2gZKrHqHhrVwaWeVVR0WHsJTAGT
         k7XCqTZQZ+ufu7BD6xlkvwNZso1RpkueQt2p0Qq4j/Q4MiZJJqILh5NNiOwyD6uvMm8+
         B9qIToRatz3g/LQDiDTE+NvrQ1xFxy4iN0Yqkz6DDJ4S5a0LlsppjHzIcL0LOPNsBcwA
         7OBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544620; x=1799149420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzA8dKZFUourNTzGyLfphmOv6f7Kb/GP0ah2/+Z/izM=;
        b=K7KcUKCDHZ/DVRVr/gWKpSyO7jsN3aB3eQk3XZrQFjfoarayQefwQQlCMjuhtI2tel
         O9SPrHOUmlrD5CCG99GVi6THp+/R67w2QLjIJGRkykZFrXZ9f3RFTWj2mukZg+NZmich
         ouKyrWomn6NX1txJT5NX8wec9ZyxngScIxElC6kIw/dvF1Wcjni4bYw0fVh6Gyj9lp8U
         kLtj0twk+fvKNZc1/OGqyz8dYrE0cKGgb/bYv67HVJEMaaS6NAIaUzKQZ5eavrr+bkHv
         kI8Sq3SiTOSIpDT5QSz+gg/r6WL4Xk/OaGk2GgMi0AAtqiJTFWSV6flRsRnDWgdbxSqj
         4dtg==
X-Forwarded-Encrypted: i=1; AL+hErHaZX/A2EHgFIrtJcQSHB7bQXgCGYW3oi9utmusuwauGdgSlAi/eq0aSvtIYA1Dua1J++LPTInVeMt6@lists.infradead.org
X-Gm-Message-State: AB4q+uGgqRbHCJkM9Y/97QBEikB4ad14INoAejld/R3ZzfCdNguVPbMz
	dMVKodlVTNAlj3l1ig3MBaLUo+bVgaU6hSZU59llLaU/EGG7I0gDJC5L
X-Gm-Gg: AZFdTZeDc7/6C1jmKeloYTAJDhFZ3hM0k7Tzyda9frjXfX/kisY80uIBcVTC53490V2
	zu6ayqK4wWWw6pTOIys280o5ZW+4ickOlZeLWnPJuGLWfxi1ZhrKSaFoFE3S//qfojzbQgVO8gO
	hlHm5wkw+uItMCaWn9Pf3VCESnFzg47BXrUaPNjZecdCv1/z7IsN71A/YDWJjiItqR/VoJqJ0kr
	AiRn6khfEb9uWDGoSLCT9HTvzEFs3qygpcZsbBVLDF8se+iJIuV2obyZY7FhomIBcaEkZAhyymB
	PyZDxPmueHHfITlrQEGkdkdqYtbmHDGFQuyCu7nC09l/t/6rQ7qtkbE+ptXb+vNGpgqQwwySNT3
	Uiga2PzgCTU+TustRltpiMXOGywRUMy4Igrc2mJHCY54JStWunCKX4fgwdHNca0mTZnSj+GyLBX
	RfHt+/Z6uVRQxxnaTPXAVGJ2SEq/K1GOygHc8aLxskCXJLx08kdCuhlIOU3k2Olo0A0Yz849sdd
	oO/6GqJqXeCUdxX2RL3ILJwPqJxWxUL4QwGnRR7fVQwzltw0m/OJe7Hf0q2x4fibDPLjmHFK+jg
	h3RMetd5OUAtgZYaoboz92mbh9ubHLnEyxImckRFK7f0KcHO52Don4RPNXfhJ+uceSaMu1l0OPU
	=
X-Received: by 2002:a05:6a00:b8e:b0:8f2:2cb8:2f90 with SMTP id d2e1a72fcca58-8f274e224bfmr19008953b3a.45.1798544619648;
        Tue, 29 Dec 2026 03:43:39 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm22386063b3a.16.2026.12.29.03.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:39 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] nvme: emit capacity and read-only uevents after unfreezing queue
Date: Tue, 29 Dec 2026 19:43:29 +0800
Message-ID: <20261229114331.694765-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114343_228454_37A4F17A 
X-CRM114-Status: UNSURE (   9.62  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

nvme_update_ns_info_generic(), nvme_update_ns_info_block(), and
nvme_update_ns_info() (for multipath head disks) call
set_capacity_and_notify() and/or set_disk_ro() while the request queue
is frozen under blk_mq_freeze_queue().  Both helpers emit uevents via
kobject_uevent_env() -> uevent_sock_mutex, creating a circular locking
dependency with fs_reclaim -> &q->q_usage_counter(io).

Patch 1 splits the resize logging and uevent notification out of
set_capacity_and_notify() into disk_notify_capacity_change().  Patch 2
keeps set_capacity() inside the frozen section and moves
disk_notify_capacity_change() and set_disk_ro() after
blk_mq_unfreeze_queue() at all three NVMe sites.  (An earlier attempt to
break the other end of the cycle in kobject_uevent_net_broadcast() was
rejected because avoiding blocking allocations under uevent_sock_mutex
is undesirable in the driver core.)

Zong Cao (2):
  block: split capacity change notification from
    set_capacity_and_notify()
  nvme: emit capacity and read-only uevents after unfreezing queue

 block/genhd.c            | 35 ++++++++++++++++++++++++++---------
 drivers/nvme/host/core.c | 35 ++++++++++++++++++++++++-----------
 include/linux/blkdev.h   |  2 ++
 3 files changed, 52 insertions(+), 18 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.49.0


