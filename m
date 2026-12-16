Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C016F606A32C
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 15:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WLsZiOPj;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tCe8pmq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=roxuU+zst1SmVob0Y0h88lojDOnZPq+wG8vcmaxJgj8=; b=WLsZiOPjFVXf6Z
	f8kL6YtvwZG0p8BLVpMKkOVxENskaP+29RSjxYYxJkn5L1evd7MbQQdWSuLdvYys8OuB05FtpUQLs
	8FAL+kzEa+eEi7kGf5nlKETgM9DDaW3/6AaBlC5ybcIGuZnd3jwOBWHCNgHDDc/2GhDn7e+AuYffK
	LPn+M0YnrUELNAm2ZBkQclnX0hmJ3uywnhb5nDdxHHd8BZq52xnPy0pCZ/gqldlTakOMS76O0fGAA
	bhnOO/xzeTLzWAkOlBd/6F2V8cpaMUX31s6DXk6NnUnqtkXM3MPGDf/uMwKCUgB59PBYZoerw5yzK
	UeU19HbRtTQzDWPVn2BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmp-0000000EAWR-0jif;
	Wed, 16 Dec 2026 15:19:23 +0000
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqmh-0000000EAUn-1UNE
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 15:19:16 +0000
Received: by mail-qt1-x82d.google.com with SMTP id d75a77b69052e-560479d5bbfso2800261cf.2
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 07:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434354; x=1798039154; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roxuU+zst1SmVob0Y0h88lojDOnZPq+wG8vcmaxJgj8=;
        b=tCe8pmq9gKvBb1SK5Os3jFDsYjHGSmFFJnYthaqLzj4jtNtStNXaRHRyevmofGaiUH
         OflQVydKF03wiYtjAJCVTSC7OfOWrM7Vo/zqgvxeKWt0ebZZWruFmRRlo4HSHHV4FR1p
         HD9w8F/X7FQSzvEmqq2QN6chpfmJQ5RF8qUMnb449LrVp0uEx1r0o9gbJKJzs8bSUQGF
         6WLXHDtY6LkXqGcfqF99W5+wrPoLtyQF+STaWVoItbwbrmgcQzsowQfNjd49N95hntpZ
         juIJn1sRfouWY2OYydJleHJXFluTFa3OGBzKAsxcI6uF1uue8ff7f9qkcy0JNEfT0DyV
         +EsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434354; x=1798039154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=roxuU+zst1SmVob0Y0h88lojDOnZPq+wG8vcmaxJgj8=;
        b=VH6lYO9Mdd0pHdjOWg8DS6vULBN7tCvwlKP6Stwy3w/I2Zc5w4buJ6IxNTI9StKi+l
         s4VN6EonNEtNqp/F56v3LoeRf6+ue6F4C4VSeo8glHxxSTI/h+blOwb1WLE//bcGkMpq
         nzO/ccgZFgKlYBfK8bpskdsG4g/1YjN1ORtq1+i4vZLK5Zg/2E637X2bO15pzJ2/eC7v
         n4WlR+2daCkoAN9I5DAptcm840uRSdoUSW8SM2G4kMVm1JOuVJBH/7Gk3j3h9gukSrVH
         T4D0PAlEfaldFnYyX0WlXSudYFDoL8KA157EN7HUHfitfhWp2X1IN6z3T1m9MqeOjm26
         lsdg==
X-Forwarded-Encrypted: i=1; AL+hErGdsWz71skKD6aLthIlzPs5rF3/tR9gqLX4FexOD3jkuMiEZTk7eMOxxnO7hZMF3EgnGvciIv+6lZjJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEpnOqo/ctvttO4F2Bl6FWZuxvSAR8EzMpWASuRqB1ftfWuNC7w
	jUxWlR5wbKfnb8ptkl6OZwp2SqqvuJnDTGkRcoURxIViYx3M3a1mqwf4rLVWxLSCxxM=
X-Gm-Gg: AZFdTZc7TyLc21NWe4bdgzBbX/ztHM3g6Ow+F1msfYrPEbx2p/a8SGFYuC/1zN9W4U6
	r8W35c199LJhibENB2ioyNW0Tn3Lnu17mDjO0Pd2FXepjHu5+lGTvzyM3jwpMQo/qHspUNvUEOt
	XHqC8FLMx92MzsoqshkiSPji/l/vzJpLBFRHHeKUWuqaDp9LF8Ec1KbYb/Qi520tTey0oKfgc97
	w5sbpC1NA8xL8xiM7pjRg4g4XfDFDEshfP92+Vv5N6c5Ep6KHxPt2nz98SQA3/Ezn74svaFgxPw
	oSFMYQDFKvMwH0rvNNbYaq+DKGZ3CxPQ+lDEGVrfLPBDfe2ruYebHKqe6Xe9gKXFVxKGrCSoigl
	EUzbnCQvpFHWyxgBUrRytDpnSZ0YNFRbbvSeqwRQ3o0nBG1ZUCXlUOMAT+zpjdecqwu0F0vV5yo
	08LeWpe/Bty+u7OheQgXF6e+3SvxnhaUSPvtIR4j7+/mkQhHLZaZfl90rCeEP8wQc2VyivxOK7R
	sh68PjVSqVbeUA8I53Iia6RWAmrowolY0pfGgV/lBF38hQ3f+9jW41fM4YS7PEFN1VNWWanNoaR
	s6+jYu7KIt0RoL7aXWxTu/+MsQ531ifmnnooeuccx5xYoiBOwc7ZXRrjnqRQ0cxVrv+W0REpcw4
	fJNTOBPqtHtdz6a2HXfYiIb8=
X-Received: by 2002:a05:622a:1a82:b0:532:cb9d:4896 with SMTP id d75a77b69052e-5603fd07a33mr36452081cf.9.1797434354118;
        Wed, 16 Dec 2026 07:19:14 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm20945376d6.20.2026.12.16.07.19.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:13 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] nvmet-tcp: complete commands after data digest errors
Date: Wed, 16 Dec 2026 10:19:12 -0500
Message-ID: <20261216151912.84124-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216151912.84124-1-bugs@stellman-greene.com>
References: <20261216151912.84124-1-bugs@stellman-greene.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_071915_409678_D6359D59 
X-CRM114-Status: GOOD (  13.81  )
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

When an H2CData PDU fails the data digest check, nvmet-tcp drops the
command without sending a completion and tears down the connection.
Instead, receive the rest of the command data and complete the command
with Transient Transport Error, leaving the connection open.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 872d26a391da ("nvmet-tcp: add NVMe over TCP target driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with both patches on nvme-7.5 c39d0347ad6e in arm64 QEMU with
KASAN, port inline_data_size 4096.

A reproducer is available on request.

 drivers/nvme/target/tcp.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
index fbadafcb2fb8..28a8ce1c69b4 100644
--- a/drivers/nvme/target/tcp.c
+++ b/drivers/nvme/target/tcp.c
@@ -133,6 +133,7 @@ enum nvmet_tcp_recv_state {
 enum {
 	NVMET_TCP_F_INIT_FAILED = (1 << 0),
 	NVMET_TCP_F_R2T_SENT	= (1 << 1),
+	NVMET_TCP_F_DDGST_FAILED = (1 << 2),
 };
 
 struct nvmet_tcp_cmd {
@@ -1388,20 +1389,18 @@ static int nvmet_tcp_try_recv_ddgst(struct nvmet_tcp_queue *queue)
 			queue->idx, cmd->req.cmd->common.command_id,
 			queue->pdu.cmd.hdr.type, le32_to_cpu(cmd->recv_ddgst),
 			le32_to_cpu(cmd->exp_ddgst));
-		if (!(cmd->flags & NVMET_TCP_F_INIT_FAILED)) {
-			cmd->req.cqe->status = NVME_SC_CMD_SEQ_ERROR;
-			nvmet_req_uninit(&cmd->req);
-		}
-		nvmet_tcp_free_cmd_buffers(cmd);
-		ret = -EPROTO;
-		goto out;
+		cmd->flags |= NVMET_TCP_F_DDGST_FAILED;
 	}
 
-	if (cmd->rbytes_done == cmd->req.transfer_len)
-		nvmet_tcp_execute_request(cmd);
+	if (cmd->rbytes_done == cmd->req.transfer_len) {
+		if ((cmd->flags & NVMET_TCP_F_DDGST_FAILED) &&
+		    !(cmd->flags & NVMET_TCP_F_INIT_FAILED))
+			nvmet_req_complete(&cmd->req, NVME_SC_TRANSIENT_TR_ERR);
+		else
+			nvmet_tcp_execute_request(cmd);
+	}
 
 	ret = 0;
-out:
 	nvmet_prepare_receive_pdu(queue);
 	return ret;
 }
-- 
2.53.0


