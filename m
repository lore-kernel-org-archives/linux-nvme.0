Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F3E606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 06:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cW6j84Ld;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VJGVuMgk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NHRNVd/DwFTnEkHmh2g1Im8YhnlkwwAsD7biQaLJac0=; b=cW6j84Ld8PXNPw
	tjhZRkRIJOSNyNukZwe966GPy6zT1MV1ZVzUwHFcHAXY3dRdjo+pnawm+faNaZLBFE9k4/wQghi0r
	tfliIycGpOikxDmmRDSro8CMCPtD5HbgpghigoHjOym3EepEfkolKGVtiBLqesRICCOYA7TribLHQ
	JjSt8eOE8i/ve6QCxC1/yk96zC4kj/8qM/+gcrbnalSIdWdh+23fcUKBFuZkMt2MwRXn0I7LRo8BQ
	e4UUUpVtm9O5oP5tB4S8/gxGkhrNL0E6q/ASjB0YEG4fFjR6X/nVGg5ow9ZppRZ0CU2kBNLyHabjn
	F2GR/6Em5oIF5zewBGkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3r8-00000001fiz-0xUE;
	Mon, 28 Dec 2026 06:05:14 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3r5-00000001fiW-1mff
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 06:05:12 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS40Pvu2460063;
	Mon, 28 Dec 2026 06:04:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=NHRNVd
	/DwFTnEkHmh2g1Im8YhnlkwwAsD7biQaLJac0=; b=VJGVuMgkp8QEYwAV6MJKRO
	0L+YAJLGe+pOpSS2TQMiW8O8zIBwYEly8v4E2MdayIJP917c9VREG5BZdTyN84B+
	FHEhyCWvMyCgXgzXRtDNu4RH0hm7kTaeUj4eLeTxibwyyYX3QYmy0SSiYYY97VKq
	n6Wq6Lfre1pCcaoOj2U1sPt3STNRDNy4/yLWw9YlPvoCULEw0kDO1kXZJ0rZgnk2
	RlFh2JO5duCzoGpBM2mJ2xF+k6YOJD0+QMWx7WUFFVaVu5ziDKCTNDL4x7b3ou43
	YlKeD2xB6KLG51kEPPMrwLm+nqRSqBcAusAu5SKAOAqlcOdmX399N6Vihjh1Sxqw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt58qwhpv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:04:56 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3nXh7736798;
	Mon, 28 Dec 2026 06:04:55 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtqwpukxx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 06:04:55 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS64smV60948800
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 06:04:54 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 43B5158056;
	Mon, 28 Dec 2026 06:04:54 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9DF0C58052;
	Mon, 28 Dec 2026 06:04:51 +0000 (GMT)
Received: from [9.61.76.200] (unknown [9.61.76.200])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 06:04:51 +0000 (GMT)
Message-ID: <f3ba21b7-20e4-4a02-9f11-284d1de04362@linux.ibm.com>
Date: Mon, 28 Dec 2026 11:34:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] nvme: multipath: serialize the ANA state update of a
 namespace path
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261225082807.1413615-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261225082807.1413615-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMiBTYWx0ZWRfX3YjpR5eEI0YX
 0XRW5q3dMiAtAgt7239Ox1Xaf9q06hvHmU/0qXZdpFw2FBwI6VaU13iQokiij+khLbqx9SXjQeH
 RPhhotqSLy1SN+mWUVOAMvDiMsr1Mf4RKPwPD+ThfleoTVwJXMWZ8o6guKQunYOAKcnzBuimjp2
 JsJcSgWRMV/y69167WaqfyOs2oFaM/+Hly7AtrUrGUIHgxeU/gyiFdxwdZ7iW4fOSn+h+PqgXvX
 q+z/kCMMfg0MZGIT0gZXXOYE7rYdjdnsFoFF9Du0c+oM6dtuG/8QRh8JWHUnGKeAOqp+gzNwrcM
 c7olyQnnejECuDpODFM4Dty6fVifmU+62vkHLD8bevrK9RjYG5HWuWrfKaJnX4A1qd54zZxqSeS
 X4be1XLwvsmsjiy1lqBqxYfGR1mxFctcSIbrCN9CBVhZg+lunsLr6pbMZa+2CSjDurnXMKr02rs
 wIJ+OC8v8KVNiP9CHAw==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b31fc08 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=AQKVdT6T7ADodTUNO9kA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: HdEXKgz8j2EqymNWAW1QDhe6DQP9GBaL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMiBTYWx0ZWRfX8hOZKTpsYv7w
 GitaLf2ipe7uI1/LrZgvzqsI4Wgs5jcE5xSQ42ptaTyx8bTlHm9S+lIHfcKG1k1yBKEud/C9OVf
 yxBUTIg1djNBPiV4sGDS9jwBQwtAe+E=
X-Proofpoint-ORIG-GUID: HSI3MSnBxbsxLJPVpdnJIaRup9G1Ds9S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_220511_555278_5FE07D9B 
X-CRM114-Status: GOOD (  15.43  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 1:58 PM, Guixin Liu wrote:
> +		clear_bit(NVME_NS_ANA_PENDING, &ns->flags);
> +	} else {
> +		if (!ns->ana_state) {
> +			/*
> +			 * The path is linked into the controller before we get
> +			 * here, so an ANA log update may have assigned its state
> +			 * already.  Keep that state and the NVME_NS_ANA_PENDING
> +			 * flag; only the log update clears it.
> +			 */

I think the comment above is applicable when ns->ana_state is non-zero.
Also, you may want to address review comment from Sashiko. Other than that,
current change looks good to me.

Thanks,
--Nilay

