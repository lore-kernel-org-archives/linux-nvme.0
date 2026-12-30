Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DBA606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 30 Dec 2026 10:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dg4YhOrt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCRnYWIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OtUfhsqLc/DM4CMK/+loNCcMJhSKUTjWkwk4SA6XQzo=; b=dg4YhOrt1ywb7K1UnTyaVev/UP
	cM6oDLAVdpDt5+aT6Eeu1cjV6wn7fbJZAM8x7JVgohANPh+4FHOvZ/Fzb5KIYBnqY/5M0TxR0UUa7
	jNn+llk593vAnHWWjXapE7kqjqYjCH1ETJd5n2a/IyIG2niuR/kvUEBuSyES5MNyoH9aBB4/Pt/KO
	HjG2hn3VaV7deO5N0eH5MIV+gmrB6YNuA4mgDAyTPecjaZIkS/al5RCqJqivd7RYjc39Exwvb3W2h
	4ARnkIHckrCj1sr0fjJl9stUIVFjvjC3/bE7BqiasGLeIkdVflBNDUqr8vfwCy0mL/HzmEsFoV0pe
	TdwJFMeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqZy-00000005OVZ-38AD;
	Wed, 30 Dec 2026 10:06:46 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqZv-00000005OUy-3a8T
	for linux-nvme@lists.infradead.org;
	Wed, 30 Dec 2026 10:06:45 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3017875b3a.3
        for <linux-nvme@lists.infradead.org>; Wed, 30 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625203; x=1799230003; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtUfhsqLc/DM4CMK/+loNCcMJhSKUTjWkwk4SA6XQzo=;
        b=nCRnYWIBuSRpgCsXXmO6SWlpgXBahOErVN3qFEb2sZXf0QMvj4erTkmvmUOUYYoPg7
         FiXRRhZOoxIHZH1rhrJfDXC7lWfVgRZ8CxAgIu+LM0e0iyumVN3SQbLibYG32M0xBQuv
         s6IeYHDhXfRkx9gMCtLGaYq+XztXYxHTrJvYFzvhTZdAWWdO/yXIlM6wS6t6tvCYq7Ge
         m6FKt/54Ry8ba4Q6qboRJowUuDrFRsl1t8aJIfgbm+fG0nFKZA6/7V9QOrUjUuEy94So
         n92BuCzyFAAkyC4ogbzvNnn211jy+VT0aLXTPd8PDscncFGzbv4GT3B8ObUcnjPbUknn
         IeVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625203; x=1799230003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtUfhsqLc/DM4CMK/+loNCcMJhSKUTjWkwk4SA6XQzo=;
        b=bxV3WZYNpimhfDoowzcCQuHGzWq2IJ9H8fmvdhUP8hJSnIXkR5p+K5N7EZfoMu+G2t
         zyhNwEN6yHzJeulTHZQvMoKLWZZim7wxpdhcSHJ81ozWOb+w44owAjA+pfE66Ssf1MsD
         k5LgjOgMDr7t4T2Jh2bMxZe5KRD2XutyUmEAsDOkWtS1R+ynRyayPsypSAT7+csVFSei
         vj1pMXLKaoBrZYuLvEAngeZb/EN/dfX4uEJ+6so2irANIyRCQqS++o+b35h4lMlRY2YT
         xZSStrK832OzeXnQVSDop31rnLcQie3/kC4q3Gr5bfXyKRjboMvgko6XX7qh0kV0vwAb
         smoA==
X-Gm-Message-State: AB4q+uHL9akX4sDeHyJZ0IjUAh5mKHcPhTtfmxNcuwAZhPQyZLQ/5AND
	uf+Bi25xDSxizP2SGsYWzE/PAjW193amgLfMMq6yKwIQc1lIvuXpH2JJVrppvWewHj8=
X-Gm-Gg: AZFdTZfgIOr51HplNVQoxepthhPZ9+4Gx2FXwHvgCOBxAYXZJkqKn935Dlsr40raoOh
	yoQaSEHhIZWYojH57u7A8evhA/fIZOChvYm6cbcfMc7D/DJXHC5ghBI6xpkjbAj0DgpJmhnDWze
	KG4oLlsdvUoCwvprx7wPr6D0Lo8p66BS0K/YGF34Aahg7tepCmppkovOkRFIg6i5IhsW7bJhDF5
	w0N0VTMMzoKwwOT4GWZ1vHe/HU6Do/Fk4KTWAqwoPH/RuarUhhpHghMOZrThG2HgImfHzzMXqJ4
	Jy17+AtrakLNKm6hVyDysR1pdGnSCR+EmqR+SGw+2uLRP/aOMPcJjyVXRDeZ5+OnOjGU+p7pkam
	DQOMjYY5iL9gA44ixpSOLyjPTc5SH7F7zQMIbCnSeqsWuoJzOrh3sKGQbU7b3ga/s/HHOdpqKA4
	kIPg4XnWiTYuYjX/Fj7aqvRcOU6D5T3WGKWvhaY445nm6ejnPCt2zhNLIPa0AlvMgSpxa3rF7Pi
	cFdJYQOhYBDO6cbz2K32Cwjv3C9PH30GmIOenfPosea8kSmjdQIcIZOQlbce0/6+O2SwkTGDSUz
	uGOFON9vHoPnu1tn/SNFQ8rTjWvkjBoprpSmAEHEu9wxxGxFQyhOkBXDRg==
X-Received: by 2002:a05:6a00:8085:b0:8ef:8ba:76c2 with SMTP id d2e1a72fcca58-8f274e28f62mr18455969b3a.50.1798625202495;
        Wed, 30 Dec 2026 02:06:42 -0800 (PST)
Received: from tmp.U7K6pYZ2ox ([221.194.165.141])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm24227270b3a.17.2026.12.30.02.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:06:41 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	Lukas Wunner <lukas@wunner.de>,
	linux-pci@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
Date: Wed, 30 Dec 2026 18:06:16 +0800
Message-Id: <20261230100616.927035-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_020643_895577_E0E09C8C 
X-CRM114-Status: GOOD (  14.79  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Diangang Li <lidiangang@bytedance.com>

Commit 9011f0667c93 ("PCI/ERR: Notify drivers on failure to recover")
and commit 4cdf2f4e24ff ("s390/pci: implement minimal PCI error
recovery") report pci_channel_io_perm_failure via ->error_detected()
when PCI error recovery fails without removing the device.

nvme_error_detected() only logs a warning and returns
PCI_ERS_RESULT_DISCONNECT. A controller frozen earlier by
pci_channel_io_frozen never receives ->slot_reset() and stays in
NVME_CTRL_RESETTING with frozen namespace queues and quiesced tagsets.
New I/O blocks forever in __bio_queue_enter() and nvme_shutdown()
blocks in nvme_wait_reset(). We hit this on production servers where
NVMe drives share a PCIe switch with a GPU lacking AER callbacks; a
fatal error made recovery fail and hung jbd2 until a hard reboot.

When pci_channel_io_perm_failure is reported on an offline channel,
transition the controller through NVME_CTRL_DELETING to NVME_CTRL_DEAD
and queue ctrl.reset_work to disable it and mark its namespaces dead.
Running teardown in ctrl.reset_work avoids calling into the block layer
under pci_bus_sem and the PCI device lock, and serializes with any
in-flight reset or nvme_remove(). Skip the reset failure warnings in
nvme_reset_work() when the controller is already NVME_CTRL_DEAD.

Return early when pci_channel_offline() is false. On a non-fatal error
with a sibling lacking AER callbacks, the controller was never frozen.
After commit 45bc82563d55 ("PCI/ERR: Update device error_state already
after reset"), nvme_slot_reset() has already queued a reset before a
sibling fails ->slot_reset(). If the device is unreachable, reset_work
or nvme_timeout() will tear it down.

Fixes: a0a3408ee614 ("NVMe: Add pci error handlers")
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 drivers/nvme/host/pci.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index d594160b14e5..9599f0c6384c 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3652,12 +3652,15 @@ static void nvme_reset_work(struct work_struct *work)
 {
 	struct nvme_dev *dev =
 		container_of(work, struct nvme_dev, ctrl.reset_work);
+	enum nvme_ctrl_state state = nvme_ctrl_state(&dev->ctrl);
 	bool was_suspend = !!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL);
 	int result;
 
-	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_RESETTING) {
+	if (state == NVME_CTRL_DEAD)
+		goto out_dead;
+	if (state != NVME_CTRL_RESETTING) {
 		dev_warn(dev->ctrl.device, "ctrl state %d is not RESETTING\n",
-			 dev->ctrl.state);
+			 state);
 		result = -ENODEV;
 		goto out;
 	}
@@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *work)
 	dev_warn(dev->ctrl.device, "Disabling device after reset failure: %d\n",
 		 result);
 	nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
+ out_dead:
 	nvme_dev_disable(dev, true);
 	nvme_sync_queues(&dev->ctrl);
 	nvme_mark_namespaces_dead(&dev->ctrl);
@@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(struct pci_dev *pdev,
 		nvme_dev_disable(dev, false);
 		return PCI_ERS_RESULT_NEED_RESET;
 	case pci_channel_io_perm_failure:
+		if (!pci_channel_offline(pdev))
+			return PCI_ERS_RESULT_DISCONNECT;
 		dev_warn(dev->ctrl.device,
 			"failure state error detected, request disconnect\n");
+		nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
+		if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
+			queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
 		return PCI_ERS_RESULT_DISCONNECT;
 	}
 	return PCI_ERS_RESULT_NEED_RESET;
-- 
2.39.5



