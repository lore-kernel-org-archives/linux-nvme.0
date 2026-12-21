Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C9606A31A
	for <linux-nvme@archiver.kernel.org>; Mon, 21 Dec 2026 06:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eoz5a0j/;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XvBX6ERF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S9DQJBkk3yPtU5rKnuJuizAd2z2QmZSAWh+utK1ukpM=; b=Eoz5a0j/jdSBlF
	g79nAHCnNMb3NhseUmwlqG1V1aFf6XlWshCX5K6P02ktvxzIhhqQUFVw+eEG+9jkvyHVwM7p7n+M+
	e+kn5PpAGzurMLMwv7PpswQYrEkutab6uHFS5qHWx2q2Xm0EIjnep/KGqn/O+CwmW5Tg2KcFW4OI0
	XS8lhZimmmyjVUrC5qwe1J2Avt3WOIqffs7WSH0uzHg6+JJDTsyGiMaKERbvrSETp44pOu+kU1/Rd
	glnDem9AREz55OZpaBZ/fvT1l6uYhOg8jVJawKx2lO7fmcnirJja+4EhZCz5VefPk1wKuYw9Y1Zh5
	cWRQY0HQtIrzVOOifv2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXJR-00000007J08-08YU;
	Mon, 21 Dec 2026 06:56:01 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXJO-00000007Izc-2QZb
	for linux-nvme@lists.infradead.org;
	Mon, 21 Dec 2026 06:55:59 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50QvT3096506;
	Mon, 21 Dec 2026 06:55:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=S9DQJB
	kk3yPtU5rKnuJuizAd2z2QmZSAWh+utK1ukpM=; b=XvBX6ERFkR2UZHN7u4dXHk
	tdoF1yfOu1RJgDc7hliRlYIQkbS7XFBvhHkRuOvnEdg8ERM5yNqsIE/8EgQCFK3F
	1HPPgw6SPtzbGHqBzsCeazf0d8paQ2hqUvRAIaZs+eN24Kp+Y6pWy8izuF86f6aD
	NQxn/YvWXfoEY6bvBxVeZ4qWIl8n0202QGGhzMLDXdAA3QzteZuL4u6aA39ser+Y
	eJ888Z/AWHyw8bkSY67wGzO1nQas3U+xWqhYIbZ1h4c/AJMpED5aq13y7W0YxlQM
	yo9uVmj/ml6uZlCa1CAOKIfM4AinfnH1ISOs44+mhm3FTFlIrTQVGwOkrwHrB1Aw
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkyf2h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:55:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aR5I1774430;
	Mon, 21 Dec 2026 06:55:32 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffujxa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:55:32 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL6tVqf27460332
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 06:55:31 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AAAEB5803F;
	Mon, 21 Dec 2026 06:55:31 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2AD8F58063;
	Mon, 21 Dec 2026 06:55:29 +0000 (GMT)
Received: from [9.61.134.196] (unknown [9.61.134.196])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 06:55:28 +0000 (GMT)
Message-ID: <7f6fb3bd-2d19-4e20-b116-e9f5054f3fb2@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:25:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] nvme: multipath: serialize the ANA state update of a
 namespace path
To: Guixin Liu <kanie@linux.alibaba.com>, Keith Busch <kbusch@kernel.org>,
        Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>,
        Hannes Reinecke <hare@suse.de>
Cc: linux-nvme@lists.infradead.org
References: <20261218100034.1682986-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261218100034.1682986-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXzGxJgedO/5Of
 jhQDqxK/DVpUK+Y4Cui/0ROOyft3fd92C+wV8IBDNP9A4nIQk0D5s6DspbMaYnWXWKZEuAPZgBA
 Bzsd6UIjuj2QrfmPkh/ziSFKAf5DGa7AozVDvZaoinsayAMdz5jpvqHcDq+QGTQcVj5nEOpwJeM
 qvvM6LzBvTIhUGzJ4O562BzZqsxhE2Vrss7MsCs1EKUpTOlIlZ8cEND85Z3RXAQ2LSQY+6oChTQ
 zjZX/esNnNp8fAg1xvUZU01wV1ZduJbMYqwzbUYOlbd3JzSJNo/Is54mKzgS0ouCGEL7eqa2J9S
 gGuglvwVkDa5rfgOcLt8NQFp7YN+TSLJjnbb968QBCtVVgMF4PuLis/P8hQI+U5LhaWkfpEqSei
 x+3uoeQM0VRLpHj7tAn4FTz0o91OYJ+t6VfTYMNXdvMR6hixpsZ1ydZZ0eR+07w71AphYDZcdoq
 NB0uj623frTDaoJn07A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX2wvyIVeQwVDy
 gO4P+ezNevuHQgXSbtyjRH33mlBqmsqy9aHBLHE2wsyXClhAzODSghSDt9oXn3+LeGN8cGTUXN6
 PuSviCZMohAK8NLP7jJVZuF8SDgKthU=
X-Proofpoint-GUID: NQLzG4kmylTg5yKZBjG_rCfubag-3kbn
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28cd65 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=SRrdq9N9AAAA:8 a=SM6YaA-28W2A4vcojrwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 09bzS9gxgs_DIfRegYK3zQc15Pz2NDCI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_225558_636097_541BA76E 
X-CRM114-Status: GOOD (  23.51  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 3:30 PM, Guixin Liu wrote:
> The ANA state of a namespace path is written from two places: by the
> ANA log update, which runs with ctrl->ana_lock held, and by
> nvme_mpath_add_disk(), which looks the state up under the lock but
> applies it after releasing the lock.  A namespace is linked into its
> controller before nvme_mpath_add_disk() is reached, so an ANA log
> update can assign the state of the new path in between.
> nvme_mpath_add_disk() then overwrites that state with the one from its
> earlier lookup, which also relies on the group id from Identify and is
> stale once the namespace has moved to another group.  And it clears
> NVME_NS_ANA_PENDING, which nvme_failover_req() may have set in the
> meantime for I/O that already failed on the path.
> 
> Until the next ANA log update I/O is sent to the path although it is
> inaccessible, and every command fails with an ANA status and has to be
> retried on another path.
> 
> Store the state under ctrl->ana_lock in nvme_mpath_add_disk() as well,
> and only if the path has no state yet.  A state assigned by the log
> update is kept together with the pending flag, which only the log
> update clears.  The part that can issue I/O to the path stays outside
> the lock: calling nvme_mpath_set_live() with ctrl->ana_lock held
> deadlocks scan_work against the ANA log update.

Shouldn't this patch be based on the following patch?
https://lore.kernel.org/all/20261204070041.3602839-1-kanie@linux.alibaba.com/

It looks like the changes introduced by that patch may affect this fix, so
you may want to rebase or update this patch on top of it. I see currently
the above patch is applied to nvme-7.5-staging branch.

Moreover, as I suggested earlier, I think we should add __guarded_by(&ana_lock)
annotations to the relevant ANA fields in struct nvme_ctrl and struct nvme_ns to
make the locking requirements explicit. No worries, though. I'll send a separate
patch to add these annotations once this patch is merged upstream.

Thanks,
--Nilay

