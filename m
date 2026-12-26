Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9FA606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 16:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pw4IJ5tn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yf3P2Wmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:MIME-Version:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6QrWtvwtzDqGpQVgyxRf6oY3pqbJYFi3+ttOTZvyvUM=; b=Pw4IJ5tnAa4SXXE78m3U+AKF3I
	8xsFhaS4v/f65gchO1OWXz/nl7U8oKhlncNTFz25UgSL+0/BnC6mE1rKiSSkvXaXPmuicQGntLL1f
	bqbw1vEzXkVfPNlKQ1+fZWyg7fqAXfSqvUPSU3r3zYSvm3AS2O/Po4a6y3VNXGnCXec8Bxc7R6EKm
	Xi2AMxzXqneEg0tWCgAaAmzIcXSmlAUupnzUsrvjxj/3elXs0I5uGLPFhbwAnk8CBOQNWN8zXvZ3E
	7R/HNdxmD7sVzNAT4tHgxzXcZidreX9swg8PglTBRmcW79sGAuQXZzFTxz+ccGT6cLZZiMsj4Hq8c
	WB+lzy4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV18-000000000KH-3lX7;
	Sat, 26 Dec 2026 16:53:14 +0000
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV15-000000000Jx-2TA0
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 16:53:13 +0000
Received: by mail-qt1-x82a.google.com with SMTP id d75a77b69052e-56081eabd66so57212431cf.2
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 08:53:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798303989; cv=none;
        d=google.com; s=arc-20260327;
        b=hhSEBbUbOnXs9f39l5BNith7H8sE8B5qijZ128Q75yRxocVIumhFRmgWVUFW6TOI5z
         FSA0350QLmXfGQPJ+uqps7Uru6RISrKz5vO4RCfA8Mt7pD8cGaR5BramX9UtH/pfVmp7
         JoB5yr+4fKzj+s46jl2Q7l6tAr34ebNUxuGHLcTMljdxahl/Ze+HGapCqeHb4f+x2CcV
         SqrPmIdM3cLdVDCVLOTk4L+lB+0Q01uBO/gUisU6K9DlylnGo3eN1RhZdY4r/7FWWDVZ
         ixsQTkaM6ZVAr4jMI8PPVhtJdjyzA3oVNKtCv28aJVIeI7zeuGuoBy4cPVVjFyEANKpG
         yUnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=6QrWtvwtzDqGpQVgyxRf6oY3pqbJYFi3+ttOTZvyvUM=;
        fh=fit4/o4DTl25+FOwIzRvxtF32QH90CvqgwGsR3IqO8o=;
        b=XzBHdCWAv+SsYkNKjFY5uF1Y/dvQDhy1bBaqHtQTTjfM55TnKgicXMRJKpNnGkONac
         eVkraTf5fNj43rdsT8sOi3Ozjap4MbrYjRqm4Wp2cyhXZ4Z5TZ+O8rl+HUn2GS0+FbTF
         5P4/JJyE0cOUIWPZ8I9h+xvuuKwzpSBl1/uLjcud+bW9pytuz0GTDjYIKfC5n1ELdMDV
         6BCaw2vOHHhDHBwIs+q37U/Bg7rhQPia82p+7gnoz5KhSPqyfhVpQhvz510LFWtMriLd
         c1gVdQM7n0zXNqICLWTGaA2narnogJSeHWOguQRBUScBSor8GOxJoDORIeX906/ABhZl
         5+oQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303989; x=1798908789; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6QrWtvwtzDqGpQVgyxRf6oY3pqbJYFi3+ttOTZvyvUM=;
        b=yf3P2WmyiYw/AyTKpfCULSCxPZh4zbniWH15QsYGsBCVmCUQIB8IEpxDmA+u00z2Wn
         bkoNPyzbqiBOhPEBwbui0D94paOq5/nZUdgqp51UGq7/iFh5uBrcw8LIzkMXXoaPp0Sf
         R/b+0eqg9t/c/dy6YMlUASoVeYkDt47iwSNW1ejOGEvVvnklCzdTTvVz9zaY37ITwaDw
         os0K3ov4ZCOtrJR3jTxfl+byEWOZdVSRtuQuG+4vUaxEhOSFz2PMnfJeXaB6r4TYeqjp
         dPRTjFVBHePqKQKI/e/JF3mAtOpkz/03sssjhiN2JAzvnSUkLJEm4cLWdXngmDSc5NKD
         Wsgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303989; x=1798908789;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6QrWtvwtzDqGpQVgyxRf6oY3pqbJYFi3+ttOTZvyvUM=;
        b=fpN6KgHPbbU+tvEKhL5GWcFNENG7WcseBj9/kgq6hP7+62F1ugmHE80syJAghfWLLQ
         eqi71oZuhV6WiqM00pdnP+2FlIU642U1Su+sP2WEMYGGO0Kr5NZ4NWZ+T0ulUzpdwoSx
         1uksdULCocSLAAChz6lN+5u7+pAu6k7LARAbh9oSeBZj79MZty4U9GDUvlSubqhJjkTF
         3nq2wFsm2Glmteo+VuMWOxDXZs/iE28H7jO9Sa7r59VDEX5twd+5u8m5gTTNk8k7rjx7
         1LUbBpFKoGQ2TyXruPLFP0KfY4DadQmUPjX4zWbaDVTNeX50LL+JjFPlIWxxKEJcHbin
         SSGg==
X-Gm-Message-State: AB4q+uGKP3gJMvc9kI7q7gu0qfvBWJSqaXyVZ7DzwWM9ipZ6SkUPXNEg
	ohQsff1Tx9N3OFFUHOk9GGk4/8jSe7Q9z29CgXGJCRvljWaqiYjmczk8L7vxdZehYLoq7Xw73Sv
	eAeCh18dD1nq4Upnaq5KpjTLbO1ftoJUoc5mKOtYD1w==
X-Gm-Gg: AZFdTZe5W4RDEya1NpUVdCdJPbqK2YXy3pQFnPOr4utgzBHAlrMpGu3qSLyU9+mv0SE
	KhSzfkFq0hNt/IdmC58EVTW60hc/GnJ+6tXKOYgOIVf7renv0/PhY6ayWNYLfDbP75KyWE2UczS
	L9yamvuqN2K7r0uLlQmUGQL/JFLfy0MomhpqVvufXxMOygH30l/PIObAB6ZYF8ddUW40jYOe1gt
	f6ybeAUDE1hGgkoM0pY2CmuXGt/j3mVFOhLQomeYLtRJGpraaieRxP+ezjuLm3fsfku8a8DNPad
	TkkFFB/UG4OHmaYwYgGXSGM01j75hZ4qqgf1lpeAjnVdTtgAnXFdH94KMejuOHCThEwDSXlJwtL
	BazGG1cslrsj5o5dBC+JrFhUeXSLO4yMMPXA4np6xzhIdf3YAMNYSqRpj19+b11k6Amt1Da0FoZ
	FP
X-Received: by 2002:a05:622a:1a9b:b0:536:691f:b7a7 with SMTP id
 d75a77b69052e-5608f478b28mr223298141cf.29.1798303989401; Sat, 26 Dec 2026
 08:53:09 -0800 (PST)
Received: from 738551468764 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 26 Dec 2026 10:53:09 -0600
From: Dmitry Bakhmatov <desmitry@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 10:53:09 -0600
X-Gm-Features: Aa3M54o6SGJOsktgFd8pjH9VWS--ob4JjCgYmuL_bFJniXVnmn-BSfo1xhVzg5o
Message-ID: <CAB6ZMDzz8V1Jw0v9z8eVYz=cScD+GyXrX07ggjerMOtDGuv65g@mail.gmail.com>
Subject: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS RPJYJ1T24MML1AWY
To: linux-nvme@lists.infradead.org
Cc: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085311_990730_1D44426D 
X-CRM114-Status: UNSURE (   9.67  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The UMIS RPJYJ1T24MML1AWY (1cc4:6c14, firmware 1.0L06C1) accesses memory
past the end of a PRP list that completely fills a 256 byte small pool
block. When that block is the last one in its dmapool page, the access
lands on the next page and the IOMMU faults it:

  nvme 0000:bf:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT domain=0x0010
address=0xebe3f000 flags=0x0000]

Filling the block requires a slightly larger request, and those became
possible with commit 2e8e30b3cf9f ("Revert "nvme-pci: clamp
max_hw_sectors based on DMA optimized limitation"").

7.4.0 logged 39 of these faults in about 9 hours of use, 7.3.6 to 7.3.9
none on 19 boots. With nvme.quirks=1cc4:6c14:dmapool_align_512 7.4.0
logged none in 5 hours of use and none in three runs of 1500 random
132 KiB reads.

Do what we do for other disks and use 512 byte aligned small pool blocks
for this controller.

Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>
---
The numbers are from my laptop, a Lenovo XiaoXin Pro 14 (83LR). The flag
was tested with the parameter; the new table entry is compile-tested.

Investigated and written with the help of Claude Code (Opus 5.6 Max).

 drivers/nvme/host/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index ab4ed0ac23..f4feeaaf23 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4499,6 +4499,8 @@ static const struct pci_device_id nvme_id_table[] = {
 		.driver_data = NVME_QUIRK_DISABLE_WRITE_ZEROES, },
 	{ PCI_DEVICE(0x1cc4, 0x6b04),   /* UMIS AM6B0 */
 		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
+	{ PCI_DEVICE(0x1cc4, 0x6c14),   /* UMIS RPJYJ1T24MML1AWY 1T */
+		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x2646, 0x2262),   /* KINGSTON SKC2000 NVMe SSD */
 		.driver_data = NVME_QUIRK_NO_DEEPEST_PS, },
 	{ PCI_DEVICE(0x2646, 0x2263),   /* KINGSTON A2000 NVMe SSD  */

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

