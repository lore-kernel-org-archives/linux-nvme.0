Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D653606A32C
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 02:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAT2qtqG;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ldiu6Rvo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=AFKQwnE01dfzdZ/SKMww+hrPcNLUNV2e0NTFUaIfslE=; b=sAT2qtqGJobcj9DWaHGM79ccJM
	CYEnT2ExSk5VA+fihnA45AZt6QLxGQLV/FbakEMRM9SO5U6+fIGinmvr/nsLX/zvdcws31jboxY3c
	P9vznJiXRIYA4V5i2sX7XZTWIVKpstTi/OdB9NIyAw6OGhAXTLa9Ia+wGvF87VkCtLC4hTGRI/Wtb
	MwOMowaDx+bf0WTKe3plGU7WHLZDxt2p/izHO+qbVR1UZaYY/ycduxTIfB+5ar9v2YOCjZB1KKyou
	ATp+/bXhC4bnATNtcvErJOCls5GIFZd5j9sPhg9VXsFkV2fpgHSdwAbMGlyYlVGVmbRGXvWn3DWiV
	R8pfyCdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZImH-0000000GOfy-1h2N;
	Fri, 04 Dec 2026 02:12:01 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZImB-0000000GOfX-17yO
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 02:12:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AF
	KQwnE01dfzdZ/SKMww+hrPcNLUNV2e0NTFUaIfslE=; b=ldiu6Rvo4mPT84fZhy
	3xC+rBuQt1kXwLDH7xfvKTkmccMnLJR+eTOzsOdnaylWS1/8WnofmWAHn33DNKMa
	b+gbj6EF3PIa9dsb3qQ4nw51YUkYfAVCA1qGYX/6AUVple6iqCHg73qwHaRTymSC
	vVR6b9z+QhNzUvADLXEI1BXtc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnzxFOIRJr1nHbLQ--.44818S2;
	Fri, 04 Dec 2026 10:11:27 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] nvme: handle the compat submit-I/O command without copying tail padding
Date: Fri,  4 Dec 2026 10:11:24 +0800
Message-ID: <179635028452.74470.12081064276340771080@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnzxFOIRJr1nHbLQ--.44818S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw18uw1fXFykuw47CF1kuFg_yoW5Wr4xpa
	1UWw4DCrs3GF47Z34Uta1DAF95Gwn2g347tFW0yayFvFyYvFWxuFs5Kas0qr98GF1kWF4x
	ZFWjvryaqr4rJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMSoGrUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Q+6g2sSIU+QWAAA3E
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_181156_622141_4FC8F44C 
X-CRM114-Status: GOOD (  13.51  )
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On ABIs with less trailing padding in the compat submit-I/O request,
the encoded command number differs from the native one. The old compat
translation handled that command separately. Commit 89b3d6e60550
("nvme: simplify the compat ioctl handling") folded the paths together
but guarded the compat case with the bare COMPAT_FOR_U64_ALIGNMENT
name, so dispatch misses the request on those ABIs.

Use the configured symbol and copy only through the last shared field,
appmask. The commands use the same field offsets; accepting the compat
command should not require access to native tail padding.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 89b3d6e60550 ("nvme: simplify the compat ioctl handling")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built ioctl.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BLK_DEV_NVME=m,
CONFIG_COMPAT_FOR_U64_ALIGNMENT=y). No runtime or hardware test was
performed.

 drivers/nvme/host/ioctl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/ioctl.c b/drivers/nvme/host/ioctl.c
index a87c9ca9d06cea703701e40682428dce40a33e71..35d7e0a9b1c96ce7a1689f1b24231a39356a5936 100644
--- a/drivers/nvme/host/ioctl.c
+++ b/drivers/nvme/host/ioctl.c
@@ -242,7 +242,7 @@ static int nvme_submit_io(struct nvme_ns *ns, struct nvme_user_io __user *uio,
 	unsigned length, meta_len;
 	void __user *metadata;
 
-	if (copy_from_user(&io, uio, sizeof(io)))
+	if (copy_from_user(&io, uio, offsetofend(struct nvme_user_io, appmask)))
 		return -EFAULT;
 	if (io.flags)
 		return -EINVAL;
@@ -595,7 +595,7 @@ static int nvme_ctrl_ioctl(struct nvme_ctrl *ctrl, unsigned int cmd,
 	}
 }
 
-#ifdef COMPAT_FOR_U64_ALIGNMENT
+#ifdef CONFIG_COMPAT_FOR_U64_ALIGNMENT
 struct nvme_user_io32 {
 	__u8	opcode;
 	__u8	flags;
@@ -611,7 +611,7 @@ struct nvme_user_io32 {
 	__u16	appmask;
 } __attribute__((__packed__));
 #define NVME_IOCTL_SUBMIT_IO32	_IOW('N', 0x42, struct nvme_user_io32)
-#endif /* COMPAT_FOR_U64_ALIGNMENT */
+#endif /* CONFIG_COMPAT_FOR_U64_ALIGNMENT */
 
 static int nvme_ns_ioctl(struct nvme_ns *ns, unsigned int cmd,
 		void __user *argp, unsigned int flags, bool open_for_write)
@@ -627,7 +627,7 @@ static int nvme_ns_ioctl(struct nvme_ns *ns, unsigned int cmd,
 	 * Just accept the compat version as all fields that are used are the
 	 * same size and at the same offset.
 	 */
-#ifdef COMPAT_FOR_U64_ALIGNMENT
+#ifdef CONFIG_COMPAT_FOR_U64_ALIGNMENT
 	case NVME_IOCTL_SUBMIT_IO32:
 #endif
 	case NVME_IOCTL_SUBMIT_IO:

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


