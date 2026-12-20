Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10143606A325
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 07:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAPZDx5M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTI7BtTY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=; b=aAPZDx5Mtk8hqN
	gU0n0mNu0v7jbVKM+vTW8Zd1pZPAcXQZS70cKBOMFUEvbTscq6QfSoRfd9lEDufFW1ZDQCrHdFPaU
	l1J3tlLBQTpjcVxJbp7QaupJp1qtuInpaYHsF1o/DE6BXmQakCz1wJ4djhljMyTDmc3BwS1mzroNB
	cjk5EC8/T2egdeOdOexcKyeaLgCm4AS+OPnn6tfDkWC51YPI/tjDa0R35gkBD5xDjj8pcpikY/mpp
	PLvY6x57++CsM+iEOwVO2qFhyXD6rbl6Y70wbPyOKMMzU2c2KlirNBdtLOa/q2ufEUwR7rUBnSacz
	8FXxwTzwQT/MfAa7TDiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBl7-00000005pq0-344G;
	Sun, 20 Dec 2026 07:55:09 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBl4-00000005pou-45GW
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 07:55:08 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1372085f8f.1
        for <linux-nvme@lists.infradead.org>; Sat, 19 Dec 2026 23:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753305; x=1798358105; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=iTI7BtTYsDHEK4J+ihAX8Q3mRUzz1Az5FFxet73pp/oqY0nG90PLQEw52xKWrxv7Ki
         naU5c4CoWSWYCUYUlrMQcNQVpkoAlXlEofJKfi1lBXNRGHebiEI8/pp9O5tFCBQy90hL
         jqULHauDUG84vyKwa0hX5BJr00JNbrGsz+eJUCGchK/6HQgVpNEaQ+RrqE6E5WmoIFz2
         5WKabDwcjo2D1xQgDcIqMNBeCXdtrX4/Kdl6biSGJr/dy9fL/49lZahqaMl90umRVSB7
         tvJAraTwn6E/L0tZWbCtrbmQ3lxv80Y8TPb69P8ajisLW5onhYhwasp67t6rJFgWZl1x
         TiSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753305; x=1798358105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=DfR8mnrcgmrWTVgltEtT9XJn9vbv5BUR7SUXjko+7SxtHS1bHA9XpzFlMcrG3lEyzk
         L5l6QPDT/V1MvOA7R37kqMGdOq3VrUUirF55noDXRV1hcT//8pSEQ58za1k7vbnobfK3
         /zPp8yMARaN16EXcnZOFJO67pjdFULNiHqATDsqbj7oVbonlWv7hhMT27faPiEaQHzUO
         bJx2wmfXPZ02b3h7gqttcmxsYlT0LyEgDhLAzZ0Lvyw885ZvgFMWXZ902NtFqGhEaKiq
         T9Wcmfj1So25DxoigvQL6CZ6XwridCMJXBSXHY3pFEkCC+IIebfTDevFweRhCu38EUf0
         2mdw==
X-Forwarded-Encrypted: i=1; AL+hErGRUCwh1xe6ABY29IM6HMnIGlTLCYEGouLv82Z5gughzgpdFt8Voh5OOOsQMIE+BnUFfLc6BKG8zNM7@lists.infradead.org
X-Gm-Message-State: AB4q+uH+cyc7tOTS+uWyCGgCTyMRW8/1e8m8sNJywQoVBIuNPNutuHsZ
	n63LH5ElcwoB/CKQK5xJGetPz3Z3KBSgw0gA1Nmbv2+835u0uuklYxG0
X-Gm-Gg: AZFdTZf/FLRzevUuq03RO+b7LLTEbYYJ3faUer6LgaiCVLoikqE2Vu+3IJvIlQMdSYW
	l/L8QDaS+Y6wbdbbJguBUBxqKtmC0zVRWDz5qQIA20YTkEcDtR+gR3+mvm6tWCS5FNzFBFbsjiV
	cUCBkV8ZwzWONINBTYfi1GXn4YMbF651VKNVJ2O4zTZM8SVjgfPq/j7ZtZQkbABsra6YRnTbRAX
	r0/izCfc9DIMQ1dD1Di0rtFNLtiyxEJ9hQX2coTASQnETjbP/YsDIeUY3kLpFcV5gWxE9A6w+8+
	aGUFFzD8DEoeevWw+vW+Owv5rAAI5BC6BHyU4HXPsYTgX+n00Ti5H0FQ/pGakVneU0kTGuxeRqW
	JLgoebRUfQXRuY9me9PdXRx9QCE6aoAgqBpQgDwpHhSfAe8WlKI5GGq6nxm3fGWKSWe+Qg+dbpU
	L6KSxi+YiaWnz+xbCJYIn7nasek54chc0x0zkKL2+oEOF/A6HC0KyEGe4PqitTA69PoVCELoIPS
	49axGwdRbkqf+2Tj5UhwpY78mauGbt/jNMusK1NSRx5McUxEqnymAxblmB2/tgYMIH9QjEx8lbq
	XgAYsW1+1T08mKGKAN2c65ghwGNu3i5FRv4CXaJgTqWCKUIbZwe+0Vbfk0aIbESZEOjwO6mGQ8f
	7u2tdZeFc4KL3wPnMuvmGJA4r2mlyh8koTHmG0CsP5z8DBBtLJSK1LdKrvxgAcA==
X-Received: by 2002:a05:6000:40ce:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4eee3e77722mr6659719f8f.33.1797753304842;
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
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
Subject: [PATCH 1/2] nvme-pci: do not shut the controller down before a hibernation restore
Date: Sun, 20 Dec 2026 07:54:34 +0000
Message-ID: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_235507_060990_545C556E 
X-CRM114-Status: GOOD (  22.70  )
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

Nothing is mounted in the boot kernel, and the image kernel resets the
controller on restore anyway. Only disable the controller in that case.
Freeze and poweroff while creating the image still shut it down.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Why the shutdown notification ends in a platform reset is not
    understood: the PMIC logs a PS_HOLD hard reset with no fault. The same
    shutdown in .freeze while creating the image has not failed.
    
    The drive counts each restore as an unsafe shutdown (SMART
    unsafe_shutdowns +1 per restore). If that is not acceptable I can limit
    this to a quirk.
    
    Tested on a Surface Pro 11, 7.3.9 based kernel, hibernate + restore
    cycles, failure = spontaneous reset during restore:
    - unpatched: 16 of 69
    - shutdown skipped from a kprobe, same boot kernel: 0 of 44
    - an earlier version of this patch (same logic, without the init error
      path): 0 of 29
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..8279412cdbd5 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4180,6 +4180,26 @@ static void nvme_remove(struct pci_dev *pdev)
 	nvme_uninit_ctrl(&dev->ctrl);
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
 #ifdef CONFIG_PM_SLEEP
 static int nvme_get_power_state(struct nvme_ctrl *ctrl, u32 *ps)
 {
@@ -4296,7 +4316,12 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Before a restore the controller is handed over to the image kernel
+	 * within milliseconds and nothing is mounted: disable it, but do not
+	 * request a normal shutdown.
+	 */
+	return nvme_disable_prepare_reset(ndev, !nvme_pm_restoring);
 }
 
 static int nvme_simple_resume(struct device *dev)
@@ -4599,17 +4624,27 @@ static struct pci_driver nvme_driver = {
 
 static int __init nvme_init(void)
 {
+	int ret;
+
 	BUILD_BUG_ON(sizeof(struct nvme_create_cq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_create_sq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_delete_queue) != 64);
 	BUILD_BUG_ON(IRQ_AFFINITY_MAX_SETS < 2);
 
-	return pci_register_driver(&nvme_driver);
+	ret = register_pm_notifier(&nvme_pm_nb);
+	if (ret)
+		return ret;
+
+	ret = pci_register_driver(&nvme_driver);
+	if (ret)
+		unregister_pm_notifier(&nvme_pm_nb);
+	return ret;
 }
 
 static void __exit nvme_exit(void)
 {
 	pci_unregister_driver(&nvme_driver);
+	unregister_pm_notifier(&nvme_pm_nb);
 	flush_workqueue(nvme_wq);
 	kfree(nvme_pci_quirk_list);
 }
-- 
2.43.0


