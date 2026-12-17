Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F546606A334
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uxElZeQJ;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=C5pH4Oor
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KVN3kK/2V4XsWhywDp8/rQuQeM8rF5hzTmBpeMpkzh8=; b=uxElZeQJRR4cjOoyl5mqkAykeM
	A7baWay/Xrb61Ey9zgZed6BC6L8oJmOpHqcZxNj7/G2sgjVyAKbfSobsuRm0VLRJXUxMGV4Hf74vc
	57ZyLys4AyU1FgIuTyozRgQTQ0HZB/T76Kt+tTqdjWkBDBHqtIy/kV3UVtYf9wST5QSQB2rNsKDyo
	UPRwoAS1tymEY+Ye3kiHXy0+bucFAsfmjIiCFUYqtxLSszHhCd9hOFu6OFRDcxk8yc/ql8Sl1g5GQ
	aCca69Rx9guND7GcxrtMIJvEKG9NmngnkIcj1iaZdNemma9XyAKNdpXL2E8zavfQC9DYWCI2+kBTi
	/Q+iqE9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHG-0000000HLth-2Bvy;
	Thu, 17 Dec 2026 16:24:22 +0000
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEHD-0000000HLrG-2YYh
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 16:24:21 +0000
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1cax513214
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=KVN3kK/2V
	4XsWhywDp8/rQuQeM8rF5hzTmBpeMpkzh8=; b=C5pH4OorT3YEU5q7imblqEQiO
	UxCBBWCYqmGsC6KWQT20BUPxC7m+X0Suvq9FSpjY8kLsg8apmNYFMeiBFr/aw5ky
	1Aa3OE71tpYFEW6rRrcZFXwtud6Wj/Ke0+tD5IgtgQJqXjHNPaRH3MqTNYTskJ+C
	BXuLU2jXYRmn7072IOdOKOAz4vJ0XuJowCgs7D+L7EtOuk1hAOPbjWpR3q6x/kbJ
	pABYUG1LNS6IlmfcNND0usUtRAQr18JhdX3xsQRvqqwLi/Gm7y64tJuFjv2wI+Wi
	rfnOAqNiM3zaKrF0BEAO5CcWTsrrq7fjtzTxsJcyRsnUbzvPsHpyvKj/FcYOQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57uv8rj-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 08:24:18 -0800 (PST)
Received: from twshared47110.34.frc3.facebook.com (2620:10d:c0a9:76::dac1) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:17 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C11B430D72FD2; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 00/11] block: better user integrity handling
Date: Thu, 17 Dec 2026 08:24:02 -0800
Message-ID: <20261217162413.3308252-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXzcE55t3QskTA
 AZ+9wBpXA2AhOJUeDOvalPmYo1ZlZiTgxiBSo4tY7gLu9grOET4L9L+PA5W5tUUS0OunZokEtRo
 YBFsrRkj8oUY5zWHdXIkrDpaY+Cb64Q=
X-Proofpoint-GUID: 5jg1AlpekpMA0m5LUfIK6ONdJ1rM2yto
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX9FRH+0z7Kn1a
 nr9kd7SeKkcOupARcqW69vP6lgucD3vgqZo4VHoNNj/8wOknPp7LCCYb+MB7eAFl9L1QchKnUD6
 fGwPB79l2ayqRHO4CmsFBrXtBh9I47k3hoZ+LD3+7yBc7gNuYzrDXHzFqa+4EhbWpWD8HyfbPv7
 CZKgzL8rDRo3FUPM/GT4nce6wouX7hGMWsvfGPZWrF41i9s4xuB2qLVErlJHJooDRkXotvIQ5Ye
 CQ9dilvRyib/Tdpk4DemHcKOPTbEObtGvJWSPOfzWgsdLn3JrEqW9G8ZSARelo4DGtJpQSDS5hR
 +ukbIdE033CDsO8hxHAT8cavxvx5IXSGJgV/x9pYfSpgCG97lXGednaQb5rNah5Mg6xZ03Y5Dar
 oTqWkYtI5QK4NSbIQNxIR0ZpKhfRCnAFTXsXgcbDuXlsdTaXwupIIVMu37iAxL5RKpLuigN5Lqw
 Btqz1Miy5E+3cYnym/Q==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b240cb2 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=uc2DGMMq9HfJK-oOrAgA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: 5jg1AlpekpMA0m5LUfIK6ONdJ1rM2yto
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082419_683013_BA4DDCE4 
X-CRM114-Status: UNSURE (   9.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Busch <kbusch@kernel.org>

v1:
  https://lore.kernel.org/linux-block/20261214175152.2978421-1-kbusch@met=
a.com/

Changes since v1: Address issues raised by Sashiko:

 - Patch 1: user space can hit this, so reworded and marked for stable
 - Check the integrity vector on the bio split fast path, and count
   the segments of allocated integrity buffers instead of assuming one
 - Count integrity segments the same way the DMA mapping builds them
 - Stop counting at the payload for the split size, and don't count
   when trimming bios on bio based queues, avoiding repeated rescans
 - Fail a dmabuf bio whose integrity split limit is zero instead of
   sending it unsplit
 - Bounce REQ_NOWAIT user integrity rather than relying on a split
 - Round the direct I/O cap to the split and DMA alignment, and cap
   the metadata at BLK_INTEGRITY_MAX_SIZE for a bounce buffer
 - Guard against integrity limits changing while mapping
 - Patch 5: the struct size is unchanged only on 64-bit

Keith Busch (11):
  block: stop integrity walks at the end of the payload
  blk-mq-dma: don't coalesce integrity mappings
  nvme-pci: fall back to the DMA iterator for a multi-vector MPTR
    payload
  block: split bios to the integrity segment limit
  block: cache the integrity segment count
  block: remove blk_rq_count_integrity_sg
  block: don't bounce user integrity that can be split
  block: limit user integrity size only for passthrough
  block: cap direct I/O bios to the mappable integrity size
  block: cache the integrity segment gaps
  blk-mq-dma: coalesce aligned integrity mappings

 block/bio-integrity.c         | 139 +++++++++++++++++++++++++++++++++-
 block/blk-integrity.c         |  45 ++---------
 block/blk-merge.c             |  22 ++----
 block/blk-mq-dma.c            |  52 +++++++++++--
 block/blk-mq.c                |  10 ++-
 block/blk.h                   |  57 ++++++++++++++
 block/fops.c                  |  19 ++++-
 drivers/nvme/host/pci.c       |   5 +-
 include/linux/bio-integrity.h |  11 +++
 include/linux/blk-integrity.h |   6 --
 10 files changed, 286 insertions(+), 80 deletions(-)

--=20
2.52.1



