Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A8D606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 13:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MbSOdqIF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7BrDTjn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qUex9uNC+suJqeJXbNBiT9K2ict73Yrspe750zvg2hk=; b=MbSOdqIFZkwvPQ
	896Pw3z6A/avObe3GTEtNK0By8BGKEtrsqGt8uaMZAKt1gG4xcVJgo+DEqb5YIxVMsVSNVVE6DWIe
	+V09bAS6KmlS3ev51DBSiqcuK0vfQKIOneQzn6UXuhFGSHD1nnTifYZVZOWDXA898zzQVBWa63NGA
	HF98WPgy4qJm5aS/RMpZ26wDqiK0344Ey2OFd+2Dm4cp/2dMRR7KflBr4O1xIrfhdRPpLqMn56Eiv
	m6jlRenPEH791ETGaqWk42v3oPsM8lp5kLWvo8ltSZ1tRLU3uCxM+HW7TyKDePgnDT2fN//0HaqB8
	/AIumCqUdWw9or8P3R3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdy-00000002a3y-2lG3;
	Sat, 02 Jan 2027 13:59:38 +0000
Received: from mail-pj2-x07.google.com ([2607:f8b0:4864:39::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzdv-00000002a1l-3ZYY
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 13:59:37 +0000
Received: by mail-pj2-x07.google.com with SMTP id 98e67ed59e1d1-3bcb3fd35bcso2690317a91.0
        for <linux-nvme@lists.infradead.org>; Sat, 02 Jan 2027 05:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898375; x=1799503175; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUex9uNC+suJqeJXbNBiT9K2ict73Yrspe750zvg2hk=;
        b=k7BrDTjnjG5i8rC0tJxn0jI5P5e3vvC5gLd6mTLMrZ3OH/g58U5o/dfnD+Ewxuk1ym
         MFINihqxPPBHhxPKnx9Eurkv+fwEUOH/dVad/Hosmkr6VyHv7eHlwtdurUNJ647wvko1
         VMpk/TeikBJGm/TPeFed9WY26kDWLYC3OSCraSV6ZI/3Ce5NCHRHtJSBNH5/FYOX8ACy
         P9WqP3b4jDWmSHQGvdTk4je+XfKvsqK7i6ny5FSaSQ9mIHDNU9XkFSiTU+xgWrxrXG4z
         IUWIqrfYUwbjuB4rwnZ06Tp7m6pfySTZWFCaSzZZagcPXlgwv3dzTz70iLMrx48L3f6Z
         D5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898375; x=1799503175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUex9uNC+suJqeJXbNBiT9K2ict73Yrspe750zvg2hk=;
        b=h2n6+mG3QWqGk7bEB980P2U2EQFqU1ry0vVvwcjfmfV9AS0BoLwYApNuj9qnp4TPM6
         6EMXbx6/YRM5Zc6wYvMZvX+Ttd2F7KrUX8PN/UWRX0npq6ncneDKGkqO8KIfPSxYDTSb
         L4xabPiylphE+cC8oGsy+OymmJefvW3ELiMJlm8lHkHC1+jdvMiTPA0E2iKLNmq3Nm0f
         alB48XQHltGVzSo9ANP/8Tk5Ho5FyRzZCOqy4hBVim70XZuRhcTD1miFQ8vYzVLjXw5D
         SKXX4sXDNmKyiXqmv/R+usch3BdbyejRArjUNyNihpYhL6CYZ/zDl+UNKy7jmsn3wGfa
         LMQg==
X-Forwarded-Encrypted: i=1; AL+hErEoPJFsISH3ZzQKC4Nk/Uk+AMn+N4FRDC94jdqrylCAlnOBCzjkOjJtMaCSgGtcve/mi7NJ6KQQ4luk@lists.infradead.org
X-Gm-Message-State: AB4q+uGlQlC5s12FHhijBTj7q7BUj/Ug/WSafyBpYGz3CLT6RaCQpTJs
	mVO/Q5UxfkuYUckptTl5LJL8/BOkyGnJUO3kGFjF7twhOMStm07jjaR2
X-Gm-Gg: AZFdTZfzmU82m4fmDxauE7MhGXxl/RVJjB/cP46rXchZQEes+BIwWECL09YLBvBPCFT
	e5CD3RhB+RuDY/Euy0SC8TmCAfqkWJDqoyHfnG64zZUfm1j4Z+XgAzlt8GpBJTV8PZxeONvxLvs
	QVKf78HEfxTtxagH6w2v1X6EiPvCU8qCCDtxlX6CLEu5yJeaQ80D6A0kh+n6hQPEeVcIL7tPdQK
	p4cJQHTndR2AFdMXbdL3rYeDwP+rdonFCqM3r0oOa18iZKGUsbgeFC98ZMNrta+LeJZDwliPNOc
	h6aXQNnZwXFi3+bhKPrAXvqSkhSxLizXHFfREGGlT3oek6Z4Ei/EUnSlE2C84o/Y+XlNv5lOdMV
	3+1YacoIvHJXDgcxgDlOMbXr/gIybyeBWl6n+onlGyaJg+QVAvZ+IvURIFfchZsRuYgSbHOU3rh
	Vqox/oOlcY5zB8sQi5BDy0IxMPYbcb0r57nClJ8w47WeHyoAQH0Od+VkbES/6MHKxsFl5vbHX4Y
	VVMKS2tSpPwjhYgnm9gjy3WAa6dK1XP9e3+ci07xQ5zjbwYr08o6kIfkKvdt8P8MgKaqG55ATMK
	/j2j7SL+Z/qxJH/gYqY4RinJoznZulhhrFDQ8Bb+yMOIvna9aXk6XWgnu0ejkKe2qXOnf6KaqHi
	rf24XGr0cFkYm+/ZT4xyNlskGYFeeI0DMO36WCe+cQMGuT+962IMSthjdFohAztK2n0P13vdXnR
	m3j1pRieyWsF5+L4JrAkVqaENMz3J7YWKgwvnWGpys8PFNkKl6/PzuHcRPpVh1XQ==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aaa2 with SMTP id 98e67ed59e1d1-3bc4920ac6amr18252268a91.40.1798898375116;
        Sat, 02 Jan 2027 05:59:35 -0800 (PST)
Received: from localhost.localdomain (111-242-183-85.dynamic-ip.hinet.net. [111.242.183.85])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm30779691b3a.21.2027.01.02.05.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:59:34 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	linux-nvme@lists.infradead.org,
	dennylin0707@gmail.com
Subject: [PATCH 2/5] nvmet: check the data length of passthru commands
Date: Sat,  2 Jan 2027 13:59:17 +0000
Message-ID: <20270102135921.307144-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102135921.307144-1-dennylin0707@gmail.com>
References: <20270102135921.307144-1-dennylin0707@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_055935_894103_D4823448 
X-CRM114-Status: GOOD (  21.93  )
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

The size of the data buffer comes from the SGL length sent by the remote
host, but the controller works out the transfer size from the command
itself.  Nothing checks that the two agree.

If the buffer is too short, the controller accesses memory beyond it.
It can also take the second page of the buffer for a PRP list, which
lets the host choose the addresses.  If the buffer is too long, the rest
of it is sent back to the host uninitialised.

Check the length before sending the command, as regular namespaces do.
Allow a longer buffer for Dataset Management, since nvme_setup_discard()
always sends a buffer for the maximum number of ranges.

Do this while holding the request for the controller, so that a rescan
by that controller cannot change the block size in between.
nvmet_check_transfer_len() cannot be used here, because it completes the
target request.  Do not use nvmet_dsm_len() and nvmet_get_log_page_len()
either, because their u32 result can wrap.

Other commands, such as Get and Set Features, Copy, Zone Management Send
and vendor specific ones, are still not checked, nor are reads and
writes to a namespace whose block size the host driver does not know.

Fixes: c1fef73f793b ("nvmet: add passthru code to process commands")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/nvme/target/passthru.c | 87 ++++++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 973b61d2129e..74ff904a7725 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -318,6 +318,85 @@ static int nvmet_passthru_map_sg(struct nvmet_req *req, struct request *rq)
 	return ret;
 }
 
+static u16 nvmet_passthru_len_error(struct nvmet_req *req)
+{
+	req->error_loc = offsetof(struct nvme_common_command, dptr);
+	if (req->cmd->common.flags & NVME_CMD_SGL_ALL)
+		return NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
+	return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+}
+
+static u16 nvmet_passthru_check_len(struct nvmet_req *req, u64 len)
+{
+	if (unlikely(len != req->transfer_len))
+		return nvmet_passthru_len_error(req);
+	return NVME_SC_SUCCESS;
+}
+
+static u16 nvmet_passthru_check_rw(struct nvmet_req *req, struct nvme_ns *ns)
+{
+	struct nvme_ns_head *head = ns->head;
+	u64 nlb = (u64)le16_to_cpu(req->cmd->rw.length) + 1;
+	u16 control = le16_to_cpu(req->cmd->rw.control);
+	u64 len = nlb << head->lba_shift;
+
+	if ((control & NVME_RW_PRINFO_PRACT) && nvme_ns_has_pi(head))
+		return nvmet_passthru_check_len(req, len);
+
+	if (head->features & NVME_NS_EXT_LBAS)
+		return nvmet_passthru_check_len(req, len + nlb * head->ms);
+
+	return nvmet_passthru_check_len(req, len);
+}
+
+static u16 nvmet_passthru_check_io(struct nvmet_req *req, struct nvme_ns *ns)
+{
+	struct nvme_command *cmd = req->cmd;
+	u64 len;
+
+	switch (cmd->common.opcode) {
+	case nvme_cmd_read:
+	case nvme_cmd_write:
+	case nvme_cmd_compare:
+	case nvme_cmd_zone_append:
+		if (!ns->head->lba_shift)
+			return NVME_SC_SUCCESS;
+		return nvmet_passthru_check_rw(req, ns);
+	case nvme_cmd_dsm:
+		len = ((u64)le32_to_cpu(cmd->dsm.nr) + 1) *
+			sizeof(struct nvme_dsm_range);
+		if (unlikely(len > req->transfer_len))
+			return nvmet_passthru_len_error(req);
+		return NVME_SC_SUCCESS;
+	case nvme_cmd_zone_mgmt_recv:
+		len = ((u64)le32_to_cpu(cmd->zmr.numd) + 1) << 2;
+		return nvmet_passthru_check_len(req, len);
+	case nvme_cmd_io_mgmt_recv:
+		len = ((u64)le32_to_cpu(cmd->imr.numd) + 1) << 2;
+		return nvmet_passthru_check_len(req, len);
+	default:
+		return NVME_SC_SUCCESS;
+	}
+}
+
+static u16 nvmet_passthru_check_admin(struct nvmet_req *req)
+{
+	struct nvme_command *cmd = req->cmd;
+	u64 len;
+
+	switch (cmd->common.opcode) {
+	case nvme_admin_identify:
+		return nvmet_passthru_check_len(req, NVME_IDENTIFY_DATA_SIZE);
+	case nvme_admin_get_log_page:
+		len = le16_to_cpu(cmd->get_log_page.numdu);
+		len <<= 16;
+		len += le16_to_cpu(cmd->get_log_page.numdl);
+		return nvmet_passthru_check_len(req, (len + 1) << 2);
+	default:
+		return NVME_SC_SUCCESS;
+	}
+}
+
 static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 {
 	struct nvmet_passthru *passthru = req->passthru;
@@ -352,6 +431,14 @@ static void nvmet_passthru_execute_cmd(struct nvmet_req *req)
 		status = NVME_SC_INTERNAL;
 		goto out_put_ns;
 	}
+
+	if (ns)
+		status = nvmet_passthru_check_io(req, ns);
+	else
+		status = nvmet_passthru_check_admin(req);
+	if (unlikely(status))
+		goto out_put_req;
+
 	nvme_init_request(rq, req->cmd);
 	cmd = nvme_req(rq)->cmd;
 	cmd->common.metadata = 0;
-- 
2.43.0


