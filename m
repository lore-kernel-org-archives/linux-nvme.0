Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4CA606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 11:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U6WfE80s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1Got+r7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bp4nIm3AF6eSNOaUX28bguF1AM4JfSf9i+htq85hIRI=; b=U6WfE80s6GhnvqQFII6h9xRhDi
	DF1rHL1nFkqDmgkZntytdvY7UOlq+fNbXdhFTbMOSRQOL+fc18E2RQRIaNYoaoejt05gG3IDBx+uK
	oLentPdumKILQzbEJWE911jW5+soLy9mIoExa1Vr2vBrnALCtub7GLBFmN6fpiYuUwkcXOUE0L6cM
	ozeJZQ5K4t9lH2zHujOKUilgulvuLsvXAP0eRbHwDkC7+l3bwXLdEeoYUMrOrwa2/X4/fzxPxBcc+
	qrnoCoLVIffmCFl4aMUm3aSSZ874qY7h1x8CazqkSkZBoGPSmIMcD3xAgY2ZfNB8/7jLJX+u7X23p
	MgbBZ/KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzqp-00000004NJK-41pA;
	Mon, 30 Nov 2026 11:47:19 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzqn-00000004NIm-3Tl6
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 11:47:19 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8b904d10882so4229523b3a.0
        for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 03:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039237; x=1796644037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bp4nIm3AF6eSNOaUX28bguF1AM4JfSf9i+htq85hIRI=;
        b=A1Got+r7OndlRaSJGM5ICYzPY0bt99VyW3wqSJh2y0xDxXBnJVg/JGmB/zf6NTi3zv
         S/nYmWXoV++Muzu+/9gwnKM9CKhkgK7z9QiCKkjh8yKlW/QV15uwb4XhGXHTOwqo6esZ
         tr8zYNYE86T5qfeZV8HDLZ28/v3nmrtLtc+9+gqb7w6lw5gzUQZp8bRGGmjeZmGGwWov
         Ca8Iqz9ZadtrHNZG7Ze3rmfn162FvyJTDLldc4L10RdWVg+uKWSGO8S1KCvRx6IN/k/W
         9+oXz39HcmGuMK9BGwWwogYNHSEJBaA9+9OCJOlNbJrNyMtNiOswhG4UPSO7gMPX/g4j
         MM4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039237; x=1796644037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bp4nIm3AF6eSNOaUX28bguF1AM4JfSf9i+htq85hIRI=;
        b=LU41esDtKZoPX5WAeANq1xEVz+jolU4D2W5gzAUcNyzdV8T7HMftDiZ+6kKChZ6kU3
         kvuTIwjMMtrYd5S7Y1rX3XGOC3bZn5NZx3l7DJDEdX32gzRnPFmcfVAOd9susDHdOTeW
         w9mT8st5qhwYbSJnstvZF5iZ0GwFErpbl55BFdTLSqurRh6D4annKcCnyXH3rbCE8i5O
         IvTy/4JNZkim4ame8+9Ql4co9jhvMuFgdqTaNQlPiX62RtXeVXSKUJPy0RuhG5XkJl7T
         Pk6vSrSFHUfuGx6CDnTZms2pk3fj9sPnH6hJE1zfhhdgR1pErqAf9O9/SCCeE1C2IZiN
         Rreg==
X-Forwarded-Encrypted: i=1; AL+hErHBDmOD4UN9gcKRc8yp5DwcEt76wibYOUd530rKUh83N3ZQGb9wQxNl3P+DCM6ya5LSDKVmGpCYDWK0@lists.infradead.org
X-Gm-Message-State: APuU4Z8rsa+0f9fDSTn1IRme2X09lHdK+vzoiCHgQHhpic/P3vZh0bCu
	+5P3xy3xMYYMzo8RSQlwiR8XkCgG5SaUPr8i4Iga8ns5tNHAr1eaZ4FM
X-Gm-Gg: AZFdTZcPVAFOPdPPECWQgWOlFF5vfcjFSLtH8AxNPVPBdN+rM3JuEtDzoftrPYEcmqh
	v5ICIjNWYT4f+WSAW53nwSkaA8jiYCv2JeelP+YfWum+5ka/W1HGsFFf6GJ2lax/lD1nXRiVlHd
	WmY2jJqz6mbUYseQlIcEe6aqr/vKXglFr6/sXS2cbY1PfF1Y/Qg82H0xgR17/Hatx+oymHHUcWX
	Nue7LokKlE+/XbHsOng+/pKO9z/2EqXD80hMxw9IJ4nAYpXdBGOwR56fZ7TI0dm45W0qmQk2vM+
	KrMh2YhUqQwC/o0MneXrJABjesGthRJcqdv3Dx0yZQoRbAy3acrOOH+72YZD6YqcUdLfVKuQZeH
	L8kTdOxVWIrCq3I0SLKYBJHPYABnmnFt/1hv/rIanqLkN3/hDZKu7bnpKPSMGwX6qPEb6TIYdqY
	mqauPLBUxM5xeZ5EY6YVrMewWNv3ezre7PzKBhM7cjgq6OwjcrqPTiH+gp9VcVcHFoOidg2nZjW
	vE7DKFHPASPxsD2JBgXUpH8lmdgTnxEUmiA5OkM/QupiNUvm9/AhTp2KHdRFvkXSfoYeMZrMvfD
	LG/Yz6AzDG6z6DEhHkiHLPl91i9tNi5fpJcnD7IbuNUb8YJVt8Tq8aBuQxBZT1vj5YfwP/W4+ko
	lng04KLU=
X-Received: by 2002:a05:6a00:2d06:b0:8a9:95d6:31f4 with SMTP id d2e1a72fcca58-8c87c8605d3mr30421801b3a.32.1796039236302;
        Mon, 30 Nov 2026 03:47:16 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8706844a0sm17782030b3a.1.2026.11.30.03.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:47:15 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Mon, 30 Nov 2026 19:47:11 +0800
Message-ID: <20261130114711.842577-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_034717_870402_117229EB 
X-CRM114-Status: GOOD (  12.69  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The show callbacks for the namespace attribute device_path and the
host attributes dhchap_key and dhchap_ctrl_key print the stored string
with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
store, and the store side keeps them all, so with a 4095-byte value the
show writes the string, the newline and the terminating NUL, one byte
past the PAGE_SIZE buffer.

KASAN in a QEMU arm64 guest, after writing 4095 bytes to
namespaces/1/device_path and reading it back:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff0000127cf000 by task cat/4329
   vsnprintf+0xdd8/0xdfc
   sprintf+0xb0/0xec
   nvmet_ns_device_path_show+0x44/0x68
   configfs_read_iter+0x284/0x46c
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region

dhchap_key and dhchap_ctrl_key with "DHHC-1:00:" followed by 4085
bytes give the same report.

Use scnprintf() with PAGE_SIZE, as the passthru device_path show
already does. A value that does not fit loses its trailing newline
instead of overflowing the buffer.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
Tested on configfs-next 2e0fad9d2eae in a QEMU/KVM arm64 guest with
KASAN and kasan_multi_shot. Writing 4095 bytes to each of the three
attributes and reading it back gave one KASAN report per attribute
before the patch, and none after; reads return 4095 bytes. Normal
values such as /dev/nullb0 and DHHC-1:00:abcd: still read back with
their newline, and enabling the namespace still works. Build-tested
with W=1 on nvme-7.4.

Found by writing boundary values to every nvmet configfs attribute.

This patch was written with the help of an AI coding assistant
(Claude). I ran the tests above and reviewed the change.

 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 27c50fa533..f88a295bc1 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -531,7 +531,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2242,7 +2243,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2275,7 +2276,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
-- 
2.47.3


