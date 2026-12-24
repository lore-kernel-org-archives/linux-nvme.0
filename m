Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44FF606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 24 Dec 2026 16:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLYhtDzs;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nv42OfsH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z62GaxCpFpx8YeiKwLNSacsR9wzn6c3eYp7NLYbCG/M=; b=HLYhtDzsvuW3eh
	6jzy2rXlX0p6DBNUlZKuS9R1zN0irnoUyYkI9re/DesoK8GRbIT/OfLdYsgwiuWzJ4mEN1iwcZXZN
	x9o8sRRLEfJ6UbyTDlzlUzserLH4NEoQVDflRuhEJZlVqJIbT1MZ5bSkN4XtNXJS2YQFWTbMl9zjZ
	qcs/KajI5BrydmFcbYycLNAW0r7VagvzyqaoVbPMWNb3mW3d00FMykpuelLuYlM4X219chRsveSIq
	cGx90qUKscXdv+lPj3xklLfjVfy6DE8tWTiFuLnPaWp1LZ+ot3XBE73SugRpRc5a2oJNCMK5FV1qt
	uLLWFMJH5oJeIX37zhlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglVP-0000000FRke-3JuM;
	Thu, 24 Dec 2026 16:17:27 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglVM-0000000FRjx-44K9
	for linux-nvme@lists.infradead.org;
	Thu, 24 Dec 2026 16:17:26 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BODULJQ2552961;
	Thu, 24 Dec 2026 16:17:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=z62Gax
	CpFpx8YeiKwLNSacsR9wzn6c3eYp7NLYbCG/M=; b=nv42OfsHw6mIvhmg8tNneY
	anz3xwmn7kCMmwujygVF0Efy2r9PTQysctGyaEwbDunNIfvR0winA9ojnwc+u6O2
	8pdQmkQtSFdiBY1qcbAqbSkx8Ln3fDlOFbGXfSRG4ZG2LAb1p0Px3+0+/nt4Mlg1
	Geiw9j+cucohX4nBE5htIYSAk/tBmSdr9D0hYHtncOVjLOJGXNiY1CBFhoTJUGTN
	3n5exICCP93NSBuB+3eqKzVYhvZfkcJUNVQqDaAPmc4BwF7msHUSe62GEe3LU2wT
	cGs9zqMdYDCKdgQZ68qqihkojUF21o2xQabgac5WM4Qe8TXOcLdxYexLsl6ryEKw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf3vx4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 16:17:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BODvs5s826540;
	Thu, 24 Dec 2026 16:17:03 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4js4r5gayq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 16:17:03 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOGH2fC11535056
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 16:17:02 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8ACAD58060;
	Thu, 24 Dec 2026 16:17:02 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F61458056;
	Thu, 24 Dec 2026 16:16:59 +0000 (GMT)
Received: from [9.61.143.108] (unknown [9.61.143.108])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 16:16:59 +0000 (GMT)
Message-ID: <6117d3af-15ab-43d4-babf-88641e2e8f79@linux.ibm.com>
Date: Thu, 24 Dec 2026 21:46:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nvmet: fix use-after-free in configfs string show
 callbacks
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>, hch@lst.de, sagi@grimberg.me,
        kch@nvidia.com
Cc: kbusch@kernel.org, rahul.priolkar@asu.edu, linux-nvme@lists.infradead.org
References: <20261222113709.243813-1-soumyadipsaha1990@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261222113709.243813-1-soumyadipsaha1990@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MyBTYWx0ZWRfX9c/Z+qT2Njzr
 PvaCkbgGoAqw1I6cUNcwSgV92gUTdSrogkaWj+2lCLI/K/PXdFvyt9DpnTSxZU22TNHaikDwRTm
 e/TE/CPpBv8uE2hWABzT+T4PKa2KCJpGfnGRQfTUUjgd6WFI00ZeG2Yhje/aTnv+zIw0fAYYzOY
 /Ly4/xdgUSAPkgknCIK8LZSnBZMDtjcZ4Zxm77lAweRQc6y/FGHirrsZxNe1uqqtfFykIylnWO0
 uyyaAbdiNjrj1RUqNnOACWHwrV0lBQ4uVBgOTRymWcbChZikdUuiPUEAX6is5UgSYU70uffxqTY
 tqwiNFJnP6mJPp66nBEw6VTm/LkQe7tLssSNQV7OMBeWvnczQcUcwsYzu6pMZLSMlp06kFVYbN9
 EMHaFTXzo9CTeJq0+02IDJSXj3nswo0iATDABXEHL3aA0A7CVYUtdX+jWkLR3QI0aO281vlVHRs
 cy8jsynFVv+SooPndAg==
X-Proofpoint-ORIG-GUID: 4JGtZ5N7wXggge-rL7V-2227cJfB_4lA
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2d4580 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8 a=Q6VduaYGX4as8MLDJKQA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MyBTYWx0ZWRfXy94jXFzXKR+/
 Y88v4vF9q8q5Ybzwqi5/Y0b/xlGbAjBc5fJK/wXG+IPVG/0ImRRYnmJULpgVQhImNtRFfOc/Vh+
 9nRK/dAiLXIyKGMLgE/6vZPpXH56Fsw=
X-Proofpoint-GUID: ZVHaZS0F9WqWYetADUVnE3-1OnNVJqpL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1011 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_081725_159820_FF096278 
X-CRM114-Status: GOOD (  27.63  )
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 5:07 PM, Soumyadip Saha wrote:
> The show callbacks for attr_model, attr_firmware and discovery_nqn
> print the string without holding a lock. The matching store callbacks
> replace the string and free the old one, so a concurrent read can
> access freed memory:
> 
>    BUG: KASAN: slab-use-after-free in string+0x476/0x570
>    Read of size 1 at addr ffff8880088a2e40 by task bash/226
> 
> Take the lock that protects the pointer update in each show callback:
> subsys->lock for the model number and firmware revision, and
> nvmet_config_sem for the discovery NQN. The model number callback did
> take subsys->lock until commit 0d148efdf0f0 ("nvmet: allow mn change if
> subsys not discovered").
> 
> Reading each attribute from three tasks while a fourth rewrote it for
> 20 seconds gave 3212, 3152 and 2650 KASAN reports. With this change
> there are none.
> 
> Fixes: becc4cac309d ("nvmet: fix memory leak in nvmet_subsys_attr_model_store_locked")
> Fixes: 68c5444c3172 ("nvmet: expose firmware revision to configfs")
> Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
> Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
> Link: https://lore.kernel.org/linux-nvme/6b1199f2.775eecd7.38754.d3de@mx.google.com/
> Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
> ---
> This covers only the show callbacks from the report. device_path is
> handled by Nilay's series [1]. The use-after-free reports in the
> discovery Identify and nvmet_root_discovery_nqn_store() are not fixed
> by this patch.
> 
> The fix was written with the help of an AI assistant (Claude). I
> reproduced the bug and tested the fix in a virtme-ng guest with KASAN.
> 
> [1] https://lore.kernel.org/linux-nvme/20261118073505.288910-1-nilay@linux.ibm.com/
> 
>   drivers/nvme/target/configfs.c | 22 +++++++++++++++++++---
>   1 file changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
> index c60d6c8949d..e26727f19bd 100644
> --- a/drivers/nvme/target/configfs.c
> +++ b/drivers/nvme/target/configfs.c
> @@ -1630,8 +1630,13 @@ static ssize_t nvmet_subsys_attr_model_show(struct config_item *item,
>   					    char *page)
>   {
>   	struct nvmet_subsys *subsys = to_subsys(item);
> +	ssize_t ret;
> +
> +	mutex_lock(&subsys->lock);
> +	ret = snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
> +	mutex_unlock(&subsys->lock);
>   
> -	return snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
> +	return ret;
>   }
>   
>   static ssize_t nvmet_subsys_attr_model_store_locked(struct nvmet_subsys *subsys,
> @@ -1737,8 +1742,13 @@ static ssize_t nvmet_subsys_attr_firmware_show(struct config_item *item,
>   					    char *page)
>   {
>   	struct nvmet_subsys *subsys = to_subsys(item);
> +	ssize_t ret;
> +
> +	mutex_lock(&subsys->lock);
> +	ret = sysfs_emit(page, "%s\n", subsys->firmware_rev);
> +	mutex_unlock(&subsys->lock);
>   
> -	return sysfs_emit(page, "%s\n", subsys->firmware_rev);
> +	return ret;
>   }
>   
>   static ssize_t nvmet_subsys_attr_firmware_store_locked(struct nvmet_subsys *subsys,
> @@ -2464,7 +2474,13 @@ static struct config_group nvmet_hosts_group;
>   static ssize_t nvmet_root_discovery_nqn_show(struct config_item *item,
>   					     char *page)
>   {
> -	return snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
> +	ssize_t ret;
> +
> +	down_read(&nvmet_config_sem);
> +	ret = snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
> +	up_read(&nvmet_config_sem);
> +
> +	return ret;
>   }
>   
The fixes for nvmet_subsys_attr_model_show() and
nvmet_subsys_attr_firmware_show() look good to me. However, I think the
fix for the discovery NQN is incomplete.

I saw your note that the use-after-free issues in discovery Identify and
nvmet_root_discovery_nqn_store() are not addressed by this patch. However,
there are also lockless accesses to nvmet_disc_subsys->subsysnqn in
nvmet_subsys_make() and nvmet_execute_disc_identify(). These accesses are
not safe either, so I think they should be addressed as part of this fix,
along with nvmet_root_discovery_nqn_show().

The use-fater-free in nvmet_root_discovery_nqn_store() is different and
could be fixed separately in follow-up patch (if you prefer).

Thanks,
--Nilay


