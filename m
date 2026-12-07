Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94128606A322
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 06:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z45aO9wa;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F4KCRIaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OPF6q4Q1uAydxpDiilG8n4nndlkFxUz61cGo37HPzNY=; b=z45aO9waAIyfz6
	Iu6aIrRrU0BMQv6Ug9cyXSvU2saFh6SGSrlK3PfmpdPT6jwUU2zc0KItoz9exvDAE5R/E+7p866eh
	3tf1VXoddqW452Ux5AIrho2je+/eE+TzBfRbgcDuqTCoxI7SaDLPsoekeozxx24oGNhBNWDBx4BmD
	+ZDteCyNfHo9fFhE5B4kqnai0LVfHBW/q2JGkpp+/IOog/aCccHVB+y02VqPOvWRFzv1YXFYEwQge
	rz/Cagf7u+1MJr5Vm5x5KaETstX6YTCGT68TwELTnTu9+AtsKA5IYkUhV64eFjNWF+LNxeMqFlH1d
	uL5fgsJjbfKvodB8Ylng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSLt-00000004isW-0tBD;
	Mon, 07 Dec 2026 06:37:33 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSLq-00000004iqs-2Ebz
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 06:37:32 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73UMn51216784;
	Mon, 7 Dec 2026 06:37:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=OPF6q4Q1uAydxpDii
	lG8n4nndlkFxUz61cGo37HPzNY=; b=F4KCRIaLFtEHtlFeKVW0mC3GpPlMesndP
	CCxpJaGsHdbJcPNpyrzlw+aTcPN+OCN6ks4CzhNAEjyNGpAnf1qyeePHGo/rtmwj
	oK+FtdNf4cYsF0Y+ae19X92IgbEO5G/hr9ZSAT1u1H5lfwco0bRNnDiRb59WMsol
	bF7J5CTvktZHksMH+M1yU3ZCYO/WT2RAfApTie4nzq1ESirf4BizrxWVUGVQQTpU
	HbchnF5dyJdUPU7jWzTCAlbktojOIWQEsLYrV62r46GbFev+wgo7XXvNPf5M+Y9o
	Wdc/pNL093IcaTJ/qPgZ1wyR1DUVhoMH48op5h217uJN9MQOpY+kQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42yhtp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:37:22 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73YGTg3349904;
	Mon, 7 Dec 2026 06:37:21 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk40cw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 06:37:21 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B76bKGT29557436
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 06:37:20 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0BC5B58056;
	Mon,  7 Dec 2026 06:37:20 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5E2058062;
	Mon,  7 Dec 2026 06:37:16 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 06:37:16 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: hch@lst.de, kbusch@kernel.org, dwagner@suse.de, hare@suse.de,
        sagi@grimberg.me, chaitanyak@nvidia.com, gjoyce@linux.ibm.com
Cc: linux-nvme@lists.infradead.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v6 1/1] nvme-tcp: expose per-queue socket addresses via sysfs
Date: Mon,  7 Dec 2026 12:06:53 +0530
Message-ID: <20261207063703.2323255-4-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207063703.2323255-3-nilay@linux.ibm.com>
References: <20261207063703.2323255-3-nilay@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfXxuRXt/uZDqkh
 GJ5O5RdZZyPHUaA4iB8rCuUDvr0WeAqteYwDH/WArJWnKdELSWwem7jFFIROz+EgmG8+/76hSM0
 NqIzp64qzjm/BBavO3wDt1yxs2FKMq5ldd5dXZRIWQVKkm/pk/5sf6PflHknBhGuH/RsMWvyKg9
 XjDAg8ZnIMf1Kdt0yWS/7+E3sQI9TzXYRgaZOdg47gDnj0OOfvimBGKLGuFgnUvMsqlBHPw28Pt
 CBL8Bzy999zIo1h2YGWBXWjNd9Zd8W+yE8cBH5uOr5qDrxgz99QC8C+oUUDHsbrFXNQK5wEK29n
 d4OcNYapCkYqYl/Wa261NoeMNvnWGVtYpvjS+5kwhBKVg3EmLCd1wt2pQG6n8wyXK8FF7wZ9uni
 GOdYsUVCPNCsfqvCVe2SqaxrL8EteQsKHNfjjsq42dnVRDhcfFWqtqkmi7RVX9wRG/wXlSQoXgJ
 IhCuLq5TI1ylkqBe1kw==
X-Proofpoint-GUID: ul2TgRiRLu65MEL7qyFjBRVwPjlaSpHm
X-Proofpoint-ORIG-GUID: ul2TgRiRLu65MEL7qyFjBRVwPjlaSpHm
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b165422 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=9mcw5jPbD0_28EHROIUA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNSBTYWx0ZWRfXzBvTbUDl7Yk5
 9VnuG+PyTsRR0NEz8uRUtK5Dg5zNsTzkaWyVaz6br+NbWABIFjlWfM2FjJOfqkhN8gwv1ul0aST
 0ED9ZkW9+Whv7o9yxedgTCKZfy01uSM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223730_915211_D5377953 
X-CRM114-Status: GOOD (  19.15  )
X-Spam-Score: -2.6 (--)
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a read-only per-queue sysfs attribute named "address" to expose
the socket addresses associated with each NVMe/TCP I/O queue.

The attribute reports the socket's peer and local endpoint information
using the following fields:

- sip:   Local transport address (IPv4/IPv6). For IPv6, appends
         %<scope-id> if used for connection.
- sport: Local transport service identifier.
- dip:   Peer transport address (IPV4/IPv6). For IPv6, appends
         %<scope-id> if used for connection.
- dport: Peer transport service identifier

The attribute is available at:
    /sys/class/nvme/nvmeX/queues/<qid>/address

Together with the existing per-queue "io_cpu" attribute, this
information helps correlate NVMe/TCP I/O queues with network stack
components and tune their interaction, including IRQ affinity,
RPS/RFS, XPS and NIC flow steering (ntuple).

Also, document the per-IO-queue "address" sysfs attribute in
Documentation/ABI/stable/sysfs-nvme.

No changes to I/O behavior are expected.

Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
---
 Documentation/ABI/stable/sysfs-nvme | 25 ++++++++++
 drivers/nvme/host/tcp.c             | 77 +++++++++++++++++++++++++++++
 2 files changed, 102 insertions(+)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index fcfd0426866c..7dec65e306e7 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -534,3 +534,28 @@ Description:
 		managed: (RO) Shows who owns the CPU placement. 1 while
 		io_cpu is driver managed, 0 once the user assigned it,
 		for the life of the controller.
+
+What:		/sys/class/nvme/nvmeX/queues/<qid>/address
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Nilay Shroff <nilay@linux.ibm.com>
+Description:
+		(RO) Shows the socket endpoint addresses associated with
+		an NVMe/TCP I/O queue. The output contains the following
+		comma-separated fields:
+
+		sip:   Local transport address (IPv4/IPv6). For IPv6,
+		       appends %<scope-id> if scope-id is used for
+		       connection.
+
+		sport: Local transport service identifier (TCP port).
+
+		dip:   Peer transport address (IPv4/IPv6). For Ipv6,
+		       appends %<scope-id> if scope-id is used for
+		       connection.
+
+		dport: Peer transport service identifier (TCP port).
+
+		Returns an empty result if the I/O queue is not live.
+		Returns error if host or peer transport address can't be
+		determined or transport address family is unsupported.
diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index cf3c98b188bd..9186c3117392 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2127,14 +2127,91 @@ static ssize_t managed_show(struct kobject *kobj, struct kobj_attribute *attr,
 			  !test_bit(NVME_TCP_Q_IO_CPU_USER, &queue->flags));
 }
 
+static inline int ipv4_address_show(char *buf, struct sockaddr_in *sip,
+		struct sockaddr_in *dip)
+{
+	return sysfs_emit(buf, "sip=%pI4,sport=%hu,dip=%pI4,dport=%hu\n",
+			  &sip->sin_addr.s_addr, ntohs(sip->sin_port),
+			  &dip->sin_addr.s_addr, ntohs(dip->sin_port));
+}
+
+static inline int ipv6_addr_to_string(char *buf, size_t size,
+		const struct sockaddr_in6 *addr)
+{
+	if (addr->sin6_scope_id)
+		return scnprintf(buf, size, "%pI6c%%%u",
+			&addr->sin6_addr, addr->sin6_scope_id);
+
+	return scnprintf(buf, size, "%pI6c", &addr->sin6_addr);
+}
+
+static inline int ipv6_address_show(char *buf, struct sockaddr_in6 *sip6,
+		struct sockaddr_in6 *dip6)
+{
+	char sip[64];
+	char dip[64];
+
+	ipv6_addr_to_string(sip, sizeof(sip), sip6);
+	ipv6_addr_to_string(dip, sizeof(dip), dip6);
+
+	return sysfs_emit(buf, "sip=%s,sport=%hu,dip=%s,dport=%hu\n",
+			  sip, ntohs(sip6->sin6_port),
+			  dip, ntohs(dip6->sin6_port));
+}
+
+static ssize_t address_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	struct nvme_tcp_queue *queue = nvme_queue_info_data(kobj);
+	struct sockaddr_storage src, dst;
+	int ret = 0;
+
+	mutex_lock(&queue->queue_lock);
+
+	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
+		goto out;
+
+	ret = kernel_getsockname(queue->sock, (struct sockaddr *)&src);
+	if (ret <= 0)
+		goto out;
+
+	ret = kernel_getpeername(queue->sock, (struct sockaddr *)&dst);
+	if (ret <= 0)
+		goto out;
+
+	if (src.ss_family != dst.ss_family) {
+		ret = -EAFNOSUPPORT;
+		goto out;
+	}
+
+	switch (src.ss_family) {
+	case AF_INET:
+		ret = ipv4_address_show(buf, (struct sockaddr_in *)&src,
+				(struct sockaddr_in *)&dst);
+		break;
+	case AF_INET6:
+		ret = ipv6_address_show(buf, (struct sockaddr_in6 *)&src,
+				(struct sockaddr_in6 *)&dst);
+		break;
+	default:
+		ret = -EAFNOSUPPORT;
+	}
+out:
+	mutex_unlock(&queue->queue_lock);
+	return ret;
+}
+
 static struct kobj_attribute nvme_tcp_io_cpu_attr =
 	__ATTR(io_cpu, 0644, io_cpu_show, io_cpu_store);
 static struct kobj_attribute nvme_tcp_managed_attr =
 	__ATTR_RO(managed);
+static struct kobj_attribute nvme_tcp_address_attr =
+	__ATTR_RO(address);
 
 static struct attribute *nvme_tcp_queue_attrs[] = {
 	&nvme_tcp_io_cpu_attr.attr,
 	&nvme_tcp_managed_attr.attr,
+	&nvme_tcp_address_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(nvme_tcp_queue);
-- 
2.53.0


