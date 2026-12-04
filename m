Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A24606A330
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 10:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0vpRZFrq;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=goUrgYzD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w09rnCLx3iOsEZwko3wnHoljGq1NpGYPr4cCqBSk204=; b=0vpRZFrq+Axrre
	NseUfrbBgTIUM6kzM0wGJOweZlINS2xdywVpGURAadp+l95/OiorZrNiSUHXHHy7WMswN+tMrTbZP
	owNVkH3AcMdxqn46K/azS74MgeO7GAQnXrK1IYch07sFOdPs5in7ojFptZup9KzwuupWbDJ66BeEb
	49Ru043MEPvSPsuRvtUoIPr5LgIPxcNKhLWgZ38jzs7hOrAggtqi1g0Pq9v94bF7NtCQRbuoYEt/x
	OxnsA1mmLeOw+zFPO2eFAxIPGPaCc/KvNUr69nH3Z571wmvCQom8TCIYiDgJ8ToDuS+1bptZDoghH
	B4QKdOBivBMFjrOZhixA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQY3-0000000HYMU-0GQX;
	Fri, 04 Dec 2026 10:29:51 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXv-0000000HYAk-1ZWr
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:49 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Z2OB1276611;
	Fri, 4 Dec 2026 10:29:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=w09rnC
	Lx3iOsEZwko3wnHoljGq1NpGYPr4cCqBSk204=; b=goUrgYzDmCQbjZA92KzI1M
	AL6B5kvcu6LvsROqo34Q45hmKEI+LCL+XvWqIzQPWSbmn0kBt0ey9xIMQEnjtPYw
	btKJTY2Oh5fOUW9kJn2EVYswT6fkLQGznL2hHikiLNKOGILyzafoBcOWRfro59rC
	Fj5oPTyZL1S6wcI7e7lAj0Vlw57jF8aV4u8+lkl6vDIezJVayPUVzLHfBG40s05F
	nWH6ii0df7IDHZr9kxKw7mLaw40P1aUl1TQDqGV+sKSzLr3s6H78ZEP6zVNiqEZ1
	k749ouLG+eeaBQwyMyIgAePX1fVOk0YcSs1fqEGX/o0qa5PQDbDrJJRQyPdl/rtg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg0y06-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:29:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B46K1kF1249718;
	Fri, 4 Dec 2026 10:29:34 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1mu81-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:29:34 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4ATXYY66650438
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 10:29:34 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 986375804E;
	Fri,  4 Dec 2026 10:29:33 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 16E0858054;
	Fri,  4 Dec 2026 10:29:31 +0000 (GMT)
Received: from [9.61.147.78] (unknown [9.61.147.78])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 10:29:30 +0000 (GMT)
Message-ID: <689213be-3c6a-4a90-b2fc-996629494987@linux.ibm.com>
Date: Fri, 4 Dec 2026 15:59:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] nvme-multipath: serialize ana_log_buf lifecycle with
 ana_lock
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261204070041.3602839-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261204070041.3602839-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: gK6e3Ev1YRMVcQVvK9jT8sJWUSgSIGv6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX79dcpJt6nttZ
 vVZjpBwFtsKVzKXMAS08T2Bog8hihj5SuRdNn+o76qk8qj2CvrRosFo6w0jhv/JjK739V9zVivh
 +duhyddM1aUeWI25BtyfDlXseMl+73A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX0vlRsC7C7Vx9
 vgJNc9+IY/sbGR0yx9aSQQ0fzU+DoW6ONLiTbEX5gTMwF2aqLYXhG5tHgpqYclFAzGg/K+Mo9E0
 0xtIusBUUXGuOj3u0kUcVzxfUirtI2vTKPa2V2VdxOMcelA5SnNmSn0KbyE13e8S5j1lrO47aTk
 FZEhweZWgysERINLPqR++wnevcdLffZh4iUt8DjoO1SG1/7vJN8TDwpzJd8X4DFD7BpKzy6VnBJ
 b1DvIZNdbbyNWxFSvKPCIT2gZEZi36Qt53sGnMUO03f3NY+tNj/jiKjsBl3wnTtxDaFyXBBE/X4
 T/h8qtELMz1dPpJIWR6zuALFzBvPm17zyaZEpslEYEIglRcJ2wDaz0ChfwoZ33ir4af7+zpPlcp
 xWNsGfkMdtlY65iXSGC1XH9OFWXs02Gfm03OWdZGFGbfzCopkHRU4dKaGZSs9l4PIEaMSmEjz5E
 n8zVtWH/lw56nFfl3gg==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12960f cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=VnNF1IyMAAAA:8 a=UXdvaGPZoYdn_6T8zcQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: I-_HwPvYIixjjVHlgbt-Bu9q38bJt0oe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022943_580149_97AC3586 
X-CRM114-Status: GOOD (  17.47  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 12:30 PM, Guixin Liu wrote:
> nvme_parse_ana_log() reads ana_log_buf and ana_log_size under ana_lock,
> but the buffer is freed in nvme_mpath_uninit() and reallocated in
> nvme_mpath_init_identify() outside the lock. A concurrent parser in
> nvme_mpath_add_disk() can then use freed memory, dereference a NULL
> buffer, read a freshly allocated buffer before nvme_read_ana_log()
> populates it, or validate stale descriptors against shrunk limits
> (WARN_ON_ONCE). Once the buffer is NULL, nvme_read_ana_log() calls
> nvme_get_log() with size 0, where nvme_bytes_to_numd(0) underflows to
> 0xffffffff, and the NULL-buffer bail in nvme_parse_ana_log() leaves
> desc.state == 0 so the namespace is stuck NVME_NS_ANA_PENDING and never
> goes live.
> 
> Take ana_lock around the buffer release and reallocation, updating
> ana_log_buf, ana_log_size and anagrpmax together. Allocate the new
> buffer outside the lock and zero it, and clear ngrps on the shrink path,
> so an early parser sees ngrps == 0. nvme_read_ana_log() bails on a NULL
> buffer and nvme_parse_ana_log() returns -ENOENT in that case.
> nvme_mpath_add_disk() keeps the lockless nvme_ctrl_use_ana() feature test
> and, on -ENOENT, clears any pending bit and falls back to the non-ANA
> path so the namespace goes live even if ANA was disabled while it
> parsed. The ana_work drain stays outside the lock since ana_work itself
> takes ana_lock.
> 
> Fixes: 0d0b660f214d ("nvme: add ANA support")
> Cc:stable@vger.kernel.org
> Signed-off-by: Guixin Liu<kanie@linux.alibaba.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

