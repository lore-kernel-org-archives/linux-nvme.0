Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DCD606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 21:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Yjd+czbo;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mT790Q+N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pmBAvtV/WOPx8MXQts4v+FFVYgWpqJ7xAPATv4Wd9N4=; b=Yjd+czbovRjm5MDe4N3Z8P2qSL
	5kERcm7y2v737ssmWLoNiXkx9HdxmFj2Fyr8DBHDHhLkTqD5SU0pYNDnL/AGUUA4TWV192oEmVa32
	YVFWyPJ8DBE4mRmdIr66l0JvwrOYfC2Id0hNKd9YIOJqyL6CCsYIfPvZ/k7Se1ta9m/OBFbWtBBEE
	RuUyz//V/G0UR5fTf8kkMHa6wU9xSAIk7a4F+OuFNLHkVNeaOulol+I+UjRHZOhfuR4UT3GBBOeyf
	gc7zIiaWQ062UTxQ0xNpiOmj4Lk841IzcnIT4noyxoYXM+C6WbVCymLBIo68Dwk862j7yN4Q+90pl
	zJyG/RbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8iH-00000005qqH-1GoR;
	Mon, 30 Nov 2026 21:15:05 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8iD-00000005qpZ-0D7L
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 21:15:03 +0000
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKVZXj550811
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 13:14:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=pmBAvtV/W
	OPx8MXQts4v+FFVYgWpqJ7xAPATv4Wd9N4=; b=mT790Q+N2p2m2V6HX8FymEcrV
	aRgx+wULXnsw47j9Ic9eLEMBV35W0ZiWZtk3H/3fPXSSUK/nBavcK51YRsvDmHUf
	5yQb7ACnznBylGuBDrrROp3zd/kHGMyf/wPa0pFlsvXscZbBHIvTN7cHoZz2ko+k
	nYXWGaHmAYOANsfgMNeFqHWTBq0UJ7B47lsi6EkNep686ii/On051IJvY9WkD+//
	EoEEUjSuLnyAG8mkGTTM2JvbWudbiW1lfUwg44ftmsWboePLIbTmx4zc0sZt37S2
	A7V0gRfGajFOAhKmXC4aR4j5L9KTRPl7FrW6sZHJ9b28Ega+3HAnAWKCvTJ7A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j8hdnsj7u-14
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 13:14:59 -0800 (PST)
Received: from twshared9679.03.snb1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 21:14:55 +0000
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 841882FD10906; Mon, 30 Nov 2026 13:14:39 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-nvme@lists.infradead.org>, <hch@lst.de>
CC: <erwanaliasr1@gmail.com>, Keith Busch <kbusch@kernel.org>
Subject: [PATCH] nvme-multipath: flush every path that completed writes
Date: Mon, 30 Nov 2026 13:14:38 -0800
Message-ID: <20261130211438.556153-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-FB-Internal: Safe
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NSBTYWx0ZWRfX+BM/Ji6mtfTJ
 wfRGIwj/ql/rLM7qrG0INh1G2ChZVTcBpkqATNy9aEDF+fQ27o+VKoPT7BPnklZmVKHPsH7y6aH
 ovCDnAQCKXfKi8mqhNZi/3ncwQsJldY=
X-Proofpoint-ORIG-GUID: 6XgR0RToyncOCJXn4zqBW5yxz-Ryu7w0
X-Proofpoint-GUID: 6XgR0RToyncOCJXn4zqBW5yxz-Ryu7w0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NSBTYWx0ZWRfXwVVo3KjXaDE3
 yPhnsEyHGrKeyMvra98B+n6wMIiJ5PMAcM5xWCtCYG01XFkIy0NEPFtTx00egW6i0QXHNmsZyft
 FToNnZhs9BVYq8ndA1SjYrbAMyitSscbx5I39Wao7hMwmgDV7+QCHbctTLaRQwaxJA6h7jeYWC5
 tQ89ws8YLvHxqooiSjq5c6QtXqH5oe4HEvq0869f/qXJXf1vAYqKfoncCqw27ffWfKux3BLTLh+
 ry1BCYAmwgR+EX8MGO1KU4pHBZQ5kNR8BNziwRVLl0K2wq/g7cIHh9tsTBrSQlNf675vqEOzOGe
 YPAf4j03KL/PX2ooqeyQP1IjTwjlPrDFqVbK1dYsKEZxX9ZjreBsbMjhWzhrrzKZHcoqVt5gjuB
 iiMOU5u62wOKqme8VjtnUwdfzazcyfc5leXSb4IwqjKx6UXypycugnjuyqjOLOZoo8XmeWMHk4I
 YuvoiBozsXJJUrz2cag==
X-Authority-Analysis: v=2.4 cv=PoQG/AM3 c=1 sm=1 tr=0 ts=6b0de753 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8 a=p7tfyQ_14NMlRl-2joEA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_131501_281036_F062A200 
X-CRM114-Status: GOOD (  15.63  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

The nvme specification says a flush commits data only for commands
completed by the controller, but the multipath head sends the flush down
a single path. Writes completed through another controller path are not
made durable.

Track which paths completed writes, and send a flush to each of them
along with the original.

Fixes: 32acab3181c7 ("nvme: implement multipath access to nvme subsystems=
")
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/core.c      |  7 ++++++
 drivers/nvme/host/multipath.c | 40 +++++++++++++++++++++++++++++++++++
 drivers/nvme/host/nvme.h      | 10 +++++++++
 3 files changed, 57 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index d602425e05295..25061a164f026 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -5628,8 +5628,14 @@ static int __init nvme_core_init(void)
 	result =3D nvme_init_auth();
 	if (result)
 		goto destroy_ns_chr;
+
+	result =3D nvme_mpath_init();
+	if (result)
+		goto exit_auth;
 	return 0;
=20
+exit_auth:
+	nvme_exit_auth();
 destroy_ns_chr:
 	class_unregister(&nvme_ns_chr_class);
 unregister_generic_ns:
@@ -5652,6 +5658,7 @@ static int __init nvme_core_init(void)
=20
 static void __exit nvme_core_exit(void)
 {
+	nvme_mpath_exit();
 	nvme_exit_auth();
 	class_unregister(&nvme_ns_chr_class);
 	class_unregister(&nvme_subsys_class);
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.=
c
index bd27a5355bab3..39531d8422293 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -203,6 +203,10 @@ void nvme_mpath_end_request(struct request *rq)
 {
 	struct nvme_ns *ns =3D rq->q->queuedata;
=20
+	/* a Flush only covers writes completed by the controller it's sent to =
*/
+	if (op_is_write(req_op(rq)) && !test_bit(NVME_NS_WRITTEN, &ns->flags))
+		set_bit(NVME_NS_WRITTEN, &ns->flags);
+
 	if (nvme_req(rq)->flags & NVME_MPATH_CNT_ACTIVE)
 		atomic_dec_if_positive(&ns->ctrl->nr_active);
=20
@@ -563,6 +567,30 @@ static bool nvme_available_path(struct nvme_ns_head =
*head)
 	return nvme_mpath_queue_if_no_path(head);
 }
=20
+static struct bio_set nvme_mpath_flush_bs;
+
+static void nvme_mpath_flush_paths(struct nvme_ns_head *head,
+		struct nvme_ns *ns, struct bio *bio)
+	__must_hold_shared(&head->srcu)
+{
+	struct nvme_ns *sib;
+
+	list_for_each_entry_srcu(sib, &head->list, siblings,
+				 srcu_read_lock_held(&head->srcu)) {
+		struct bio *flush;
+
+		if (sib =3D=3D ns || !test_bit(NVME_NS_WRITTEN, &sib->flags) ||
+		    !test_and_clear_bit(NVME_NS_WRITTEN, &sib->flags))
+			continue;
+
+		flush =3D bio_alloc_bioset(sib->disk->part0, 0,
+					 REQ_OP_WRITE | REQ_PREFLUSH | REQ_SYNC,
+					 GFP_NOIO, &nvme_mpath_flush_bs);
+		bio_chain(flush, bio);
+		submit_bio_noacct(flush);
+	}
+}
+
 static void nvme_ns_head_submit_bio(struct bio *bio)
 {
 	struct nvme_ns_head *head =3D bio->bi_bdev->bd_disk->private_data;
@@ -590,6 +618,8 @@ static void nvme_ns_head_submit_bio(struct bio *bio)
 		 */
 		bio_set_flag(bio, BIO_REMAPPED);
 		bio->bi_opf |=3D REQ_NVME_MPATH;
+		if (bio->bi_opf & REQ_PREFLUSH)
+			nvme_mpath_flush_paths(head, ns, bio);
 		trace_block_bio_remap(bio, disk_devt(ns->head->disk),
 				      bio->bi_iter.bi_sector);
 		submit_bio_noacct(bio);
@@ -1578,6 +1608,16 @@ void nvme_mpath_put_disk(struct nvme_ns_head *head=
)
 	put_disk(head->disk);
 }
=20
+int nvme_mpath_init(void)
+{
+	return bioset_init(&nvme_mpath_flush_bs, BIO_POOL_SIZE, 0, 0);
+}
+
+void nvme_mpath_exit(void)
+{
+	bioset_exit(&nvme_mpath_flush_bs);
+}
+
 void nvme_mpath_init_ctrl(struct nvme_ctrl *ctrl)
 {
 	mutex_init(&ctrl->ana_lock);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index e069b6d661201..788d987b5e289 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -655,6 +655,7 @@ struct nvme_ns {
 #define NVME_NS_READY			4
 #define NVME_NS_SYSFS_ATTR_LINK	5
 #define NVME_NS_CDEV_LIVE		6
+#define NVME_NS_WRITTEN			7
=20
 	struct cdev		cdev;
 	struct device		cdev_device;
@@ -1101,6 +1102,8 @@ void nvme_mpath_add_disk(struct nvme_ns *ns, __le32=
 anagrpid);
 void nvme_mpath_put_disk(struct nvme_ns_head *head);
 int nvme_mpath_init_identify(struct nvme_ctrl *ctrl, struct nvme_id_ctrl=
 *id);
 void nvme_mpath_init_ctrl(struct nvme_ctrl *ctrl);
+int nvme_mpath_init(void);
+void nvme_mpath_exit(void);
 void nvme_mpath_update(struct nvme_ctrl *ctrl);
 void nvme_mpath_uninit(struct nvme_ctrl *ctrl);
 void nvme_mpath_stop(struct nvme_ctrl *ctrl);
@@ -1188,6 +1191,13 @@ static inline void nvme_mpath_remove_disk(struct n=
vme_ns_head *head)
 static inline void nvme_trace_bio_complete(struct request *req)
 {
 }
+static inline int nvme_mpath_init(void)
+{
+	return 0;
+}
+static inline void nvme_mpath_exit(void)
+{
+}
 static inline void nvme_mpath_init_ctrl(struct nvme_ctrl *ctrl)
 {
 }
--=20
2.52.1


