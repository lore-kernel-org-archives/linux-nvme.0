Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0910606A31F
	for <linux-nvme@archiver.kernel.org>; Sat,  2 Jan 2027 08:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n7J+o2Cw;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oBjj3Hvu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HH+NnTJER9glMcp+hRrWzyOVy8kTBaj6aBbAOWCOVZQ=; b=n7J+o2CwEHLBAD/lkNjDR/9pl6
	X607c3Y4lpziSdJDiiQ7a726b4OFP+atZcqRwgq7l4r1cgSkou6AscMWrWl6/vf5TeTrzxktVCPCc
	9VwrjVVHrzPOrBjBKdoG0zl8IxkeVQZuGgo5Y4QpgQdSabKF5sgqZlwqsZVSWdKonOYqdVQjoA9sy
	n9Ttq9U5Z9nk4bm7S1XhSGY1lVgDblWjKHQRbO/QjwevZTjGfxv5spTnB+YgeLUOc/4HUZqN/XQOF
	FFF1zUVc1Fuwg1XwTld7otI5wo1w3aF/RpmgHnkCKoX0CpbYTHT8GiUNPR3ZPDtYHQkvvYO0O4l8u
	VSuBhkhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjuBc-00000002EtW-0uAK;
	Sat, 02 Jan 2027 08:10:00 +0000
Received: from out-213.mta0.migadu.com ([2001:41d0:1004:224b::d5])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjuBY-00000002Et8-3CTF
	for linux-nvme@lists.infradead.org;
	Sat, 02 Jan 2027 08:09:58 +0000
X-Envelope-To: linux-nvme@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7D77uZ6FS+fQdz+ATqHxl2yN053vEvyfJbnamVwbChE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798877394; v=1; x=1799482194;
 b=oBjj3HvuGs+jZWlFUSqdOUl22KmtWtuLo4JxEsBO68dP+vYSaehMKGBefsbjrpWN4v0K3qvL
 mXGLLLAQoXwpPanbo8eOYO60JURCj76UJNUPpv26iCJcH1TkX7I6WV9r3VOYuwQMjWXiG3EWq6B
 GyQXqRw7x6J8gDFhdq7HTBiY=
X-Envelope-To: linux-nvme@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 23eb344d54cde15b;
	Sat, 02 Jan 2027 08:09:54 +0000
X-Mizu-Trace-ID: 23eb344d54cde15b
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: axboe@kernel.dk,
	hare@suse.de,
	hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH v2] nvme-auth: reject invalid suffixes in algorithm names
Date: Sat,  2 Jan 2027 08:08:52 +0000
Message-ID: <20270102080852.3162-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_000957_199513_AF5395F6 
X-CRM114-Status: GOOD (  11.69  )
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

The DH group and HMAC name lookup functions use strncmp() to
check the supplied algorithm names.

These comparisons only check the length of the known algorithm
name. Because of this, a name with extra characters at the end
can still match a valid algorithm.

For example, "ffdhe2048-extra" is accepted as "ffdhe2048",
and "hmac(sha256)extra" is accepted as "hmac(sha256)".

Use sysfs_streq() instead to compare the complete names.

sysfs_streq() checks for an exact string match while allowing
a trailing newline. This is useful for configfs attributes,
where userspace writes commonly include a newline at the end.

This rejects names with unexpected suffixes without rejecting
normal configfs input.

Apply the same change to both the DH group and HMAC name
lookup functions.

Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
v2:
 - Remove the unnecessary linux/sysfs.h include.

 drivers/nvme/common/auth.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 1fdc4e4ed0b9..50ef482ef5a1 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -78,8 +78,7 @@ u8 nvme_auth_dhgroup_id(const char *dhgroup_name)
 	for (i = 0; i < ARRAY_SIZE(dhgroup_map); i++) {
 		if (!strlen(dhgroup_map[i].name))
 			continue;
-		if (!strncmp(dhgroup_map[i].name, dhgroup_name,
-			     strlen(dhgroup_map[i].name)))
+		if (sysfs_streq(dhgroup_map[i].name, dhgroup_name))
 			return i;
 	}
 	return NVME_AUTH_DHGROUP_INVALID;
@@ -122,8 +121,7 @@ u8 nvme_auth_hmac_id(const char *hmac_name)
 	for (i = 0; i < ARRAY_SIZE(hash_map); i++) {
 		if (!strlen(hash_map[i].hmac))
 			continue;
-		if (!strncmp(hash_map[i].hmac, hmac_name,
-			     strlen(hash_map[i].hmac)))
+		if (sysfs_streq(hash_map[i].hmac, hmac_name))
 			return i;
 	}
 	return NVME_AUTH_HASH_INVALID;
-- 
2.55.0


