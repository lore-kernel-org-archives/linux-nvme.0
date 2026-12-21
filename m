Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1CD606A333
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AtryonhN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCQqx8Bd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3K0tRoLI1MvQnQ2SLpjXANhSaJKUv8GcuocWgLC56u8=; b=AtryonhNOCOLKN
	AK3f+gg73fteTFmwEcaZXUy4rKXvh+y6AjtLdmEUEx2MyTvrDN2dJs+5dNvA5ecud/m5NYCqEVZj9
	H9x0FaaKM0S5ArQOFghXaThdUmqjhyL3rb3SW/vd7eAItXPWHxxZWJNxlJSrFQa9dqrgf7AtEuXn8
	d7jtVDsxD8i9ZqpyqTf1EXUbjHbg7T98UWma76C991knB1PSEnNafAdRrfc124udM/5sUKPjD3E5N
	+NfyZlanyBtFwEeF12raCNZDb4bYgaSS8H9BkKrS+YVYXuTQSpsA+ra9kyQp6tDlXAvZedYA8TTfs
	oK9jS18toIHDOnFXLBzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWn1-00000007GEe-00WN;
	Mon, 21 Dec 2026 06:22:31 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWmy-00000007GC9-0g7m
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:22:29 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29059085e9.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 22:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834146; x=1798438946; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K0tRoLI1MvQnQ2SLpjXANhSaJKUv8GcuocWgLC56u8=;
        b=VCQqx8BdLbqGDqJqS5O1BC63VlhiJBctR5GHPsRFq7dq8q1ciD2r0gY1j4EuPVAjG9
         2lQXE2iwgMuRDYtJgEIf+Nh5v2dz+1e5iIF7FLdxtBRVqWTKYFwonpqK9ap2XZpJZehM
         nFmJn7S/5s1jbTKPK7BwBbtFItqeaxUhDDL9eKFeUL1AycMtOxyt1z4HUY77P74JhMLl
         DoYsflr70Ig520zMsyYKHMY4rcZ59840Dr3R8/8XOCDtOLSZNXCDt5TJaQH+gTAcJPuL
         2Kq+uGWDEHX2v4UTgfcgoocRNYGbMuD0Fs2+DvscBblqWQaEdNwnycE+ID+sdYs0CR+d
         30JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834146; x=1798438946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K0tRoLI1MvQnQ2SLpjXANhSaJKUv8GcuocWgLC56u8=;
        b=Z0CAoPqW4DI+e7HCPPMqioQ6+Om9FqafP/wD9Mfv6sWP5kVhKKkq8G1q8kS+L1t4IB
         nutp4KG4KKe+7AssGEUdrVz2skjaG6Zpa2Z71dXSwM6VXJVN3WJ1GTpZWE/koMKC9EVN
         E8UIKb2Xe5KNibNaWRrQKCvb9nNYo/UvQfJxBYCE/MFuEvgH00TVvgbhbTWmk//hu8T4
         t46hd5saC3SNIoIXuBUpfnQX8jdQisjZTXS9R8ahEUXHwIB1dRqEcOGcF13T7BSJS5hE
         tJH0Cyexn84zmo0jIg2fYv4+JorxOnHcu9a0EjIMpUsFWwP1DsHPMSom6aSIrnJkLuRf
         Nisg==
X-Forwarded-Encrypted: i=1; AL+hErFJueBmWq/RoNp842FIJQIv7nMVxCSWiyF80tfJGODjEi75jNT06QBDg7KrD1VJ9ET7CdG+HWvW/7UZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHAEkgzlbYeRA5uFDhB+MiZTZ7iqFnURi9rFhv3BV7Fp5z+C6C1
	g2eknvI2jF+sQDvPglO/Kkbsv7SkJ5uh0wrVnGtTqOrzyKqfEe6r/L3s
X-Gm-Gg: AZFdTZeplBWaP+mL9TyhZij6DXIpKjIVdoPP0Ys+dXUbCtwodFU/otI0F64Hd9sfVNU
	1TN7S/gGC1kVLt+v7zKaqrXaLdf26bhCXMosuq2p8ue/vUwabMKmcG5PnkCBHOlWJ2G4MRF4csl
	4NSyPcKkiADfO8itoUby0if0Z0d2aN+3UgPIGjND+ICPEImmgBPC9ZHLgKDB+UvfrEcoj/bGLLd
	XYrXLrkoWVOwQYsxH4ulsr60f6VGV0XGcEKWpiiyVhJPFHZIXyGiiWzerqgvnWQ889P+r+r7Pj1
	ElLAixFhkjiStdsqExduKgfZpQ10LGNYkHPuaVvZRNbA1VH4fBDUUfe5VjT3f3vZhlBG2YtEIqH
	C9G8fRj9ujyg2EA9d/0cLATqc4XgKQNGeBrZgQkgC+QOWlKVDHI23nmbQHaEpubNVGaCgxy6SJp
	Yu5IyxsDYB6vS11uPZ4MW73p1VFEmkXflWHnaDz0v4l0WnvgNUEuHWrCrtJcT3pdkE2tEn+/eWD
	1UfgA+smgNnuSvfmXIEKj/p/mGUqFZ4mU9SU+XuXagR7mRXASkum6WHH3o2kKYNUNFIRVaWHPuR
	J9CpdoUmDxlnYbzIugnnIBJdDWY/3ZpTnZzRpWal+OwHCfafUgZUsV7EN+hlZW7NWZFt+FapBDk
	OQ1zqzx9hcqfhp0jlxIlNYVat+jgGjORshAncEiJ/P4oD8pl9qpClNUR6qSUkzg==
X-Received: by 2002:a05:600c:4e91:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdc114f46amr32410275e9.16.1797834146477;
        Sun, 20 Dec 2026 22:22:26 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:26 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 3/3] nvme-pci: add a quirk to skip the shutdown before a hibernation restore
Date: Mon, 21 Dec 2026 06:22:03 +0000
Message-ID: <20261221062203.33513-4-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_222228_246488_250DFA03 
X-CRM114-Status: GOOD (  29.14  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The boot kernel freezes devices before it jumps to the hibernation
image, and nvme_simple_suspend() requests a normal controller shutdown
there. On a Surface Pro 11 (X1E80100, WD SN740) the platform then reset
itself a few milliseconds later in about one restore out of four, and
the machine cold booted instead of resuming.

Add NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE and set it for that drive on
that machine. With it the controller is only disabled before a restore;
the image kernel resets it anyway. The queues are restarted afterwards
so that an entered request fails instead of blocking CPU offlining.
Freeze and poweroff while creating the image still shut it down.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    v2, after the Sashiko review:
    - quirk for the SN740 on the Surface Pro 11 instead of all controllers
    - restart the queues after the disable
    - notifier under CONFIG_PM_SLEEP
    
    Why the shutdown notification ends in a platform reset is not
    understood: the PMIC logs a PS_HOLD hard reset with no fault. The same
    shutdown in .freeze while creating the image has not failed.
    
    Not handled:
    - test_resume does not send PM_RESTORE_PREPARE. It did not fail there
      (0 of 16 unpatched).
    - snapshot_open() does not send PM_POST_RESTORE if
      create_basic_memory_bitmaps() fails; the flag then stays set.
    - after a failed restore the reset work does not see NVME_CC_SHN_NORMAL.
    
    The drive counts each restore as an unsafe shutdown: SMART
    unsafe_shutdowns +1 per restore, sometimes +2 (7 of 29 test cycles,
    2 of 5 normal hibernations), also with v1. The second one is not
    explained.
    
    Tested on a Surface Pro 11, 7.3.9 based kernel, hibernate + restore
    cycles, failure = spontaneous reset during restore:
    - unpatched: 16 of 69
    - shutdown skipped from a kprobe, same boot kernel: 0 of 44
    - v1: 0 of 29
    - this series as a backport: 0 of 29
    Compile tested only on linux-next (W=1, with and without
    CONFIG_PM_SLEEP).

 drivers/nvme/host/nvme.h |  8 ++++
 drivers/nvme/host/pci.c  | 84 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 90 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 0234730d61dc..02462d8b0965 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -203,6 +203,12 @@ enum nvme_quirks {
 	 * The controller fetches 512 bytes for the 256 byte APST table
 	 */
 	NVME_QUIRK_APST_BUF_512			= (1 << 25),
+
+	/*
+	 * Do not request a normal shutdown when the boot kernel hands the
+	 * controller over to a hibernation image.
+	 */
+	NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE	= (1 << 26),
 };
 
 static inline char *nvme_quirk_name(enum nvme_quirks q)
@@ -260,6 +266,8 @@ static inline char *nvme_quirk_name(enum nvme_quirks q)
 		return "no_fua";
 	case NVME_QUIRK_APST_BUF_512:
 		return "apst_buf_512";
+	case NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE:
+		return "no_shutdown_before_restore";
 	}
 
 	return "unknown";
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 3fb4fe7a59db..4e6d16514c9a 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3922,6 +3922,16 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 		    dmi_match(DMI_BOARD_NAME, "PH4PRX1_PH6PRX1") ||
 		    dmi_match(DMI_BOARD_NAME, "PH6PG01_PH6PG71"))
 			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
+	} else if (pdev->vendor == 0x15b7 && pdev->device == 0x5015) {
+		/*
+		 * On the Surface Pro 11 the platform resets itself in about
+		 * one hibernation restore out of four, a few milliseconds
+		 * after the boot kernel shuts a WD SN740 down.
+		 */
+		if (dmi_match(DMI_SYS_VENDOR, "Microsoft Corporation") &&
+		    dmi_match(DMI_PRODUCT_NAME,
+			      "Microsoft Surface Pro, 11th Edition"))
+			return NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE;
 	}
 
 	/*
@@ -4300,15 +4310,56 @@ static int nvme_suspend(struct device *dev)
 	return ret;
 }
 
+/*
+ * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
+ * kernel quiesces devices before jumping to the hibernation image.
+ */
+static bool nvme_pm_restoring;
+
+static int nvme_pm_notify(struct notifier_block *nb, unsigned long event,
+			  void *unused)
+{
+	if (event == PM_RESTORE_PREPARE)
+		nvme_pm_restoring = true;
+	else if (event == PM_POST_RESTORE)
+		nvme_pm_restoring = false;
+	return NOTIFY_OK;
+}
+
+static struct notifier_block nvme_pm_nb = {
+	.notifier_call = nvme_pm_notify,
+};
+
 static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
+	bool shutdown = true;
 	int ret;
 
-	ret = nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Before a restore the controller is handed over to the image kernel
+	 * within milliseconds and nothing is mounted: only disable it.
+	 */
+	if (nvme_pm_restoring &&
+	    (ndev->ctrl.quirks & NVME_QUIRK_NO_SHUTDOWN_BEFORE_RESTORE))
+		shutdown = false;
+
+	ret = nvme_disable_prepare_reset(ndev, shutdown);
 	if (ret)
 		return ret;
 
+	if (!shutdown) {
+		/*
+		 * No reset follows to restart the queues: let entered
+		 * requests fail, as a shutdown does.
+		 */
+		mutex_lock(&ndev->shutdown_lock);
+		nvme_unquiesce_io_queues(&ndev->ctrl);
+		if (ndev->ctrl.admin_q && !blk_queue_dying(ndev->ctrl.admin_q))
+			nvme_unquiesce_admin_queue(&ndev->ctrl);
+		mutex_unlock(&ndev->shutdown_lock);
+	}
+
 	/*
 	 * Free the host memory buffer, which the disabled controller no
 	 * longer uses. Otherwise it is saved in the hibernation image and
@@ -4338,6 +4389,25 @@ static const struct dev_pm_ops nvme_dev_pm_ops = {
 	.poweroff	= nvme_simple_suspend,
 	.restore	= nvme_simple_resume,
 };
+
+static int nvme_register_pm_notifier(void)
+{
+	return register_pm_notifier(&nvme_pm_nb);
+}
+
+static void nvme_unregister_pm_notifier(void)
+{
+	unregister_pm_notifier(&nvme_pm_nb);
+}
+#else
+static inline int nvme_register_pm_notifier(void)
+{
+	return 0;
+}
+
+static inline void nvme_unregister_pm_notifier(void)
+{
+}
 #endif /* CONFIG_PM_SLEEP */
 
 static pci_ers_result_t nvme_error_detected(struct pci_dev *pdev,
@@ -4622,17 +4692,27 @@ static struct pci_driver nvme_driver = {
 
 static int __init nvme_init(void)
 {
+	int ret;
+
 	BUILD_BUG_ON(sizeof(struct nvme_create_cq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_create_sq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_delete_queue) != 64);
 	BUILD_BUG_ON(IRQ_AFFINITY_MAX_SETS < 2);
 
-	return pci_register_driver(&nvme_driver);
+	ret = nvme_register_pm_notifier();
+	if (ret)
+		return ret;
+
+	ret = pci_register_driver(&nvme_driver);
+	if (ret)
+		nvme_unregister_pm_notifier();
+	return ret;
 }
 
 static void __exit nvme_exit(void)
 {
 	pci_unregister_driver(&nvme_driver);
+	nvme_unregister_pm_notifier();
 	flush_workqueue(nvme_wq);
 	kfree(nvme_pci_quirk_list);
 }
-- 
2.43.0


