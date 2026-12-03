Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EF6606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 21:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jCihpIso;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjpOwi9j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3/LLGXj/xVaypXB5W1DgAQ1Al+kAqJmI0Rdm+jCOFVE=; b=jCihpIsosqSmtGUmPVOWyradrs
	y7wrRx4THT3E2AdLKtn3+kfUr1KTJAlMKNs2uJy/Bh71u3/4HxKvplO3KYWDOfxlqNWoNmrO5RBGj
	/Z0yVYAmVDo1DPwS/ouaOwsP590eCvx0aFE1Hlg1bqjCV1SczbOhdexFm43p0F0Ccw9UVUk1Rt+Fx
	bRGUsgeIH81FAzBMpK2qriEE/16MUbEo91pe5upOOSSIz3Fw2lrESuUQtolFZJCQCFeiyJvNRiQrc
	9ngn585smeOLvmX3e00e4su2Hi4Ojvp1DrXRIVjsrMcWuZlJC5jUnPjkBcjg/v7cebL0M8HJuSJA4
	+hnmBJbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEgF-0000000G2JO-3dbD;
	Thu, 03 Dec 2026 21:49:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEgD-0000000G2JA-1SrX
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 21:49:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7B2060CE1;
	Thu,  3 Dec 2026 21:49:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796334568;
	b=Ap7yVxldDTEy1dTpmXX4XMmdzHAJ9xpQXb98PrPsZB0kYmVdZZ+yVDLH11sP7zr85URj
	 LHME3OkDPb9OyOxOvrrirymmu61Z6FDpaEGVnsXWzovwPQYbRRERmhPBH65MLt0wd+R7c
	 Cvf4gzio3/iRQx3RFXKOPNecZA03gY0er5SVg4s+vfgR20RyHLn4EMUtB+Xiba7vZa9eN
	 xihpklq/snVoTZHsZRRUZJwJDGNabJ0Xw09RsKxRVVnOVJSNdF7sTrRfncKrQmhePO3XJ
	 yxP0QoXBhYx81ETj1q5uxpmfCiQLJGrrtF3keFGLwVODUnNRjxkUJFma8t2SgDOAsmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796334568;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3/LLGXj/xVaypXB5W1DgAQ1Al+kAqJmI0Rdm+jCOFVE=;
	b=ux81Kv0nlU+tHZfhRuD5Ay/HSUdbKr+WLVJcZlOb2Ts/7dPz0snGTF8uICjmb2pXAhOj
	 xYSIFDvrvOJVLAEm2DJ+GA1UxORawqgSR2xfreQtYuBm4x1T/l/Y9bOG6zfvK+2dssYzz
	 Xzd2l99ElIUcKOxjtCyjVO1rc8qHJYk0Orrjl+8OgqIZNp+xw1q/suNNvBP4wPiRxZHvo
	 whqVQksYD4589003Cd/eAfkQZftAjdYBKJUaCoX/9JFmsA28KmbNxNzlWzZtsxSYi8wzM
	 7DhYW+MpzwD4j5dlIqyk8xD8Pbne5W2UYeoJ62Lj+JNmq2n/zP7kUDsZL0HtQQn57JQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A2EE1F000C2;
	Thu,  3 Dec 2026 21:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334568;
	bh=3/LLGXj/xVaypXB5W1DgAQ1Al+kAqJmI0Rdm+jCOFVE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EjpOwi9jvPPBq5gkwnt6D8V5eKYN17CtmOnqtb//cpOmrq0w4nArXudDaqIHwzrSh
	 08kDf5bJsGcUMWGGTguCuiVCIloWdDGpqoeQ7zLG3LYKWTNwWEjxPZ+6XthcrpBrJL
	 YepiX0RDHn/Gnhv3K05z5fOQEnCsEWTYaxmS57NA3PQCbnzQW112nOVvyfuttKCruV
	 K+YO5Uva2CKIUaEqCoSbWc4STNOG7BFDlIXardlSA8NrwmC5KsQQXXQ57GiGF8cCDB
	 359pdzPGetcQq5ulD0dpVINw7aKqNPv/Ip/XeVg75ksTmISi27Aov2mN3zocHjchXN
	 2yDRgj8VWmEqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BD774FB22;
	Thu,  3 Dec 2026 21:49:27 +0000 (UTC)
From: Daniel Scheller via B4 Relay <devnull+d.scheller.gmx.net@kernel.org>
Date: Thu, 03 Dec 2026 22:49:10 +0100
Subject: [PATCH] nvme-pci: add NVME_QUIRK_NO_FUA for Kingston KC3000
 w/Phison E18 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-nvme-kc3000-nofua-v1-1-6639a5aadcf1@gmx.net>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB2YJKDFq5QuYjKx02IsiYog3
 t1Ul2/x/w6Zk3CGrtoh8SpZplig6grc28aBUXwxaNKN0mQwriPj1xkiwjiFxWLvmlZ5G7x5BCj
 dL3GQ7Xo+X7fz0n/Yzf8RHMcJjIw6P3UAAAA=
X-Change-ID: 20261203-nvme-kc3000-nofua-bc671dafd38f
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, Daniel Scheller <d.scheller@gmx.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796334567; l=3083;
 i=d.scheller@gmx.net; s=20261129; h=from:subject:message-id;
 bh=+SGs8eF7ejyTBA2Oa9ziEt3Ud2X3bsUcoH8XLuhqrcQ=;
 b=EpJsEHNfawm173hxk1xT8ljm5GKk3192zv+BFs4YnZz6a450HLjRzgbud7zSvet5jGuWVPja8
 jjCJifmVkusC7IPLw/AzOSqtHDEZET40v75SAXtepRdR1CUE3g0r3fz
X-Developer-Key: i=d.scheller@gmx.net; a=ed25519;
 pk=2LcH+xQ4VWOYJQT3ZdSU/QHVsQ0fbgmqrzjNQvHryDw=
X-Endpoint-Received: by B4 Relay for d.scheller@gmx.net/20261129 with
 auth_id=1685
X-Original-From: Daniel Scheller <d.scheller@gmx.net>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: d.scheller@gmx.net
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Scheller <d.scheller@gmx.net>

Reports indicate that newer Kingston KC3000 variants using the Phison E18
controller and firmware EIFK51.2 fail to enter low-power states after FUA
writes, resulting in increased idle power consumption and temperatures.

Disabling FUA has been reported to work around this issue.

Apply the existing NVME_QUIRK_NO_FUA quirk for these devices.

Also, add a note to the NVME_QUIRK_NO_FUA definition that FUA may also
cause other issues besides high latency.

Link: https://bugs.launchpad.net/ubuntu/+source/nvme-cli/+bug/2064042
Link: https://unix.stackexchange.com/questions/793790/how-do-i-debug-nvme-ssd-heating-while-idle-when-booting-from-it
Signed-off-by: Daniel Scheller <d.scheller@gmx.net>
---
I personally have three such NVMe drives in use (two 2TB variants running
in a homelab server, one 1TB variant on a Raspberry Pi 5). All three have
firmware EIFK51.2 installed, and all exhibited the same overheating
behavior without NO_FUA:

* After the initial drive initialization and completion of those initial
  write workloads, temperatures remained at 70 degrees Celsius or higher
  even while the drives were idle.
* After applying the NVME_QUIRK_NO_FUA quirk to the KC3000 PCI ID, idle
  temperatures settled at around 30-33 degrees Celsius.
* Temperatures increase normally on disk load but return to normal idle
  levels afterwards.
---
 drivers/nvme/host/nvme.h | 5 +++--
 drivers/nvme/host/pci.c  | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 2543e52d6358..6843d033e3bd 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -194,8 +194,9 @@ enum nvme_quirks {
 	NVME_QUIRK_ADMIN_PAGE_ALIGN		= (1 << 23),
 
 	/*
-	 * The device is extremely slow on FUA writes but fast on Flush;
-	 * do not advertise FUA so the block layer emulates it.
+	 * The device is extremely slow on FUA writes but fast on Flush, or
+	 * causes other unwanted behavior; do not advertise FUA so the block
+	 * layer emulates it.
 	 */
 	NVME_QUIRK_NO_FUA			= (1 << 24),
 };
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 076603df01ab..951f65afd3fe 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4449,7 +4449,8 @@ static const struct pci_device_id nvme_id_table[] = {
 	{ PCI_DEVICE(0x2646, 0x2263),   /* KINGSTON A2000 NVMe SSD  */
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
 	{ PCI_DEVICE(0x2646, 0x5013),   /* Kingston KC3000, Kingston FURY Renegade */
-		.driver_data = NVME_QUIRK_NO_SECONDARY_TEMP_THRESH, },
+		.driver_data = NVME_QUIRK_NO_SECONDARY_TEMP_THRESH |
+				NVME_QUIRK_NO_FUA, },
 	{ PCI_DEVICE(0x2646, 0x5018),   /* KINGSTON OM8SFP4xxxxP OS21012 NVMe SSD */
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x2646, 0x5016),   /* KINGSTON OM3PGP4xxxxP OS21011 NVMe SSD */

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-nvme-kc3000-nofua-bc671dafd38f

Best regards,
--  
Daniel Scheller <d.scheller@gmx.net>



