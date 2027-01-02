Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6868606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GTvPIdk3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpBYkLhO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GKASB86HpERyNEgGtAXclNBLtulxqLj94IPClGi1EEg=; b=GTvPIdk3qkVKcF
	AWok6dDx+XxnJp3d/dMsnbXeWa+QCqj2l8402I01JjDyQq3EYMrAMzTAceddm8TavY92I7BmlRSbR
	QlN8CN82EVRYG5J0yyIY2cij3B90/0srg1xDpNxc5vDJKYt60uEz321XvyAEycphAM6MmXZfjItq5
	T1ITqitFmtaaogXw8bbAsxY5ldPbVDQk4wWD7iyPwI8UrC9bk1tB2uRqmKp7yGZFgdLcEL/QgR1eP
	NO3Xrd1mOBGGg3JnlTR2kWls5nh09V+HhJyQYJEN6S8cpc7O6qHmg9QFf75UtHf9tZHETG5hzzW2F
	kYRviFZKBotOA7OQqoUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjze3-00000002a9G-1iYO;
	Sat, 02 Jan 2027 13:59:43 +0000
Received: from mail-pi2-x09.google.com ([2607:f8b0:4864:3a::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjze0-00000002a61-3ubB
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:59:42 +0000
Received: by mail-pi2-x09.google.com with SMTP id 41be03b00d2f7-ce1b5850629so5900256a12.1
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898380; x=1799503180; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKASB86HpERyNEgGtAXclNBLtulxqLj94IPClGi1EEg=;
        b=MpBYkLhO5AYBIvSFPLnHycIgx31Or9hLLy1rbnzA0g8W8tjWXARVckrR35pV/a6zTw
         0Urx6sMM7ghffZLVhe8Ji6no+LoW7kTTDZgvCVsAsRi2T/e8UfF5uOCA6p7uV9SAMeqS
         UuUzCO8rM+cGV3F5PWYIc3U9+KjrYNLtQA2wtwyJdC6eZ7V90Fa2s8YTWdKKHVmmWtyJ
         335JkTK5lg+o+0kkkyzNmfSsIuI/ttX/YS8sex9x2yYMg4nGsi1GaRXj/aYor15q+28y
         IGRW3v8k3M/to8V30MuSkMJgS2/4DGpNu1mSKQ3ceHOL7nL9iICYj1Waxl5K9NVvCoFB
         zEaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898380; x=1799503180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKASB86HpERyNEgGtAXclNBLtulxqLj94IPClGi1EEg=;
        b=SAKVX/zIkGSktTHOnB++N/ng0uNw+IvcG1QW2nILK7q9FmHzfFzM9xNefuNegw3orb
         l0V9IZpwteeeHmsME1hc59Q/tOvZxiTpO6iNqOUP/a63OpDmXq3tRHiWJN5dQiNbsN/T
         AkV1T2ZH3BoWMaKlqpf8eICWVKXrecFrhglJK3/y1MZDrEVcAkjC+fhnXADD/ovCRaOl
         VeH79CQd0Gt9/ko+6yZ9qedNqjzC3YeR4/KQxLpUpz1I6mZ+s9ErpQej9p1y7sF7AT78
         4z0SAtt+NfKVbIhdAJGBVM4/72KBoCDF8UHaERHVCDsJlQOegBB+h502s127eRn5lyoo
         2GyA==
X-Forwarded-Encrypted: i=1; AL+hErFdqSMk01UUJWxbqnNkzmvel0wdH+f42Sp6mP/Q80QHXm5qNRs3d9GBrDW1Quk8XgNcZGO5XHMKxd44@lists.infradead.org
X-Gm-Message-State: AB4q+uGYaTIKkzCAWknxfSYaChlYBMp/ovXxn74OsMWLT42YyaWPWjZ1
	q0sT8dGs3hSoXoSdPmeyDCR6NfEefpUVixSfINhVOG7QAYXMaVpfBqss
X-Gm-Gg: AZFdTZfD9ssvtwUiCZoZINhk3On3Ki4hY0MnqbLz0J2+/8NDw8t3BKOt6vbwDKWfD5Y
	207eYyvf30qiG9p15nvJmmcXWZz2wv5DSPfQjDCbVKdv9WfcyAYFk4CdG0bdoQ+8pG8qAKb0eGv
	5r4FXD0w9CqW8Mr5AtjZIFVBcwwNkcTe6ot8ycRDmEaS0PEi1MeB7YzGJNBEFqF9+crPH0wvIGJ
	evDR6vMqOT6kHF2GqCjmt5G7d6VKFeNthcMTTzrttdjsHt8ragbi00CBE7m5TUHdDggFCpHjk15
	WwMyOXpMA4u6PnI3NbUbxcc/6gl1w8jDV3idBNGlz2dKKSCxv731o6q1MfVUtYzgqhbJ+AR767B
	fl5zPjcshqp7RGAWPDbGOak3bGVx0qfEjaGfYOvhzqdghkV1LFxCovnfo0BKZnIvS9348C8Oroo
	ItgnX4XNZYaIXevxwdQJ6PSNC+KPTjGJg9IANKRXqNwtSmPglU5XvD3tFYr7LzyvuB2H4Ir/IHx
	WrLPBhPPNANoNvA0/wpvkyrg2h9cKG79Kx70rwkJEtFObdI4JxyAd29EckYbVO2t9p4/bA9Fqsb
	fpE7CC/vKUn9Hd18POs3v0vvrrX1ogwacIch8fFwEcPL4aq7F7DgDz22nroiIOyU3Jf37g/r4OD
	c6shE/xWdeEv5AeCaFea8VcsUNRO63JUWXJQV9CVnPj1XcSA7JQwL1W9PQPaynYrYt5b3UBO2fu
	wTdcABDhb0SoB3AAiO3yY3R08FDXcyrGsn/UpM3UBFbwrJGX/FDOm/qsC3/Yzs2A==
X-Received: by 2002:a05:6a00:391a:b0:8f1:5d08:7776 with SMTP id d2e1a72fcca58-8f274e238a8mr27592900b3a.33.1798898380063;
        Sat, 02 Jan 2027 05:59:40 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm30779691b3a.21.2027.01.02.05.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:59:39 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	linux-nvme@lists.infradead.org,
	dennylin0707@gmail.com
Subject: [PATCH 5/5] nvmet: zero the data buffer of passthru commands
Date: Sat,  2 Jan 2027 13:59:20 +0000
Message-ID: <20270102135921.307144-6-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102135921.307144-1-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055941_010280_439673C6 
X-CRM114-Status: GOOD (  16.00  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The controller may write less than the SGL length to the data buffer,
for example for Get Features or for a log page that is shorter than
requested.  The buffer is not zeroed when it is allocated, so the remote
host receives stale kernel memory in the rest of it.

Zero the buffer before sending a command that returns data.  Skip this
for reads whose length has been checked, unless the namespace uses
extended LBAs, where the controller may strip protection information
that the host driver does not know about.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/nvme/target/passthru.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 0c13415aa97c..d918e927ef7e 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -405,6 +405,18 @@ static u16 nvmet_passthru_check_admin(struct nvmet_req *req)
 	}
 }
 
+static bool nvmet_passthru_need_zero(struct nvmet_req *req, struct nvme_ns *ns)
+{
+	if (!req->sg_cnt || nvme_is_write(req->cmd))
+		return false;
+
+	if (ns && req->cmd->common.opcode == nvme_cmd_read &&
+	    ns->head->lba_shift)
+		return ns->head->features & NVME_NS_EXT_LBAS;
+
+	return true;
+}
+
 static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 {
 	struct nvmet_passthru *passthru = req->passthru;
@@ -447,6 +459,12 @@ static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 	if (unlikely(status))
 		goto out_put_req;
 
+	if (nvmet_passthru_need_zero(req, ns)) {
+		status = nvmet_zero_sgl(req, 0, req->transfer_len);
+		if (unlikely(status))
+			goto out_put_req;
+	}
+
 	nvme_init_request(rq, req->cmd);
 	cmd = nvme_req(rq)->cmd;
 	cmd->common.metadata = 0;
-- 
2.43.0


