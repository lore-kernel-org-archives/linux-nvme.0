Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C386606A31F
	for <linux-nvme@archiver.kernel.org>; Thu, 31 Dec 2026 05:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ww+pvCPw;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P03GU7wx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q55CDFtRi0dHjI5PXa0JG6KnoTcsUnXEKjosytXGFus=; b=ww+pvCPwKMh/FWnkAQS++oK2vO
	Rm0OacqR2ofQ38XBEIHeyAItyztbuJEGztwideMaI+haxnfN1ZhMK/QPSA7MfEQWQ8YpvVrGN3/Wp
	BKPhAVrjS0of861/+62D8A8xYrhWkPtB1jptAOTKogOdZZq1a1dwDlWlQxg9iMuBwebweRVQ5Vr93
	n8bEYngh/zqdiYmCfpH42rfOmVbkq1Qux1LsHYC1MVS+YAhkA5Vdv2eJ0xGe21PEOTYkLOZRpkGRE
	RLtyy4b8dzMtUmY6cuugjZHQa+InkUQSjo8VWSeYY0KM3TR0qxJmXAVDnd9XGRJkKr8s3Kq4jB5ab
	6ua/91Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8e5-00000006u3z-0Dyy;
	Thu, 31 Dec 2026 05:24:13 +0000
Received: from mail-pj1-x1046.google.com ([2607:f8b0:4864:20::1046])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8e2-00000006u3X-1nWh
	for linux-nvme@lists.infradead.org;
	Thu, 31 Dec 2026 05:24:11 +0000
Received: by mail-pj1-x1046.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so7204046a91.0
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 21:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798694649; x=1799299449; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q55CDFtRi0dHjI5PXa0JG6KnoTcsUnXEKjosytXGFus=;
        b=P03GU7wxLT4fe7Y7QZvajf7lvCFa9SpYbcYA35G2Ndp7Q/702m5Dd9djddrEGEF7Mw
         /tHn5HbKaH7OPXxNmw/21owc79niTWBVqmaE3TbnqzRXeR8ryb6JhRjnwwF6UrId/HxH
         F/ggLihVaTI0BxkZ5Lym+ijxTE9y2dIHwuAxRGEiauttyg2fPLsEYntr2dWrqB9fbyGe
         3Lb0BM2d/9bFUjJeVuHOPffhErVtpCWT2x0jtpJFmBT5g1r1DbxVbN+mDwu89J1BaC0t
         g5g3lG+O1/MUEtA/babBdsJK0steRIQmM/dL9UKXqlCnJtDilc5RsQIujhHLh+EK8ayY
         j3RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694649; x=1799299449;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q55CDFtRi0dHjI5PXa0JG6KnoTcsUnXEKjosytXGFus=;
        b=hzcZkc2Gzo7h83+rFrd4T1ALy9WvKdu+E7ScuY5uanIHiL5sAIXiJuLMW54DhSv3La
         Z/XHf/uD5vVNMVcdK0LWVZIrIpOVODRTaBKfk1EU17DWfQSPAMvk3eWVevaLANiQ7E/Q
         j3ajj7UNEjmNPfFwHzZw0+kq9Nqc/ogEs2aCBhDVLiM9IjOKStWSuye/tltWF03+BJ7W
         kCNf49AE/swaaA7bYuuHuHsQ/wzoyelL+gH0j7CmlGjb6sRHrEJKw/GHLXa8AezCO68y
         2kDWKVPrBTKIA6ISva4IZwSbyLYZ/Ue/Vzq+FKl/iD+MzC5FqcyFSEbZGhirYcN5jbwt
         jIXA==
X-Forwarded-Encrypted: i=1; AL+hErGZznrWzIXsHlFmImjI0s0W9DGMxMaEyrp4h91c3mhn3kxxCPXdmUShqnuBe2RO6H8og71Fjn2zZ8cW@lists.infradead.org
X-Gm-Message-State: AB4q+uGuGQG9rgrFM7xiy5cWyIDoVhR2V5uQCEjw02ECwd5aaBHGZ9uA
	5cLcy18VAtpjB4ot8SwvTTkS+4c+EaP3Hb64y+iW5E4SPan40ACx8eMhFKnjTKCDi0ax8v3T4/U
	snObIj3F+7jtljcsYDFzsQFsLOjCITJGbQQ==
X-Received: from pjbgg13.prod.google.com ([2002:a17:90b:a0d:b0:3bb:9f07:1f23])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3f8d:b0:3bb:fd77:b9ed with SMTP id 98e67ed59e1d1-3bbfd77bd97mr17988215a91.0.1798694648735;
 Wed, 30 Dec 2026 21:24:08 -0800 (PST)
Date: Thu, 31 Dec 2026 05:24:07 +0000
In-Reply-To: <20261230100616.927035-1-diangangli@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230100616.927035-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231052407.3603797-1-rathodpriyank@google.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
From: Priyank Rathod <rathodpriyank@google.com>
To: Diangang Li <diangangli@gmail.com>, kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, 
	sagi@grimberg.me
Cc: Diangang Li <lidiangang@bytedance.com>, Lukas Wunner <lukas@wunner.de>, 
	linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_212410_516897_04807F43 
X-CRM114-Status: UNSURE (   7.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Diangang,

Leaving the controller stuck in NVME_CTRL_RESETTING on permanent failure
is definitely a real hang. A few edge cases I noticed in this patch:

1. `!pci_channel_offline(pdev)` misses a failed reset on non-fatal errors:
   report_perm_failure_detected() in drivers/pci/pcie/err.c does not update
   pdev->error_state. On a non-fatal error (pci_channel_io_normal),
   nvme_error_detected() returns PCI_ERS_RESULT_CAN_RECOVER with error_state
   still normal. If a sibling votes PCI_ERS_RESULT_NEED_RESET and
   reset_subordinates() fails, pcie_do_recovery() jumps straight to
   report_perm_failure_detected() without calling nvme_slot_reset(). Since
   error_state is still pci_channel_io_normal, the early return skips
   teardown even though a secondary bus reset was attempted and failed.

2. Race with an already-running ctrl.reset_work:
   If reset_work is already in flight (for instance in NVME_CTRL_CONNECTING
   or NVME_CTRL_RESETTING) when pci_channel_io_perm_failure arrives with
   pci_channel_offline() true, nvme_error_detected() moves the controller to
   NVME_CTRL_DEAD and re-queues reset_work while the active instance is still
   running nvme_pci_enable() / nvme_setup_io_queues(). That active instance
   can touch the dead device (and overwrite saved_config_space) before hitting
   out: and running out_dead: a second time.

3. In-flight scan_work from NVME_CTRL_LIVE (e.g. s390/EEH):
   If perm_failure arrives directly while NVME_CTRL_LIVE without a prior
   frozen transition, setting NVME_CTRL_DEAD in nvme_error_detected() causes
   nvme_dev_disable() in out_dead: to skip nvme_start_freeze(), leaving
   NVME_CTRL_FROZEN clear. Since out_dead: doesn't flush ctrl->scan_work, an
   in-flight nvme_alloc_ns() can add a namespace after
   nvme_mark_namespaces_dead() already ran.

Thanks,
Priyank

