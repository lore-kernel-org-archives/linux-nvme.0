Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C5B606A321
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 06:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJI/5f8Q;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LyqGzIeg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DC9TNNvU8LwR04xsBpFohwJaScpHngoJG/dYe67JK+E=; b=iJI/5f8Q0Y4CSl9aPZmn/QVaxI
	3yOWHfiWlocMbCwh24jJ/R3jVoTrjqoicXDig+gvWNxcmhHelZurFbPDuaaXwBD9eFxM8AnNutQvj
	lfH+DkE0zOXwVBWKjdCSD2HiqhfdbFH0/FUN0Bq8p5DEkK6TKqbvWvCsA7wlIv7HRtvrMuZBgJBd5
	OffVYGbwX7NmlOhzdQ4TgUA0VJKvxt3s+3neF963YygqRYqBbQD8K1gcXxNWwsMIKIxw6FN1VKVLI
	FqyJZa3Fmr0hfzXLTDFJiEaSOMoC1IDk2bYjV0Ib4RgdZXJMXmj0Lj59KWQ5PmSl2HhNX46sN3wwD
	ETzWsMLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSLo-00000004iqc-1PVo;
	Mon, 07 Dec 2026 06:37:28 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSLl-00000004iqC-25r3
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 06:37:27 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73UWMp1080019;
	Mon, 7 Dec 2026 06:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=DC9TNNvU8LwR04xsBpFohwJaScpHngoJG/dYe67JK
	+E=; b=LyqGzIegXieiABmrAp6D7PMmKCRmq4LWIaT6xKfAsvK4EP1GnYWbN5rEE
	6K9m7RLoEp9T3Z4Ed6FjWWq/uH2fy+JxBke0Qk1aA82HPfSIHmyRryoZ4KMR6tSk
	rWFt8iYxyR1kItgeHTcqBZTJRNt9cGQiITYzzGhRTqBNY93sMZjflR6z47WMiw4o
	YNe6BXSB/v3Mw6ExlQxJ7U8V4uPgkFaBL+D2NJWIz8jHvmlnYVGiCDOulN0/D5+9
	2xleBuxmF7xLyS/+M/XjSFnfOybyPXGbICAYtW0QXpvAPBcQRWGP2YZ0RGGTeJYw
	J/0jbnYDifbWi8O6Zz6jbEJho5O/w==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8rybxw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:37:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73Ye0O1830689;
	Mon, 7 Dec 2026 06:37:17 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpm55b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:37:17 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B76bGN230212686
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 06:37:16 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B76558063;
	Mon,  7 Dec 2026 06:37:16 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 30D8F58056;
	Mon,  7 Dec 2026 06:37:13 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 06:37:12 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: hch@lst.de, kbusch@kernel.org, dwagner@suse.de, hare@suse.de,
        sagi@grimberg.me, chaitanyak@nvidia.com, gjoyce@linux.ibm.com
Cc: linux-nvme@lists.infradead.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v6 0/1] nvme-tcp: NIC topology aware I/O queue scaling and queue info export
Date: Mon,  7 Dec 2026 12:06:52 +0530
Message-ID: <20261207063703.2323255-3-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16541e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8 a=NEAV23lmAAAA:8 a=VnNF1IyMAAAA:8
 a=y9DSXVif0o5bXkI3GgwA:9
X-Proofpoint-GUID: E5nG-m67j5Wl6RKHKUZq4axxAuog2wiS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX8Hqo4fzJtnAf
 +8yt27VjH/m8TbWrz8KZJSGt9N4kkBLP9ZP4s5ZiWvCkbUT+26o4p2DCYzSBz+UhI7LTaBGeSYJ
 L4Kv5D4QRe2xczpWcpGdoKDT+OQnZ2+Rxh4RAsSm7m+VWQAln8JgFecvCskLjYCfrcOSWisnxXj
 RrvDWpHpWAuV4Z05ozDxnHx9sNv5m90RJ+TWFypNCUL884xl7NmxQWKQfhszTKZt48zu0OUJ/ys
 bZXTo5ikpg8XQ++p7zSU24XmOHwA9sGyTfNro+is8cZPuzYLzqiiPnEhaeVDLO/2/1ugPT2MH/O
 bQlBoL3CcR+aE3Iw5jR25KFzm0FaZWf2yiNnf2AFLKYT6Tj8A1C2X0AVeSHDsX6isA0Nnk8V3yz
 HdnM+htBiU/7JvFudoNMaX2Tp/k2UhpgNY9jBp8QoowAABQhCrNMx4rEaQkDqwaqFRI2hB9+uu4
 RiIpPx5PZmgDad3wYzg==
X-Proofpoint-ORIG-GUID: E5nG-m67j5Wl6RKHKUZq4axxAuog2wiS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfX2K3hHq3X3hQB
 mmieI6os1AtBycm6krMpSUG2SKrJlvPVndO1PmYvzj8C5dPXU7Y/lhDcF8TX3ghy2m7tBURa6P8
 biyZGJH0HbEuCuu260AxbMd7F2SsFEs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223725_679769_13353871 
X-CRM114-Status: GOOD (  18.31  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This patch series has been revised based on feedback from the netdev
community [1].

Following the feedback, the logic for determining the number of fabric I/O
queues (nr-io-queues) has been now moved to userspace in nvme-cli [2]. As a
result, the first two patches from the earlier series v2, which implemented
this logic in the kernel driver, have been dropped in series v3. 

Based on further feedback received on v3, this revision also moves the
export of NVMe/TCP I/O queue information from debugfs to sysfs, making
it easier for userspace tools to access the information and configure
host-side network tuning.

The patch exports the socket endpoint addresses of each NVMe/TCP
I/O queue through a new per-queue sysfs attribute named address.
This provides the TCP flow information (source/destination IP addresses
and ports) for each I/O queue. The associated CPU assignment can be
retrieved through the existing io_cpu attribute.

Together, these attributes provide userspace tools with the information
needed to configure:
   - IRQ affinity
   - RPS/XPS
   - ntuple steering
   - or any other scaling as deemed feasible

Together with tunning, these changes allow better alignment of:
   flow -> NIC queue -> IRQ -> CPU -> NVMe/TCP I/O worker

Improving this alignment can enhance flow-to-CPU locality, potentially
improving performance and reducing I/O latency. Performance evaluation
results comparing the baseline with the tuned configuration are
available in [3].

Thanks!

[1]: https://lore.kernel.org/all/20260807160904.2eb1b3d1@kernel.org/
[2]: https://github.com/linux-nvme/nvme-cli/pull/4140
[3]: https://lore.kernel.org/all/20260731073918.614014-1-nilay@linux.ibm.com/

changes from v5
  - Introduced IPv4 and IPv6 address helper functions and used them in
    address_show(). Reworked the conditional logic from if/else to a
    switch statement. (hch)
  - Avoid printing %<scope-id> for an IPv6 address if it's zero
    (Sashiko)

Link to v5: https://lore.kernel.org/all/20261201095146.510810-3-nilay@linux.ibm.com/

changes from v4
  - Squashed the ABI documentation changes into first patch and so with
    that now this series only has one patch (Hannes Reinecke)
  - Renamed traddr, trsvcid, host_traddr and host_trsvcid to dip, dport
    sip and sport respectively to match the generic terms used for tcp 
    queue socket connection endpoint 
  - show IPv6 scope id along with IPv6 address if scope-id is non-zero.

Link to v4: https://lore.kernel.org/all/20261123173727.2022020-1-nilay@linux.ibm.com/

Changes from v3
  - Moved per-queue tcp flow information from debugfs to sysfs
    (Daniel Wagner, Hannes Reinecke)
Link to v3: https://lore.kernel.org/all/20261026123411.1988949-4-nilay@linux.ibm.com/   
  
Changes from v2
  - Dropped patch #1 and #2 from v2
  - Added new debugfs attribute parameter "is_visible" which could be useful
    to hide the attribute for certain configuration or transport. 
Link to v2: https://lore.kernel.org/all/20260731073918.614014-1-nilay@linux.ibm.com/


Nilay Shroff (1):
  nvme-tcp: expose per-queue socket addresses via sysfs

 Documentation/ABI/stable/sysfs-nvme | 25 ++++++++++
 drivers/nvme/host/tcp.c             | 77 +++++++++++++++++++++++++++++
 2 files changed, 102 insertions(+)

-- 
2.53.0


