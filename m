Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20E0606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 16:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mBWdFyK4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hB8AMUWM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oG8IfqcUKtxMNP0uK6JkEcnzAMX8HL8xnEs8mSx+kYI=; b=mBWdFyK4Yw1+Qd
	pL6Ld26r5AgUPpn3pP37Pge3//aT69nSoTRyRlXZ5gv2MfXwvtlzAxtLqyUw/MQ9SXisIiBpxZbhc
	1sowS/PT1LTRm7uPdDOhJu13sHtjL2Ybz9r2KwYZJRkra/Hii2BIpdxj0vjpFOvgqQzwZiq+Ekcxe
	ZatdmPWO7vUWmDl2AZge/IWa1nuFYVkRvPs+CDHCP/Er69H1hwDdIqh7ywa4pN7Y9tP0JVp1D9mDY
	1BePJg316x74QzyW3u4T/4Xnz30613gG14zSdbA0CtyJ6r7vXYNOdUfqPpUNjD+PhH0PuNU1zlzGA
	uOmhgpKaOQLE8Kj5bq2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2n9-0000000B4ip-1zuK;
	Tue, 22 Dec 2026 16:32:47 +0000
Received: from mail-dy2-x0b.google.com ([2607:f8b0:4864:36::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2n7-0000000B4ha-0RMV
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 16:32:46 +0000
Received: by mail-dy2-x0b.google.com with SMTP id 5a478bee46e88-33e48934fa8so303480eec.0
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 08:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957164; x=1798561964; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oG8IfqcUKtxMNP0uK6JkEcnzAMX8HL8xnEs8mSx+kYI=;
        b=hB8AMUWMtrtaNnZZ5bAW25AgdN/jfCNQ5jIwYh/c2/71FZFinHtRFKj2v1S0R8x/Ly
         84Czy0oBCDpcv4CSw23CG1CRDSzBTna0nd9xwvx5eFPXN5fttmrEHDEPpYp5DG4GbGdE
         fg2U6N4tpCgbkoifjy4qXFUGJCZK6gTqTGG8Le7QBTnVK5KfDKpUHID7QxsnHwMWWBVG
         kNAOU1RCtbZ6J6NUgnPQ9nYKiXTWOwt8YJn4nuywfLgY1sVaVe5il+mp9EysJP1TRHMI
         dYTntl6FztRethGRIpHrfcaX3N6cbDlAJJ8mE05g0fJH9bBZG1/zGWSq1oIR4SoOwxk8
         mo3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957164; x=1798561964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oG8IfqcUKtxMNP0uK6JkEcnzAMX8HL8xnEs8mSx+kYI=;
        b=G39k0Y/AtpELTPJYwESTiQn4XYvGzGTHOGiXp3idxhfhaFkpL5WjT71mx8Umo3K46j
         YB+/naJo84BUQdfeaqOq9GcMl5spbJREj5p8+vS3RLjrrm95z4ahHoXlNE7biefOLH3z
         TlAkImzI7eyLRxtSrZTN0u6bu4XmR0XAi9sfZk4j4l6KJ2ii1bjG27J+qK7C8Y+LjN/r
         NuXROIwJlTtdClpk2Ya2ZClxP7XkCVJMNZuGxCjnke3hVxAy+KYoiVt656q+/13ejJBv
         +LACiewuM3jf/K+y3JAILvx1VCD393VvSOyXMkGXjPH2uxG0blVXZEUucKmwEfPhrJvp
         7J5g==
X-Forwarded-Encrypted: i=1; AL+hErHLresGcBqYSvU+LW9r4C12tGYDq4zvlyxB1g6dGFqEKiBg06MsnRN4/uNoFBwutfgEEhIvwAXyvr8P@lists.infradead.org
X-Gm-Message-State: AB4q+uEFAuPxLnZgjbOVi6vksAa3WuTchHKNfzxIvcbFUrxAY9+gr+zh
	bBVrHWVMpOApVMyrfun9VC6ug1kFwY/7QVr2Tu0iwGQyztAHoaX5l4aZ
X-Gm-Gg: AZFdTZfN2Sd3mVAesGHyoyA8gKZHDXBtqmb8dS4TrQZTzD7clRMZ7iu1V7G1ZzlIJxG
	e+gJrDzIlyiGVrP2cK43+kb3lxZN9rQ5QeaGQdIWUPJPyjIyqdcZZzhAKZ116VudHgL25PEnkWj
	NsxiDmSirqCRkVuADJ5DHVEeYM/o8AiWCFWwOpQTs2JE++y5nvnYYDq6my4kiN1pLDoNBoZsDx+
	20hZAa4oxVfN34oeqarj6gwQIDx4Z6PFXyevRKLeUFEncO6Tptz5L1mQZMVcXct0Oc2tlCZfCxO
	5fjytPkUZyR7dvPE+hViWBjIX1A04wLMuhoER1Ru7o7XK1Foadmp6AuItTfTOQYhXvVqvFCTKKy
	fXBd8Vx9Vaj3lf64vT+uAhBlvTZ7ZtmOw4tbmF0Gh9N2vHsT/PKGyS7rbw/0aoPZdWGv4lGBMZH
	u942ZpViQsiKPEZPTP8BTmSPWjULpHa0358fBUSHUji+bpMyl4olHtK/4J8r/HOYH1DUGEWs/el
	hYgI+ysZQinIG5KMpvJwrAazlMa2vj3nkDs/9iwU1P2kEsKIEziBUqVD7rjXOtJZjVErnNOR7wP
	h1pzzZDM9+3AaB10XGyAMrnApJkALnKHavwd4CRcMvMSca4NjYW2vzHQE68I7vyhfZ7JnA+DK5V
	EUQ==
X-Received: by 2002:a05:693c:8844:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38b1834595emr2345665eec.9.1797957163948;
        Tue, 22 Dec 2026 08:32:43 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm34685943eec.20.2026.12.22.08.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:32:43 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Rahul Priolkar <rahul.priolkar@asu.edu>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	linux-nvme@lists.infradead.org
Subject: [PATCH 2/2] nvmet: hold su_mutex to walk the subsystems in discovery_nqn store
Date: Tue, 22 Dec 2026 16:32:22 +0000
Message-ID: <20261222163222.277985-2-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
References: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_083245_148210_702949BB 
X-CRM114-Status: GOOD (  15.21  )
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

nvmet_root_discovery_nqn_store() walks nvmet_subsystems_group.cg_children
to find a subsystem that already has the new NQN. It holds
nvmet_config_sem, but configfs changes this list under the su_mutex of
the configfs subsystem. If a subsystem is removed at the same time, the
walk uses an item that is already unlinked or freed:

  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: strncmp
   nvmet_root_discovery_nqn_store
   configfs_write_iter

Hold su_mutex during the walk. It is taken before nvmet_config_sem,
because configfs calls nvmet_ports_make() and nvmet_referral_notify() with
su_mutex held, and both take nvmet_config_sem.

Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
Link: https://lore.kernel.org/all/6b1199f2.775eecd7.38754.d3de@mx.google.com/
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested on 7.4-rc6 with KASAN and lockdep, in QEMU. Two threads write
discovery_nqn while another one creates and removes a subsystem.
  without this series: the crash above after 5 s
  with this series:    310242 writes in 60 s while 46767 subsystems were
                       created and removed, no report

This also closes the race between the check for the discovery NQN in
nvmet_subsys_make() and a change of that NQN, because configfs calls
nvmet_subsys_make() and links the new subsystem under su_mutex. After this
patch, nvmet_subsys_make() no longer needs nvmet_config_sem. Patch 1 takes
it there to be correct without this patch.

AI tools assisted with the analysis, the code and the changelog.

 drivers/nvme/target/configfs.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 34f57d0..684b0f4 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2463,6 +2463,7 @@ static const struct config_item_type nvmet_hosts_type = {
 };
 
 static struct config_group nvmet_hosts_group;
+static struct configfs_subsystem nvmet_configfs_subsystem;
 
 static ssize_t nvmet_root_discovery_nqn_show(struct config_item *item,
 					     char *page)
@@ -2485,6 +2486,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	if (!new_nqn)
 		return -ENOMEM;
 
+	mutex_lock(&nvmet_configfs_subsystem.su_mutex);
 	down_write(&nvmet_config_sem);
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
@@ -2493,6 +2495,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 		if (!strncmp(config_item_name(item), page, len)) {
 			pr_err("duplicate NQN %s\n", config_item_name(item));
 			up_write(&nvmet_config_sem);
+			mutex_unlock(&nvmet_configfs_subsystem.su_mutex);
 			kfree(new_nqn);
 			return -EINVAL;
 		}
@@ -2502,6 +2505,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	nvmet_disc_subsys->subsysnqn = new_nqn;
 	mutex_unlock(&nvmet_disc_subsys->lock);
 	up_write(&nvmet_config_sem);
+	mutex_unlock(&nvmet_configfs_subsystem.su_mutex);
 
 	kfree(old_nqn);
 	return len;
-- 
2.53.0


