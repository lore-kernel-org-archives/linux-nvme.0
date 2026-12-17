Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CEC606A31D
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 09:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ysdo587U;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mPfzZB1u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AwUFVnCF+gowtneR3a0OlviMP2ZPAoyz+iisMb/+vOc=; b=ysdo587UZWaFyQ
	uJyM3ecMT/k8meWqDjROjSb8ir/cSl9W6S6t/S2rDxKutAz8rpOxHB3MiqCqxY3Wc33B6FVeY3Xlc
	MeMtc3mSpAMUq5VwUQ1YSLQ5UauVy9LKKxEGGivOmX0ed+xKUSoSOZblOd4DAFglLjy2bcFtK+DuO
	cevEP/2zKme79GFsX+gtxQcAV2a9USKfYLTds0vSklGGQxdAgFDt0slQXxDJb1QBeLRrNM2FickCv
	gCu7ce1q7/fcTMLg4fhwariYj+M+jlqI38lILQ6dKZ1V/jjxBiaAvW+vVnkrQ4acuQWDc1acLj28M
	lo8ZNoBQKkBlOG4iuMAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe85B-0000000GGz2-1Y5C;
	Thu, 17 Dec 2026 09:47:29 +0000
Received: from out30-132.freemail.mail.aliyun.com ([115.124.30.132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe854-0000000GGqg-1iho
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 09:47:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797500840; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AwUFVnCF+gowtneR3a0OlviMP2ZPAoyz+iisMb/+vOc=;
	b=mPfzZB1uSFJuzxoX/6EWhCqKEY/iVsRiqD9tbAAxPz1id3qgBJLnB1xDoAZ2XzybS0e5JuMqTKyk1XTjnUiwWsvFrB00CkhQhyofBLgUSpVqEUAFf8A+BmouLLJ4BWPegp+4F74w/evzyxrU+Nk/g8vkKs4RqRlIuslagFtXcNg=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R571e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHbKdBX_1797500839;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XHbKdBX_1797500839 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 17:47:19 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Wagner <dwagner@suse.de>,
	Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v4 5/5] nvme: add a tracepoint for I/O without a usable path
Date: Thu, 17 Dec 2026 17:47:09 +0800
Message-ID: <20261217094709.2815517-6-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261217094709.2815517-1-kanie@linux.alibaba.com>
References: <20261217094709.2815517-1-kanie@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014722_620347_475BFC14 
X-CRM114-Status: GOOD (  13.01  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When none of the paths of a namespace can take I/O,
nvme_ns_head_submit_bio() either requeues the bio until a path is usable
again or, if no path is available at all, fails it.  Both cases are
reported with a ratelimited warning, so a burst of requeued or failed
I/O leaves only a few lines in the kernel log, and the trace does not
show that the I/O was held back at all.

Emit a nvme_no_path event for each such bio with the action taken on
it, the sector and the number of sectors.

Example output:

  nvme_no_path: disk=nvme0n1, requeue, sector=1234, nr_sectors=128

Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
---
 drivers/nvme/host/multipath.c |  2 ++
 drivers/nvme/host/nvme.h      |  5 +++++
 drivers/nvme/host/trace.h     | 26 ++++++++++++++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 45920cf019d39..f23b41b7bfbce 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -598,6 +598,7 @@ static void nvme_ns_head_submit_bio(struct bio *bio)
 		submit_bio_noacct(bio);
 	} else if (nvme_available_path(head)) {
 		dev_warn_ratelimited(dev, "no usable path - requeuing I/O\n");
+		trace_nvme_no_path(bio, NVME_NO_PATH_REQUEUE);
 
 		spin_lock_irq(&head->requeue_lock);
 		bio_list_add(&head->requeue_list, bio);
@@ -605,6 +606,7 @@ static void nvme_ns_head_submit_bio(struct bio *bio)
 		atomic_long_inc(&head->io_requeue_no_usable_path_count);
 	} else {
 		dev_warn_ratelimited(dev, "no available path - failing I/O\n");
+		trace_nvme_no_path(bio, NVME_NO_PATH_FAIL);
 
 		bio_io_error(bio);
 		atomic_long_inc(&head->io_fail_no_available_path_count);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index ed540acd345b2..c6fc3ca88af5c 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -279,6 +279,11 @@ enum {
 	NVME_MPATH_CNT_ACTIVE		= (1 << 3),
 };
 
+enum nvme_no_path_action {
+	NVME_NO_PATH_REQUEUE,
+	NVME_NO_PATH_FAIL,
+};
+
 static inline struct nvme_request *nvme_req(struct request *req)
 {
 	return blk_mq_rq_to_pdu(req);
diff --git a/drivers/nvme/host/trace.h b/drivers/nvme/host/trace.h
index e059aeb6c8bae..64a30ef839fb6 100644
--- a/drivers/nvme/host/trace.h
+++ b/drivers/nvme/host/trace.h
@@ -271,6 +271,32 @@ TRACE_EVENT(nvme_ana_state,
 #undef ana_state_name
 #undef show_ana_state
 
+TRACE_DEFINE_ENUM(NVME_NO_PATH_REQUEUE);
+TRACE_DEFINE_ENUM(NVME_NO_PATH_FAIL);
+
+TRACE_EVENT(nvme_no_path,
+	TP_PROTO(struct bio *bio, enum nvme_no_path_action action),
+	TP_ARGS(bio, action),
+	TP_STRUCT__entry(
+		__array(char, disk, DISK_NAME_LEN)
+		__field(sector_t, sector)
+		__field(enum nvme_no_path_action, action)
+		__field(unsigned int, nr_sectors)
+	),
+	TP_fast_assign(
+		__entry->sector = bio->bi_iter.bi_sector;
+		__entry->action = action;
+		__entry->nr_sectors = bio_sectors(bio);
+		__assign_disk_name(__entry->disk, bio->bi_bdev->bd_disk);
+	),
+	TP_printk("%s%s, sector=%llu, nr_sectors=%u",
+		__print_disk_name(__entry->disk),
+		__print_symbolic(__entry->action,
+			{ NVME_NO_PATH_REQUEUE, "requeue" },
+			{ NVME_NO_PATH_FAIL, "fail" }),
+		(unsigned long long)__entry->sector, __entry->nr_sectors)
+);
+
 #endif /* CONFIG_NVME_MULTIPATH */
 
 TRACE_EVENT(nvme_sq,
-- 
2.43.7


