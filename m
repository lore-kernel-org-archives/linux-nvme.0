Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4BA606A688
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SqGKXw7F;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pwPI07mP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5ciaJFhdthi4jhFl3HR7KSpXUqN1ul1cMuLp9ZxUbnY=; b=SqGKXw7FrvJbbTgh8dlKDRbjXf
	H8k6CNo8KrJNkFNXidtGPUbHAIoNWG62irQjH3QwLmlS5sWO9NtFOHPNUeTSF5Mp9plpDRAp8nw+w
	gFiUO5Et76XVOCRFoK89C6JxwFk5Ovdw9WkCK1Ybwf3OLU97tXjcSZg3MqyFGbiaYkOG9nZm4uvvt
	7Y6+3Vks8YDHBGOIucqTzPw0OyCG5Z2us1oeAWutOM4NyqypI12415qbw/1IHE0wU6LONcvbVDmJs
	3WHl/hIxhdr3jmR+y+yL6WfHwIixSBOOfOmWVnuN9U4wAAH6dV0fSNvtHvQceDS9YY9ApXWY2NSwp
	QqxkhIRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzbW-00000002Zql-03L6;
	Sat, 02 Jan 2027 13:57:06 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzbT-00000002ZqL-32x1
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:57:05 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce3cb325425so3507448a12.1
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1798898223; x=1799503023; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ciaJFhdthi4jhFl3HR7KSpXUqN1ul1cMuLp9ZxUbnY=;
        b=pwPI07mPkFBOJC+JLRunmhh8fsTZGBPJqBb7lms7e4H8xlSaGX5O9EwtwIkK4r+jCt
         cOWxGVUImpkoT6o570LyNqEI/exLtKwd7FblejttcMAPvG65ZxOz4+jX91xBNrsRp+H2
         1KSUhcVOw0nQPSQDikXaqGC3g/2XtDQUOGzRP1nY6RCHKZNT1Hna90f0mBL5UISFiWM4
         q5+Zm5L80S8Z+/GwRdj6VlwXHJP2dyg6Nip17tKUYYtEMvaSI2ITrTOigAPzdJu3e6Xg
         3gdgTyeB83ghbElWyDKCCMjYmymKl9WO+YdmUWgqci2iomryoIMr/3/v81Xyua/gvoie
         d9jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898223; x=1799503023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ciaJFhdthi4jhFl3HR7KSpXUqN1ul1cMuLp9ZxUbnY=;
        b=uVkwagbukUhmYYG4i3uaB7ArIXNK4H8VlXCcplDlCJ2b51ExXI7miN07B2o6Pn44D+
         CyjRxgHAZ3mv737WwFzXTrJshBlXzg7fnIv9LgdSrd3pBn33D0gG1GFQghF1cF+J4byY
         ZBk6ANib/NOSehf2x4cdbVf/trkVHaxE34fv5gXBsnPmF+MlPo318aEIjRz3sYfa536x
         tu5RRGTDkgg9QaJc+Eslao7yFusFazdqNWDlJSPiYxCjBPpMhqPotRcjq2BAfGjcJPNF
         Y9sW4OjgEVGxERJR1ncTGjjnKhiRn6Fq3bQwDklDulVmIGqJlPVe7XMLz32mVKaj80ts
         /Hqg==
X-Gm-Message-State: AB4q+uHSKF4GnW4NH3rgC9kEjIt5Uv9swWt9hAZxa6XXBNlXMxrToXff
	0W6XTCbuZTbfqFloZE+a0TVHrbnHrZjcoCt0IMUPm1B9F0aRMF1fW1+MLz4qs965/vA=
X-Gm-Gg: AZFdTZcUx9nJIqpoNu2DAts7c1ob9v4GYG1y6+8hlYWrXNHWQifKA2sPcP8gvrCUQ+5
	Fi5s6jaut8qdhnlmljb15YvOh2uN1B5fRUt2uJsFdZgdz2FAD6E+Z40Jq2u4Jm6F5ntK3j1r754
	WoK9pgYuhz1MmDapC5YY+qzqICR9tF8xBD5mWE6+VZx+M/Km1nTi440gf+soFFWkQbAxBE5sPZj
	VLpUJ/sUxODh7DQVM3rIZK+PhabGnrtZ0HAJINSqSWLvQ4WflxKhBgnKPqghqqePhJw5iQDBM2Q
	UqkxROFSmEkZ2xNKd54jkvsFphGw0+whQSBpvUJePyK6pn5orGMw6lR2fRANjSE0xHuh7hjGEbG
	v51+ElCMcd6yuNi4PiTImrmfgnoS5WMkU+TtbFFk04t9M1j4Ix6HcGR8uAZhN+nAVe3JfFZgoHp
	FtE697aLEE7vdG35xeNjleUtLzbJQ1kDRSXxVgZMEl6fLT854Ah2cuVPdbcJtCjwH5vCRFGEnKI
	8TD2Fj95/RTvwzugbNf3l+RZ4NWzduN060zUpE3ECBGwNVsLBM8uNmGLlzwT+zKrHjsjm97G6xu
	7T52HkL7KXGnCevgkGUwL4f9bqqqD/mvDxOvGSiop7EmdZibd1MvkcQBTU7eyvDsa5/b4a7TuD5
	97a6Hrg2m0U9wAawnI6ng5ynQGSRjrP5fIjiuLirjgca8KD9Icxe/8fPUkyKJ
X-Received: by 2002:a05:6a20:244c:b0:423:c54:9dde with SMTP id adf61e73a8af0-430daed679fmr31970291637.6.1798898222721;
        Sat, 02 Jan 2027 05:57:02 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:742a:85ec:c593:8b9d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm29543620a12.8.2027.01.02.05.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:57:02 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-rdma: reject in-capsule data shorter than the SGL declares
Date: Sat,  2 Jan 2027 22:56:58 +0900
Message-ID: <20270102135658.2183597-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055703_798505_99EEE808 
X-CRM114-Status: GOOD (  21.40  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmet_rdma_map_sgl_inline() lays the inline scatterlist out at the
length the initiator's SGL descriptor declares, never comparing it
with what the RECV delivered: wc->byte_len is read once in
nvmet_rdma_recv_done() and discarded, and both of the lengths
nvmet_check_transfer_len() compares are the initiator's.

So an initiator that declares 4096 bytes and sends only the 64-byte
command gets a WRITE of whatever the inline pages hold: alloc_page()
does not clear them, so uninitialised or stale kernel memory reaches
the namespace and the initiator reads it back.

Carry the received length on the response and require the declared
region, command included, to fit inside it.  Over rdma_rxe a 64-byte
capsule declaring 4096 returned recycled target memory unpatched;
patched it fails with Data SGL Length Invalid and a conforming
4160-byte in-capsule WRITE is still accepted.

With freshly allocated pages zeroed, init_on_alloc=1 say, this writes
zeroes the initiator never sent instead, the same degradation as
commit 9fb4adbc3975 ("nvmet: pci-epf: require SGLs to match the
command data length") leaves for pci-epf.

Fixes: 8f000cac6e7a ("nvmet-rdma: add a NVMe over Fabrics RDMA target driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Measured on nvme-7.5 (aa83af9da4f6) over rdma_rxe, two VMs, KASAN=y, with an
initiator patched to keep the in-capsule SGL length field while posting no
data SGE -- a faithful hostile initiator, which picks that field independently
of how much it Sends.  The target ran this patch and nothing else; a separate
build stamps freshly allocated inline pages so their provenance is visible,
used only in the two "poison" arms below.

  arm                       device before   read back after   WRITE result
  unpatched, poison               0x3c x4k        0x5a x4k     success
  patched,   poison               0x3c x4k        0x3c x4k     Data SGL Length Invalid
  unpatched, prior workload       0x3c x4k    high entropy     success
  patched,   prior workload       0x3c x4k        0x3c x4k     Data SGL Length Invalid
  unpatched, no injection         0x3c x4k        0xcc x4k     success
  patched,   no injection         0x3c x4k        0xcc x4k     success

0xcc is what a conforming 4096-byte inline WRITE carries, so the last two rows
are the no-regression check.  In the high-entropy arm the most common byte
occupied 34 of 4096 positions; in an earlier arm of the same shape the read
back 4096 bytes were the single byte pattern of a 64 MB file the target had
written to a tmpfs and deleted before the port was created.

The target's own log shows the discrimination in one run:

  RECV byte_len=64   opcode=0x1 qid=1 / inline SGL declares off=0 len=4096
    -> invalid inline data length!
  RECV byte_len=4160 opcode=0x1 qid=2 / inline SGL declares off=0 len=4096
    -> accepted

KASAN is silent on both sides in every arm, patched and unpatched, as
expected: the over-declaration stays inside the allocated inline pages.

Two things a reviewer may want to push back on:

- wc->byte_len is trusted as the count of bytes the RECV delivered.  That is
  what the verb reports and what rxe reports here, but I have only measured it
  on rxe and siw, not on an HCA, and a provider that inflated it would weaken
  the check to the status quo rather than break a conforming initiator.

- The check is placed after the admin-queue rejection, so admin queues, which
  have no inline pages, are untouched, and after the zero-length early return,
  so a no-data command with a nonzero SGL offset still passes.

This touches struct nvmet_rdma_rsp, as does patch 3/3 of Shin'ichiro
Kawasaki's "handle commands of established queue outside the CM handler"
series; if both land the textual conflict is one adjacent line.

 drivers/nvme/target/rdma.c | 9 +++++++++
 1 file changed, 9 insertions(+)

 drivers/nvme/target/rdma.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvme/target/rdma.c b/drivers/nvme/target/rdma.c
index b172c6b574c074..7b0aa1fca43972 100644
--- a/drivers/nvme/target/rdma.c
+++ b/drivers/nvme/target/rdma.c
@@ -74,6 +74,7 @@ struct nvmet_rdma_rsp {
 	u8			n_rdma;
 	u32			flags;
 	u32			invalidate_rkey;
+	u32			recv_len;
 
 	struct list_head	wait_list;
 	int			tag;
@@ -884,6 +885,13 @@ static u16 nvmet_rdma_map_sgl_inline(struct nvmet_rdma_rsp *rsp)
 	if (!rsp->queue->host_qid)
 		return NVME_SC_SGL_INVALID_OFFSET | NVME_STATUS_DNR;
 
+	if (sizeof(struct nvme_command) + off + len > rsp->recv_len) {
+		pr_err("invalid inline data length!\n");
+		rsp->req.error_loc =
+			offsetof(struct nvme_common_command, dptr);
+		return NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
+	}
+
 	nvmet_rdma_use_inline_sg(rsp, len, off);
 	rsp->flags |= NVMET_RDMA_REQ_INLINE_DATA;
 	rsp->req.transfer_len += len;
@@ -1078,6 +1086,7 @@ static void nvmet_rdma_recv_done(struct ib_cq *cq, struct ib_wc *wc)
 	rsp->req.port = queue->port;
 	rsp->n_rdma = 0;
 	rsp->invalidate_rkey = 0;
+	rsp->recv_len = wc->byte_len;
 
 	if (unlikely(queue->state != NVMET_RDMA_Q_LIVE) &&
 	    nvmet_rdma_recv_not_live(queue, rsp))
-- 
2.43.0


