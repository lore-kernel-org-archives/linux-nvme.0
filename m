Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A600606A321
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 09:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GikhKysx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDLyK47R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=d6t4I2d6dVWkQmZBoE4SqcKlB8idPcTAsbtshPwbh9Y=; b=GikhKysxoPq0CkuSjKvoYbIzJL
	hQqhBr6+P425B+F2SlTPFoPomVFOgooJZkGGfPTiEXL5TtCZ0axrWcqEueNVpz9wBa4fEhnP92vv5
	tbDk5NukYr6A89OmvtRRwDb+ki4ldWEhhzgf9HgC3zckJfIc3fU+9o9GSDiQnEV4VCD8kwp6T9x8l
	TVwP8NXXtPUsYtPvZX2ttNVyoJcS6zzsZ5Cl2wwP6qyowsqhGMXYB+yogmMocKrQtMYdNDWHVVIPO
	NjKj1Y0TPNdL38DVubhsq2OsQf9oj4EceJ0UNmx0/VOdk1Ra22bToKFfStdL5X/okxk3xLzaRNyRG
	KiD6I21Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNpe-0000000HFcq-3SYb;
	Sat, 26 Dec 2026 09:12:54 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNpX-0000000HFbz-3VvM
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 09:12:51 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1622055a12.1
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 01:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276367; x=1798881167; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6t4I2d6dVWkQmZBoE4SqcKlB8idPcTAsbtshPwbh9Y=;
        b=LDLyK47RwEyaIbaYJItJ+bGan0TFUmtewagvcKh1M73PLPy1t9rB2PImGW3rVBeAJC
         OPRR8azFgqK4gOao53TRGCW1QedcUYomBdHWy4+fpObUMynSVl5dJ1iWBVNMqt2Nsyf2
         7p+uTRY+vj62zcvzYP05Tnj76c4JtlBkv28LAAW3Yt1SNhWcGlCWRawcoRmAGmwv9riP
         1TrRJn57ZCGJZTGX0fSc6mKNnLylsLeAuTcOlHYh29wtDe3hcfx4F7rug7dYxnUKFLv8
         fJDljqump0BT3E31l5aIi8Ly7a/Stqc6Tld5oBDVso52CR58jWAbMA9A22w8MAHeyVT/
         9ItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276367; x=1798881167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6t4I2d6dVWkQmZBoE4SqcKlB8idPcTAsbtshPwbh9Y=;
        b=aSX3z3zn886NBym574GQRBqUItz8KgE1lroLYhW2AzdqaHxs0VfYttD+qjoYmXVuzz
         izeLi3foDZA2E8QPV2lsyRTK2FHpNwLD4AKoDMsSXTqiED4zuOEZmhOVyjTHjhWMzlWq
         IvfQCvSQrgyUOc6Z7Lx1+6TOPUmqY2VHBl4wqev+WQce2uMsvzTzWSimrU96jNVCYju4
         vzhqfu5fc2gYvl6RtK4mdqpbt9Ns14PqpSW8kxFwmsth1mJXowPZLIUT81ae7ecWrlen
         9xYtdK5gO/2h+xo50rc+D7ifUXEHBNXV9fRvO/zK/6eEbgFzgmbW36gueKmScuEjfwQJ
         Gpcg==
X-Gm-Message-State: AB4q+uGTpvGb1tkafAzTKFhyWEOuyCEIhSJ39X0OUE6weQy0dzqz4KGN
	5wHZsrlBY4tckrGRKF6xguBKwR7MfK5LkCBwGPRgWICRRJJIS29HU3Bawv7G0g==
X-Gm-Gg: AZFdTZeVIAACVYyhPP/2g2jOfxcgQutGErYkZ6BpRdvvGFmoxfJtRUJur9clJ768X5K
	z5APCkLbWQN0RYBvP/qU2bZVM17QTkElFG3BDB2oYzQr1YyAt3QFbBGyIvdiL8CHIL4HB2VDvU/
	T+CIgeLZfjF9vYk8GwcXLgH/PVFCK0x962I4NcQBhhOXTbnqWMv1mWrZyY1MWWD4OhBjSJ+A1ux
	uw13jPCtTyGO5imVOkuA2bxa96JFHvv6Nwg4dVlU04llfPYkXMfLejT7zlPLoeGebq3pGi1n/wC
	IXX/CdIfgXJ2tILuDcdPq4pIIku9P+h5MQnuBkFd++dbBGbMjFRiZ/FVKY//Jg2+R3ELIqXUUKP
	qppmj9immllFcuUusSbVKoNDAgM3vsB6Y1lyFGiwsyoKmpFAihEUtd/d+rRAf4Ke0nE5He4hm6/
	bKeWXU9yJ4Xa7gJvI9XlDuUcvualWLCNNoLVUxr2qqvjM0DNxOfMtAwouVq6IhaYDS0ycVTRQlI
	s45wTlUSmukKvNRva36YOxgYsjb65OfkZBugaH3S1AXqNG5njJEQP82meLfuJWPq4Ju+TIjcsoN
	m94a/0w22Tbsw9FCv56rR6SN0psYY8VAsiKV/Vdh0mCdDA==
X-Received: by 2002:a17:90b:3144:b0:3bb:7591:4a9a with SMTP id 98e67ed59e1d1-3bbbb7bf3a4mr11196145a91.33.1798276366854;
        Sat, 26 Dec 2026 01:12:46 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm15910213b3a.6.2026.12.26.01.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:12:46 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] nvmet: pci-epf: fix buffer overflow in subsysnqn_store()
Date: Sat, 26 Dec 2026 16:12:39 +0700
Message-Id: <20261226091240.245016-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_011250_360644_DADF9FF1 
X-CRM114-Status: GOOD (  13.00  )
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
sizeof(nvme_epf->subsysnqn) (NVMF_NQN_SIZE, 223 bytes). A write larger
than NVMF_NQN_SIZE overflows nvme_epf->subsysnqn, and a write without a
trailing newline truncates the last character.

Reproduced under QEMU with KASAN by writing 2048 bytes to the configfs
subsysnqn attribute, triggering a slab-out-of-bounds write past the
kmalloc-1k allocation from nvmet_pci_epf_probe().

Strip an optional trailing newline, reject empty, NUL-containing, or
oversized strings, and bound strscpy() to the validated length.
Verified under QEMU with KASAN that the same 2048-byte write now
returns -EINVAL with no splat.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fix NVMF_NQN_SIZE in commit message (223 bytes, not 256).
- Reject leading/embedded NUL bytes via memchr(page, '\0', n).

 drivers/nvme/target/pci-epf.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92..32ef690ab78b 100644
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
+	if (!n || n >= sizeof(nvme_epf->subsysnqn) || memchr(page, '\0', n))
 		return -EINVAL;
 
-	strscpy(nvme_epf->subsysnqn, page, len);
+	strscpy(nvme_epf->subsysnqn, page, n + 1);
 
 	return len;
 }
-- 
2.25.1


