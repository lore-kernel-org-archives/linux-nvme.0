Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA132606A32D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 16:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gzp8UE49
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CcwHpiqx9UlHrp37WEYkKu23kxM8bkSy+ISdL194LU0=; b=Gzp8UE49ygUz9m
	x4PFtxMuGJF+7Ri/xVMYq41tMQbcVnkZRIo2b+MgD5jpZ30CKMW6w5GcQXvjsy7bRXjEQNMuIu4TO
	utZjRR272eN8G93NvNvLtoU6VjpK9UrWhxGbZ+jQ1OB6VfNuqPaeZsUfhWTnSBr1fsUhzyAtefcqv
	B4xGzIpYhIwutuV/cpL3s3b0kXzqz37An9xHJxEkfICNgstREMu1r8az8VUPrQpnrOSS5JkSUmYUr
	bA6zhS9jgb1WeO3czmS46h4hz/KwV0Sau5vDrEZMm1nJgB5fLVpvnTSpjT7FYOr9/NSCLb2ntHNY9
	Xsh8NL34DJhRYghGl7mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpr-00000009YIz-1XRk;
	Tue, 08 Dec 2026 16:14:35 +0000
Received: from mx0b-00082601.pphosted.com ([67.231.153.30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxpk-00000009YBD-0CFE
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 16:14:29 +0000
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EjxZ92342489
	for <linux-nvme@lists.infradead.org>; Tue, 8 Dec 2026 08:14:27 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd52ny2rx-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 08:14:27 -0800 (PST)
Received: from twshared24185.03.snb2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:23 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id DB963305D68AC;
	Tue,  8 Dec 2026 08:14:18 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <hch@lst.de>, <dwagner@suse.de>, <hare@suse.de>, <sagi@grimberg.me>,
        <chaitanyak@nvidia.com>, <gjoyce@linux.ibm.com>,
        Nilay Shroff
	<nilay@linux.ibm.com>
CC: <linux-nvme@lists.infradead.org>
In-Reply-To: <20261207063703.2323255-3-nilay@linux.ibm.com>
References: <20261207063703.2323255-3-nilay@linux.ibm.com>
Subject: Re: [PATCH v6 0/1] nvme-tcp: NIC topology aware I/O queue scaling
 and queue info export
Message-ID: <179674645889.1809732.4805744915111320991.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: epBiWYmLOKiv-EcT94NbRaM9uoy15SUV
X-Proofpoint-ORIG-GUID: epBiWYmLOKiv-EcT94NbRaM9uoy15SUV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX9Vyadpc/RCM2
 dZhfRCTK7RIfKbH9sWD+PT5ZmIfAkeE+4uZqWjnLc4K6FaJSlg9dh2b5v1EYUmS+XmEjtPUMHjg
 D8fzr1dTxUDkCs8HRyi5D9ct5EKbGaM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX2Uvs8QkOuFsO
 waE0fVlHr43vS6cZyHhA3wEgYBNVg3WfhxyvTw3V5e9nZi0/EYmVevkxKfpw+SWMsBNyNObZwhe
 KSrFfKrUqSX1FWJvPpEnX80t48Ym9RpOKazRTfjxLEJAhTOjeJbo0hVzoYMjgk7+ou61qNakBua
 j9HCm3pdE/NJJRGEWmPXTrbrsS0a9wQHEJOFvmiCOFYf/1vp5/fDhX9Cc2yB3+LsWk/EkhJX+8a
 q4WUsP+vCy8kWXB2LjqbMSv+UB/wtNv4yzfOKNfHQqgbXr2/oB/q3eDeUxI+I8HMTsBiCgFCMG8
 bXxS4YP1DHJ/meC4+hfELEEGPmwb9eDe2vfH52r2lvCXATVdgdj/sO8gMsK2aI4PiyOvxvQS0Bh
 ee1eAd3inb+QetiIhjewFpvrdAVsr5NfBR04x+4GZZmwwqK02lfcei8MLRYb+t4AQsb3uYJbH7B
 wRW/zoic0N9oap+RQQQ==
X-Authority-Analysis: v=2.4 cv=S7hMU4sP c=1 sm=1 tr=0 ts=6b182ce3 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=VwQbUJbxAAAA:8 a=50H4DUXOtZmC1t_HxG0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081428_210104_41C874ED 
X-CRM114-Status: GOOD (  10.02  )
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 12:06:52 +0530, Nilay Shroff wrote:
> This patch series has been revised based on feedback from the netdev
> community [1].
> 
> Following the feedback, the logic for determining the number of fabric I/O
> queues (nr-io-queues) has been now moved to userspace in nvme-cli [2]. As a
> result, the first two patches from the earlier series v2, which implemented
> this logic in the kernel driver, have been dropped in series v3.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-tcp: expose per-queue socket addresses via sysfs
      commit: 79694565a7b08ef4aff73ee37b0163dc79befda1
--
Keith Busch <kbusch@kernel.org>



