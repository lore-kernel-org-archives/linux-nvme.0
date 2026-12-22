Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C98D606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 16:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uYeYp7uY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vghrm1wi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mb9PYXBfZkRmKQSNpKfSxob7oSNelwory3rM+/fJDvQ=; b=uYeYp7uYd85xFnONpqJtTIr1O2
	Shear6KF+UGAyY7iYs78IMN7764QerN+VEpLP2fNpwxnO1rkp461njk4y0rQjsqGiMCSPQ0z6Z8xL
	PnsK7LT/pCuBs0JNyPdzuGKsilLDI5yuVkqmT2G/oCEZEXm1MvOQ4Qw7sc3URztKFYM87NnXVDCZx
	hcU524/unP05QKMWu+S5m/2gtRllD1WuIDs5Cb7/wdH7M5eFRLlAegsfJMrJrOt2jaMEl2FeCEcpO
	o3ve0xcPGnZHjPLui9W1QTi7DrrWpOgNK0hxC3e0wAUwJEdgsl/ke5blQm+hPW1jqozuB/krFasGn
	E3vD1Bog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2n5-0000000B4hM-1d2n;
	Tue, 22 Dec 2026 16:32:43 +0000
Received: from mail-dy2-x08.google.com ([2607:f8b0:4864:36::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2n2-0000000B4gh-2md1
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 16:32:42 +0000
Received: by mail-dy2-x08.google.com with SMTP id 5a478bee46e88-38741546de9so353753eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 08:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957159; x=1798561959; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mb9PYXBfZkRmKQSNpKfSxob7oSNelwory3rM+/fJDvQ=;
        b=vghrm1wiiDZYr1uHIU5eagGVrKcQlSNtmoqk4YKcWsVgVpEj+8ZPCC2sRMT73BZgIl
         vwx+p0LVE25hCv+BmAjowtJjF5erkhIMThAahLgfuXxlx1Orxu5PvBErCP7pDVH1Q3sy
         VGDMwC1KN7cPcxLXZF1QK21ON+SL0et558KBVA7p3wnuhdrRFpcxViBKxyCw+Ik3/weF
         dH0D7bn7jw8KtuFDTSGZowiozjxbruquDjtMF9Y0Vkj7adQgz4iaWkShAyOu4xurLm/1
         HPFMmG6aoI9B4ztb5FiuovSRM+ZAulewZb/5Ez+oyunj5gf15hOpcr2bSSwdLH48uMqh
         V1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957159; x=1798561959;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mb9PYXBfZkRmKQSNpKfSxob7oSNelwory3rM+/fJDvQ=;
        b=aa05BvLoLV3gbR56LGNIztUxqoLWGec+sE97MERO04hAXORRQYSxxkep38EOCKJyT5
         OvEhCszkcRpKtEPvd3KL2CK9MxpnA5aBLW9vX6kT5+wQjGhR/L1Ct8VJTztWiJFw7Par
         zcAv7HuFBmH/WSFJ0OvgnP44aXkAMPdX0vfU4fxPa8WIU2vTJ724qMUAaXZBfJEQ2ual
         dQFmwyw96s5M5soVyCZcamLWsJPLK7ub/cQ/JbnHyFGZ3No1s3nC47OBZQy3b5LTeBPb
         w9rGqGaAyag1aK+vM6oFg2m/P0405YNIRwRwdvscYwhRBk6usagaoeH+f69ffBiYbNpq
         Uusg==
X-Forwarded-Encrypted: i=1; AL+hErHMkdG6/9wk79JQDfqB4RBxVqFItN9r8ULLsMtkCMvrrKa66YXmIsj0sFj9iJvP+nmgV/hwnS0ekp+L@lists.infradead.org
X-Gm-Message-State: AB4q+uG4fIFyuEHkBASJOS/ODa57daTjVxxARExcB6pFqdn2m+LdaE8G
	mwAS6ylQr+dQyjap6FlpsHIIAehW3wSQGaaWuqMoaJt+Y2n4F6ayq5EPXU1pYCG+
X-Gm-Gg: AZFdTZc53PE6TP++QV0JKSl7zPByiBOtLndIBzOWEmfy0JE7jyhwvul69J2s8enFL3W
	l5vaCilW6sDTjhdQn2RLpSsIfR4gv2+QyTmTkWDsawJk6SZaOU7wEVqMmS/GmUexiZwCxz5sSgD
	KxvgS8UkJywpcGyFUiHldA4sSjFEbItTgGqicwV4Sey+FRQuCDlGhooet2sMcTLhy+4Zd7pmmkh
	2sMvx2DdyQ+ZsIP/xfKSCdznaZz2WIOYB41Ns0TKeFArexjVmRhXnfUw9/npf7iI99L9CNxPzXH
	LKq/XmBGmv3vMPJZUl1axdlTCG30k2YE8VONGWvCTBBP7BdiqzAQVjHguk83adGziEoSBqwOL2w
	swCdjNmbNYOopnGcyAg8LRayr59L3PRcMoh04GVM+iIstESzLPrXSdqF1mTf6+EyNDSJQhlOc9l
	8q9IaBbi681WDT1S0dksuaow0gXoYpxqt7Stor18sm/YvjYqya+WM8YVfHG6PG1PUSyXoaAMS+m
	jTbHU1ULKvWMJ6g6pX6TPAXlkl0HSt/g1TITdg9aqyhNSHcOklFPmAPQqMm/sVn8yM5VUJNzMU6
	fXfD8NWOGQIfBX9zyO7prRcUfteuZmssxj405qpe+7Iv41s7cvM/yQC1zaRAnvIIQx9AbUen4OG
	YwQ==
X-Received: by 2002:a05:7300:114c:10b0:386:c6dd:261e with SMTP id 5a478bee46e88-38b278b94e6mr2239971eec.19.1797957159159;
        Tue, 22 Dec 2026 08:32:39 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm34685943eec.20.2026.12.22.08.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:32:38 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Rahul Priolkar <rahul.priolkar@asu.edu>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 1/2] nvmet: protect readers of the discovery NQN
Date: Tue, 22 Dec 2026 16:32:21 +0000
Message-ID: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_083240_740570_62FA8575 
X-CRM114-Status: GOOD (  24.74  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_root_discovery_nqn_store() replaces the subsysnqn string of the
discovery subsystem under nvmet_config_sem and frees the old one. Other
subsystems never change theirs, but several readers also run for the
discovery subsystem and do not take the semaphore. KASAN reports a
use-after-free when a host connects to the discovery controller during
such a write:

  BUG: KASAN: slab-use-after-free in string
   vsnprintf
   vprintk_store
   _printk
   nvmet_alloc_ctrl

The discovery Identify command, which copies the string to the host, and
the check for the discovery NQN in nvmet_subsys_make() have the same
problem.

Take nvmet_config_sem for reading in nvmet_subsys_make(). Identify must
not wait for it, because that can deadlock: unlinking the last subsystem
of an nvme-loop port flushes nvme_delete_wq with the semaphore held for
writing. That workqueue may be deleting a discovery controller, for
example after its keep-alive timer expired, and the deletion waits for
the pending commands of that controller. Replace the string under
subsys->lock as well, as the store functions of the model and the
firmware revision do, and take that lock in Identify.

The message in nvmet_alloc_ctrl() is printed after the semaphore was
released. Do not take it again for the message, because that is one more
wait of the same kind. Copy the NQN earlier, where the semaphore is still
held.

The PCI endpoint driver prints the NQN as well, and its subsysnqn
attribute can be set to the discovery NQN. It is a separate module and
nvmet_config_sem is not exported, so take subsys->lock there.

Fixes: 4db3d750ac7e ("nvmet: Don't overflow subsysnqn")
Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
Link: https://lore.kernel.org/all/6b1199f2.775eecd7.38754.d3de@mx.google.com/
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
This series fixes the discovery Identify and the discovery_nqn store from
the report. Three readers of the discovery NQN that are not in the report
are fixed as well: the message in nvmet_alloc_ctrl(), the check in
nvmet_subsys_make() and the PCI endpoint driver.

The show functions of the model, the firmware revision and discovery_nqn
are handled by this posted patch, which applies before or after this
series:
https://lore.kernel.org/all/20261222113709.243813-1-soumyadipsaha1990@gmail.com/
device_path is handled by this one:
https://lore.kernel.org/all/20261118073505.288910-17-nilay@linux.ibm.com/

Tested on 7.4-rc6 with KASAN and lockdep, in QEMU. One thread connects to
the discovery controller through nvme-loop while another one writes
discovery_nqn.
  without this series: 58 KASAN reports in 266 connects, all from
                       nvmet_alloc_ctrl()
  with this series:    no report in 517 connects
Without this series, KASAN also reported the check in nvmet_subsys_make()
in the test of patch 2. The Identify case is from the report. It did not
show up in this test. The PCI endpoint driver case was found by reading
the code, and that change was only compiled.

The run without this series ended in a hang: nvmet_sq_destroy() did not
return when a controller was deleted. The same hang occurred once with
this series, in a run with a third thread that creates and removes a
subsystem. That is a different problem: an Async Event Request that runs
after nvmet_async_events_failall() stays pending, and nvmet_sq_destroy()
waits for it.

Get Log Page of the discovery controller already takes nvmet_config_sem
for reading, so the deadlock described above for Identify is possible
there today. That is not changed here.

AI tools assisted with the analysis, the code and the changelog.

 drivers/nvme/target/configfs.c  |    5 +++++
 drivers/nvme/target/core.c      |    4 +++-
 drivers/nvme/target/discovery.c |    2 ++
 drivers/nvme/target/pci-epf.c   |    4 ++++
 4 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c60d6c8..34f57d0 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1900,10 +1900,13 @@ static struct config_group *nvmet_subsys_make(struct config_group *group,
 		return ERR_PTR(-EINVAL);
 	}
 
+	down_read(&nvmet_config_sem);
 	if (sysfs_streq(name, nvmet_disc_subsys->subsysnqn)) {
+		up_read(&nvmet_config_sem);
 		pr_err("can't create subsystem using unique discovery NQN\n");
 		return ERR_PTR(-EINVAL);
 	}
+	up_read(&nvmet_config_sem);
 
 	subsys = nvmet_subsys_alloc(name, NVME_NQN_NVME);
 	if (IS_ERR(subsys))
@@ -2494,8 +2497,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 			return -EINVAL;
 		}
 	}
+	mutex_lock(&nvmet_disc_subsys->lock);
 	old_nqn = nvmet_disc_subsys->subsysnqn;
 	nvmet_disc_subsys->subsysnqn = new_nqn;
+	mutex_unlock(&nvmet_disc_subsys->lock);
 	up_write(&nvmet_config_sem);
 
 	kfree(old_nqn);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index adbdc6f..1da77ba 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1808,6 +1808,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 {
 	struct nvmet_subsys *subsys;
 	struct nvmet_ctrl *ctrl;
+	char subsysnqn[NVMF_NQN_FIELD_LEN];
 	u32 kato = args->kato;
 	u8 dhchap_status;
 	int ret;
@@ -1926,6 +1927,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	list_add_tail(&ctrl->subsys_entry, &subsys->ctrls);
 	nvmet_setup_p2p_ns_map(ctrl, args->p2p_client);
 	nvmet_debugfs_ctrl_setup(ctrl);
+	strscpy(subsysnqn, subsys->subsysnqn, sizeof(subsysnqn));
 	mutex_unlock(&subsys->lock);
 	up_read(&nvmet_config_sem);
 
@@ -1948,7 +1950,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 
 	pr_info("Created %s controller %d for subsystem %s for NQN %s%s%s%s.\n",
 		nvmet_is_disc_subsys(ctrl->subsys) ? "discovery" : "nvm",
-		ctrl->cntlid, ctrl->subsys->subsysnqn, ctrl->hostnqn,
+		ctrl->cntlid, subsysnqn, ctrl->hostnqn,
 		ctrl->pi_support ? " T10-PI is enabled" : "",
 		nvmet_has_auth(ctrl, args->sq) ? " with DH-HMAC-CHAP" : "",
 		nvmet_queue_tls_keyid(args->sq) ? ", TLS" : "");
diff --git a/drivers/nvme/target/discovery.c b/drivers/nvme/target/discovery.c
index 114869d..f54c19e 100644
--- a/drivers/nvme/target/discovery.c
+++ b/drivers/nvme/target/discovery.c
@@ -316,7 +316,9 @@ static void nvmet_execute_disc_identify(struct nvmet_req *req)
 
 	id->oaes = cpu_to_le32(NVMET_DISC_AEN_CFG_OPTIONAL);
 
+	mutex_lock(&ctrl->subsys->lock);
 	strscpy(id->subnqn, ctrl->subsys->subsysnqn, sizeof(id->subnqn));
+	mutex_unlock(&ctrl->subsys->lock);
 
 	status = nvmet_copy_to_sgl(req, 0, id, sizeof(*id));
 
diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc6609..0027b8b 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2098,10 +2098,12 @@ static int nvmet_pci_epf_create_ctrl(struct nvmet_pci_epf *nvme_epf,
 	if (ret)
 		goto out_free_queues;
 
+	mutex_lock(&ctrl->tctrl->subsys->lock);
 	dev_info(ctrl->dev,
 		 "New PCI ctrl \"%s\", %u I/O queues, mdts %u B\n",
 		 ctrl->tctrl->subsys->subsysnqn, ctrl->nr_queues - 1,
 		 ctrl->mdts);
+	mutex_unlock(&ctrl->tctrl->subsys->lock);
 
 	/* Initialize BAR 0 using the target controller CAP. */
 	nvmet_pci_epf_init_bar(ctrl);
@@ -2143,8 +2145,10 @@ static void nvmet_pci_epf_destroy_ctrl(struct nvmet_pci_epf_ctrl *ctrl)
 	if (!ctrl->tctrl)
 		return;
 
+	mutex_lock(&ctrl->tctrl->subsys->lock);
 	dev_info(ctrl->dev, "Destroying PCI ctrl \"%s\"\n",
 		 ctrl->tctrl->subsys->subsysnqn);
+	mutex_unlock(&ctrl->tctrl->subsys->lock);
 
 	nvmet_pci_epf_stop_ctrl(ctrl);
 
-- 
2.53.0


