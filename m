Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C91606A325
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 11:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DpQ0LVku;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=g/hChw1P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=azZmDsH5RVCSu71H1cg5Xi8E5KNJUS1LBecpLXXCjM4=; b=DpQ0LVkuGxUKy7
	QZxMFod2WaZpnhd/Gx5PXxmwRYlBXx6W9rarn9AYHf3pVDnQx/bEgveud1xYYQBFqK7V8CemgwqOH
	8L+woE+ZujXU7TEgRpn2+9TLbWyF0uXNkWhN6eSXETSeVskDOeZpphbiQ5CMYMwQhvsBAmLoKkD1b
	omS4tFI35k0sawVJs0RS4PMo7FqbC+MItN+kyYti/z1H9Gm53Bkxl0Q8dJpCyOijVxKx1nYjkpPjL
	8uJ2UaeWhs7orO15zuwC0iIg2VZmgWs2Ftvj61O0RBKakLXirkBHa1lXFhga9UDkguWY4FszmRF+q
	qP+DebIIq8IU308OwyIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcGW-0000000Ej98-2Q9V;
	Thu, 10 Dec 2026 11:24:48 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcGU-0000000Ej7w-070p
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 11:24:47 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA65kN84145438;
	Thu, 10 Dec 2026 11:24:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=azZmDs
	H5RVCSu71H1cg5Xi8E5KNJUS1LBecpLXXCjM4=; b=g/hChw1PVxK0HS7c19aLdN
	hNT/HYLqV2YhShn0zq72EkdL4mzy9Bys1zAh3/dcCjckTYizhUO1cpOif4EUBtzS
	O9uTANCG+T53VjxEKYUXsuovoNsG/BzdjOG4v/XSwdDVSbiX2CTNucB3qjKsWW1U
	BVg4HZbR6QJ5L2S8JIf2QvutZJPxyGXNaJCVL6CE1uG8Hj/oMNjr9xWypb6NPdtM
	VqNtSUi9w0VhC9zXnRCBexlqVZYAe3bVceHsaYGdutN9njl5YYyDBb1ZrHSkdV/J
	lbT1BZIOdMWBCe9A2cWq0rDPCB1kvkRLZ9H6MA3zvaDCV1OHW9WtvMXa2Qpy4+/A
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab48u6p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:24:32 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnhaB2877009;
	Thu, 10 Dec 2026 11:24:31 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxg2y0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:24:31 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABOUUs62062972
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:24:31 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C639C58056;
	Thu, 10 Dec 2026 11:24:30 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 540385804E;
	Thu, 10 Dec 2026 11:24:28 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:24:27 +0000 (GMT)
Message-ID: <99f517d3-d853-4383-a055-ef2af1f27ae3@linux.ibm.com>
Date: Thu, 10 Dec 2026 16:54:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] nvmet: fix passthru reference lifecycle and locking
 races
To: luob87709@gmail.com, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261210073525.486-1-luob87709@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261210073525.486-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX4KAlcjPvrGlj
 T/EWGf65g6TvMJIY9PpWOMr4pp9F8lWwaAh2phJWNSQ/ULTAdKCJqqyyzHxRLISEXT+t2d57tJw
 wl7xIrNbLBJfPHrKsO9SNLtqb+xMSEtWv/nr5m8eE+ZXj2pkT7+QhgCykZeoVVQ5vtnbJDT1NzP
 mudqaRFVnz4QtYQJC8NNoaQ65Qn8oFJgHSbP1dwM3d3YC/mxx+ayTk0Rmd7guub51fP7USEtpfl
 49165kExTQ3u8LxNC+8emcaZR2VwNi8fUm9Im1NYf2VyjJBMRds3Tp2qd4JdmyqVOYcuj1+JSRk
 p3s+hoo6q/EO3qSjHqrBwybFO9QDEia9/pk0TJbfP1c7tOfHtAVzdUexW2h1ynB0VFKi+RjOGCn
 EYDi4IuFcL9sbSV63LfdZAq9FNy5gqoG+7lUnTTDkbswntvg2+IVVzV2YwhUSNQ0uR+JSqiDEJi
 tB0a/4WeM1zwAWKVOnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/gNK8dB6eBQs
 latxF1kkxJ48KJiLGIRJ8KVBQt4mLS5Rcqq2ck0x2a97UhoWrlt/3+Cw15+ZlAUdrJ1F7u286Ja
 RSuhGl9h8UCzFwnkJnZ6Mcxd+eTiMeM=
X-Proofpoint-GUID: 9mS4FqZ-sd4QUsQ_bj0epRfPdZHUFHhC
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1a8bf0 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=BUMb52gePN_KOZIqIyoA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: dzZJGtxqWLcbnT9V_yx_KmTlS9xVeUvU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032446_080121_EE9ADECA 
X-CRM114-Status: GOOD (  12.85  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 1:05 PM, Bin Luo via B4 Relay wrote:
> @@ -817,39 +817,61 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req);
>   u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req);
>   static inline bool nvmet_is_passthru_subsys(struct nvmet_subsys *subsys)
>   {
> -	return subsys->passthru &&
> -		test_bit(NVMET_PASSTHRU_ENABLED, &subsys->passthru->flags);
> +	struct nvmet_passthru *passthru = READ_ONCE(subsys->passthru);
> +

As subsys->passthru is now published using smp_store_release(),
I think, we should pair the above subsys->passthru read using
smp_load_acquire() to make the publication contract explicit
and consistent.

[...]

>   
>   static inline bool nvmet_get_passthru_ref(struct nvmet_req *req)
>   {
> -	if (!percpu_ref_tryget_live(&nvmet_req_subsys(req)->passthru->ref))
> -		return false;
> -
> -	req->p.ref_held = true;
> -	return true;
> +	struct nvmet_passthru *passthru;
> +	bool ret = false;
> +
> +	rcu_read_lock();
> +	passthru = READ_ONCE(nvmet_req_subsys(req)->passthru);

I think here as well, should we should use smp_load_acquire() while
accessing susbys->passtrhu?

Otherwise, changes look good to me.

Thanks,
--Nilay

