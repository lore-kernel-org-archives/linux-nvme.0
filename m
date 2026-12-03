Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F158606A322
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 08:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h/dTWAFM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5ptFw92
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=afSaqYRKpQpL/y4dJQvHbDav+qzCUaNjpzfyweArD0g=; b=h/dTWAFM4WobAM
	C0CWkOl7wUpXOMBDVuHBAQyCWzNhCjjrWaeSzOGO+VAhVyuLGc/NRP8+TnwwsDaovJ+v194ccbC3N
	uzP7Ja6J97bNfSPB5bxr8F3rnma7wK9GN7bkTbJUxZrMLbN0f/Mmx4rsjDB7RqK8A/ABaA3Jz/FXP
	L66+qtv9x7oLtWaWgmCVY8AXAbNQm+r3+A3+CvQJb5FejtgD5s44f/xH6AeGsDlK65cf6EMSmaXV3
	SosMo2A6MVTiVnd7iJ1Dm4vgDc9lReEn7EmQDkOMLsB/5wASFlB/KrNITYYwvSFa30kIe17kvhfwg
	tNgxjCVj0tL/GibuAOFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2YE-0000000DuMj-3Ibd;
	Thu, 03 Dec 2026 08:52:26 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2YB-0000000DuMM-1fBK
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 08:52:24 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so5610060b3a.1
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 00:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287942; x=1796892742; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afSaqYRKpQpL/y4dJQvHbDav+qzCUaNjpzfyweArD0g=;
        b=z5ptFw92Lmke1d2FIs4vIDCLF8zpb3GaD2lg2Lxj7pU4AzvUDrz7vm5VbM8yuh658B
         rBtSEbGmXM5L0+aeCAp3D58zC0gnMX76xbKWzEdOMrjHQYybIT2Fwk+P6T3yzSlZpmAP
         OgxXgk/mfsIh2U+nxYdEorT2UsCft6kSBADKMFtxgX7FDkue9Us3fw8aYvv2eXP8DbHk
         0d0/ygvJtAKi4tfV8Q8fuyor78YaS9E3JckZMmYsbipB8C+mzL3th028QsGWYHATEH/p
         RswnN4fc00j8dDp4SY2SKyEN2n+966L/8LsNRUi96kHZXSPCv6/+oQmazzG6k8yz4vNU
         jqEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287942; x=1796892742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=afSaqYRKpQpL/y4dJQvHbDav+qzCUaNjpzfyweArD0g=;
        b=sgtyvXc56/u0NiA5NRtwFkgcrm/IMiMPZrxAc2WHZXXPYOtnJw11dcF4UPEKYRwEB3
         BVSRceNHdbFuPIyUgJHAisuguDy7vGuHm+A0p41+Mm+m/OKrGxD5MafEzkyqr7/xjqan
         dFz69n6vKMwWFlm6CJySxk36jv0vDodrfEuCmxujlirJSCfb+OzmOlGYSGy6uwRPqwYA
         h9d+cjIz+MXlVF7/TZjxx2TBj4fd1BnrjkIyk9Z5lQeg8D2mw+PIWPkYWNKBQq7ks7r4
         N5HT2canQGu/vkLmweAY/sOWocl6rGQWonaHUxWzvbB5jBL8UJ1WQHJFEHjVPERqetgX
         QpkA==
X-Forwarded-Encrypted: i=1; AL+hErENb65RHXrf7d4FD3e5vYJJJV7fudqj29f6M8pwkmGJs2bbxkHdUQtthTCSo0s7iJAk5hE0quXRcwog@lists.infradead.org
X-Gm-Message-State: APuU4Z9Z+3lpktTI0T2nZSd55YZMiwuOo9RSAwiRq/HALCgCBkoxsXyD
	0IwLH60ecnJIvtTw7OKmtKNxnGGmWO3EJNoV2avT0wiF7Nv0kYSWAeSg
X-Gm-Gg: AZFdTZcnqKxGOBbIBpuo5EBwBj1UBn8hMiYK5RKzCOeEP4IVkaVZRVEKit9tBsTVs+i
	EnkXBEVZj+DWvCbW6d+fnGQJhkiLHtZSrHHKFr1IX+tTh6MFpqBfet1JU3/4fhVbwEu9qS5jQ4y
	xjihwGUqck/UVEYYaNdMm6vhZwSBFXZxs5Ly/VuKYA9Xg7IMd7EzmWK0TjdsemsIri0ZNCc5IfQ
	7sKfb5MV0f2tns+UAkJ/G7z0fzk7998dplRBlfTSy600o5p/UoQuZ3G30j8dMLDmX3GABhJMP7a
	az+S94u9T69C3ZyKHbadyhl+sPG97o+wpcsgnUU72pmlu1Doe0oMAReJ80GguAR/Dp/eEz6FKLx
	vXwiTS3OITMEzXCRhptyhSG7igAGg+s7TVVm/bFuPDguWb/7ud4i23zk+lnRCGYP/npNCHplEu2
	BUiVM5WwbxP9K/unqbEa84K8SBo715bcBLaYHC3FR//Ch4lanrMVj8mN/cKdhxD8rqIxGRQrXE/
	P58gW+6OFPq9PsY3ieDxPYzf6cp4XfGflPuD7FTJXyZdhnQ2gYgGAliFMT+bINH3qfIOWd70j+B
	s/v4+wCQRf/Ia4SSmrOp81SrvTQ+k12j786fA1kx5R7rvlnmJNKt14vAvc8ZC6jHLR/Ltq0P16i
	fkW7uTLeDU7IBGlqreBdH7fj4g5QZmCmXdVM02gfGpCYcMQMLI7Su8VNbuGuhF3mgd2J27+56hQ
	sn2tSkcdUji6IB+M4RBtvWdtK199naB+n6iJYFZVdCOoT1
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr41085960637.60.1796287942089;
        Thu, 03 Dec 2026 00:52:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm22744688b3a.21.2026.12.03.00.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:21 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 6.6.y] nvme: stop asynchronous event work before ANA teardown
Date: Thu,  3 Dec 2026 16:52:16 +0800
Message-Id: <20261203085216.2391532-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120251-gaming-frenzied-7095@gregkh>
References: <2026120251-gaming-frenzied-7095@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_005223_462574_66B67171 
X-CRM114-Status: GOOD (  13.56  )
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

commit 9b657c565984f28976b1e471e3ce2f81cc269238 upstream.

NVMe ANA work has several producers, including ANA AER completion,
namespace scanning and failover processing.

An AER completion can queue ana_work for an ANA notice and can
separately queue async_event_work, which sends the AEN uevent and
submits the next asynchronous event request.  These work items access
controller-owned state during asynchronous processing.

This issue was investigated and the fix was developed with AI
assistance (ZCode/GLM-4).

Fixes: 0d0b660f214dc ("nvme: add ANA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[Yaohan: resolved context conflict in nvme_uninit_ctrl() because commit
 a54a93d0e359 ("nvme: move stopping keep-alive into nvme_uninit_ctrl()")
 is not present in 6.6.y; nvme_stop_keep_alive() still runs earlier in
 nvme_stop_ctrl().]
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Hi Greg, Sasha,

Here is the manual backport for linux-6.6.y.  The only conflict was in
nvme_uninit_ctrl() because 6.6.y does not have commit a54a93d0e359
("nvme: move stopping keep-alive into nvme_uninit_ctrl()").

Build-tested and stress-tested on 6.6.163 (KASAN + PROVE_LOCKING) over
25 nvme-loop connect/disconnect rounds with concurrent ANA state
transitions (4,649 successful transitions, 0 KASAN/lockdep warnings).

 drivers/nvme/host/core.c      | 8 ++++++++
 drivers/nvme/host/multipath.c | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 17f511362..730476b37 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4484,6 +4484,14 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
 void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * An AER completion can queue async_event_work; drain it before the
+	 * controller's final release.  Note that ana_work has additional
+	 * producers (namespace scanning via nvme_scan_work, and the failover
+	 * path in nvme_failover_req), which is why nvme_mpath_uninit()
+	 * separately cancels ana_work after this point.
+	 */
+	cancel_work_sync(&ctrl->async_event_work);
 	nvme_hwmon_exit(ctrl);
 	nvme_fault_inject_fini(&ctrl->fault_inject);
 	dev_pm_qos_hide_latency_tolerance(ctrl->device);
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 923c00c04..26af8a75b 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1107,6 +1107,13 @@ int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl *id)
 
 void nvme_mpath_uninit(struct nvme_ctrl *ctrl)
 {
+	/*
+	 * ANA work can be queued by nvme_handle_aen_notice, nvme_scan_work,
+	 * and nvme_failover_req. Drain remaining work before releasing the ANA
+	 * resources.
+	 */
+	cancel_work_sync(&ctrl->ana_work);
+
 	kvfree(ctrl->ana_log_buf);
 	ctrl->ana_log_buf = NULL;
 	ctrl->ana_log_size = 0;
-- 
2.34.1


