Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6FD606A330
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yepkwswM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caeBmI+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pTZ+UyxyhVTR9w8WfpKsAWClkMIVsn6xxFl6ZIZ174Y=; b=yepkwswM+aTf8gJW1N9S1vjERT
	W9KNGDgdUutW4YVxisjzEXEUY1+p25xZa/yCNsmsSi8PU8lYVq+5RyFCzaUkMz9WaU3bhHB5eoGmv
	ruJDoN6Y0yno7q2PizhIbPW7psVzW9OSxWCp3DFqJ52s0m0T1wG1wAQEVgIgOA0peSIINPdN1PeSh
	zBp/hTPr5O5OrlDe9xSK/fj5VZiscCu7SOVXtY1YjqVg5AQ6C1Toy0AlnCZqEehrjmwK2sWzvu2zt
	npEHM9ROtBuCASquVbCFITqj7BU/stWadBF2/SLEe5VdrtfmeJrHTvRccmKmxGZrWZLR/G0rIU/Rp
	67JzCxYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2G4-00000004rOV-3AQm;
	Mon, 30 Nov 2026 14:21:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2Fv-00000004rLB-3IIS
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 14:21:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68489413F1;
	Mon, 30 Nov 2026 14:21:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796048482;
	b=ZS3+ZI1rejtqVrgD/KSctIo1fhQN60zCtyV1Q1XGpXbl8PPoR1N2uGwNPHBwrhmC1Onj
	 DJmHgaDdjdYGX0KLMU4vFBdlMjrW4QflMzRrQ0R8giqHZ37wVm3ivKMEAhES+9g9SvTnj
	 NRWtE0c3EyhMqrABtdnOVmHjz4mZbqVg5jDCkeZGZwhJolZ6ASJODc2Vw6H0if0VjmJuN
	 h399Wi30HKW+WgpLq8gUdwr0vhAQNXUNY4QpuH4SO+s5cG+ztSGc8FgNpKegwdh864wra
	 0Symvc2G/62gtDtiYK2wQtwyGJeM4J8hsqkgOM9ru9q7n19AlYU5dO5qUCWEqbVTJhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796048482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pTZ+UyxyhVTR9w8WfpKsAWClkMIVsn6xxFl6ZIZ174Y=;
	b=T3sY9BonjNhUPmfXXyB8Smnu8FNpibqIHOvTjzfLc95+FVivo6z8rsBxa3F9yuiZdeFp
	 vshwowfHmEzv8kJAUsc81pF9rNzL5sooPNRa+rBkaxUFg0iYEyYfqNVYKkKz6+LMGu8ka
	 1EfGMUy2bwHLTWoK6CGzlEOUkjC2R26GMQtae6oFWjjlY7EQhtv6qohjZ8XNSYv6DZ7qc
	 ApU0MOks4Gv3cIAQkJshEkhPtN18g5HwxK6VuqqSghTx6nlPjnoH86uDsuV/M2mQx0xF6
	 KUtjeLHBvgRgKo7rKuuBwPyVv5zZ7oDGQ5g5MtWfjqR+vIQlSbIUFcTXinS02QdiXUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD9B31F00896;
	Mon, 30 Nov 2026 14:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048482;
	bh=pTZ+UyxyhVTR9w8WfpKsAWClkMIVsn6xxFl6ZIZ174Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=caeBmI+Bc+d41podCO8KgcdZSqi9S/c6Y8mITjERu7iuKHvuGH6nEGpy++ik5hhgB
	 de95sRV7Ws4Tqw57u/SwKqWxfOev4fjGCsW+TN0juh4AGxkDQ6j81UC0dFr6YwnVDs
	 SV2/4pI2fGCllJeg7Y1Lu9Vura4pdSFr3LOi5cwOVU758L0G9ytxXonxGbWORSnWPD
	 E5cAE5gknXodcyEjt6Vd8HnWozc36TXNCejMbXS6AgWFz/yDFRICBhBQpRAwHknYJN
	 QdTp03FrP9dz04TkZmTZ60vPQsXJW3j/ONJSYvEYziVD7g7S7NCuIjNDKlJF49o+DB
	 I9bcKMvyw+U+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DEEB4E89F;
	Mon, 30 Nov 2026 14:21:11 +0000 (UTC)
From: Moncef Mechri via B4 Relay <devnull+moncef.mechri.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 11:21:03 -0300
Subject: [PATCH v2] nvme-pci: Ignore StorageD3Enable on Dell XPS 13 7390
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-nvme-xps13-7390-quirk-v2-1-fe966855ee42@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNyw6CMBBA0V9pZs2YTisorPwPw4LHFCbKw1YbD
 OHfjcSt27s4d4XAXjhAoVbwHCXINEKhTKKg6auxY5QWCgVGm4zI5DjGgXGZA1k82Vzj4yX+hql
 2OZ+Prm4cQaJg9uxk2d1rmSjoJTwn/943kb71J1r9R4yEhLXOUtYVaWvbSzdUcj800wDltm0fN
 NNNmroAAAA=
X-Change-ID: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1
To: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Mario Limonciello <mario.limonciello@amd.com>, linux-pci@vger.kernel.org, 
 Moncef Mechri <moncef.mechri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796048469; l=2667;
 i=moncef.mechri@gmail.com; s=20261130; h=from:subject:message-id;
 bh=gCYJGw4E7l3syzKkZ71NC8JBYBdEUiCbbc8dGuhqYT4=;
 b=2JqaftKqnJdPeWNv33Cdyhyb9c2NwgLA+IEYzuxLxXGOOvmBhqPqHQY2rSZUGFTFCIMhFFJDc
 p6gNqvNJTWUDFZgz/Z12zEJVeQOVhk9qei4+RkuXXS+rInokFFIR+lM
X-Developer-Key: i=moncef.mechri@gmail.com; a=ed25519;
 pk=JBiV0QQIDgdWrPavu3mnOMkgdVrKnei/lJ8j9BxANVM=
X-Endpoint-Received: by B4 Relay for moncef.mechri@gmail.com/20261130 with
 auth_id=1692
X-Original-From: Moncef Mechri <moncef.mechri@gmail.com>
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
Reply-To: moncef.mechri@gmail.com
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Moncef Mechri <moncef.mechri@gmail.com>

The Dell XPS 13 7390 firmware sets StorageD3Enable for the internal
NVMe slot. With an Intel 760p in that slot, honoring the hint selects
simple suspend and puts the controller in D3hot during s2idle. The
CPU package reaches C10, but the PCH SLP_S0 residency counter does
not move. The laptop draws roughly 0.8 W in this state.

Booting with nvme.noacpi=1 restores 556.8 s of S0ix residency over a
596.7 s suspend. An Intel 760p-specific override measured 556.5 s of
S0ix over a 596.5 s suspend and roughly 0.2 W over a 5.8 h suspend.
These measurements are from a 7390 with BIOS 1.29.0 and an Intel
SSDPEMKF512G8 (firmware 7002) on Linux 7.3.6.

The firmware exposes the same StorageD3Enable value for the internal
NVMe endpoint regardless of which SSD is installed. Set
NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND based on the exact Dell system vendor
and product name. This reuses the existing probe check that skips the
ACPI hint.

With this change, the same laptop resumed successfully on Linux 7.3.6.
The PCH spent 556.6 s in S0ix during 596.6 s of timekeeping suspension.

Fixes: df4f9bc4fb9c ("nvme-pci: add support for ACPI StorageD3Enable property")
Suggested-by: Christoph Hellwig <hch@lst.de>
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Codex:gpt-6.2-sol
Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>
---
Changes in v2:
- Match the Dell XPS 13 7390 by DMI, regardless of SSD PCI ID.
- Reuse NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND to skip the firmware hint.
- Add Mario Limonciello and linux-pci to the recipients.
- Link to v1: https://lore.kernel.org/r/20261130-nvme-xps13-7390-quirk-v1-1-b065e0a1033d@gmail.com
---
 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 076603df0..3c1fc555f 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -3876,6 +3876,14 @@ static unsigned long check_vendor_combination_bug(struct pci_dev *pdev)
 			return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
 	}
 
+	/*
+	 * The Dell XPS 13 7390 advertises StorageD3Enable for its internal
+	 * NVMe slot. Following the hint can prevent S0ix during s2idle.
+	 */
+	if (dmi_match(DMI_SYS_VENDOR, "Dell Inc.") &&
+	    dmi_match(DMI_PRODUCT_NAME, "XPS 13 7390"))
+		return NVME_QUIRK_FORCE_NO_SIMPLE_SUSPEND;
+
 	/*
 	 * NVMe SSD drops off the PCIe bus after system idle
 	 * for 10 hours on a Lenovo N60z board.

---
base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
change-id: 20261129-nvme-xps13-7390-quirk-50f9e84fbcf1

Best regards,
-- 
Moncef Mechri <moncef.mechri@gmail.com>



