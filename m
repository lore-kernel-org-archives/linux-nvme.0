Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D07606A31F
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X3Z6DuS4;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OjI+2i3I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Iwmp9XRfROcgpvQ4RfR2/Iv2mHO0MLQjj4iVgLy8l8U=; b=X3Z6DuS4TsRw1V
	Y5SbVEGB9i21mvgvMFMuR7PzSzYOrNRfEY0FMhC/5QC3pt02SzlO+RUVqs6KJ+wWORuyCd/D1LIzk
	D8uSH7AhGsQUbic/YXaKWdu7Rt2O3sPBYezQeOSPCJBWFfvbOpV9ic8T+7KnoxdT9ZQ8Zjz8UsxmQ
	5rD+cZOhyhfS0fuhn1D8X4GB7vTz0cLW9C90ZAa4sXBJv4KIp5X+jh20LcMmNA8tj29zpei4kfubY
	1zCGXZ6g18mSFH3XNl3Plz/WnmZAQmzyDxebxZKAEPjrjMdYIF5txP7z+WGPSoRrjbn/YwOjl2a7u
	tEqcmQ0pRwwwLQMJ5J0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7RU-00000001smt-3JeT;
	Mon, 28 Dec 2026 09:55:00 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7RS-00000001smA-3I6H
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 09:55:00 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80Eqf467842;
	Mon, 28 Dec 2026 09:54:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Iwmp9X
	RfROcgpvQ4RfR2/Iv2mHO0MLQjj4iVgLy8l8U=; b=OjI+2i3IrJrqG4+MIAj/O0
	ooCYqyNPtUQPn61ggq5BxztF1ftWjPCjtPVukZc1JFuWYJiY5IBXUWUqVWufLT88
	qLIC4i7wXoWiA/ZccUIKz98nE52Z3/uvF/w87rchJO2JDP2I00het+sWPOJmh6ck
	RLt9YFib6P6qChexMEzTONyZeyIJ5Y/FkhrcJWmgkjgjcaN0/lJTMFmE+vr6gDMV
	H6EmH4Z7l0Q6rq1haY0BgZcaKbgye0hUaZ34h0d7CxJCn8uGQF23bVaRVo9TzF+R
	TOeryzhoxRoAIxlVM76u+9X4sCVm60yBZh2N3uhsln0E/My/Rw0YVSMjOaNrgIJA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt533p6q3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:54:56 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7o4Wq007230;
	Mon, 28 Dec 2026 09:54:56 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jtt4fuuqt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:54:55 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS9stHX14221912
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 09:54:55 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8776F58056;
	Mon, 28 Dec 2026 09:54:55 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B7E558052;
	Mon, 28 Dec 2026 09:54:53 +0000 (GMT)
Received: from [9.61.76.200] (unknown [9.61.76.200])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 28 Dec 2026 09:54:53 +0000 (GMT)
Message-ID: <24cdde48-5673-48fb-a190-47fd4d8eb915@linux.ibm.com>
Date: Mon, 28 Dec 2026 15:24:52 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] nvmet: hold su_mutex to walk the subsystems in
 discovery_nqn store
To: Jiayi Zhang <zhangjiayi1014@gmail.com>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
        Soumyadip Saha <soumyadipsaha1990@gmail.com>,
        Rahul Priolkar <rahul.priolkar@asu.edu>,
        linux-nvme@lists.infradead.org
References: <20261226082542.2088952-1-zhangjiayi1014@gmail.com>
 <20261226082542.2088952-2-zhangjiayi1014@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261226082542.2088952-2-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX5NVDCZNxokS8
 9b9U7YrWD/dXGBL1usc7VAD4REqc0zUmnuFC5D0bKQW62Xlbu0fH5HZ2oKJMWonN7gDOtpFecZj
 1m/92D9ZMTvXFTnMCm7IJeDPsuNohLto5KSBfHn3PTSeCwILSGRLHIKAHu0aZ266K137ecgi2Gp
 ksNrhz9VMvcstf4kiAE4l0Qat81ov6j2WDgKk3MsntJjrqYYBYfOgnjp9Ui0o0cB86m08LExp3p
 R8EeF6FUAUBTGVczGwWjgojYIJeacaUlseORL5iuCqkr44eG6gwz0qClb+3D5dbJqHc2i4CZlP5
 4q/tK86i8wCWQWqUGpKs5ye/XcABupQMa5SubTRorSe8xs0XnJyWDR57ykcKFMSaPEufYxaI74E
 JDHczvD+U+ahbovCofMaRJcu9imT78DNCte3GCAfzQOcNHcNRjGeWHjWGHPKJMQuk3/tBWYTHlJ
 Jm1oslXlf7REaUmGk2Q==
X-Authority-Analysis: v=2.4 cv=cLF1IVeN c=1 sm=1 tr=0 ts=6b3231f1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=U9rwlry5FQRJRFqbQGcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: TcuScmUArGs3aIxXtmU86a2yvc3z1CGx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX6TLj2lmfV1gM
 FdBjmsHO2n4QcKOfUvRrHkIveCAYsN2uWHNNz6rdp7q8wkIyTLZBaUi3D6XNTLj+rJ0ROLGXLpF
 xd/ATVW98zxPxArY1MnuElnBT9thNTg=
X-Proofpoint-ORIG-GUID: XAENMZKfJZN0xpwMQJcv79MSuBrpkzl0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 malwarescore=0
 phishscore=0 clxscore=1011 priorityscore=1501 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015458_831401_C8A90206 
X-CRM114-Status: GOOD (  13.77  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/26/26 1:55 PM, Jiayi Zhang wrote:
> nvmet_root_discovery_nqn_store() walks nvmet_subsystems_group.cg_children
> to find a subsystem that already has the new NQN. It holds
> nvmet_config_sem, but configfs changes this list under the su_mutex of
> the configfs subsystem. If a subsystem is removed at the same time, the
> walk uses an item that is already unlinked or freed:
> 
>    Oops: general protection fault
>    KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>    RIP: strncmp
>     nvmet_root_discovery_nqn_store
>     configfs_write_iter
> 
> Hold su_mutex during the walk. It is taken before nvmet_config_sem,
> because configfs calls nvmet_ports_make() and nvmet_referral_notify() with
> su_mutex held, and both take nvmet_config_sem.
> 
> Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
> Reported-by: Rahul Priolkar<rahul.priolkar@asu.edu>
> Link:https://lore.kernel.org/all/6b1199f2.775eecd7.38754.d3de@mx.google.com/
> Tested-by: Soumyadip Saha<soumyadipsaha1990@gmail.com>
> Co-developed-by: Kaixuan Li<kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li<kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang<zhangjiayi1014@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

