Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2AE606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 12:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fXwQ5bgW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0cprW2P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TTYtvIo/5bf8/3ap/Qw7gHJLECTA2bVJCCCVPnb9vpo=; b=fXwQ5bgW0GoDUpLNzjw6WfQ1NV
	/utnNpc6OcBciDlg9M4cEGaSaeN9aijVhXk1sjcvgiRcd9vqsIGl4XPxYpDHR17C9sKvhNl9G6bgw
	11/VxsnXa0FZbKZomOu0rxZL3ab+DL4w+rJk0aax9RFcXm/+D2Uli7woh8yrYfJT93JiH4vGr/oy5
	+RiEUo7XJmVGfgzMXy6LUAOL5MVmaHAmdBuKl5D6sg2wkjTnpxOV/jlPuW3QKwlhpFbeZAk31fsrl
	p/eWIRVgTZV4Sqq7uhE01K4b0kxQ8sXJw2CoiGiRFTdlG+ir+mlnlB0Gzple2O5XJ+FZDwHPDZqgP
	FsirDS6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzHj-0000000AgYb-37M0;
	Tue, 22 Dec 2026 12:48:07 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfzHh-0000000AgXw-0gp6
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 12:48:06 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f712c0186cso5117675ad.3
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 04:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943684; x=1798548484; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TTYtvIo/5bf8/3ap/Qw7gHJLECTA2bVJCCCVPnb9vpo=;
        b=p0cprW2PjpXBWNfE/lVMqQKTTLg4iMTR9sK+FNAo+VTMyFdrrML0T+W0OIFa9oUgbF
         AmyL8oVFsqTDJhYbajqhOAUqx02GXxK56+2X11sQYO+ORd4la9tJmHEY8yKIyP7xJXkm
         n+oUt8ZJ7fpWeZtZBL+Au0n0JcRr+HK9q70Mq0k6u2dXPyoVvXYMVBM4+nz/f9gRr0tE
         t7nRJXAQe+uERWUuWGwxGF9pg3+m8fw49rYQtp3wapsZejeGMuq1eVRQMYZzOZXl+jJQ
         wjPcVGjYlfci+33UEPLf2+j3MfRUhwZugsZX7peEnstuFlDvlOokw+vvMmYclvhyFDzq
         wv6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943684; x=1798548484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTYtvIo/5bf8/3ap/Qw7gHJLECTA2bVJCCCVPnb9vpo=;
        b=gkl7m9fua2yH7Zqw//ZZq3jVh2AA/l5ARH48f5zeriDSLerUhLmjWF2taOW9SsTzzH
         ieYwrE7gMGbeHnwJ+e6D0ttkLp2hHw/wjnlJShyE6GKklSm/7pHdpMN7rrWNgS1Cp8uu
         E0G7jM3l21nHv3xo3LzeIhTPjzp7OgB52FEBLxJnn4xzlyold45rC2oSHxQQ6vjpZhsB
         KmGRgnPy+40v9qbwMAsA5k/+FI4GfgkFvIQchJ4vC9ymHc3/SMS6BrF6znjzVfQFlk7R
         lABsjRdpXzifhLo6nEKY4lMRKuooZ+xGpV0BpJz5laqASZAVFGYQZZhUQl0stA3CVTsD
         aCjA==
X-Gm-Message-State: AB4q+uHevyrLoH9v0yMjVhqyBXykYXKvDg4YRSP+wlkkx/r1J7mxy5D+
	AOyFKEIOv9BmwY6wNC3Vd1GLerYanVIUoY0Nd9hirhnJU2jrPS4naTkGJhQpBhF3gEWSGg==
X-Gm-Gg: AZFdTZf/aIdrs6oyDKueYP6LNfKCoDm8p6naMR3+HtMxTFb43+tPsvE3VRHOXPVEQD4
	km0ex1aCZjpAu5OgfFm5iZyUix+Lm4/UfnuUrnB2VQLPBePf7gbJPRqQHeyf5DSbfweAsJ3+Zn5
	+Jl3pkLQ3qwsf1kCKtSgZn25/DKLiSHm4vRnielTRC2YLgfZ/6G3pWntZh4c/TLhZ8TP/x3y5eM
	lHXOGRJhsV0ToEI7tQkdrGi8lWey0vsO1z3AZ0TYgaOJz48e4W9oEIE9llLp8F7rSJXX4j5PGSp
	Nbmqs1TH6F4NlYxVQBSWv4SAnS3deE38baAnFcXyVlVoc72YPvkOJq4ZI2aMS/LH3YGVrGVvUpz
	RAYX2O0Gf59Z3T8cruXxINdTXj/KZ8hmvDg6HdDQyuZ9ioy4PvJ3G8C390Zjbr1lghi84xVHTDS
	6qmccsfosPCaPOa2h5MPqFUQ9c3BljkSi2Uk/CQzAgZpckaX+5iUJ/08ffnTaP1z3hPfc8qABdj
	1d8AAFhyk2bEG1+Ofb0p0LIbXNnp56Jmgo2EmRxLfBNYWGayhrNrHjPQLCiMKzOUN2bt3Y3ltGJ
	IomYC3eJqVmMjB8FwZwyh74t5Mr/yeAZprvayOWMAR7W4L5AZNXRNXpXym/TiGCIY02abz+7E/N
	E8ySV2TA=
X-Received: by 2002:a17:903:3c0c:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f77228e46fmr17214745ad.20.1797943683777;
        Tue, 22 Dec 2026 04:48:03 -0800 (PST)
Received: from localhost.localdomain ([14.139.187.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm37908615ad.35.2026.12.22.04.48.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 04:48:03 -0800 (PST)
From: Sabari L R M <camponotus76@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sabari L R M <camponotus76@gmail.com>
Subject: [PATCH] nvme-fc: fix kernel-doc member descriptions
Date: Tue, 22 Dec 2026 18:17:39 +0530
Message-ID: <20261222124739.55661-1-camponotus76@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_044805_206577_1680D653 
X-CRM114-Status: GOOD (  16.07  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some descriptions in nvme-fc-driver.h do not match the structures
they document:

 - dev_loss_tmo is a member of nvme_fc_remote_port, not
   nvme_fc_local_port.
 - map_queues is a member of nvme_fc_port_template, not
   nvmet_fc_target_template.
 - poll_queue no longer exists.

Move or remove them to fix the kernel-doc warnings. No functional
change.

The mismatches were found with scripts/kernel-doc, and the fix was
prepared with the help of an AI assistant (Claude).

Signed-off-by: Sabari L R M <camponotus76@gmail.com>
---
 include/linux/nvme-fc-driver.h | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/include/linux/nvme-fc-driver.h b/include/linux/nvme-fc-driver.h
index 9f6acadfe..8a826fdb2 100644
--- a/include/linux/nvme-fc-driver.h
+++ b/include/linux/nvme-fc-driver.h
@@ -266,9 +266,6 @@ enum nvme_fc_obj_state {
  *             The length of the buffer corresponds to the local_priv_sz
  *             value specified in the nvme_fc_port_template supplied by
  *             the LLDD.
- * @dev_loss_tmo: maximum delay for reconnects to an association on
- *             this device. To modify, lldd must call
- *             nvme_fc_set_remoteport_devloss().
  *
  * Fields with dynamic values. Values may change base on link state. LLDD
  * may reference fields directly to change them. Initialized by the
@@ -311,6 +308,9 @@ struct nvme_fc_local_port {
  *             The length of the buffer corresponds to the remote_priv_sz
  *             value specified in the nvme_fc_port_template supplied by
  *             the LLDD.
+ * @dev_loss_tmo: maximum delay for reconnects to an association on
+ *             this device. To modify, lldd must call
+ *             nvme_fc_set_remoteport_devloss().
  *
  * Fields with dynamic values. Values may change base on link or login
  * state. LLDD may reference fields directly to change them. Initialized by
@@ -378,9 +378,6 @@ struct nvme_fc_remote_port {
  *       hw queue should be torn down.
  *       Entrypoint is Optional.
  *
- * @poll_queue:  Called to poll for the completion of an io on a blk queue.
- *       Entrypoint is Optional.
- *
  * @ls_req:  Called to issue a FC-NVME FC-4 LS service request.
  *       The nvme_fc_ls_req structure will fully describe the buffers for
  *       the request payload and where to place the response payload. The
@@ -427,6 +424,10 @@ struct nvme_fc_remote_port {
  *       Entrypoint is mandatory if the LLDD calls the nvme_fc_rcv_ls_req()
  *       entrypoint.
  *
+ * @map_queues: This function lets the driver expose the queue mapping
+ *	 to the block layer.
+ *       Entrypoint is Optional.
+ *
  * @max_hw_queues:  indicates the maximum number of hw queues the LLDD
  *       supports for cpu affinitization.
  *       Value is Mandatory. Must be at least 1.
@@ -791,10 +792,6 @@ struct nvmet_fc_target_port {
  *       LS received.
  *       Entrypoint is Mandatory.
  *
- * @map_queues: This functions lets the driver expose the queue mapping
- *	 to the block layer.
- *       Entrypoint is Optional.
- *
  * @fcp_op:  Called to perform a data transfer or transmit a response.
  *       The nvmefc_tgt_fcp_req structure is the same LLDD-supplied
  *       exchange structure specified in the nvmet_fc_rcv_fcp_req() call
-- 
2.53.0


