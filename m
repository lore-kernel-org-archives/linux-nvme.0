Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C815D606A685
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 09:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LS5qh+lI;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eEAhscUc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eiuzXFXa5Hq8bzJG3Uwlw1DH9Gro1O4NnOWQ7IZLtpo=; b=LS5qh+lIk+kogX
	zd5gQxqz+uVXBQZu5BXbmfYoa7P+ZQZ8/JW+1zG4jdy605OMxPCtLRIpZWnYLpwASoGdQ9EczKYeV
	h5lUV8QAeWVpp1ECoyZLu4DPcnCSrwKSoh7slHNXnaNDNtl49cTgV7aQvh4D60CFoUrxzdVCDP3iS
	WVFW8uN6LHa8PvLq2rZqiORbJo8UxwiXJUp4ArS/5cdJQGjo37Tt9xnN1x3GYp0sWcTUIdkSLFGdZ
	5DK9smANuGiMW+kebpaIUkZbkexqOzcVj/3BVNry930X1z6SyacCjeaSzAMG5LRuGlfVvLqW5/1oa
	w2DvW4dFzNrWfhUSv1GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKXA-00000007GkN-0kgp;
	Tue, 01 Dec 2026 09:52:24 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKX8-00000007GjJ-055A
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 09:52:23 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Zott3574411;
	Tue, 1 Dec 2026 09:52:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=eiuzXFXa5Hq8bzJG3
	Uwlw1DH9Gro1O4NnOWQ7IZLtpo=; b=eEAhscUch57XffCI+a4HLYPMkP+1Zvuj+
	pk0NwCBaSmL6/11s+7yx4ppPI4OAKkHo0doR+wbSVHBlzBbFZHxB6QAb9j4UAl65
	0X/NFeFYQlgyKClMkhusCvR/vq1gL0SBeyO5fBG6XaxHgQYIGtep8GhOeehUdyab
	z0qlomBkFOtOoy9AokqMGsGaTE7Yack5N8x7wtRtkYQ4euKSpAp6v5HFOwUDY/G4
	qLjr0Z6IWoEsnOr1rOKPI0ueftOqmZvdzokKFDPy64SBu2xSOIL46bB3HQ3QE1vk
	0X8PA4tWGWiBEPGO68W1hivs3yJL5c/HjQ57Zw/mD663zvSSZ3d3w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchkkae-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:52:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18tULt2737011;
	Tue, 1 Dec 2026 09:51:59 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fr5xa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 09:51:59 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B19pvG143188494
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 09:51:57 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6B54B2004D;
	Tue,  1 Dec 2026 09:51:57 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BBB1020049;
	Tue,  1 Dec 2026 09:51:53 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.17.248])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 09:51:53 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: kbusch@kernel.org, dwagner@suse.de, hch@lst.de, hare@suse.de,
        sagi@grimberg.me, chaitanyak@nvidia.com, gjoyce@linux.ibm.com
Cc: linux-nvme@lists.infradead.org
Subject: [PATCH v5 1/1] nvme-tcp: expose per-queue socket addresses via sysfs
Date: Tue,  1 Dec 2026 15:21:44 +0530
Message-ID: <20261201095146.510810-4-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201095146.510810-3-nilay@linux.ibm.com>
References: <20261201095146.510810-3-nilay@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX9nwCb81+Sf9e
 6N5OVqu51BYMs9L7ODKN9IjU4sTth1RyWfzAPlznizX6Xt6gDZ1ZKYoFinmo8DwNmGUD6CpLL4p
 TvZ4Bdt3dOtlwolqUnFHp/prQg/WVk8fcTpp7nM0P5O1Vhkq+D6HbRDmn1RAKuBYj6zVNnV+6g5
 Bp30gsIcK4OzUO1AIPsTTYxp82ishQ0Q3WY7S1WcLFbOlGf4Uye53PGgq28qSaajrOXrP7ZbYv9
 kwp6RPOuqILP75xGBeuOD944HB9Ke+JjNOm84ybEh868mBEA7z44cN+0zcgCWO7aWxkJbRrsXec
 EOd0UILAkup9Y3YBOsVpE8Std2TACMznkB8gXDdurAoEkOxdlPGnkUScbCUNB0EIKs/uxtosl6B
 BYCTw3LCKFDKbwca52BRTgpPXWZmucxTSoWvRK0N3t9nbehWWA/3nvYpEDbBbDjBZmB1EQkHo/Y
 Vz1LN/Ta3G9MmFP/5jg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0e98c0 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=aj1BaiLX91kxIcqO8okA:9
X-Proofpoint-ORIG-GUID: CRNC7aSydyLermPnlJjupnBFiqWJIDL2
X-Proofpoint-GUID: CRNC7aSydyLermPnlJjupnBFiqWJIDL2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX4u61ME6Oqkxi
 iEe685cht8Pkjl4GrQ5R4JfauRb0BYxo7tkcvYvaROtwQ8J4NqaPH0uzT3NFlKRmOHB3g2+BA5Z
 cjvQA8QYGbxn5YU7DpN69ETfCpBDSpQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015222_173244_E0C39930 
X-CRM114-Status: GOOD (  20.70  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 Documentation/ABI/stable/sysfs-nvme | 25 ++++++++++++
 drivers/nvme/host/tcp.c             | 59 +++++++++++++++++++++++++++++
 2 files changed, 84 insertions(+)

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
index cf3c98b188bd..05cf7000ef67 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2127,14 +2127,73 @@ static ssize_t managed_show(struct kobject *kobj, struct kobj_attribute *attr,
 			  !test_bit(NVME_TCP_Q_IO_CPU_USER, &queue->flags));
 }
 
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
+	if (src.ss_family == AF_INET) {
+		struct sockaddr_in *sip = (struct sockaddr_in *)&src;
+		struct sockaddr_in *dip = (struct sockaddr_in *)&dst;
+
+		ret = sysfs_emit(buf, "sip=%pI4,sport=%hu,dip=%pI4,dport=%hu\n",
+				 &sip->sin_addr.s_addr, ntohs(sip->sin_port),
+				 &dip->sin_addr.s_addr, ntohs(dip->sin_port));
+	} else if (src.ss_family == AF_INET6) {
+		struct sockaddr_in6 *sip6 = (struct sockaddr_in6 *)&src;
+		struct sockaddr_in6 *dip6 = (struct sockaddr_in6 *)&dst;
+
+		if (sip6->sin6_scope_id || dip6->sin6_scope_id)
+			ret = sysfs_emit(buf, "sip=%pI6c%%%u,sport=%hu,dip=%pI6c%%%u,dport=%hu\n",
+					 &sip6->sin6_addr, sip6->sin6_scope_id,
+					 ntohs(sip6->sin6_port),
+					 &dip6->sin6_addr, dip6->sin6_scope_id,
+					 ntohs(dip6->sin6_port));
+		else
+			ret = sysfs_emit(buf, "sip=%pI6c,sport=%hu,dip=%pI6c,dport=%hu\n",
+					 &sip6->sin6_addr,
+					 ntohs(sip6->sin6_port),
+					 &dip6->sin6_addr,
+					 ntohs(dip6->sin6_port));
+	} else {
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


