Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F70B606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gNn/oYR/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCk0mUHU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=looEupxRxT0wmmSJvlYTYvCozLReslJxGZW6qvsLS6o=; b=gNn/oYR/xilL0y2s1PFWhDVbi/
	oNCKCHSPzghLP182bS7KRhDK7ap9tUSi9E6uFedlQ8Cy7ileGdEZIPLjf3Jup71royRFQT6V51qR1
	IkFaxDZYlubq9AQ1vwfh4NqZ0QLPTLEBbVeKx9n5A8LPP4sng+RzF+OBTRYs1MObBtpX60TR0LY8i
	rOwj+JrL52CO2zK4hMGJkhIxxpdmo0T0XsLeesHlvP+DHBAuyDeu0vy9vOMAc8fzNuvOk9RttPDC2
	+wYloXR1KSBpWNsNLDW42LnP2134jtGkTiDOe4lpdx7miG+mE2UPGGBS3OkO+M62a+q2aktZWM9F2
	3OPTGKbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6X-0000000HBJL-3pzT;
	Sat, 26 Dec 2026 08:26:17 +0000
Received: from mail-dy2-x06.google.com ([2607:f8b0:4864:36::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6A-0000000HB8k-49MN
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:57 +0000
Received: by mail-dy2-x06.google.com with SMTP id 5a478bee46e88-38ab487eddaso719686eec.1
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 00:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273554; x=1798878354; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=looEupxRxT0wmmSJvlYTYvCozLReslJxGZW6qvsLS6o=;
        b=lCk0mUHUAsCbyzGZXrWThxMRKvCnE9u4C7Zv4/KC9xk/QRvAmktH8Xq2Wu/OnRYgtv
         IV1pLQXHJOEZ84pFoM1Dnvf8wYZ8t2O4VE8i2zh8nwcaAcJATjeZ1617VhE2azoL+j94
         H9sXEgY6TRfP1jHRZkOlWWfPGRq/bfukPHoH9xmIliVs2huGIUXzKNzD+QrMIU1sn300
         OWjcZSUsuuSe5wwD8+rGFtT/nm0YoWGKGzp5rtd6gts3QfcDJ1cZ4TV7oDd/kvKHUxdA
         jVPcN8ogon5g8ZUhGSEgx0/NVFATQyfIwZakUKctPpBeKI4TkvoQyGuTyCPCL3+1uf97
         yc/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273554; x=1798878354;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=looEupxRxT0wmmSJvlYTYvCozLReslJxGZW6qvsLS6o=;
        b=mp9CmC2wd9GY1tZpc9J2wkE624xE38GD2pvZF2oF4ZpxTRyxjvP7Gau9oaegC+l2Sq
         tnyXhcsDO+5WfQ/0YoHjPBolAgMv/hRwWLLTgsNnXVLQL6p+5dfuv2PbIA88l1zcDXsC
         RdyWKcJRsqyTZXwYP+Rt6SlJM2Mub/IAs/n87fWH2jnsY3JvUPWs5QhxowHVdO5Pv59j
         /zTv0cB8A3OLviIcveTvt9jTFNr4hQ1E0/ULld/UzDs8K0yq7YVv1rFHnLfDDelWvioG
         adfWwhsCd6LKqFi2xt0DFuPn8kjD+ao/jPAH/gQxnzMRHaUsCB+aIOMg1IX2Pgm0zdCS
         kFJg==
X-Forwarded-Encrypted: i=1; AL+hErEUGnAyZrPmvALUqedciJS/npAtT+JobEsYB8qWEr4V47zt82B+3Gl88G/aldkMXr6m9WU695rpCFRR@lists.infradead.org
X-Gm-Message-State: AB4q+uEcFlRLnFgiTgzvBIeV2EpfPkQNJ04zxWKt+b4fFyBgwrbUepPU
	gZaN1iKQq5NrVj9lixxDpZ3QMPH8aE6qWyMQBP/8+0w9HEfHQhfV0daq
X-Gm-Gg: AZFdTZegqlNle70dAEiJLnfaUQvzqbJxUZVYr6SVQThNdd4h/q57ttrYJREn5hw1ASo
	HcjmvnjifKC+KuWdRuDRFYVOafogBOOGF2EhYTh2pkeKhRjmxa7W2DcKFbvikZp2U3efza7i2RJ
	H8ikudBSLMkj3J7FaQjsbJNP7zckKEPoqMHjkA5uIj60jNu2iCaZCclTLfhcHUZMlYjyGl8wYAL
	T8/kd2t8awZZIhyuUWc7bPZAXkMheWsjIjDTPQCEF2TFCblLWGXF2rA+Pduzj91EWLNAV/9ziPg
	J2wFHayA+zUO8GYAvKPf07HCjrHfCNuwFsTnwLB3W86BxWiR9AbzxKXitaSxcz2xsORwmYaA2Vt
	p7Z1SRcCpqFMfC0vYR6AzPe77tn3QGGswOhUMMMNuhf0vcUQfBLWPshYKZIHgW6PS8iuq5/+mgd
	oP2ScMhj0ncy4rfgHXVuM/h9VRgXcUlblCCxzH2pGGrL1T6K9nD3+mYOg+oRlyLmmsFlvE/BRoo
	pv6WQaq7f3G4vBimcbAS08wlRYcMHZHl5vM6BEHKqabBvZqXB9H1IBTH7KDoezqUUjwEd/+2mAK
	xEVsJLXfgqJKyK3DvZS0cDiNLcA/7AL/AJQmUCJBftCXmNYvav0KpA4qn5d+RDZM7W9aAk6VzKi
	9+Q==
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id 5a478bee46e88-38b277eaaa9mr17864470eec.19.1798273553963;
        Sat, 26 Dec 2026 00:25:53 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm36201710eec.1.2026.12.26.00.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:53 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Rahul Priolkar <rahul.priolkar@asu.edu>,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2 1/2] nvmet: protect readers of the discovery NQN
Date: Sat, 26 Dec 2026 08:25:41 +0000
Message-ID: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002555_149740_23B48F1F 
X-CRM114-Status: GOOD (  24.10  )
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

The show function of discovery_nqn, the discovery Identify command and the
check for the discovery NQN in nvmet_subsys_make() have the same problem.
Identify copies the string to the host.

Take nvmet_config_sem for reading in the show function and in
nvmet_subsys_make(). Identify must not wait for it, because that can
deadlock: unlinking the last subsystem of an nvme-loop port flushes
nvme_delete_wq with the semaphore held for writing. That workqueue may be
deleting a discovery controller, for example after its keep-alive timer
expired, and the deletion waits for the pending commands of that
controller. Replace the string under subsys->lock as well, as the store
functions of the model and the firmware revision do, and take that lock
in Identify.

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
Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com> # except pci-epf.c
Co-developed-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Changes in v2:
- Patch 1: protect the show function of discovery_nqn as well. This change
  is from Soumyadip Saha's patch [1], as Nilay Shroff suggested [2].
- Patch 2: no code change.
- Add the tags from Soumyadip Saha.
v1: https://lore.kernel.org/all/20261222163222.277985-1-zhangjiayi1014@gmail.com/
[1] https://lore.kernel.org/all/20261222113709.243813-1-soumyadipsaha1990@gmail.com/
[2] https://lore.kernel.org/all/f1b9248d-6ed1-4952-aee6-44eace764ab8@linux.ibm.com/

The show functions of the model and the firmware revision are fixed by a
separate patch from Soumyadip Saha, which applies before or after this
series:
https://lore.kernel.org/all/20261226042702.6583-1-soumyadipsaha1990@gmail.com/
device_path is handled by this one:
https://lore.kernel.org/all/20261118073505.288910-17-nilay@linux.ibm.com/

Tested on 7.4-rc6 with KASAN and lockdep, in QEMU, while one thread writes
discovery_nqn:
- Three threads read discovery_nqn. Without this series there are more
  than 1500 KASAN reports in 10 s, with it none in 502462 reads in 60 s.
- One thread connects to the discovery controller through nvme-loop.
  Without this series there are 80 KASAN reports in 406 connects, all
  from nvmet_alloc_ctrl(). With it there are none in 5744 connects in
  eight complete runs.
- Three threads send Identify to the discovery controller. Without this
  series there are 35 KASAN reports in 20 s, all from
  nvmet_execute_disc_identify(). With it there are none in 649938 commands
  in 60 s.
The change of the PCI endpoint driver was only compiled.

The second test can hang in nvmet_sq_destroy() with and without this
series. That is the separate problem described in v1.

Get Log Page of the discovery controller already takes nvmet_config_sem
for reading, so the deadlock described above for Identify is possible
there today. That is not changed here.

AI tools assisted with the analysis, the code and the changelog.

 drivers/nvme/target/configfs.c  |   13 ++++++++++++-
 drivers/nvme/target/core.c      |    4 +++-
 drivers/nvme/target/discovery.c |    2 ++
 drivers/nvme/target/pci-epf.c   |    4 ++++
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c60d6c8..5f0f66d 100644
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
@@ -2464,7 +2467,13 @@ static struct config_group nvmet_hosts_group;
 static ssize_t nvmet_root_discovery_nqn_show(struct config_item *item,
 					     char *page)
 {
-	return snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
+	ssize_t ret;
+
+	down_read(&nvmet_config_sem);
+	ret = snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
+	up_read(&nvmet_config_sem);
+
+	return ret;
 }
 
 static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
@@ -2494,8 +2503,10 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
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
 
base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
-- 
2.53.0


