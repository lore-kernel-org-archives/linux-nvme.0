Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A56606A329
	for <linux-nvme@archiver.kernel.org>; Fri, 11 Dec 2026 18:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vFm4FQ/a;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ez8tf545
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OrdQNI8dtXWbWxj3AVDrBkOZ07KrChFe4jeXabnrpL4=; b=vFm4FQ/a+kg7zqxOSv9Sqf6Bc9
	y5Op9Y6lVkfmKt+cvsm9McNNLnJfsd8w2l0WSkxp8aI/BA+aBfGULWtOPUvnLsEzq8zcymiF7j/gT
	/EW65lbyxHUrI5vwak7aKlVZNU19W853z4Uq09yPxoRYSeTq9rJxRvPaNndIfg5nVXONb8sb667Ih
	Z+4rnhCLGFAQrwftgharKEsE6tnTuMhx6Kcmk64bRbqgIfQwBKPF/D6ZRJ1eTU50WlHFTCs41raiC
	znUJfc59ToE8rLWl8BHeSWHLWMrpCsK9CXSamqIUP/+eS2FkKmQztpVJbpI0g/hJcsKzNpsvOEjJm
	rsfYYEBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5c2-00000001iUb-1Fgk;
	Fri, 11 Dec 2026 18:44:58 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5bz-00000001iTi-1ApB
	for linux-nvme@lists.infradead.org;
	Fri, 11 Dec 2026 18:44:56 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-920fed989b2so8443376d6.2
        for <linux-nvme@lists.infradead.org>; Fri, 11 Dec 2026 10:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797014693; x=1797619493; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrdQNI8dtXWbWxj3AVDrBkOZ07KrChFe4jeXabnrpL4=;
        b=ez8tf545ckvwkq6OjrJ06hU4ZutUxes8Daqbu1n4Zf6bFT7GpPyKfvAMXcV4boTAqc
         GK0eTfpJZsxg1Dl6BRUh5GGdrH/I3/OMeP2nDOcsvQ8nFG82cW/fOYu6QbWCT6ojB3xI
         4mGFo6k9XW6N3IM0ISoW7bzL4hQN2S/h/hBSI+Bq0XrOAfEUECLoIP+RvFQu+RCwz42b
         hCSGUPkdMI3DcxPVdNEwKD5fCR1hb/eXJXpxb3LopaY/2dz8+5zuhi+hO/1ubUo4CK0J
         oP2fEKUhTiTTe+adZZVBpdnCIwQ/KlM3j3l0VUYgIaeDzGXd7S37oSGQpgjnQxaUorqo
         zAcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014693; x=1797619493;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrdQNI8dtXWbWxj3AVDrBkOZ07KrChFe4jeXabnrpL4=;
        b=b7vSGuPjArhPVc8SQUtT0u7qYUn2SMOIfw29B2RlWSToTwJhqPVbyGMFQdBxRpFEvO
         5bem0EsI/wpLolDqrEy1bxGtJU0jDtC5hua7csu6LucSjQf+mw/R9pbTWmLsWoC6VeMI
         ZyHKET6cmPIQVwv0moQv2HJbYKpkSuuMLzatISTY8QJB6Y/iZa2JxURouCfP/XaxSKIo
         cWBu2QXszKEYuqnsK/DlhbR148khZ70oOnXog/HkqWvi0HtQ2vt+Iw/9AS54aSSc7rFW
         abHAAwZMDN7klkC/Y6IKrov9l2Smz+jm4Tkx0oeL0e6J4SwlQmGWIDkkV2y6AZ0P4PHG
         HyFg==
X-Forwarded-Encrypted: i=1; AL+hErFNAPvN576BpwSDb3uV0pcc13zYrid62tUcffnHzPFBxllxGaHIurV7e4MDnjsxRfQjsxZ79qO1WF9q@lists.infradead.org
X-Gm-Message-State: AB4q+uEZ8mAB6IZN/nX0LaY2PLCusjNVnr5owJ1I0j7CiQhQR68A+MUZ
	X24/W0WqQ6KSuQvO3m6qAblywsZfdWnBQ/xkyapyTcqXEinbUq9l2iTP3D94HKwxgac=
X-Gm-Gg: AZFdTZcg6qNMhQBipmKgoN12L/z0JE4gVQ/dRe+gnySlbLzsUiFztyIzJycypGM87hP
	riw2Y28kUdoexPUaZy3beUOzqSKeMhLdhhdVudEsavf+LBoM/m0go79A8gIOhJeMnfH64bGf/M2
	GntKu+zpX1DUTx+Tpw42AFHamRex+G7YYrrbtdKkAG2GuUAc+AzzPLbDJZSi10EfdIoCrXPkmdm
	VXr2W5WryGIYR6+eIC1zr3b54243KDxZuOfZgwf3+PIZhZVDJMapMpkCCOps7lqWIZ6vtEwSlL6
	Au/DqT1t/D2B7J8H/sZywtjcmOJaurUSdueXrg3WclPYfkjYL6hDaDGjxn3VIkE5WlC29GqzXMj
	JWwpIYxhO1R4N+ujaAHXAsAsOYBNBtGXAwlZTOTu2CyO7bg0ecHjyB4M5tTz+KeIXZPMKsBGs0U
	IrSZUJkUVi9PVSIDAqT3ZWMuzsN92KcwmU/5hdTqEWmg66q0LOak5yLAEljPx5+XTmjgUlMhcJh
	Wao/CEy8yJ9kzkdM1vSwCVnzftFxM4xwVxl7nM0B55V71IDSQLD4LHWW5imMuEA8e47x1IM+XXA
	a5bCwJi6FkmNNDgiW7gXFmfeGL0Y3w1IIw0XnXzAl23veUekiCDfOfWlHP1M40nuIuE8Az9PFaz
	lXQ==
X-Received: by 2002:a05:6214:598e:b0:921:d3ae:6945 with SMTP id 6a1803df08f44-923e53d91cfmr50276526d6.20.1797014693444;
        Fri, 11 Dec 2026 10:44:53 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eae15esm27529586d6.21.2026.12.11.10.44.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 10:44:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-auth: keep PSK inputs until AUTH_Success2
Date: Fri, 11 Dec 2026 13:44:52 -0500
Message-ID: <20261211184452.74067-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_104455_421909_D28AD830 
X-CRM114-Status: GOOD (  11.50  )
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

nvmet_execute_auth_receive() frees C1, C2 and the session key after
AUTH_Success1, so nvmet_auth_insert_psk() fails with -EINVAL and no TLS
PSK is generated when a host requests secure channel concatenation with
bidirectional authentication. Keep them until AUTH_Success2 and free
them in nvmet_auth_expired_work() if the transaction expires.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with a host patched to request bidirectional concat: the
-EINVAL is gone with the fix, but no TLS connection was completed.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd-auth.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 34c2e14d0bd9..5a212463b65f 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -29,6 +29,7 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 		 __func__, sq->ctrl->cntlid, sq->qid, sq->dhchap_tid);
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 	sq->dhchap_tid = -1;
+	nvmet_auth_sq_free(sq);
 out_unlock:
 	mutex_unlock(&sq->auth_lock);
 }
@@ -647,7 +648,8 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	status = nvmet_copy_to_sgl(req, 0, d, al);
 	kfree(d);
 done:
-	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
+	    !(ctrl->concat && req->sq->dhchap_s2))
 		nvmet_auth_sq_free(req->sq);
 	else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_FAILURE1) {
 		nvmet_auth_sq_free(req->sq);
-- 
2.53.0


