Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A10606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 15:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qWCy8uR5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aJDuxJfK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s0RslmTQYZsI4zqWHuH9Dbzr9YeKCO47Uur5RcRU+lA=; b=qWCy8uR5Y7yWjI
	QsFsXJmdg2kEgVRQW3z2Jw6+P1yQ8U8h6cy3jYsyGUV9AkWPtKorKaAzUdENA2YLn019qJJl1oPvO
	WBugMpA3/MiSIbTeQKnZoXEMChwm0iT5FG/ax0Z1k7kQ5OR5dDbJvSAV9nb3OJHxP9Ndgx3ZptJ40
	03OIlWOwRzLGbIfItbG0YvauJkNBF7jIAdNloJGWKcCOAkrlX/I876qS/7DSntzlH26VZ7SBDNVns
	SVnilHWT/c9UcYMjnexCprcXN7W8rmL1PkkUTyTsNfsYRjB/ICzGQHBJwihJGEqvYTeC0kbVeHsTg
	2a7Tds4JJl1KUUiCHdFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3lX-000000058X2-1fV3;
	Mon, 30 Nov 2026 15:58:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kl-0000000570Q-1Ylk
	for linux-nvme@bombadil.infradead.org;
	Mon, 30 Nov 2026 15:57:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=s0RslmTQYZsI4zqWHuH9Dbzr9YeKCO47Uur5RcRU+lA=; b=aJDuxJfK/ZxGN3zVnZ8slNM9ez
	HcW4qUf4tDr9bdrckFeW26CDcuz6whKEzrsxl/yzAJdsRXgRdYg2bosc376SuPZAcIWcm7OgVEevB
	aBUDsSwXgtdSXs+Yi3w4WGyXnyIe4IqU7hj0L89i2I3/SocVimYYGdmBtmu6HCHofcORaqpqAbonV
	KtWQvlwzS6+E0phWFwllx5Cdv4c5qi3Lbl47Wyb11BlgJGSZPnJcASlKNz0pu0sM0wdsRXqeYAxUb
	AUy70sevO95ftGIpsDr0htaGKG1uLfJ5xIUvYAOh7bjrF17Y2ztegfLyXv3PRCudAPOnW1GPk42/a
	JEN/bfIg==;
Received: from mx0a-00082601.pphosted.com ([67.231.145.42])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3ki-0000000A6A0-1lOG
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 15:57:18 +0000
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrM62530009
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:12 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498f4-11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Mon, 30 Nov 2026 07:57:11 -0800 (PST)
Received: from twshared25295.01.snb2.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:08 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id BDF3C2FCE29D1;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>, Bin Luo <luob87709@gmail.com>
CC: <nareshgottumukkala83@gmail.com>, <paul.ely@broadcom.com>, <hch@lst.de>,
        <sagi@grimberg.me>, <kch@nvidia.com>, <gregkh@linuxfoundation.org>
In-Reply-To: <20261126051624.601-1-luob87709@gmail.com>
References: <20261125115444.783-1-luob87709@gmail.com>
 <20261126051624.601-1-luob87709@gmail.com>
Subject: Re: [PATCH v2] nvmet-fc: put queue ref after FCP IOD cleanup
Message-ID: <179605421277.2842583.6065131227698735195.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd7 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=KOj6yDmsPmIk2CVrDAQA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-GUID: ZSD22bQlEk3AAkWMaORvL6UlbLWAIYtT
X-Proofpoint-ORIG-GUID: ZSD22bQlEk3AAkWMaORvL6UlbLWAIYtT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX4+cJe7Vq4EdW
 GUpwK+NbbqY34K8Rjyiu+UrAJjB1U8BdPaPKcQZs1lJFBMlPPAx4E0zQGxKM2IxIQWbxzwmJaEQ
 cRH/lvDxCV9eHIoz2OKGMas1Mn1YQwHhyiSE4Ia10UsXRhXANo9N35+XJQjcFl+ssK4Zwm/y5XP
 Va5up35aws/K8g/BUEn1VshHQcZJVbVt4mp/X8joPXzynYhr6wkeMOcVX65zeP8MU4edMZQ9gBw
 iRB8VUi282F8cF/gEMl4gxAwlFVzYo+43isfmoUduYxAPTzbi9dQtrBx2BSxRV5YsvZfgxwIo8L
 +FYD/7cFQa9icMmJcXcKrNMmZ3NylpahcxauZDKCRRFpV5FjgmWSAon0qzlvSu5Ol0Jm++BkrO1
 1RO+AHvQ1rS06LNXB8VuVLIVUT6jvNuhKajsM5N9ExcXKX/NXJqJhMWeczrtaIaTS1MUxgooXm+
 ttrjSe+pcni7tjfIj3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX9XhPWQHYxzxi
 VTouV8fwlDq13EOET8AO9AB87ngGZE3jcLisyjMreCouwTaQW+qgCRISnKm4YUr8iCUcaWehjJL
 NOBGiDA66vs1O1UjwntvAC1zFrDGzyU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_155716_756995_41D337F4 
X-CRM114-Status: UNSURE (   9.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.7 (/)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 13:16:24 +0800, Bin Luo wrote:
> In nvmet_fc_free_fcp_iod(), the completing IO's queue lookup reference
> is dropped before locking queue->qlock, checking queue->pending_cmd_list,
> returning or reusing the embedded fod, and queuing defer_work on
> queue->work_q.
> 
> Because nvmet_req_complete() releases the nvme_sq percpu reference as
> soon as queue_response() submits the asynchronous LLDD fcp_op() for
> READDATA or RSP, association teardown in nvmet_fc_delete_target_queue()
> can drop the queue owner reference before the LLDD completion reaches
> nvmet_fc_free_fcp_iod(). In that case, dropping the completing IO's
> reference early frees the queue (and its embedded fod array) before the
> subsequent queue->qlock and list accesses, causing a use-after-free.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet-fc: put queue ref after FCP IOD cleanup
      commit: 6d92304f976ec23a7bfcefd505f0993ab5056ef8
--
Keith Busch <kbusch@kernel.org>


