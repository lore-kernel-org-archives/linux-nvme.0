Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C703606A334
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 13:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HOIjpNhG;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=h5v9xAP7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TCNmEAlCTFVIVneptUMxo+twyf5bqag7vwK+JiYqtZQ=; b=HOIjpNhGSiWYCW
	/6nhkaxLkmWYcaBOKyykDkkWIu4Wr3d9c9HDalYCefOaxvr597QjMicc2Nb0481wV33W+LPGnx24e
	koLGHxORKdgyMFWzwozSWSaLO5UIuSG/Yqh0wBm8Pclka0/6QPDG6AJIsM/kR6RO9V+6RzNqUvfxY
	Go+pChs70iHfL7w+msCtXhgd/8mUjlk0pA8ngdIE/R1LdAPRlCTKwyvl9BNgnDl6+J1FR2A1FJRXI
	9CB91EpZ2gTa6JDM+hQOL48kwYA1BTrOCBDfxNSowOBvYfFk04b0FT7yF3qL8Yq6GvFrD5zWSE5mW
	y/fmdvhHywegxSTGH+bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjg-00000000UMz-11zB;
	Fri, 04 Dec 2026 13:54:04 +0000
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTja-00000000UJn-2Bwp
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 13:54:01 +0000
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so553095b3a.2
        for <linux-nvme@lists.infradead.org>; Fri, 04 Dec 2026 05:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796392438; x=1796997238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TCNmEAlCTFVIVneptUMxo+twyf5bqag7vwK+JiYqtZQ=;
        b=h5v9xAP7pls1FdyFm2TIYUjWnAFCzIuz7/57eyIjxeYf7fTlFgOowZrAzpJOHmeO/e
         kpOoutdxIH5G/VllOoRfylpCOZaQ2tvN0pc19IBQP+wTnJHMdWvIrOXdc7wM9YWzGnK4
         r0opYCYNU/F4fvTicWFoTKB7mkwtHeUHY970FwOvcj/B5KLocwOqu0jsQGrp1E8sWvMT
         DvhmdNOv+FE7e0Rkb3O4KQb2a8CGyssS9r6Y7EdZ/RXSeSZCs26t14q3L8ojlDy3cxj5
         TW2RtWhpPBAYmfHXhIEuwBHZeFu/cyOwuI/7P/EZvCb6dtbX4KoxWJ7BT5IJGRuQei/F
         BosQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392438; x=1796997238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TCNmEAlCTFVIVneptUMxo+twyf5bqag7vwK+JiYqtZQ=;
        b=cuF9u7b8+/CzCZBElw7GfrKCxjRJR8y/LQ0GyLKFASJ9arpp2tEafx3bo36gkmw4ff
         e+HEJLfqztVgn2Ol6IalLOgXONkiU7xE0646vBMsGhxc5riqB2uJDPOD97q958gQ7orO
         0SB2ZHKsZsczeebLcvB1XAjeNzjbsNFqYe6qJaW6B9hZM12jwPjnQFHqlsYufNmNGt6O
         dqZMISuXv6o26+Y011oheI//e2jmv9F6B/s9BcndIDNPN4/CQk19/g/bj0LU9SC+L+4w
         zkAHyTLVgD20EpGbX91Fb7079LnEDzqtUC2gPlBQDfqB15+1SXnR6RTTWRqTtUCicbk0
         jA2A==
X-Gm-Message-State: APuU4Z+tEF47RWTSw4vE9HeTVUwxxXFOEjIGNKMNs8drp+axC3XFPooy
	dpm0wokFUdSDvg5Gxwo7zhiJ86ccrUjviPzAwv6oqVA6I2u8y1Z/ITFVI4WQTP7opIw=
X-Gm-Gg: AZFdTZf3wAvsrPo3H30ryXcmbJ+K9py9VLXdDUofrodwHCk9aaLEzVCw3NxDA6qMVJ3
	yTY7TFrcqZYOIlajRhTRndwh09fLuxnf5skeZxSbumgxkUxs4Fo3qjmliUtDdM0sjzK+YF7Vd6U
	tmR4oSvbzQHGuSYA4decoUFr5yj9t/Meb8r5pn2B+zoem6ejbpcutYGIdp0tOzhdX3rQvWEaWcd
	wVHq3QN10wvxVSOWCp0n/qRDM1VeffMT18rulXlmIUVAAsJIDZKS+Rnq8bg3ccoduXlI68a5nAS
	ud8zauuCOdgAiAXEUcS+UgK+7F+OkHQdg7rAEzFE2YSS8Yb6IPBXoaNLiuXnQJX7ErV2jjEevb1
	qlk9wV77PCjuUf+ZeYtF85bXzWMvrWSHuvpyAe8sfQtAk71h37FxPN3/UrpEOiAwnuiG8tTiYPI
	L3ppE3HZBtPbcICI+pANb4llUnYXPO3CQ5zECkK5M848CLOTOA499AOJarohaPgrfpZ8YUtmVEk
	OuhDOpGhXeYgV+2kI7uILQ7m8QMR9+/ulMWqiVODOwNF+ofES/dxb21qqdd4Nl5W1F2lEpOHMwn
	KhDTxUaCdAWkBrxuayPF0QV89ar+D93IdThi1K29y2knN/EqX1Gf9Mr/c/IAUozi/HCYLcca2u9
	Ijeaodi4RgjQGhxVf2pyjDJeiy6FLEpvWavqSCfs=
X-Received: by 2002:a05:6a00:a16:b0:874:706d:962a with SMTP id d2e1a72fcca58-8de2d720c3emr2028845b3a.28.1796392437660;
        Fri, 04 Dec 2026 05:53:57 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:d140:cd17:6950:d2f5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f3f95sm1611157b3a.11.2026.12.04.05.53.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:53:57 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] nvme-fabrics: do not leave a timed-out command's id resolvable
Date: Fri,  4 Dec 2026 22:53:44 +0900
Message-ID: <20261204135345.2994739-2-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
References: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055359_919711_B85580C5 
X-CRM114-Status: GOOD (  17.95  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nvmf_complete_timed_out_request() ends the request with
blk_mq_complete_request() instead of nvme_try_complete_req(), which is the
only place the host advances the generation counter that nvme_find_rq()
checks a command id against.  The id goes back to the tagset while the
controller may still answer it, so a late response, R2T or C2HData for it
resolves onto a request that is no longer in flight and completes it a
second time.

Stopping the queue first is no barrier: SHUT_RD does not discard what the
socket has already received, and a queue that never reached
NVME_TCP_Q_LIVE - the one carrying a connect or an in-band authentication
command - is not stopped at all, so it keeps a working socket and a
running io_work.

Advance the generation where the host gives up, under the same quirk test
nvme_try_complete_req() uses, and split it out as
nvmf_retire_timed_out_command() for a transport that keeps using the queue
after giving up and has to retire the id earlier than the completion.
Advancing a monotonic counter twice is harmless, and a retry is a new
dispatch through nvme_setup_cmd(), which recomputes the id from the
current generation.

Fixes: 93ba75c90524 ("nvme-fabrics: add a request timeout helper")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/fabrics.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/nvme/host/fabrics.h b/drivers/nvme/host/fabrics.h
index caf5503d083329..07db19fc85a294 100644
--- a/drivers/nvme/host/fabrics.h
+++ b/drivers/nvme/host/fabrics.h
@@ -202,9 +202,18 @@ static inline char *nvmf_ctrl_subsysnqn(struct nvme_ctrl *ctrl)
 	return ctrl->subsys->subnqn;
 }
 
+static inline void nvmf_retire_timed_out_command(struct request *rq)
+{
+	struct nvme_request *nr = nvme_req(rq);
+
+	if (!(nr->ctrl->quirks & NVME_QUIRK_SKIP_CID_GEN))
+		nr->genctr++;
+}
+
 static inline void nvmf_complete_timed_out_request(struct request *rq)
 {
 	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq)) {
+		nvmf_retire_timed_out_command(rq);
 		nvme_req(rq)->status = NVME_SC_HOST_ABORTED_CMD;
 		blk_mq_complete_request(rq);
 	}
-- 
2.43.0


