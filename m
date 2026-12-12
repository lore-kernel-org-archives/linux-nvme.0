Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2778C606A334
	for <linux-nvme@archiver.kernel.org>; Sat, 12 Dec 2026 19:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U17ZH+z+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrGWeOuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0S1IZ8VstC0IySarrMICoEB9OG2LbgX4Y0jTVBPQpeQ=; b=U17ZH+z+3Pu3YeVy08t/oXbQvA
	E3ec6TjYeUmHWIcU4mGRPut7MK95YMWrd5GdSGzk/xR1mbagF9h6GnqeiyXnassE11IOAZVeTT372
	Kri+6VD+QDqgYd32xBxmI/XcF0q37Cc3gvLk4M/r5abK/PpKYbCZcH1toZzzoCAeYBeCybKVYTAqP
	9MWGKMGiXuBMX7CL5G/R9H24X/gvDI6lIS5/KqU4slY7VTFmBw6WK7bR2L0S2RZ/xbkKCNsIfKNmv
	2ebsM3mTA0MhCME3Sc4mKV2fvSu13mUANZtadCThn5XipBAm+ZO5J7jvqfx3ZZfXwqh/L7BAQQgox
	rW4HGkIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSOZ-00000003UOn-2qPv;
	Sat, 12 Dec 2026 19:04:35 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcSOV-00000003UOA-2tbo
	for linux-nvme@lists.infradead.org;
	Sat, 12 Dec 2026 19:04:33 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-386d1859e1cso1564602eec.0
        for <linux-nvme@lists.infradead.org>; Sat, 12 Dec 2026 11:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102271; x=1797707071; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0S1IZ8VstC0IySarrMICoEB9OG2LbgX4Y0jTVBPQpeQ=;
        b=IrGWeOuJGKmXgLKJtjUulNYH+LY1DwIrMlXAfz6B0oBSOJVImS54bl51HPykH5OmIJ
         /u1sOVA3zOduw8Grlva+zQ3/CZdbMjFJpQSc+wGaShhZR5e8V2KPuiJRFJyBDjVq14ZO
         8s6H3P0YE4Uv1u/DOgKGj3AwSKSaUpiAD263evUkRKftnpVV9rl3dyIq28RwJHBVKQ6m
         maSPiXSG+vpX2jf6+kemO2rTWy51IAmbuUTdcB6qcX16XU7vZ5E1/NmbKU+NpWWO7gWw
         R/YjqldawYaNAsKBCWR5NXVZFYsKY/TgTwHYAtkq3qLoFhDvr1KFDc8uE4wfKEufCW4p
         hsNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102271; x=1797707071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0S1IZ8VstC0IySarrMICoEB9OG2LbgX4Y0jTVBPQpeQ=;
        b=fIyosTigLR3rOl6k0IE/5C44suriGyv9WfSWcY8e28NbhW/7igJ72bbvYUrXTPYaW6
         h7dzDzY6pDoor2ojg7bF4a8s1hejVbxFdXryvSfS4o+uTD4kb9zinrXqxqR07IdX7mx6
         ppYAWUEwLameKd8YycI54T7EdnlfUkJbkd0P9DAtZIwsae1RYd2OQ95vdKGxZw4jvuj9
         +0XVlP0uXtgxI7z2g1wqjDlEdc6zhQ8g/vd6k+XfDbTags0mhO7XYw6phv1Ig8c3htDP
         78ppQ/gmH36m8uKgruHHpli9kh65KX8T+KGGqnwMNLAGrbPlOqHH6De9Cbtxoq/2rC/u
         Lyjw==
X-Gm-Message-State: AB4q+uFX13XEZTxeCbftKp+DhQTCLIrR8wr8cy7LIY39995dTWe4LgYT
	Xa+b2DokOom90oWMWFrAcGoVCgijLzd6P5pIhHvIwjzwC12vdug6l+SM8673eRXP
X-Gm-Gg: AZFdTZfKa7AOXHbU0K8z+QiBwDFmxvbpeZVNUUXgUSruKTF3EgSqSR4LGN+ZQ31iQ9m
	HRFjShUs70ddVUgVYEKNmj9UXbsm5bS+uiNxSQ+zainKmEcZziscr2Oai2tUwJl+fYedX16kLQv
	WEyQOvQn3g1M/x5pD51UHkou1BVdFolnxnXn4FqKpQvixPGW2diOKLI0MaJNQcvfEvLpsdXwozd
	i1WCtR7Xqib6cM/xV0iqFzgc8VYstqFmCnku44lAOpbPjjue5tvn6nJm1TXoX0mlDB/EoD+p1B7
	omjTAgwjrrEkBTxNHyeHqdTsobZJQRxyUOGsKA5nTJo6Z4JjJV2/ZYJKFP00QanHNFeBKe2yXMM
	3BOEwx9+O7VRPvW+4sUNkOer26TyLmpmcTEQ1bxqQpNVbgzfgrwd6PVgSURx+Q3Q8F5Eryp41L4
	mZjaYNys/jd5nEpsEvsyYPGfpcnWdBTrECguGSMV1rz6553LUSrmViQVRMCQHTaJ0DPa407L6Rr
	CLgNw1X6+FExuuiI7Mqc6my4Y7eH51WQgcjmHFgtJXOLPabsHn/C46CmuCpzIxuus2EvTtZkXq4
	/vF0THf2yYYIXGRpsKYusk0C8sUul6mNk2WlYvyrkMbZoHKznfuGK+k7y3N7Z/0U84aWvtytiVE
	QDURNUUBd/AzI7dAaoCDuKqDAQuZj0+QDXznMaxq3ceSkqfjfkqLmtjM=
X-Received: by 2002:a05:7300:cd93:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389f4bf1d10mr3300573eec.4.1797102270710;
        Sat, 12 Dec 2026 11:04:30 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm9701414eec.23.2026.12.12.11.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:04:30 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: hare@kernel.org,
	hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com,
	linux-kernel@vger.kernel.org,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH v3 0/2] nvmet-auth: fix use-after-free and out-of-bounds read across queues
Date: Sun, 13 Dec 2026 02:04:15 +0700
Message-ID: <20261212190417.45849-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_110432_018684_216536DF 
X-CRM114-Status: GOOD (  12.77  )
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

The DH-HMAC-CHAP keys and the negotiated hash live in struct nvmet_ctrl
and are shared by all queues, but each queue processes AUTH_Send and
AUTH_Receive on its own.

1. AUTH_Negotiate on one queue frees ctrl->host_key in nvmet_setup_auth()
   while a Reply on another queue uses it (KASAN use-after-free read).
2. AUTH_Negotiate on any queue can change ctrl->shash_id. A queue that got
   its challenge for SHA-256 and replies with hl=64 after another queue
   negotiated SHA-512 makes nvmet_auth_host_hash() read 64 bytes from the
   32 byte sq->dhchap_c1 (KASAN slab-out-of-bounds read).

Changes in v3 (patch 1 only, patch 2 is unchanged):
- Removed sq->auth_lock. In v2 it was only ever held around
  ctrl->auth_lock, so it protected nothing on its own. The transaction
  expiry work, its only other user, now takes ctrl->auth_lock through
  sq->ctrl. sq->ctrl is valid there because the work is only armed by an
  authentication command and nvmet_sq_destroy() cancels it with
  cancel_delayed_work_sync() before it drops the controller reference.
  No caller of nvmet_sq_destroy() holds ctrl->auth_lock (Sashiko).
- Dropped Hannes' Reviewed-by from patch 1 because of this change.
v2: https://lore.kernel.org/linux-nvme/20261212154801.1981-1-ihopenre@gmail.com/

Changes in v2 (patch 2 only):
- A hash change seen on Success2 ends the transaction with Failure2
  instead of setting Failure1 and returning success (Sashiko).
- nvmet_auth_receive_data_len() sizes the Success1 buffer with the hash
  of the transaction instead of ctrl->shash_id (Sashiko).
v1 (RESEND): https://lore.kernel.org/linux-nvme/20261205004816.2017-1-ihopenre@gmail.com/

Tested in QEMU with KASAN and lockdep (CONFIG_PROVE_LOCKING) over
nvmet-tcp on 007722b8211f. Both KASAN reports from the reproducer are
gone with the series. The in-kernel nvme-tcp host still connects with
dhchap_secret, with and without dhchap_ctrl_secret, and reads and writes
the namespace; a wrong secret is still rejected. lockdep reported
nothing in these runs. W=1 is clean.

Not tested on v3: the expiry work itself (its timeout did not fire in
these runs, so lockdep has not seen it take ctrl->auth_lock), the two
Success1/Success2 cases from v2 (patch 2 is unchanged), DH groups other
than NULL, TLS, RDMA, FC and loop.

Both patches were found and drafted with the help of an AI coding
assistant; this is stated in each commit message.

Lee Seong Hyeon (2):
  nvmet-auth: serialize the controller authentication state
  nvmet-auth: fail the transaction when the hash was changed

 drivers/nvme/target/auth.c             |  2 +
 drivers/nvme/target/core.c             |  3 ++
 drivers/nvme/target/fabrics-cmd-auth.c | 57 +++++++++++++++++++++-----
 drivers/nvme/target/nvmet.h            |  4 +-
 4 files changed, 54 insertions(+), 12 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.53.0


