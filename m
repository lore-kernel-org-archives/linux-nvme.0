Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4B5606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 04:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fv7wmK0g;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAlZpg2K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/pEydwGKYhPcEawL4Nmp9786DkAC5kJRRGyBNBg5DD0=; b=fv7wmK0gHxyuBSEQcxs+NaaIW6
	UQH3wN7/LUHezog1uwmMFJVGHy5FVsGNgYN/w4TqOsU2ZdmHTa//IncAbBSNR8Dq9vc7DJ2AA+ZYH
	VCz487egboXT/n8TtAgm+PmhAnGL73UZbIW9GB0psc1X3K5uZN1bczAW9cvA4qzCEqIPsLu8g4LG0
	m4JSNQcUvOa5eRma/NgFw6vpJQAcBior1Is+EvgCDoIWDlQvxWawWwn22ZBQUeYqJ7XsJP5GkrRuB
	O2tf9Sn+PloMuN8+ut6JwEJlLOS9QbafdDIWnSh4oNOnkrpvfod3lmhd/1thlHqEQdv0wJ9wOwRRI
	z4OdfXMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJNT-0000000GyoE-3YnQ;
	Sat, 26 Dec 2026 04:27:31 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJNL-0000000Gyns-0Syy
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 04:27:24 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-387486ad5abso7036804eec.0
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 20:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798259242; x=1798864042; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/pEydwGKYhPcEawL4Nmp9786DkAC5kJRRGyBNBg5DD0=;
        b=yAlZpg2Kpi/M+wnsAohV2aaPijLoa4dz/JQaB1fKpJo6JxukHolZKeQPIfaNxZegYK
         uFdhWy3qJz49uYrg14ANgK5/j11TC+/oA+QjMxyuXSkyIc0Q2GrZzNkVgtZYnM3uXH5r
         QweupFEJ4PGYdYhZOh5bCrOx28yHv6wY2eB+DH6wteqxLj6tCDUC78W3DyC27c9+ovBj
         CbNVG/jiCR8ellwXb9oMOC/gZPcfHLtXdfZloCVevO17Mu43NjGub8RTBS7fVy0srR7g
         UIx9JtNE5cd95BrBLgZgj31wgJiLeP3wJxS/o8RQJkaw43e1H7hvKLDFU9+sqBMI16Db
         UIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798259242; x=1798864042;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/pEydwGKYhPcEawL4Nmp9786DkAC5kJRRGyBNBg5DD0=;
        b=uR/g2Pg+AD1SS+nd+tsxkA+STk/v7EflnXPrnkjTH6q19rcpaVmb69+oufwXowl/+C
         XxFzC+pYL1eUARcIfQRRLlJ1hac6xMTJY70hdH8w2radF2e6lB41TtsIbBnYAKV8INeP
         6+6qQhZoZ1cLgFEQcP40+eo+lwqmxweHZmVO2Jp/YvdBiwKuTyV8BlNUl5YMkcN2uzaZ
         j2F3YSBbqHxUSeu4UGlUrvyMm3U6FRUx5a3losbMQz0uE4qfRnY16XkL0T10WbyXfWhw
         pybLp5RAOR8Bt+neWfOizJXDHLsYeoPRqXRoqJx6KE4w3BzOC/wb/EJsvRNN+OhXv+1U
         K2wA==
X-Forwarded-Encrypted: i=1; AL+hErERCGpWCKEh3VEvT7Rauu2rARnrvQg74VKohA/Ca0jHAOblAZxnZne9a7H0UZERsikU1H7tGE4dCTks@lists.infradead.org
X-Gm-Message-State: AB4q+uGjwvZeKPeTW/LXn+wRp2PcmwA3aHL5I/r5sup6DJV9tv20qind
	JU04tPuQDJAxBnIYQTHmlkSB2Y2NTiAVoeG6XPtdolRJR65Z240r9m0t
X-Gm-Gg: AZFdTZdHn3VYDzLKvJ3kMY9WzbIwW2ychu7to3NTB22CzQd0YH05Pjv0FrAftOUMVLI
	BnFJVcU0ISBeY+D8vFAxeaj6ZSlPZjHhUwSSMEDDp7wl/w9SxbFkrOrn0Msh+3l2YPEF4lIQt5W
	qjp8DeTT1aBJ5YmwGRAH3jRx9XfVDdrMSBacK/lU8Dsqaai/YZGbvXCivdEhifn48RVKAJsZH/D
	Wj2U8Bvg/E7PjOLDaP5qPX/GJ3zdGehA4DQrvpqAfT5DB19rFiqRy0z3FWGJ4bfwma/ShhxrD9V
	Bj0FEH8ULnXqW3uHOc5xnSbol7e1w0PvFrwubTHRFDB8TmqIPqNt1EdvYMjJzt0wONZ7OpcbZSh
	Ve147iRftgG5GZeLTJJUJ3J5NSzCm2uOy+JJTazJzc+FVyUVU67UvpGMsP7W4xzgq9ADhuuKbrx
	3vM9o39xnEex3Ubycg9IBtj7g7hN9eYGHd6mrqtKspbwBy7uWm/337++8c2QgBjnzjZYdqtupwK
	hyYt77V/bqaHWkWZ9G1ewYCwxA+bGQPl5e4enClQqvvJE9AFfZ/zUlCypYPp9Befa3LVXK9DAqe
	OEpOsPMisXy2JOt0JGqZxJX+rdEuJf2aM/ZOMqj5JtinabBK0XAQ3ri7/SLxoHWKBfJZ9ZPtncH
	BbynmcVOs52BPmUbCigpgG4ypH62gdXjCRrpKksegmBjeHx35Sg6alA==
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38b2787add3mr18388795eec.26.1798259241573;
        Fri, 25 Dec 2026 20:27:21 -0800 (PST)
Received: from greatness.localdomain ([117.196.249.78])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm29855767eec.28.2026.12.25.20.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:27:21 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de,
	sagi@grimberg.me,
	kch@nvidia.com
Cc: kbusch@kernel.org,
	nilay@linux.ibm.com,
	rahul.priolkar@asu.edu,
	zhangjiayi1014@gmail.com,
	linux-nvme@lists.infradead.org,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: [PATCH v2] nvmet: fix use-after-free in model and firmware show callbacks
Date: Sat, 26 Dec 2026 04:27:02 +0000
Message-ID: <20261226042702.6583-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_202723_183640_4AA44755 
X-CRM114-Status: GOOD (  12.34  )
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

The show callbacks for attr_model and attr_firmware print the string
without holding a lock. The matching store callbacks replace the string
and free the old one, so a concurrent read can access freed memory:

  BUG: KASAN: slab-use-after-free in string+0x476/0x570
  Read of size 1 at addr ffff8880088a2e40 by task bash/226

Take subsys->lock in both show callbacks, as the store callbacks do. The
model number callback did take it until commit 0d148efdf0f0 ("nvmet:
allow mn change if subsys not discovered").

Reading each attribute from three tasks while a fourth rewrote it for
20 seconds gave 3212 and 3152 KASAN reports. With this change there are
none.

Fixes: becc4cac309d ("nvmet: fix memory leak in nvmet_subsys_attr_model_store_locked")
Fixes: 68c5444c3172 ("nvmet: expose firmware revision to configfs")
Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
Link: https://lore.kernel.org/linux-nvme/6b1199f2.775eecd7.38754.d3de@mx.google.com/
Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
---
Changes in v2:
- Drop the discovery NQN change, so that it can be merged into Jiayi
  Zhang's series [1], as suggested by Nilay.
- Retested with KASAN and lockdep: no report.

v1: https://lore.kernel.org/linux-nvme/20261222113709.243813-1-soumyadipsaha1990@gmail.com/

The fix and the test script were written with the help of an AI assistant
(Claude). I reproduced the bug and tested the fix in a virtme-ng guest.

[1] https://lore.kernel.org/linux-nvme/20261222163222.277985-1-zhangjiayi1014@gmail.com/

 drivers/nvme/target/configfs.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c60d6c8949d..e31f11cac99 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1630,8 +1630,13 @@ static ssize_t nvmet_subsys_attr_model_show(struct config_item *item,
 					    char *page)
 {
 	struct nvmet_subsys *subsys = to_subsys(item);
+	ssize_t ret;
 
-	return snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
+	mutex_lock(&subsys->lock);
+	ret = snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
+	mutex_unlock(&subsys->lock);
+
+	return ret;
 }
 
 static ssize_t nvmet_subsys_attr_model_store_locked(struct nvmet_subsys *subsys,
@@ -1737,8 +1742,13 @@ static ssize_t nvmet_subsys_attr_firmware_show(struct config_item *item,
 					    char *page)
 {
 	struct nvmet_subsys *subsys = to_subsys(item);
+	ssize_t ret;
 
-	return sysfs_emit(page, "%s\n", subsys->firmware_rev);
+	mutex_lock(&subsys->lock);
+	ret = sysfs_emit(page, "%s\n", subsys->firmware_rev);
+	mutex_unlock(&subsys->lock);
+
+	return ret;
 }
 
 static ssize_t nvmet_subsys_attr_firmware_store_locked(struct nvmet_subsys *subsys,

base-commit: aa83af9da4f65d3b75e0c7c1012d1423918c45ce
-- 
2.53.0


