Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F51606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 05:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FzOI6Je1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pbd5r3Ur
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=FzOI6Je1JF+ILt
	Pr7+m56FVW8vQ8ogQJEZ7g8fpnqmaXQv69ZWpZ5ekZyNUZjUl+vprJHOv+LcN66OX1DzVxb28MhLH
	PlEfByy+zgaGTH1QrvFJk1UlHIY5EPdSzIzD/Z3LFgCyCqZa987usCLO+ZR3Jwoe2yFk8Vk4LARiP
	xNsHGxyMwXPBjnvpe51MQ1NxJJlUzPzCDShAOYCHko4786Vj4BPCXap7RRgvplemusZ/HhuHy7H1r
	R2ba2GG1ekmL+1HEVbcJRZ3aAgRfUUwG1A2lE8iebQGdSAQYMfHbCVmGlIYNBtidIv5OLA7HtgIYR
	3XX+F1cSGMg4VyJnlrMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemcW-000000044Nw-0lDx;
	Sat, 19 Dec 2026 05:04:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xec5K-00000003J8k-09lp
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 17:49:39 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtvVB755496
	for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e154d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602080eec.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=Pbd5r3UrL15Ji6wTrDwr0llZKVVcOlHeQcD39NQDri9CDmoh1INDBDXL2rDTMFzr+X
         bfS7F4VfdcXeJKqj7wZHibzHFIC1bRoTpQX2xHtCPxsCBNzFxV4lOFvmt2Z8IHeqINaE
         YC120wcrNYamjsYNNbMdNeLiSTy+vtlfpI1nkyKhVIQ/h2LxzdqoiEbmmzvMU3xS6QbV
         sI0hI/rDy7pg8K7vN0qJgMHuThGokO2fv7mspM/tL3Mah14Z2V7ojig+SseEGiK7BzYU
         scEWA/JEuW5bZgw4T44dgcAYXgboYcLDVkZBTrdsozEA/DTWFoVuDvFK5QaxqYv9D52f
         uF7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=zmT7HYUwRoAFaNVXHEUD3aCycPah65fLcGa68TP7YYgIm9kZLYzVbT4VcP0bR0KcNZ
         XcouZMm9f4XyZcn+QQqvslpuusmpgl1o8i7PWZgRZ5KEa7ozgPmmGpDLyoYaMTkV6KOv
         YJ5O+m5NMcfdMrijmCO2l+rnlhRLhP+pCyzEcERThxvoraGa9mtHG8DyrXaXAqNOks9D
         Awc1jSpipjpPw2aBDTyP0gEtzfTMeeCZwJOfog2wY4WAH+qx/1Gak1IwrBWvLwlnsTE6
         PiBpIMJiAgBZ07XGHqrhG7GhLFalOr19gVD+v5DFAybQRKuD4nwpC9W2WPfsykQfhcgJ
         9Uaw==
X-Forwarded-Encrypted: i=1; AL+hErGsP1/x98oII86MAfUFs7U7q7jhRSJavGSf7Pw4lwDK7i/LwWbTdDMMeZm9yJl5oVaSz1lscoIYFiro@lists.infradead.org
X-Gm-Message-State: AB4q+uE2Yt9m95rNpMCx4+UnajKf75cYaMbgPeh0zMz3QBtTdoOlz/jo
	qO/1+RPtI6KF+ryf6/eUlu5AhNtam67jJSLmn8lCFUhL2GMpGEMGRApOrtr3SD8oecxfsmAckS/
	cPFluErwRRVYNq9JqSwj66vajBIUHMerCQFdPYWBXAIrN3zhS+5r8a+ON9AOstnSZTAakLQ==
X-Gm-Gg: AZFdTZc2D/3WAWAhlmG1YYnpFpA8mmtK+nh1CNv2+19Pfd3w2QbuZMONKlMk+VUX+13
	peB/KGpsjQUjGXtQa1DQV8U4/49qKOixkKY3n1XsU+XfR7n6SGuwwFbJ6SgB7NziDCUo+H9pL6P
	EqcQq9+BJ+524kShN7u5JKw+VmcHaXcSrLsLPx7C6KZEZDoEN8neJShLHT49556+pjZwLVPE0E3
	Z1gvfGCMdkQT1hxgPDNlyZWUvJq+nMqp4O5yIOPN0xOsEwyaPnKVb9WGaCQ+58bu95Msqo38faX
	ibRJ4SYp4dPPqIpuS5hRLzLZwUTc912VzudAOgyPWYN4VjbuWON5wUyd/SK3Jz5faz69z/3G6+1
	jITzw66BcV7DfCOa44NOXu7EKus57mWftLXb/AwVYwPcv/n1kFHzr9u8YJY0jD6M2LP45klar3a
	8V8Mi3dOJ2tWNBJU10plGFH4S0QP8AwFrJaA==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010673eec.28.1797616175951;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: eIv_-B_y5sjkNlSr8WiiXWO56iF-Rlqt
X-Proofpoint-ORIG-GUID: eIv_-B_y5sjkNlSr8WiiXWO56iF-Rlqt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX65Z73mwA2zps
 AEV5tBcLmCXrsjl+6GzL6eU7REd05dNWVOoggAMXf65k7VB1nR+lO8n9JEI1AQDZZQ/ua7dnTQN
 vh3vlW17k5qLA3yAZaOL4z864FmjGR8AZvwEwrR6nOw7kmEpY+zY0STS5Bj7OCSRqfPq9kg4cgT
 /yJKeZMUvHSLczTSbteIHJ8zo3dqxTP4QU82eUT8WL+rZCpoy0clbubJVZu2E3djQd3TuznNMZV
 dL0NFiTMi6T0gkyvhgk5Jbdzpb4+x0CGrocEM65wptwhG93mOYS8iMmfv+pVOTe6ts+u0gmAYxx
 IKiCOZJT+Apr9DpPDG0zg3xx/PE0L3EkbENHcPuKRSoWQ9huBSsc4qj92yo4JDLefM7SgYUROG4
 XLgNwO729NVWdEqK+3mQWE6B1RfsVkQgzhP80hcZekOT/bafHtuwU6vLo1PBZF+MdvlpHcIVCMd
 Tz+eLV3D4r/36cHBeeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX0XtyPifw7fBx
 YCu8lBztsdU3kRkdv2M9unmllv3xTZc6kn7l1issIsNvn2FUAh2GNU2mcDAnbr6CQE4tb2SeXBA
 vmKP5Za0c0QFdqBgz45nWSfWCVdQg5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_094938_087642_FEA2859E 
X-CRM114-Status: GOOD (  15.17  )
X-Spam-Score: -2.8 (--)
X-Mailman-Approved-At: Fri, 18 Dec 2026 21:04:33 -0800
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff



