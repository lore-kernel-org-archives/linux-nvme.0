Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1313D606A338
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 13:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a1zLRebi;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rDGlH9Jj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GvhOEQ42fZtHSDH6h6yaM0kP9LMOJOQWLvq2bf4OSPw=; b=a1zLRebiilYcuI
	ZPC4HgVaoYBF++xRmH8PRLxq0uzi60SVLGwxjjZv5n9aWN5i0mSA/ek7fbwx6VJAQaVAbdWHvfKFd
	1lGN6d0o4MO85H4m3RxkO61eRoIdjdVHk6F+N7dhONa8dKhS3orrut61WHjwktKOCeZypDvdqAmco
	dcWZhdCNnyNi9W2jk2KbEGMce/NhSpppLLx9e9RYiXSa/+/z61CPVL+DBtIrlMl/p5Nmya8yZAwK8
	FB2+WDFnO/gMMyJi1EniW23Ts2GbDNCjqVjTlFpPfq6hDsKleZL27IEo5slwVm7BAzyQLXe/kr/vY
	IuATFxJo/L5rSUpdp+aQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ64-00000005rXL-3ob5;
	Mon, 07 Dec 2026 13:49:40 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ61-00000005rWU-0zwt
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 13:49:39 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUauf633100;
	Mon, 7 Dec 2026 13:49:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=GvhOEQ
	42fZtHSDH6h6yaM0kP9LMOJOQWLvq2bf4OSPw=; b=rDGlH9JjmT6n+buXznTGPv
	bD0co3JsyzbAGUqePqjj41A+nVj44marbyHNu7QI77E/lSNkwfd18IzL/2qWwXCF
	ElSi/SsJu2ANQeromipaML14JxhIH01KZYP5SX+4XKwtNSEEfcaRYMD6m2iwRQl7
	x+CbsJFps49cxRkVmtsjgy9kACD/2UVrO3Opmqw71lpF/qEOYK0uXrfyLyGAgPaC
	RsZ4VEQkJcpKGab1hGiwW0QbyRKizQYVxMYWa6Idf8Nt19q8qmr7xWqbVw3zTr2n
	fCrEFfUSXs4+W7u9hhpGUTE5sHF0Ha/7F0JM3uzlwz8s0z22FIBk1MnGcHkdSKHg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7e47n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:49:12 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYHf63471717;
	Mon, 7 Dec 2026 13:49:12 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh57qw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:49:12 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7DnBx562980532
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:49:11 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8E56D5804E;
	Mon,  7 Dec 2026 13:49:11 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B6BB95803F;
	Mon,  7 Dec 2026 13:49:07 +0000 (GMT)
Received: from [9.61.25.125] (unknown [9.61.25.125])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:49:07 +0000 (GMT)
Message-ID: <d35bcabb-217a-495a-9a09-6ea596266e12@linux.ibm.com>
Date: Mon, 7 Dec 2026 19:19:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/22] nvmet: add context annotation for nvmet_ns::bdev
To: Bart Van Assche <bvanassche@acm.org>, kbusch@kernel.org, hch@lst.de,
        sagi@grimberg.me, axboe@kernel.dk, chaitanyak@nvidia.com
Cc: gjoyce@linux.ibm.com, elver@google.com, linux-nvme@lists.infradead.org
References: <20261118073505.288910-1-nilay@linux.ibm.com>
 <20261118073505.288910-2-nilay@linux.ibm.com>
 <23016086-7d09-4a42-94d4-3270caee36e8@acm.org>
 <5c756c41-9db2-4c30-90f9-1e170621d552@linux.ibm.com>
 <acebc852-60f7-4479-b53d-139015d3f722@linux.ibm.com>
 <68b7b365-0e6e-4cbd-bdad-38981c664bdc@linux.ibm.com>
 <a59d25c7-a9a9-4dc0-9d47-303a2e366207@acm.org>
 <4af6478a-33bf-453f-9e01-0d8895222622@linux.ibm.com>
 <0e959677-7907-4cc3-a15d-b6f5e4a0aca1@acm.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <0e959677-7907-4cc3-a15d-b6f5e4a0aca1@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MyBTYWx0ZWRfX6lO0Qd0RYGD+
 0Jsv+bcOEQeMTncG2hExBYT30rkHaWZOzHSZR0psP8TOzHhLFk3CDQ9RQGAhhXSh/sCirKwcJnZ
 LWD1O8cUrBMCpzNELK+Xw+Zdp0aju/7xQwB7n0E3HbLmbVmAQ4inbWtI775ZJeYcToI7W/2ELg+
 q8C15GwtLB8giKNYyRPWcoo2EiJjvN3q320Dm+knIZYQ38B4qOTHGwd5Q6mQkrPrqSCV2KfpOE2
 TAEWinsJGnRy6gBJjoKYWo+3HaJNeFvbcmmeLONHKNDR/Wss/CtEUJ/45c5dudDM0MUps+6dvVa
 4b87qmHjRo0Eqm4LfYybH58hjJiPKbC7Y1xJt7/W+c3XcwYwOq/Bbbvylf1811kGnp1bTzaLNZ8
 kFgQVH/gLqrXLo8rU9mCVT5725ge9yij+Eq2f20o3z7EuxYS5ufmNVme8EfidAC4i2YOK8afqAG
 +SaZweK87y5Lddr7MeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MyBTYWx0ZWRfX6OAcNbRHX0qj
 6dXsRhRVJzkia/fJ8lg4rp1L4wYgjwAp0Uow+mrW2mj/dYo/PXyMvy+pRnpiiDamRHMgqXms/sh
 pKkgKUHdCVsPVuVI16i/VcMb6UxVAvU=
X-Proofpoint-GUID: qEvi_EBIvFBXeCSvPtL9V24wixy9NceK
X-Proofpoint-ORIG-GUID: sgW_HlfGwy-9aiya9YMNhSjdIjy55O-0
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b16b959 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=BMFwAoVOcGdfHVBt1HQA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_054937_722847_79343347 
X-CRM114-Status: GOOD (  21.34  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 2:51 AM, Bart Van Assche wrote:
> On 12/4/26 10:54 AM, Nilay Shroff wrote:
>  > Therefore, although annotating the I/O handlers is more restrictive than
>  > using NVMET_NS_ACCESSOR(), we still rely on the runtime guarantee that
>  > the namespace reference is held whenever an I/O handler is invoked
>  > through req->execute.
>  >
>  > Are you comfortable with relying on this assumption for the indirect
>  > callback path?
> 
> Hi Nilay,
> 
> Yes. Not tracking capabilities across indirect function pointer calls is
> an inherent limitation of Clang's context analysis.
> 
> Annotating the I/O handlers with __must_hold_shared(nvmet_ns_ref) is
> still much better than NVMET_NS_ACCESSOR():
> - it makes the precondition explicit at the callback entry points
>    instead of hiding __assume_shared_ctx_lock() in an accessor that any
>    unannotated caller could invoke,
> - Clang still checks all direct calls within the I/O path (and any
>    direct callers of those handlers) and ensures they only read the
>    guarded fields, and
> - it lets the handlers access req->ns->bdev (and the other guarded
>    fields) directly without accessor macro boilerplate.
> 
>  > One more point: shall we add lockdep_assert(req->ns != NULL) for each
>  > indirect I/O handler so that at runtime lockdep could validate that
>  > while that I/O handler is invoked, req->ns is not null?
> 
> This is not necessary. Dereferencing req->ns inside the handler would
> immediately trigger a NULL pointer dereference anyway. The typical style
> in the Linux kernel is no explicit checks for pointers that shouldn't be
> NULL.

Thanks Bart! Sounds good! I will spin a new version of this series
based on our discussion and send it upstream for review.

Thanks,
--Nilay

