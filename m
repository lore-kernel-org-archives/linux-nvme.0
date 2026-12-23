Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AB2606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 23 Dec 2026 13:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kRqX5gKy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLK+C3JH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=; b=kRqX5gKyyiGq9lSaXDWHXcDsAf
	V6OePWeJ7TTt1g8ishGsTqoiKVCrQRiI0HOXjwCg7XqIHB60lwLHByUWW3FIv6/WoW2tjN8QO563l
	w1ufq2VWUg5y0EVScuK9qWftSGkvqQ4YvEgmEGYt8BcVLTcnTQKRGyFSEZSKA5/MajUct1CDJyHqw
	ZzD3KWvcPvRSxCzVZZm0NIbFTHa6nQTT9tv6ih62S8n7I1VABiEPMNdndXUboXr3wUKlQ5Dw0WNPV
	wZTkzfoCTal+HC9H6Y2es9IFrxrZp9M9rGlrTvXU3aE96dWuE3v3X+tFYzGtgY1L1oUkfSDeBNy5V
	M/KkcEJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM1x-0000000DQdx-1WJf;
	Wed, 23 Dec 2026 13:05:21 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM1q-0000000DQdQ-3VY3
	for linux-nvme@lists.infradead.org;
	Wed, 23 Dec 2026 13:05:18 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-ce41378f809so1496537a12.1
        for <linux-nvme@lists.infradead.org>; Wed, 23 Dec 2026 05:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031114; x=1798635914; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
        b=NLK+C3JH6iQHtFsF7ziSSWDs+Wy50XdXJ6RiJt8Gec0H/rrWH9IVr5Yc0onDqoh3d9
         zPGihMmmw8gK+ldo8y4rKgQO8Nhcr5q8unqNdmj+uPkGOafQWe6jbjp//x3jv1FngUbg
         pzvhrcjXpCdyPbph9F9SvRVRNgYLbOkJNF1tGxzEjSmAwDfILAQA7WSc0ss42TlxMZmY
         DUxnThFYRblY0KWV+ujBVj+8v8XfytjfjdeMZKI8Axi+2ltb9Wx9sxGO6V1C2Z2sHZ6f
         1QW85d2BgA9g6kfvZBeKaYvnCT/Xp1OoRrBrIuqB2BS/IFr1A6C6AomOoUE5au8UVu3f
         D/Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031114; x=1798635914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
        b=qGdIAuybxO8OwJ+2j7qeNuGcwNXwoXCMmzh2YMpApnCZibRiV6uvJJPHsyV7EeRbMn
         iArgYSCUe0DCbeOtfzi7gxEiZ1T5FNqVp8lhN7/9FXDzAeY+Dwfb3KdILGUGbaw/8/Gk
         YbLBfMCFBpyo9jgHoTLId5MBvSNBnuAjMfhbwfQrJ1G4rwVjnH6s/bBdf/0FEmzVWonG
         2yrDnxnNl/jV6veZIKvWpKSXFMfjj7/j3xCJq8i++F/iBJYd0om5aREY3HmG9mRWm/MS
         g7GM7CCre9fhEwhkUAh1eQPHNd/o3HjFxO1vYXDxLljvK8F6+8p5+CQUVSvBdTdukQdz
         RiAQ==
X-Forwarded-Encrypted: i=1; AL+hErH9ebiifIZdghYYnL1NLp7lbfbxUO+MF9vnaf8XrUGwXjsnlgW+sXcYdRnfA4mqm1faQDywVH7+e1+Y@lists.infradead.org
X-Gm-Message-State: AB4q+uFl1kNWDZDizU9D2Pz0PwUtoLJ8xvzDyK9s9b/QqBNRWDfPYRHQ
	84BdPou0jmAIpbyC8NnmBs3y6gIBdDdB9lkYA7m59Wqh/H6N8hjet7NH
X-Gm-Gg: AZFdTZetHGPwhMlQxgn8K4qsb0ceD0G+HXoVHkdOzbHd3jFFn1a6+FXtCvz68fFRJSk
	+D5ZHRQ0bxUI94f0BGuX4z7tm4Lx0fOlc2Lo9/P+CT5v9OCjarFArEwV9vdGlaTht0irgMk31Jq
	w/ROyKuu67E3mpSfnOa4JqnB8yUrSvleGKZFPNCFZYma6H9NCj+/cQKf9iZ7nmT7O8+g/+O9nYM
	ky8L/7nSqfvFblEl8av8MvjXZO3wsQu229mMX3Os6prUlaxlRvHJrr4s9S1aUdcOtVWIDdrWRgD
	qpl0iBKc3ja1QZn0X9kSlA02+UmNtpaIqp7G+GygkU/podhCt2gmq7e/dwRAX66k5binjUGtnJB
	DKIcruxzZOEou3PyaVeVfuxIjQ/P/pp070P5gphenYbCuTPN03YU/G/CStAygqyPGr9Zpgbg7Yo
	0FaWLzoHp/8woLn4BBjL4EYe7lfsjkGGTTqBClCg6sJVSnSCx6qrLXgeZGKzi++NgspbCUUqWiy
	S1UbwErD0s3Mqt1mYcmf2cE24iMHjq7+cC1qd/jp1sWDmx/3ZLQWqwZow/v9dDbDfkT5joNb7Ah
	EJ+riRgzJZvfUuLCUdNeQQRDVd/6HmzIkYdiVGAL6R2gXqb+7rpNBrgdUcECvczLNwmpi3I9QSM
	/csXwzTHziUXH/SAb/iubHHd8Qoux1domqkD/NktkC6ltQ89xjjV96BegV9+jAd8S3paA3XL/U2
	d5YJo/nZNBI1tXN/MDifAfSt/EB9xW0Ug=
X-Received: by 2002:a17:90b:3849:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3bbbb440e35mr5365767a91.17.1798031113630;
        Wed, 23 Dec 2026 05:05:13 -0800 (PST)
Received: from MSI ([182.10.71.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm13295343a91.2.2026.12.23.05.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:13 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: make the DH-HMAC-CHAP keys in configfs readable by root only
Date: Wed, 23 Dec 2026 20:05:02 +0700
Message-ID: <20261223130502.1953-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_050514_874711_9A942BFD 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dhchap_key and dhchap_ctrl_key attributes of a host have mode 0644
and their show functions return the key. Any local user of the target
can read the keys of all hosts, and use them to connect as one of the
hosts or to pose as the target.

Use mode 0600. Writing the attributes was already limited to root and is
not changed.

Commit bbca7c312ab2 ("nvme: make the DH-HMAC-CHAP secret attributes
readable by root only") did the same on the host side.

Tested in QEMU: without this patch uid 65534 can read both keys, with it
only root can. dhchap_hash is still readable by everybody.

An AI assistant (Claude Code) was used to assist in finding this and to
write the patch.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: <stable@vger.kernel.org> # 6.1.x: eae324ca6445: configfs: Add CONFIGFS_ATTR_PERM helper
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
This also applies to nvme-7.5. Hannes' series "nvmet-auth: parse dhchap
key from configfs attribute" (v12 10/11) changes the lines right above
and keeps mode 0644, so whoever comes second has a small conflict.

 drivers/nvme/target/configfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 0e69aa2fd8c6..255b186b16cb 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2263,7 +2263,7 @@ static ssize_t nvmet_host_dhchap_key_store(struct config_item *item,
 	return ret < 0 ? ret : count;
 }
 
-CONFIGFS_ATTR(nvmet_host_, dhchap_key);
+CONFIGFS_ATTR_PERM(nvmet_host_, dhchap_key, 0600);
 
 static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 		char *page)
@@ -2296,7 +2296,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_store(struct config_item *item,
 	return ret < 0 ? ret : count;
 }
 
-CONFIGFS_ATTR(nvmet_host_, dhchap_ctrl_key);
+CONFIGFS_ATTR_PERM(nvmet_host_, dhchap_ctrl_key, 0600);
 
 static ssize_t nvmet_host_dhchap_hash_show(struct config_item *item,
 		char *page)

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


