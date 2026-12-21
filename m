Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A4F606A33A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CILeJpE5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IxT699f0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=; b=CILeJpE54U9zCF
	F7d6EM41RigYFxTV1OIHjhoLKH0WKFlOL9ewwx77H56ZDTpJ0E6VuY53NYyE+XfNJJmuljBGUFEuB
	SOqTrrNBEpUrJ3Z/Zt1/eu5qyzhPLOT3gUEPywJELynRsOTujVRvgkalRFxMpNxRZZtQm0dyNdqBW
	v6jVgCGj8goWhuFOiZ67XognxmW5XGO01T3trZrWay5kzXODT8opoamkJVS3Gls6S1D93IExf5q+W
	0b4KiAc7IgcnyeQjlSZOjt6TTm+hAK5EueC/g7uFbfmeNzjhjjC61njtFUeJ0Oa6wXM5Q+acW2W6O
	Y5MBDySGvlcMrLbKRl8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWn0-00000007GEQ-3Z7C;
	Mon, 21 Dec 2026 06:22:30 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWmw-00000007GBk-1eIt
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:22:27 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso33136385e9.0
        for <linux-nvme@lists.infradead.org>; Sun, 20 Dec 2026 22:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834144; x=1798438944; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=IxT699f02hDt1hTwFyWar66xmxyWzS3s9VG9TfZHyrP7pYQ74tnUU79VES3LJzdKRz
         ucB8WwlR2tsVEiDxAMw+Dv2VH9MIvfOvJwpSH2N9m8Ma0q1qgtWd5/DKgQL49xU8x+Vo
         Gmb2Td995B1ahhOSTEKEK7dzL2IbTaKawiskpYUT7yZAuglZz99IVLsA3j4wfZj06P1P
         UQqBt3/p8SrA3DsProbQjwhUEwhLMVWMoJ7vV0MPPSL9cS7Grh8DkTBW2rr0dGQYDVIN
         03dB3QD5Ct3Avbky7OaEkg/pPO4+OmCP76U07u7zkICsi7wyCg4CcN0TF9CDJvwobu4L
         8GGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834144; x=1798438944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=mLxqi2MNvOda+84k5YNthzY5yeHKKubOJr5fiy+Otc8/zwrCoQ2uaFUnzFiUUFGeQF
         4EElW3aaPN2KKa++ldF3J8peXwcBl0DXZodIGXHB3h4jwQzBVZH7Obb/qmFk9SuVdaWa
         X4Xo1KADKYSY8IYKeBciPS6mfxrUDtcN/GHRrvanzaXewWskkUXq/F+l1KlFqPokHF7Z
         feK/QkLKsEoRloWhL1htpMDcIjhasyJ4APxKOowaxVZHMsnbSZosXbztTyy4IPVTcV5v
         fZmP6NiWwy+AdbbGGHkguYZdaD0sBB5fuP/kn/B8PklD7QsNHg/gNHk20Fv/X52UQgXG
         FeqQ==
X-Forwarded-Encrypted: i=1; AL+hErEGO+2ka2YBZXpWP3h+OUrQmJiCIZyqs5+PvfyfVZPehi26qdVqH6lTIvvAixoVD+Klwm4zageMqrat@lists.infradead.org
X-Gm-Message-State: AB4q+uGijx/zfn+xcXV6BbRBD8TJG4esnyEJ4iOx1dzcEScATpngAFwm
	JmAEg81zM1f7lZoVkdJzNWJVC1C981xp+Rycrg5cEY0AbazVaEAtHt4p
X-Gm-Gg: AZFdTZfY8LvgvkCBk3ZTtMo8Jyt1leprdPPtBFhQWlgoqERv9Kp+swy11JHfjRTikh2
	sMJb59BQMRJuvr4c9pHRH2g8QZNw+5RCFzHl6Ds9lrKqyjy5NHIPraZexLphTNTkzpYvhLwSZxs
	OnQVVOEGErXCl4YqTblg/ayVpCtUwk9a7QV+uwjgUB7i1DSTSEUgzTBucljjc/J2NBjcYZy1SNc
	m+1BGJOsSgels3ADNsTL2MthSatiyirtNqL2iH6tjLWp6FSvjpbiXmR98505Z+9hOhv1S4ivXrJ
	A15l/nkdcTDbj6cBto4N7sTotNpnDi/JCqY5JYcP6zAIdVlM0B/lbQaYhFGaXr/Q3zxAPZN2GMt
	Y9pH0/T2ZfEKxSA0YVRwjMsWQNx7x+fLpOXCEtVcFmrhWJutyBNOdZmEj3wrxmN9CpwL6k0wbzG
	RnLIO59aj3pkx3fOFVJrra805rT/FPUNN5696YquBaMuN47Keq9nVC8enoMnpUvV9U9IiKdOIR/
	cmI2bCMkCN1P3EmIfAxxodyK6B3y5YEi5EPg9v/rZnl8oiE31vbYHg9csIT6FtYSTBCZFAk1lE8
	2bd0Jdn8YC0DzTWeMXXEw0G89sBUPA39YU1NtM2lXzmpTnp9Nh/IKmBknTI/V1uK57BWp5p5Oeh
	n3sbHHXGDLNCQMKrYhVSBIgFCqi5w9dqHkI8nX28t/5F36bnV4u8S7JRznM89S/cRHdt7+s4ejw
	VWvdVvwbc=
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr103543885e9.12.1797834144324;
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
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
Subject: [PATCH v2 2/3] nvme-pci: free the host memory buffer on hibernation
Date: Mon, 21 Dec 2026 06:22:02 +0000
Message-ID: <20261221062203.33513-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_222226_448245_050F59A2 
X-CRM114-Status: GOOD (  18.33  )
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

The host memory buffer stays allocated over freeze and poweroff, so its
descriptors and contents are saved in the hibernation image. After
restore, nvme_setup_host_mem() finds the buffer and enables it with
NVME_HOST_MEM_RETURN, which tells the controller that the contents are
unchanged. They are not: the pages hold what they held at snapshot
time, while the controller kept using the buffer to write the image
and then used the boot kernel's buffer.

Free the buffer in nvme_simple_suspend() once the controller is
disabled, as nvme_remove() does. A new one is allocated on thaw and
restore and enabled without Memory Return.

Fixes: 87ad72a59a38 ("nvme-pci: implement host memory buffer support")
Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    v2, after the Sashiko review:
    - free the buffer after the controller is disabled and without a Set
      Features command: no race with a running reset, no command on a
      quiesced admin queue, no stale buffer left if the command fails
    - Fixes tag
    
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested as a 7.3.9 backport on a Surface Pro 11 (WD SN740, DRAM-less,
    64 MiB HMB, IOMMU, one segment): 29 hibernate + restore cycles, a new
    buffer after every restore, no nvme errors, SMART media_errors 0.
    Not tested without an IOMMU (multi-chunk allocation).
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 353e1acd95d2..3fb4fe7a59db 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4303,8 +4303,23 @@ static int nvme_suspend(struct device *dev)
 static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
+	int ret;
+
+	ret = nvme_disable_prepare_reset(ndev, true);
+	if (ret)
+		return ret;
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Free the host memory buffer, which the disabled controller no
+	 * longer uses. Otherwise it is saved in the hibernation image and
+	 * nvme_setup_host_mem() re-enables it after restore with
+	 * NVME_HOST_MEM_RETURN, although its contents are those of snapshot
+	 * time and the controller has used it, and the boot kernel's buffer,
+	 * since then.
+	 */
+	nvme_free_host_mem(ndev);
+	ndev->hmb = false;
+	return 0;
 }
 
 static int nvme_simple_resume(struct device *dev)
-- 
2.43.0


