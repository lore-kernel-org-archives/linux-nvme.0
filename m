Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E3C606A33D
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 07:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4uwIlOT8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYJnP+a1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=; b=4uwIlOT8YcdZZf
	2tuHSmLo1mgNWlgaB5VjuFjMddAUntCAdjRcfuImbukzZ/mveMakQMAWDQzUGwg4LIhLwwjhZCyM3
	gJeWkPtPJ8ccp1qJSM/W70tWqQg5k1L/vuQAgkGI9YfkLD0UxnTNSmHlpBL9LQCs8gz+t/EzgPne2
	YiL3VTiKMePStfxDSWidtsxt/6e3H8+o9HjUqgMl9Ce/jz5DgGsMU31C9xeJOojVFEBIk4E2t1BAn
	uvRvYCu5zNAy4JtlTtCXPWsE6k/OI0zGdVZn1CE9ZBOD9IU45dV/Et3VUgFIYdofFnoedtGfxIBGL
	eTnImFEGREOylD0Y6+dA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBlE-00000005psA-3qju;
	Sun, 20 Dec 2026 07:55:16 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBlC-00000005prT-2PHG
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 07:55:15 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so1252285f8f.0
        for <linux-nvme@lists.infradead.org>; Sat, 19 Dec 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753313; x=1798358113; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=kYJnP+a1GPxJdvtaW0gFQ7+JjJs4LnN38X4pVg0Wiq3d9CKr/LNKYSmUrbeKApWLWR
         stFwzg2TupGJQFYLv+BjBsPxfsQCEM3CKmZgWMzIxBLK6Q73ry7vpueuyFTfoKwsH5TH
         gNEBCc0FMJm8MsGzKVE9QqUVT3mjmtFacb94DWeaaQ2wdKgKZxgNiM/njRPR+jxHWCWb
         as5VwxuqgjWaLxfmPr8r8Nui8psyLJPH/zYipC0qqLmWSjMv4RM+VCr8IbAt2Pou8TYR
         1Z8jUZ6Kmj/J5uCpHmSNJ4WTF4UUHjmroLtVzkNT2+RJDddImr6ox16SWGwT4J3o2s/o
         6Qhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753313; x=1798358113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=snBAP2csUSsRbD+M2pqsahx8An0QfbhFs5uk7VrVstObgB+VFeJmFSzPqOerRZfInr
         ocS3MwnrSYs3U14bVLR9MHWsOJFYQAF1ztbO9HKkn93nELRBRsOsIeIDWbetEdjiL9a6
         N9Ff42/hITY/Hcc0RdSeR20kqLm49FFuFq+tXEA9uH1OUN6tznLLbvCY7KlQnfMV1xJv
         VejasC94wYVmQNJOVEIMBFDRZhblYATS9joyZL1bfeqz0e8I3dY0YzQHXSEEejLmbyA9
         hh4TkQn8v6XjKZjCVb34vK7XdM6q2T1TZ++hTFPTUmD9Z3GgD5eORO1UGrIz5Dfd2umm
         bh0w==
X-Forwarded-Encrypted: i=1; AL+hErGbGq0XBqlm+MDQBKHLHw3Wv48vQ3FlO6oIEkNfB+/sSs8jHoJmcLmHlP9RnDttqSd8SdPHiGNldQnD@lists.infradead.org
X-Gm-Message-State: AB4q+uHDMUikvqNvFG4Uli5o3998h5LEju7GbYUXdQQvJetAPAWx7PCF
	Xx6vcA1qWTYQSEJAY5lY9efNW2QoEVzhKbFJdnz/70GLG3M5uvWO1AUa
X-Gm-Gg: AZFdTZeUvAHNu69PG6PSZWI/FBVUo/5bLOqcqISygRmhhx+aa4lCzaedu9xHce4uY69
	qRVpPUQNhIUsj6OkP2BmTJq59YZjd71PhvIyN6OcOJFWhUEx1CodsqAx4fv8EjxF3T5fXhWV+7e
	ty5EDg4kCT24SC+mrQDLQVCvzGGCv7ixilnIhHr55S9FY/b6wVGLLk9JxjFFczm9+Gm35E0aFDG
	+YQ3SuAX6t1mkuwXTmlU5RQkDzbFK3W/pxe/iV+q2ahwigkW4PX6qqFeIpRoNtAqK9oeRAPFiyz
	cs3qItMwAslGqKcRsLz/zpkrrQqVxxm6Lzb7KwzLRl391LiH7aUoSsc5lqWlCSqX6hSdixWrBm3
	dXxui2rhcCa2DbFFdcfDVPYmw+IU0QPw+W4nB5FT0K1OMs0+eYKIPqOZ0b1yQ2fjpY0885STgmV
	JDGvVELFQWIL97E3S8Smnh5RJUgUqwHa5NN1aFrMM/BGnluCz+DxMkwtMfArrV43eQfVfUDk7fH
	7D6/gacv6Vwg6fm4SlMQwfzVOsxMhu+BUqIvJVR/TT2D9PJej+glEuUjX3J2Jf5k5tUN91uLpPk
	wUNVYYGV3QCnKwvJb1UMmywYBva7zaTVRmOzsZR7rlzma4gkFtVNLqMXq6SVlXeGtWKp95BYTUk
	U9Pl7krxkN/5SofzHanZAdavUL26ls814oPTLZfG616en9zk7O/CL9bgr99TXtEc=
X-Received: by 2002:a5d:5c89:0:b0:4ee:8d91:c6ed with SMTP id ffacd0b85a97d-4eee3f6db24mr6121858f8f.55.1797753312524;
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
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
Subject: [PATCH 2/2] nvme-pci: free the host memory buffer on hibernation
Date: Sun, 20 Dec 2026 07:54:35 +0000
Message-ID: <20261220075435.1269722-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_235514_703644_747BAA49 
X-CRM114-Status: GOOD (  16.57  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Disable the buffer and free it in nvme_simple_suspend(). A new one is
allocated on thaw and restore and enabled without Memory Return.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested on a Surface Pro 11 (X1E80100, WD SN740, DRAM-less, 64 MiB
    HMB), carried on 7.3.x based kernels since 2026-11-23, about 220
    hibernation cycles: a new buffer is allocated after every thaw and
    restore, btrfs device stats and SMART media_errors are 0.
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 8279412cdbd5..7c90f792f2b3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4316,6 +4316,16 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
+	/*
+	 * Give the host memory buffer back and free it. Otherwise it is saved
+	 * in the hibernation image and nvme_setup_host_mem() re-enables it
+	 * after restore with NVME_HOST_MEM_RETURN, although its contents are
+	 * those of snapshot time and the controller has used it, and the boot
+	 * kernel's buffer, since then.
+	 */
+	if (ndev->hmb && !nvme_set_host_mem(ndev, 0))
+		nvme_free_host_mem(ndev);
+
 	/*
 	 * Before a restore the controller is handed over to the image kernel
 	 * within milliseconds and nothing is mounted: disable it, but do not
-- 
2.43.0


