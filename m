Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B413606A332
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 09:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qLLvHcb3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUjeS8jT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QdX/WHRA686zWNTCQvEbQQwp6AnCwQBWXb7XUldFIME=; b=qLLvHcb38i0xXwwVsHdhkx4ifg
	7fkP9rvIag+hLtQQaIjOu+o5IA1RZLythL4pdj7/lJiyXuxPytnQoCkFISjKZdMenjwnuzarwwEN6
	Rj5Jun96WADsHtD0cLRZ5oSn9II7CjqJQKgi9UMUscOB2AUPkZpjaQVbyG/nWqR0PRg8LGcHvyAC0
	LYdYaI59yCSXg1hd4r3JqbkyI3slReeBTrB4ZykWhI56GYrTD8yzfa1BQgQ2C3RyT276T0wWLIezc
	gq8AGTaNc2lUw4fBj2d4lZT87+yUmByDJJOqJCLb3ufoX92+bN0CxyrAfXGfzSO8ck9A+VRK4pMk3
	8e7tcUbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJqW-000000078rk-1No7;
	Tue, 01 Dec 2026 09:08:20 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJqU-000000078qJ-0A7O
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 09:08:19 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so7263521b3a.0
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 01:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116097; x=1796720897; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QdX/WHRA686zWNTCQvEbQQwp6AnCwQBWXb7XUldFIME=;
        b=aUjeS8jTHabRvXHayKbQZDr8ys6yrCRC+1MhzZ+julhDcct78RH1bAu0dLlJycsQ79
         xiwaN4fJoINRxeAHhAzrmmnL6fg1LSDk8xKvBlkoeyto7KJoHU51Rq206eMT2yTAV4fJ
         PitwEbUPZo64YcPQWwTM8bnA2bjCobYdeLel/b4JgOzc2WHCRIO63PTM0ke06+WZDUyN
         aSG8LQhTMxqoSSgJXJwbVDhBVH61Nqrp2wGi1KLZPO+xGOYPszxDk+uh4QUmN9UQDvAX
         pj4L/fpRKEUNp2G34UgU7IUM71Onoe8vR6Qbxy3jFk+66z/sD6mFwyNlU2+lBOwKcn7t
         BDBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116097; x=1796720897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QdX/WHRA686zWNTCQvEbQQwp6AnCwQBWXb7XUldFIME=;
        b=whDBiAYvIR08E++UkMQFknlnREHl1xopvVyPWUCgQIfGFhfQX0SEr2LbbxVvTFZTXT
         SWzywi4wKQPxtHYBuePgJ77Q1h6Hrru+xvrw9DLNbgKq/kp3VxhUGEEo/dFAtP6rWcj5
         9j6VrxANLyzcx47x0kxM5RPgBViGx3dFRqUm8Zzq5WIB3sNeEMH9z9koW1hh+Ab/HEJg
         TllcovvnDCh86rx2XNLMu+z1JNU1/WTlzQPWc+c4Ca4X2BjzonZMo0wNuPx6a3513Wro
         uGDiZM6R8CJDl+CXL2lniT4HmHEi4QXK3Tb/3dvh65osEHlTnbVHDD2QIjvX7ijmsTUM
         xQLA==
X-Gm-Message-State: APuU4Z90kSEPKgPa9ClvTRdKx/Wvk19Ce0n749H8Ic2yTp2+6JkRLk3g
	nuMXpp2j2QfqMMf9FOexZBvggzocBf+pMzBSWTJeP/Asvyww7IZSFpEg3F3Ufw==
X-Gm-Gg: AZFdTZeISO9Wf1hzK2J2tB6R4lKbFuQuOFDxsStK16ZuhOLQYRaQAHDZsoUlqztgy9B
	qUtT3aI9pg2CT81+I/9tsXBLj50FUxy4oKmcNv94ifInPvwcogiyqG7rn5aQWyB3TwfmtnCgxqX
	cHqO8MrbXdymnMVeQdLi5qDAz/i0uF6jb9h69869bZaoNHNawMMMuMo2MlMWHcvKaCOnt4o1gAy
	udAfDU7Q9qzK7gSiFkKyFFWmc+EgCDt7k/e+IYPMvaO30n6RXSEyU6uP2UUnFm2JeY9HQkGX8ch
	JoJlKpZzDEIk2XNT76Uo4Nq34u7YcBT9QovYmox743sQLdJDA3fG/hLc1kt41Z6jwxvqZQKwod9
	f7+uUgWWnquQpqGjX3nehLow3EgZ5kTqcPicpyqXXooZmsUVjn5GtgWAXt2SEV19FagdCLZyZNB
	s3f9FnJk2ZuHxfXDjoUwf1KhG2bdTKTw7dgUnUFgMgvK7BFTlTgis1aZZgBPFNxcwi3ZdN2QUPV
	C197iJ2BSdJgAM2LCLFhC6TxQRc16X4mI0lCqkFJMuBI/URQNibjVz8OltYPFsHHPfGPn360mTR
	qCe1Pw0bVcN11RBjBbPJ6y0xAL0FKun2UEj0s+TqwBw/VU5Eig==
X-Received: by 2002:aa7:9306:0:b0:8a0:6a3a:f853 with SMTP id d2e1a72fcca58-8c87d51b7damr37042747b3a.58.1796116096691;
        Tue, 01 Dec 2026 01:08:16 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343fe6csm19798101b3a.37.2026.12.01.01.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:08:16 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] nvme-pci: add missing newline to pci-dmabuf.h
Date: Tue,  1 Dec 2026 03:08:12 -0600
Message-ID: <20261201090812.23236-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_010818_077958_D0AD786C 
X-CRM114-Status: GOOD (  11.45  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ensure the header file ends with a newline, as required by
the kernel's source code formatting conventions.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 drivers/nvme/host/pci-dmabuf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci-dmabuf.h b/drivers/nvme/host/pci-dmabuf.h
index b3c9fd485878..978bbc019af0 100644
--- a/drivers/nvme/host/pci-dmabuf.h
+++ b/drivers/nvme/host/pci-dmabuf.h
@@ -72,4 +72,4 @@ static inline void nvme_init_buf_list(struct nvme_dma_buf_list *buf_list)
 }
 
 
-#endif /* _NVME_PCI_DMABUF_H */
\ No newline at end of file
+#endif /* _NVME_PCI_DMABUF_H */
-- 
2.56.1


