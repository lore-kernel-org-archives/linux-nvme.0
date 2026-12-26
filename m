Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01B3606A324
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GW1nppDH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGE77fWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n+CWa1Re/Jmj2uL9JihSav7ZATevi9f/OWBFn/lG6UY=; b=GW1nppDHPD0MDFMGhmgPDpn1KB
	15oKuIVrR7G4e2PitA/Yfcov3f50qfKoyBlFv8EkpgVooVQNbhJXIcicXFXhWS+BrIyXprHYE0Q3X
	R4qptw0IWIiU0nUaIvziql42AUf2ErY3E53yfTGsr1Gpjty0Krx+1wCM6IQrjSS9eEpmHirNc3Ev+
	M66zIVFMkk8rmF2izyXY8uvgLeyjCdnNv5g/HVTbT4t692Fw29SynNV4PYKX6G2+h/e9Sav/NeJ7Y
	evxZXRR5PnEo8dFg1hr4u7CckHT83vYXvaOpjUY6GpGLpxp1LvzmQlQvhDKbfCh1evxCPDwLeacvq
	zlkU7BMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzk-0000000H9BX-07ld;
	Sat, 26 Dec 2026 08:19:16 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzf-0000000H99T-45dv
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:13 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1533584a12.3
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 00:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273150; x=1798877950; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n+CWa1Re/Jmj2uL9JihSav7ZATevi9f/OWBFn/lG6UY=;
        b=vGE77fWdP3pZOQJAT91s90Y5J4IUYjkDTJSGXvNPv/+auE6ff7eKhDxnBfHA723ZXB
         Vbf4DblY9jniB7PhhZCADIMTGvCcmpJdCS210dDacAfqH1vbSzr8t+D7+ZsmduzrBx16
         aKdPSVq0yoF9eWPn0Y8v7NEKmepeYD03Tm/d9bY3SivxmKX781nffkw3F1bXBZoTZVyk
         Z/hasP2SGQ6VAxQoII4WUt77kYTGzszIejACOmYrgnYEBix8gyl9pDc98DQ0sVyAu4Bu
         M206xM9l9wdnV0jpnUg2Wf9V3+UXm8sbQYMNzLxlB9jayK9F2OLL62vjlFROBpLqpfYk
         +NdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273150; x=1798877950;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+CWa1Re/Jmj2uL9JihSav7ZATevi9f/OWBFn/lG6UY=;
        b=vE8UEYfSRnmZONAUdrc+ejLAzPEBl/4dhDniaauMH0h6Fi9pCYdQLltIAnVusHtBoj
         RkO7+zh0XjHT9um1rhzl1C4WtMPxqlgOxxGsXhI0+OF4yy7KQuL6vuDZ1nsmE2xBcSwD
         I7o4YSYPJNREuvzVydpwVqIX8h14jXhKpWuYfA3SqeUgU/0VuTJoI6B1F4IUnOtvn9EX
         y9Z6f9kOEMZucDDR8+BiFZBlD08jbP8WcGv/eSpL4334W6DHoTTci6LUKhenWJZKjtty
         KPwvAK/QZEGlTNbQnnTVhcCkvnhwBTW7brrF53LJDqm0udCsB+owC9Yu/gi//niREgv/
         erRw==
X-Gm-Message-State: AB4q+uEQhn3Rf4e5uW0jLqthgRN0k+gA3ZQW5xwdiUNp7RO9Cp+FDzl9
	cdt5DUE5ga+t5vNys4pLth6DCGsDsNhhJIb0MctOcsWqMJSXzbOaiSJ8
X-Gm-Gg: AZFdTZcobNsKZZYz/FZl3l5FbPHrc7xh8fMShHyB+cqtNy3FhyyeT1PhL6fyj8g0V+N
	IacK9yzDJEhLrO82WyviIRuDf9pBSIoqk2J2zeE7MrVQ0c/SNTGWQutO3uvK0zF/gRFZ+905FUW
	GzOvGScYkzOLwQuCwEGid+JgLwJthsNw5gXB7v6fmkJJ+z7BGjc3DxpSq/2Rt/0RWSP/0EnOS0f
	PRbT3KBSfAwCPyoY/sdoT7FDheSpqWieRa0Mt/88v1jQoxxZ/wi0/d9dD04RtULn+rZ5p1k61jP
	vp6BmZA9/jIStnmaQIRMPvQfhEn12vSIgSWX4CmllCehTx1te0SwgE7uIW/WB9h9tqk/PUf60P8
	1nOk980gdaRBVaNgmcecOwrZytQIVs2aqgS/GgilSHMoebyj0M+nMbrRFHWd0xCaFh3wlPtRwdx
	wOry2K7YWy0eUlma+cPNcdjvod6dvH5J2HBzjMZc5zKh7/lPSZikR09YIi9L+uVIm4vyEgwDO1z
	G9B9JB9y00M21A7cy70erok/QypO1ObdBhgO7hgG+7oaC5zNAU2/IAFPoSEcJurF+LsVRJMrpuJ
	lkairxCPIDTwKwKXj3pIsq5uLtSbz4jfS7e/fyJ3JXJaAg==
X-Received: by 2002:a05:6a20:734f:b0:40a:5bd0:458e with SMTP id adf61e73a8af0-430dabf12dfmr13218500637.2.1798273149803;
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm16041386a12.18.2026.12.26.00.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] nvmet: pci-epf: fix buffer overflow in subsysnqn_store()
Date: Sat, 26 Dec 2026 15:19:02 +0700
Message-Id: <20261226081903.125079-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001912_221065_0BD64AE2 
X-CRM114-Status: GOOD (  12.47  )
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

nvmet_pci_epf_subsysnqn_store() passes the user-controlled configfs
write length len to strscpy() as the destination size instead of
sizeof(nvme_epf->subsysnqn) (NVMF_NQN_SIZE, 256 bytes). A write larger
than NVMF_NQN_SIZE overflows nvme_epf->subsysnqn, and a write without a
trailing newline truncates the last character.

Reproduced under QEMU with KASAN by writing 2048 bytes to the configfs
subsysnqn attribute, triggering a slab-out-of-bounds write past the
kmalloc-1k allocation from nvmet_pci_epf_probe().

Strip an optional trailing newline, reject empty or oversized strings,
and bound strscpy() to the validated length. Verified under QEMU with
KASAN that the same 2048-byte write now returns -EINVAL with no splat.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/nvme/target/pci-epf.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92..fd5343caabd4 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -2531,15 +2531,19 @@ static ssize_t nvmet_pci_epf_subsysnqn_store(struct config_item *item,
 {
 	struct config_group *group = to_config_group(item);
 	struct nvmet_pci_epf *nvme_epf = to_nvme_epf(group);
+	size_t n = len;
 
 	/* Do not allow setting this when the function is already started. */
 	if (nvme_epf->ctrl.tctrl)
 		return -EBUSY;
 
-	if (!len)
+	if (n && page[n - 1] == '\n')
+		n--;
+
+	if (!n || n >= sizeof(nvme_epf->subsysnqn))
 		return -EINVAL;
 
-	strscpy(nvme_epf->subsysnqn, page, len);
+	strscpy(nvme_epf->subsysnqn, page, n + 1);
 
 	return len;
 }
-- 
2.25.1


