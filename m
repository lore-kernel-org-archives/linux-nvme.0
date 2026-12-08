Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3944606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 08:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IvlCGSH1;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JYEVMVjS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sQtdAh595OxCqYyA7Ngs5rR2arNzpxkSRxZ/2+STLZE=; b=IvlCGSH1lwn6V2
	1Bnj1Zcnref69RzrYGW8dvmoDJcWzOo/Feixj9p93vRBEs0Gony6ZGIJLnZwGEeYRUU12TBajEwXe
	GW3Zd82C5MS7Q3iQO+6pP3wGCWXYQXDx2cQxa89M5nWs/c++NIVCQTxoybXG7TtzLcC+k1Y8NjfUi
	Bhs+eJpDvERTyQPdOalMPaXILQEhQStXHkwgxrsprvO151ycSuh6Q7f4sP4WVYwqi0Un747FN/akT
	usqRd4DaV5N2tTDEN8JvNX7OFr7pvVCm4qo2a7JRjggjidI1zmRORw591zAY6mnQqmBXJ6eazPm3p
	WkCSxgrltKv0svL5QNXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqnB-00000008XbN-02f7;
	Tue, 08 Dec 2026 08:43:21 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqn5-00000008XaJ-3uDt
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 08:43:17 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUoLm3040026;
	Tue, 8 Dec 2026 08:43:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=sQtdAh
	595OxCqYyA7Ngs5rR2arNzpxkSRxZ/2+STLZE=; b=JYEVMVjSXPaCjha+MgDA2/
	CgrCb72/U2UWxH6awEuNtrM5C9HX5JVtnwmzq0B0TYSTKFeGCPfN7yD2rDBGmTDX
	MfyRkNb2BAQrF4zdoCPspMcadjF3GNrlg6RaaARiQyIvk7nCJaHncSUhfy0ORgWW
	6ZygEBjsCyzyksHUNZcWL6nV5h9tK3vZXk91I6QVMvPZe+dOWvUGB3MmK+dRMBBg
	QlsC13LfCWycYKlCc1Od5b1HeY7wedir/PY0pw3Pnb6bjcZJUPsgkqtFF+rZyfH2
	ULG5+GNeLh/tmoWHA4KcCW6IT07cP+GZbNEIFKEldYw+hhAGPGUIcVsuV0sIp0aA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3w70c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:43:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B834rAU4102854;
	Tue, 8 Dec 2026 08:43:02 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh9jes-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:43:02 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88h1sA66978088
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:43:01 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ABDB45804E;
	Tue,  8 Dec 2026 08:43:01 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67CA85803F;
	Tue,  8 Dec 2026 08:42:58 +0000 (GMT)
Received: from [9.61.22.61] (unknown [9.61.22.61])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 08:42:58 +0000 (GMT)
Message-ID: <37d5f200-a42f-420d-ad61-170d5b9b6120@linux.ibm.com>
Date: Tue, 8 Dec 2026 14:12:56 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/10] nvmet: Free namespace via kfree_rcu_mightsleep()
To: Lee Jones <lee@kernel.org>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Keith Busch <kbusch@kernel.org>, Hannes Reinecke <hare@suse.de>,
        linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207145416.3697979-1-lee@kernel.org>
 <20261207145416.3697979-6-lee@kernel.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261207145416.3697979-6-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXxgh9YdXPXuKD
 ATgbTwGPcKaN/BHnMoHovty0IXmsHQrJppsqEa/10tCEU27w+Kv5aI7voWToqeFrTjoIWYP5poE
 CoFy1YwspD5zUYDHExarKU2PfGAEKfKh60X2bSEHUBdVq5liBPvuq+tsi/2R3zdxKFUMTdBY61S
 0GdXcZrXw3RpGZRQnlLt165wVY9MVNEloCaXdlAFX7vczwv/VE6dreOdn9TiYUhsC+DUGD3fwNT
 KDcQ//n2pmWYhRE24ZvEPEgOXJ1OyNhJyMXpFVSRzZNEzQzeEtRS9P9iT12TZkW2AH5Uo4/9AWA
 6hu1tIuP4QchgPO+jktT1/U64SGiPdYS5vkHYPh7j4IKn2UypGH0GqfkbbFq6asQ0HceUfhtg9/
 HreaHOhU2vKFs2/dbKn6Js+t45U6/cyf8Fl6eGDtICyt/IS/zohFBiJZMvFHeSfyY/Y7pR+tvOK
 iywXNyYWZr16aJc7I8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX7ukiwghCeoha
 c1mR0nNMpgvjqsPrGU0Xvg7Jpl6cLxwCG3F0ei5IdrCZsC/FDeKtNzj+wKipjw3j3OIcuna+lLH
 YTA0a4S6c4LwhbwPTufxK2m3ZSfZMtk=
X-Proofpoint-GUID: UxA1vYN6KmNq4onDODFF_wPGvWgABg4w
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17c317 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=cpLiYRlf1tNWTXR4FcYA:9 a=QEXdDO2ut3YA:10
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: UxA1vYN6KmNq4onDODFF_wPGvWgABg4w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004315_982696_7F756830 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 8:23 PM, Lee Jones wrote:
> nvmet_ns_free() erases ns from subsys->namespaces and frees ns
> immediately with kfree() without waiting for an RCU grace period.  A
> concurrent nvmet_req_find_ns() under rcu_read_lock() can load ns just
> before xa_erase() and dereference ns->flags or ns->ref after kfree(ns).
> 
> Free ns with kfree_rcu_mightsleep() so RCU readers complete safely
> without stalling per-namespace configfs removal with synchronize_rcu().
> 
> Fixes: 408232680707 ("nvmet: Fix crash when a namespace is disabled")
> Closes:https://sashiko.dev/#/bug/linux-a674b331-ed9a-4029-b6d0-2a1abec4aaf0
> Cc:stable@vger.kernel.org
> Signed-off-by: Lee Jones<lee@kernel.org>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

