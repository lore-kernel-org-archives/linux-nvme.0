Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7732D606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a1ji9AN3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NviAFN36
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r51K6fhoGeealAfFSRB9m7liRg3WoynncB+B8KHBq0I=; b=a1ji9AN3BApsq9
	y8T4OF6C95pHo9J3SbQVLvEIp8cqjsKejYdUWt8G69j3/bosWpPkFAF8n5B98DV3S6SF5wTJUpzS6
	AjC5j6Y3BZEr7O8Z3WgrzxJ55XQjCd2qROuwz9SEASMYAPRCitNyNIjE4MPLcYPiKoXq9QM0wV5ih
	/WPDbz3JeWD5Tg753M5E6nWnfjn6I2PO6xqQiagB6fN9977t2F10l9RObHTk8XlkAjSaGkqCzbCxC
	MkVAoDOhLQssBfQZZLmqXkErv97dXcgSDm3xdPSV8CiHiymCFA61rZhc4NaGEbDtywMNrmXyjlWjL
	/74E0wfSVMOhGxiu8BSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6b-0000000HBL7-33b1;
	Sat, 26 Dec 2026 08:26:21 +0000
Received: from mail-dy2-x0b.google.com ([2607:f8b0:4864:36::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN6F-0000000HBCG-1skj
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:26:02 +0000
Received: by mail-dy2-x0b.google.com with SMTP id 5a478bee46e88-38ada2def17so3548599eec.1
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 00:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273558; x=1798878358; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r51K6fhoGeealAfFSRB9m7liRg3WoynncB+B8KHBq0I=;
        b=NviAFN36TNHiThaa3nWrH6CeK9LX90Hq8r/RHBEnpuP1lO+UuOkoRG1+MOdvVfhXNG
         EIlR/Qk/8/txAzUFgtdiRIceK1wSOHDzRo5sEauY5/cJBFzXkzXUreYhfuJEkfLQ06MF
         A2995eEVo0EbEr4CZroTAmHMy4x+h1BypZgfnH+WO9FE3Q8TYo6tH+4ZCMPkNjA+oFnu
         y3alH/kR9PrCheloVRiqsmCXckNaPiPJndm58mXs+NY122yFm8ZNEtefKy/7zNrd5j+U
         8kkoTtbuh5IRew2TJmqe9GlgCZwADEj2H7hzXKct/PtZ+/dYFKaalZD8o/DVcqZGuzRu
         lYmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273558; x=1798878358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r51K6fhoGeealAfFSRB9m7liRg3WoynncB+B8KHBq0I=;
        b=ap9zq/lEVOazzF8EtB1BHRUQvzhL4i/V71OuCkJEHGrPDNSB4mssCfkVObTyxbrOHG
         6+waSfgw0jFnoEE4EpAWhCZKzdvjwsmX1EHKmf/PG2uLhtIHageR4TWIA8nSZ/n1dwmD
         dDN1IkWSb6hmn7jdWpDY3CChmb5zYR9gn3LQVzEHmL/jq+sDHcSNcQ4hizLSf3jJdAK3
         iKCeuDKvUdPSnUID1vmPLU5OZwprgwTeaLvpbAto/pZiP7/relFT9RFD9PMoPSVZiuzL
         vc6RreUeeFixGlh3+6LICtR1kNOuAHCe17pkPU3hqR09ASHj0e6bhfuQgQ47t/7SLXFs
         2IpA==
X-Forwarded-Encrypted: i=1; AL+hErG4rlrNnL8IMYchJDl9dwH3SN9KnbwC4mPza07383obtM2phGGLDqo45OaGPlxGMyOwQPN1+n3KbCMl@lists.infradead.org
X-Gm-Message-State: AB4q+uHK0DCUEcQy0zbM8Ba2knY+CfltT0JAR6+e9WYuK6s7qlY/YtOl
	+9eg4W1e1qE0jBwBMmYvNmX2MEUdL0sMBj5tunEU3qnjJk5Vz6zebUMv
X-Gm-Gg: AZFdTZfiaJYI0UqbDb8wh846b9p7LDRe6j4StGtM6+M21QbJ3y+BVUH2AJyMvHG8uQG
	X6f8NQlJmVUcQEUp020MYK/4O7oQi5Uzk0bl4yxhUOv1sLaLMgwCtfElowN6y3qCreZ/0xG1kbm
	UvH6d83F9tTov1FPzmdpbcRpLdZNX1L5wzwFfAO5dy90se3eyHw496d4n2BKi2ZBXz8uqlJYFm1
	KRhNIlivtgP5+8VAv5YZrG/Z7q352KIFrZxZkuJAq+VBH30sPmyYtdujbpFepCiknpqum3VxNvl
	GqSLHuRkhAetY2VaDoQIJoUXUNabwj+eKAG7jqnYXp5UQp/N1i4yZmoI6SPKbxDjgzBHrOAxAcw
	xDUEv3WCFZnAQxCKugGP3rGAWinhZVycaumwsbopXZ2E7Jy+zZ9bN2G0oM1f+2rh2vt92OoIq0F
	ZvLodAGuuUAekqS+pQle7ijhGLS7k45wA+YZcJXdYDO10E4u6FdIgaPumVpvEsW7W69oBb3kRq6
	tqLkkC1QeevydIY17fk+04JmbZeXEZ2kSQPyry8uMyDIikZMK2bZ+nk9uWMcDaZ6x1xTq2J5HDS
	QDMdBGruFGuZnCM8yoqOsLqOaOV4zWsvY59z6impIPAcYozttrLi5vFCmje3va2IqFFuT3giJb+
	0FQ==
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr20953828eec.3.1798273558469;
        Sat, 26 Dec 2026 00:25:58 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm36201710eec.1.2026.12.26.00.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:58 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Rahul Priolkar <rahul.priolkar@asu.edu>,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2 2/2] nvmet: hold su_mutex to walk the subsystems in discovery_nqn store
Date: Sat, 26 Dec 2026 08:25:42 +0000
Message-ID: <20261226082542.2088952-2-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
References: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002559_585879_3204DD8D 
X-CRM114-Status: GOOD (  16.44  )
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
Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
No code change in v2.

Tested on 7.4-rc6 with KASAN and lockdep, in QEMU. Two threads write
discovery_nqn while another one creates and removes a subsystem.
  without this series: the crash above after 5 s
  with this series:    292950 writes in 60 s while 43851 subsystems were
                       created and removed, no report

This also closes the race between the check for the discovery NQN in
nvmet_subsys_make() and a change of that NQN, because configfs calls
nvmet_subsys_make() and links the new subsystem under su_mutex. After this
patch, nvmet_subsys_make() no longer needs nvmet_config_sem. Patch 1 takes
it there to be correct without this patch.

Shao Mingyin's patch changes the name comparison in the same loop:
https://lore.kernel.org/all/202612242138164953SuiYPW1U1chMbOw0THL5@zte.com.cn/
It fixes a different bug. The two patches have a small conflict in the
context lines, and both changes are needed.

AI tools assisted with the analysis, the code and the changelog.

 drivers/nvme/target/configfs.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 5f0f66d..9a848cd 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2463,6 +2463,7 @@ static const struct config_item_type nvmet_hosts_type = {
 };
 
 static struct config_group nvmet_hosts_group;
+static struct configfs_subsystem nvmet_configfs_subsystem;
 
 static ssize_t nvmet_root_discovery_nqn_show(struct config_item *item,
 					     char *page)
@@ -2491,6 +2492,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	if (!new_nqn)
 		return -ENOMEM;
 
+	mutex_lock(&nvmet_configfs_subsystem.su_mutex);
 	down_write(&nvmet_config_sem);
 	list_for_each(entry, &nvmet_subsystems_group.cg_children) {
 		struct config_item *item =
@@ -2499,6 +2501,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 		if (!strncmp(config_item_name(item), page, len)) {
 			pr_err("duplicate NQN %s\n", config_item_name(item));
 			up_write(&nvmet_config_sem);
+			mutex_unlock(&nvmet_configfs_subsystem.su_mutex);
 			kfree(new_nqn);
 			return -EINVAL;
 		}
@@ -2508,6 +2511,7 @@ static ssize_t nvmet_root_discovery_nqn_store(struct config_item *item,
 	nvmet_disc_subsys->subsysnqn = new_nqn;
 	mutex_unlock(&nvmet_disc_subsys->lock);
 	up_write(&nvmet_config_sem);
+	mutex_unlock(&nvmet_configfs_subsystem.su_mutex);
 
 	kfree(old_nqn);
 	return len;
-- 
2.53.0


