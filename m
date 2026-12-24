Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E740606A6A5
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 04:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lz+5dStQ;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRdC7KA7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rgSy1OaKyPmQCpC81oiuP9pgV+oWmuRS8Lz+TUhMALE=; b=Lz+5dStQUpfMUm
	+vbfBDqVR4pXFP77UjqlEOOalz9z67NYjBKm+zcrL4Occ4uh5kRczFQA/2ewWsdLNBj5XFNvL6Bd3
	8KfHjJw2AWwzMijGuFaU0BCatBiA93G48dPuNciL1F/JALllSXl76u29iREL9dZYmpDjTHtuMbRft
	4sDniN421OzvjnQURl4jn6n+zKOJGKSL9apW6D7fpOkmKemVofUC4qCbLYajdGyGMUZKaFCe6kobu
	uruQMjsuAAvOJoO+GJTeqcSDX1L34Zj8e7XivXbChApqQrMQNDWh6x+y5XXfrxKD0VIDVoJqeyOHO
	qqXz9CYY5vqr3GkhjA0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDc-0000000EPSV-2umi;
	Thu, 24 Dec 2026 04:14:20 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaDY-0000000EPPd-179d
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 04:14:17 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38d01d7e090so1771970eec.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 20:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085656; x=1798690456; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgSy1OaKyPmQCpC81oiuP9pgV+oWmuRS8Lz+TUhMALE=;
        b=NRdC7KA7Vch1nU2oW6OQn/eYhHh6Kw8yEERLKSyDxti2+sJkh2Xi7v9v+MbFnASX2o
         9JCNDlkMcu059/IBPJBU1uTzbi99Zcv9tTgDDVMdswrBVbeTq2aWw0FIgKDxf7vOLYgP
         x4Oxf1lVjCRbHDOvxWA8u9Iby8POR1aV8xurtdfk07MkUQ4Ll77gHnWZF2Rtv/pYtRD7
         s7IAv2QS23IJnBb9KQJvdnnoRn6cyJymWhJKMk9zBKEaSceCIDzhwetlaxnYOcQa48LD
         dhSAqBDyrJug+9ZI9kqy+LHb5Yzz5BtLtkneFx5/B5YRqP4eRRfUBfhMCAhf+cm9TFzZ
         cH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085656; x=1798690456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgSy1OaKyPmQCpC81oiuP9pgV+oWmuRS8Lz+TUhMALE=;
        b=gQefe/jeKTsQDqnjaEAMIrRXLkdwvLMrh/ncfTbNV45xqygYCw0HLUCio0Oik2tP/P
         fhEs9OLXwB8uDW3GuQI6efI5zGDlj+T7v6t8XZJkQY7r6G/P6FtyUJNd+jqDoEbJhfgs
         pJ5cVfPhkjjUEdX/kG2BfkYEIjM+WlDclxlV6P6dkJ080gn1D4jEc8oZQZazVC3zMpLO
         ASOxY/2/ve8gnxTZHDbHB8KkznzsDcZQbmKxe6Aqz9GVXEEgxfZE8kcoDjT9/rf4Iafw
         6vsFHa/ksFFqt1Di36Qs9bk5YNvZih/TVKOVUIUviGda6vqy8cUDnINdxhj5LCl4myA1
         LGjw==
X-Forwarded-Encrypted: i=1; AL+hErE26TOYZ1Tx7ZqgGehOiq1BCVtp7moElIL8JMntNEeThTMykI3UMnoe0lgV5/b4svmS6xLkDMWmcSGG@lists.infradead.org
X-Gm-Message-State: AB4q+uH4XOCrGJFnvb4tBlt6u8+OUDuHsuX6CMWqR8Eme8VIPzFcAWwN
	sJQSerHUBpHsVALIe6PRnxSbT0P+BTedLyv68xzIow7e0suvSsB8H74lWBc9poYzB4Y=
X-Gm-Gg: AZFdTZfzlrJCa0YjM5Wjxq5tDT92nxcIlfMG9cBPscLrpFhroDgE+wCehW6RxHqTKJk
	3iPxUSiKs/I2TPTP+v6tDDX+C+ORwBd8cntRef2mDqzVWKLBPxw3cc1X/HKzSkp4LomDZ/HN1Ol
	6nhGVt/xgU5iQE7ByEFd+d4q4JSUtiTXQZ4fzn8iexUeGe+fSNACD/ZSuBrVLjfOyvtF9E5WcFc
	DMXfX6rVejdjObeT4IjGHhiFYcyYxd23s81EJIm6H7Q6+NwrnRPmy3qYrYJYY3QTd5pxQNXSfGB
	H7LbMid4W+i0iUMYGgvjDhuffgJFNudf3S1rcH8mgE+a1SAVE9brF9SEolNm+FnX6fWhQLe+kVL
	lW1tVAK9Do9hNqylMTjG0MwISq6J1P8DpqM72P3uEiz6phXS7sCaFC2ATVshKU7mVw2RxHkEKHS
	PgD80BPAmnuqRA5uc1/3PXJeKaA7JwZm2ny5clRNRFMqpUg5XFeBDwhekMJ+gKVTA8x/k7fYtda
	JkTnoR4PNkcsaUkTsUy1yvG3/fGz2QQ51QLR6m0hyssPNTc3t9rcWbPBwHl5SJEpDk7qjgSh0Mp
	OAA3JWeH6OYV3MdjuNzQgcsiKvFO5v4xPzYe1PdOi/BEHKVwFfLoHpdIB+EPUQyg7HoQ6oUXJ6+
	Pc2uW
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr4708427eec.3.1798085655347;
        Wed, 23 Dec 2026 20:14:15 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:15 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 02/17] nvmet/debugfs: Export controller CIU and CIRN via debugfs
Date: Wed, 23 Dec 2026 21:12:49 -0700
Message-ID: <20261224041350.4091690-3-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_201416_305108_91F0E059 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export ctrl->ciu and ctrl->cirn as debugfs files under controller
debugfs directory. The values are useful in matching host controller
with the corresponding target controller.

While tools like nvme-cli can parse and dump these values during normal
operation via identify commands, having these attributes exported in
debugfs is essential when a controller is stuck in a state where it
cannot process standard admin commands. Exposing these values directly
ensures administrators and diagnostic scripts can always retrieve CIU
and CIRN for manual Cross-Controller Reset (CCR) operations or path
correlations.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/debugfs.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
index e85fe1d4c9f8..221fa81e124f 100644
--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -153,6 +153,24 @@ static int nvmet_ctrl_tls_concat_show(struct seq_file *m, void *p)
 NVMET_DEBUGFS_ATTR(nvmet_ctrl_tls_concat);
 #endif
 
+static int nvmet_ctrl_instance_ciu_show(struct seq_file *m, void *p)
+{
+	struct nvmet_ctrl *ctrl = m->private;
+
+	seq_printf(m, "%02x\n", ctrl->ciu);
+	return 0;
+}
+NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_ciu);
+
+static int nvmet_ctrl_instance_cirn_show(struct seq_file *m, void *p)
+{
+	struct nvmet_ctrl *ctrl = m->private;
+
+	seq_printf(m, "%016llx\n", ctrl->cirn);
+	return 0;
+}
+NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_cirn);
+
 static const char *const nvmet_pr_type_names[] = {
 	[NVME_PR_WRITE_EXCLUSIVE]		= "write_exclusive",
 	[NVME_PR_EXCLUSIVE_ACCESS]		= "exclusive_access",
@@ -287,6 +305,10 @@ int nvmet_debugfs_ctrl_setup(struct nvmet_ctrl *ctrl)
 	debugfs_create_file("tls_key", S_IRUSR, ctrl->debugfs_dir, ctrl,
 			    &nvmet_ctrl_tls_key_fops);
 #endif
+	debugfs_create_file("ciu", S_IRUSR, ctrl->debugfs_dir, ctrl,
+			    &nvmet_ctrl_instance_ciu_fops);
+	debugfs_create_file("cirn", S_IRUSR, ctrl->debugfs_dir, ctrl,
+			    &nvmet_ctrl_instance_cirn_fops);
 	return 0;
 }
 
-- 
2.56.1


