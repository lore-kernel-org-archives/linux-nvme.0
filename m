Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AE8606A31D
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G4g8lT1y;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R7btQC/w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wObg5PB4SjZn70H5Ar/jTgurf+Ppf2t2zpSnzljE9Vw=; b=G4g8lT1yXEzGv531uh6/BaSSzn
	xPzhc3v/ZrBDZzVPiBMEOzN5GZLP9x8bRegCzl8FypDcq97OWZzgNYxBANm0mpn8X8dlMVsoua+Op
	m7wAUEiDcnwQ6Mvi3WWbfD8slG1ftbSaoFHnOw+Ibunatt9ePvK5bkNFBwp7lf9A4zyIL6onwfD2g
	NzR/L1sWUycYgND2WnIYvvrN3NYVGkEl4Y3bQLHzI/g64V+7MjF3oynxRL7JGhIneIrdd8be1raBe
	mByDAQLEPsSSAD2kYBo7Xw3DtGdM8PjNFtAblw4LMZdOytokx8yplgi5aa/8HYASJRMU60+ap5saU
	VRicwYsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmt-0000000EAZ1-21Xq;
	Wed, 16 Dec 2026 15:19:27 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmn-0000000EAVf-0DKf
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:19:23 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-94a7badcc59so186447585a.2
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434360; x=1798039160; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wObg5PB4SjZn70H5Ar/jTgurf+Ppf2t2zpSnzljE9Vw=;
        b=R7btQC/wav3SY+bYidDUUuYM+wBMz7MHiBcgNG/hQ3p1ZM9pP9Ngoi7wpevKMLD9zD
         7oLwgb5YevQ1s15lWSHKOVRIXEXL2bsgKZ2KutL4rQVeSy9c2KkqxMik8n5qAsWF8DaF
         3BWrKkX4Kl+S6k2GGCwuMwxDgPSsWPHBnpB7GERwagiHHqOARnWlwdESMjrBjL4NKEfe
         1vUJp5rAXb83zUKYZNXH8SVTBNHrJ+XTXIaw4fhx8v95mBqb/S06FvLQVVDDwvipBZig
         S+uX46jpQRe8HSZIFxXc2jwL+yAFqgCXXGfbH7rNOrHo6XyJeb7A6cyMDuNkYOK5emYm
         ClyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434360; x=1798039160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wObg5PB4SjZn70H5Ar/jTgurf+Ppf2t2zpSnzljE9Vw=;
        b=Tld6vpSANYBMunhijcrs6O/bbn2XWozTmDyWtnwjXFxTqTe7E+Mznviq3/BzFOBrvC
         4Dn6GHI9nWUyybVs+b5qHt/uuNbLejxNLBgq5Zy3e88zghB94eXDbkQXQ8IcQM/1Ws6l
         D4Jr9khb2z6U/f8+pNXTMw+9p5rF89NIC/TzwPPXyl9i9jR5HGU3aVnxX+b6RZ+4R4If
         9pMrNX9utewyg6YTXcsPbh3NuLSELsp1k6mf56hSFVLKAK7kxmYin/qe8henzM2Aiodp
         qo15YI6GYp9USg8433K8+GV9Um49dbDoG9mJ821nV9AmWTRK3Es3xJI7xI6xrTsxIE4s
         zy6g==
X-Forwarded-Encrypted: i=1; AL+hErFf9aU8lyTjnIG6N1zoO5ok5TvG3b5nh4lmfs1MoQCn4tV+teGlM9Pg+aHwpngirUWJWG/CTN79s78l@lists.infradead.org
X-Gm-Message-State: AB4q+uGg42MpdU9TmGHy86/t/ng32V4ciaoT4SxmuyjFM0Shv4ruAk/n
	DSEY61wgvQtxENH75ojd14imFhwA6ySNKF4vJtMBjgQSPTWTDkFydl/8KfW5dVBFOSA=
X-Gm-Gg: AZFdTZdiXNyVMfpCeGHVBpCeK1vlJKVIPPQQQQzeRFfvu5gJLG4luzGaPR8jnGt/fyU
	exc5xBwOX2U+YdBOZUcooGiIfQhFsLmRhHUVcg3RKPJP6NRRro3jv3XmrAoI207Rt1w/bq6iiEo
	LXQAZ8IsZ9p7AidynRxbgRWRNKnILRFgtHk/CMDdDKXUMn0zrmKqpbD7lZZswPYMgsRH30MlYCl
	VDrSLmlLtXXNdGDvMlupBD0L3cZkckVUkWGhsz2TLwLD50sfddghJ6y7EENERox1TFDlvzoelx4
	qBc3Ohy9HbA6Rcw4VU0DJmLO7fqQ+By9ewPq5yU54n+IB0kYzkme3jFgvyCR63vY7DxVTXirjkV
	GfiTzTrWqWxgWlKJ+Lw+Xx77qqhT3NoS5MAWDuz9tjZEZnT9QjSbMFRQn2GTRxqjQPbvwm0JlPE
	ZorAQS8JMiIPud87VFmw7fkGTHxvWEXWe5yflUhgeRMIVFG6wgLta4QREGfCJKeCPRJV1C75oed
	w5TptCZrl7flLpIDDuvSAFMycSkFNfOyGESpiHavtPtlxnCzobtZdjRKnXvVmzuMipPA+pM8egv
	JajudUFW/I5vLgVNWbrQyk/WV0rPxqcRtPEkzk+TpVq6vu0yLFp11ZqflGLofqj+GOxJ5VtalT6
	uR61rSRKg6ptJTkQ2Z5aFz1V2k9JClvsxbn9dxQz9i0A=
X-Received: by 2002:a05:620a:2401:20b0:949:94ff:9967 with SMTP id af79cd13be357-94d49fe3610mr364251885a.82.1797434359513;
        Wed, 16 Dec 2026 07:19:19 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554674sm197865485a.16.2026.12.16.07.19.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:19 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: pci-epf: bound the SGL segment walk
Date: Wed, 16 Dec 2026 10:19:18 -0500
Message-ID: <20261216151918.84169-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071921_101055_F9B19F86 
X-CRM114-Status: GOOD (  13.52  )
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Stellman <astellman@stellman-greene.com>

A PCI host can send an SGL segment containing only a descriptor that
points back to the segment itself. The parser keeps fetching the same
segment with no limit. Limit the number of segments the parser can
process to 256 per command. Commands with longer chains now fail with
status 0x400e.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 c39d0347ad6e in arm64 QEMU with KASAN, using a test
module that builds the pci-epf.c SGL parser; no PCI endpoint hardware.

A reproducer is available on request.

 drivers/nvme/target/pci-epf.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 8bc660937a92..f29fbe8d29c1 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -32,6 +32,7 @@ static DEFINE_MUTEX(nvmet_pci_epf_ports_mutex);
  * use 4 times the default (which is completely arbitrary).
  */
 #define NVMET_PCI_EPF_MAX_SEGS		128
+#define NVMET_PCI_EPF_MAX_SGL_SEGMENTS	256
 #define NVMET_PCI_EPF_MDTS_KB		\
 	(NVMET_PCI_EPF_MAX_SEGS << (PAGE_SHIFT - 10))
 #define NVMET_PCI_EPF_MAX_MDTS_KB	(NVMET_PCI_EPF_MDTS_KB * 4)
@@ -1020,6 +1021,7 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	struct nvme_sgl_desc seg = cmd->common.dptr.sgl;
 	struct nvme_sgl_desc *sgls = NULL;
 	int n = 0, i, nr_sgls;
+	unsigned int nr_segments = 0;
 	int ret;
 
 	/*
@@ -1033,6 +1035,12 @@ static int nvmet_pci_epf_iod_parse_sgl_segments(struct nvmet_pci_epf_ctrl *ctrl,
 	}
 
 	while (seg.length) {
+		if (++nr_segments > NVMET_PCI_EPF_MAX_SGL_SEGMENTS) {
+			iod->status = NVME_SC_SGL_INVALID_COUNT |
+				NVME_STATUS_DNR;
+			return -EIO;
+		}
+
 		sgls = nvmet_pci_epf_get_sgl_segment(ctrl, &seg, &nr_sgls);
 		if (!sgls) {
 			iod->status = NVME_SC_INTERNAL | NVME_STATUS_DNR;
-- 
2.53.0


