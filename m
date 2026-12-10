Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09A6606A329
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 14:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zyNqdtd6;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WKeQzYq8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4kCFatliHDA+QDVkOYYxCB6R1ol3/dbAA1hf+51/ay0=; b=zyNqdtd6WeeBM5
	g5RmdNh3zWutUobRJq3afzcPxuvoicaCtlxjJ2b4I+IjkqzT5Z+R5863d3iZ3oPYOzqsKq12OLOws
	e2dSEuS7GZ4z4U7YL1Dohv6UXGwGtLHeYI70CteEuoj6G9n9nnLePV7G4PMTmXOXmK3+lnRZR0SLL
	mwKIs7QTQjjKQOrbobFbZNEveY8UMR0uvBKIxHr/yCqy+f71VKTzP4p7RCflIl58bUg2lhZwWfI8A
	VZ0D6GFI8vJ8xw+EKTJL+ng+jyBzGn6+JbTYToEJW4dJ5GY7oVilJqGqWo9Ut8xOr7G663RzH1CO0
	QKz/BebFt1QlKSTvkiwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbew4-0000000FRy8-0gN8;
	Thu, 10 Dec 2026 14:15:52 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbew1-0000000FRwH-0ADe
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 14:15:50 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEBCYh2219609;
	Thu, 10 Dec 2026 14:15:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=4kCFat
	liHDA+QDVkOYYxCB6R1ol3/dbAA1hf+51/ay0=; b=WKeQzYq8GRAjrttYs85lFy
	cUfuYTNE71FYQVnU/yir6mHKNSzwJp0VFg6jLfMZcrrjsu8hQH1zOABmXZplrmXv
	L6l7RHOR5+a/YU0i9QL8tHwpzLS4XHYTAs8RozkirTwurkASDFYMtAkrzyBxuw5h
	Xe3rxmN2BjQor2bQxTIFRJ+/8f+aH5gAyfoelbIwxSTF6IyLaqukEeAGf1scw0gr
	EMU8B1NMRu38+cHll4CwMHOTkdr1oRc8FORfJHotHkBJxKkeYek2aNAfSINdLw6c
	zwlaKAoU62Voo4MxUjFXQGyGtsZxxhEl1UY0gl9YD8YCgEHx1GEKB6MnJYQZvSeA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7xe4k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:15:36 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnaFZ2876931;
	Thu, 10 Dec 2026 14:15:35 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxgntq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:15:35 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAEFYoZ58196318
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 14:15:34 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AB4725804E;
	Thu, 10 Dec 2026 14:15:34 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C86C65803F;
	Thu, 10 Dec 2026 14:15:31 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 14:15:31 +0000 (GMT)
Message-ID: <2f299e1a-08d7-4552-835b-7216a3e93d83@linux.ibm.com>
Date: Thu, 10 Dec 2026 19:45:28 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] nvmet: fix passthru reference lifecycle and locking
 races
To: luob87709@gmail.com, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261210122630.497-1-luob87709@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261210122630.497-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX0KYjqVTuQxuO
 9HrMRpfFQVzwtuIINwU3hPgql35HGR2P2kyWSR/OtCPSDkNNiVyQc/4AOb+xY/bd+zcVs2qNw2+
 9/Z6uLml/3LOfCwKt4N4lVYrP4UbcnqUHmc3nKvjwKGiCpQNkLwUJEoVRvp60/2V4aK6Q4kieIy
 ULKiWnPOO+gW2m+CAIvR2T4hkyEFpb/UvRlFrr291a3QLpULh+ebilxNP53CymqEWafNbIL9FOr
 cokp3QbU3fz6k9HNaHXyiDmlCIx/bEbN2AKSmb3MzD5izC7pypW0Q6XpuX9lw0Oow+XFLDZlEdZ
 iyLniokA0tYI3vqVfTVYKgG8xcWRy9xzIX3AgvFdHVRkV6nj4h3pBFpHn05KdfLbhUA3r6o2I7w
 ikQLDd/yHfoKfywBrNekDcJGyRkGUYLgkp68UKOZuwM2MRDGFP5ZwfB6bCmfrHA+O5xx+IOyQO7
 a7Ihk9HoT1bFlpLbclQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfXzXwPUkqXzo09
 oLNnvTOb2ZX50UubTkmgDEDdhk9cnG7e5rZPLkaIen+pMUQrRra78F4W9D9k6AwD2FJHSBZwlga
 8EwbmUZAPr2SWqLHKB9qju0x768hJCY=
X-Proofpoint-GUID: GmWU_tbq2W6GYKF5k6qg6X0EC-C8PYu1
X-Proofpoint-ORIG-GUID: DIUcY44xfK4FSmZIPcL-Ib7HTXkHe7Rb
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1ab408 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=SSw2-B9WyzJjQl2wQ78A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_061549_211736_9D9B480C 
X-CRM114-Status: GOOD (  15.91  )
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

On 12/10/26 5:56 PM, Bin Luo via B4 Relay wrote:
>   #define NVMET_MAX_MPOOL_BVEC		16
> @@ -817,39 +817,63 @@ u16 nvmet_parse_passthru_admin_cmd(struct nvmet_req *req);
>   u16 nvmet_parse_passthru_io_cmd(struct nvmet_req *req);
>   static inline bool nvmet_is_passthru_subsys(struct nvmet_subsys *subsys)
>   {
> -	return subsys->passthru &&
> -		test_bit(NVMET_PASSTHRU_ENABLED, &subsys->passthru->flags);
> +	/* Pairs with smp_store_release() in nvmet_subsys_passthru() */
> +	struct nvmet_passthru *passthru = smp_load_acquire(&subsys->passthru);
> +

I looked into the Sashiko comment about pairing smp_load_acquire() with the
corresponding smp_store_release(). After going through the LKMM documentation,
I think the point raised by Sashiko is worth considering.

Accessing subsys->passthru using READ_ONCE() and subsequently dereferencing it
creates an address dependency. Linux preserves such dependencies, which provides
the necessary ordering between loading the pointer and accessing the object it
references. This means that using smp_load_acquire() here should not be necessary.

So I think your earlier version using READ_ONCE() was correct. However, I'd
suggest documenting the reasoning in the code, as otherwise this might be confusing
to someone reviewing the code later. Something along these lines:

/*
  * Pair with smp_store_release() in nvmet_subsys_passthru().
  * Loading @passthru using READ_ONCE() and subsequently
  * dereferencing it creates an address dependency, which
  * provides the required ordering.
  */
struct nvmet_passthru *passthru = READ_ONCE(subsys->passthru);

> +	return passthru &&
> +		test_bit(NVMET_PASSTHRU_ENABLED, &passthru->flags);
> +}
> +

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
> +	/* Pairs with smp_store_release() in nvmet_subsys_passthru() */
> +	passthru = smp_load_acquire(&nvmet_req_subsys(req)->passthru);

And the same reasoning goes here as well.

(BTW, my bad, asking you to add smp_load_acquire())

Thanks,
--Nilay



