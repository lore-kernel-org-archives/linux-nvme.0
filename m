Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5BF606A331
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIaij1JA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFD++Vx3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=; b=kIaij1JAzPI2qTjakbIB/bVpeR
	UK+mq4wBF9lOR1f6EP1kV7NqMo3/lSR/uWJVv/8SqTk+ZH7JedqrZIkBada56DMKd/FzKKeScCTu7
	vPV+xUiTXZSY4jb+m0kb3l1rNow52yoft2B+yZ8IsQ/WxalUQrFfLjwxPbiochAPy3V6rx0yxvM/C
	7t+78BYDHDrDOKJjeJ44RuFk9AFIGSqRR+lMfdXOLzuonvtVJBiP10uhNudfQkc9gyeVWSW5bpYn1
	4jrpm48JIHHToG7rOUrYMM0cS+spualiFr2FS6JbJrIawgpGo6gGFzepexR553r2Zhs0DPKKWk/fG
	kUEAQO9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDv1-0000000HGte-2YE7;
	Thu, 17 Dec 2026 16:01:23 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8YR-0000000GOtQ-1sDg
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 10:17:47 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so271465f8f.3
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=mFD++Vx3VV0B6pKjOoJSGfMXZgbTZGShN0/wgX3pRLQTkGNQ4BgFgdcTxg/gS9MxwI
         sOCpNsJ7jw6GT3lK6x+AX+50kxRXLYI9lnzmaXqEnwREj/XpSyPSFrk0VV3aDcV6ITu6
         w4vS3Mpe9yAGx8h4mty0N/eUiDaIr10qccKWI+WKfBqvq1Z84FsV9MEfUHOoGqlto5El
         Eige2G1c6Dr11sXzVk7qLH2tQJ6sgF1l/WfLXmkiNYGtqPOpAefqv5fvcOzjyP8BqDXP
         CaI8hkGpQ1TPAXgcBCQVg/u1mhEvhbuuuQQIJRKPyJieSaAIttNb/x5GJm0NVD8nEUft
         7YMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=0TWeH9XGZbBCqQcTPM5VFIpKBv9TVOc892JP1+YdCeDYPBR36HtQDq+ChYhFArytVc
         2Z9RuVWcTWnFUzmR7zgi+tZlbAu3Znc+OKoMmkMtaXANoAVoffvv8HTc+P+G0awE47bc
         C2G3vAakK1RL0gR3r5mu+KmsPAbDbfGdpnNFRujB0upYwSSV2ZcUJ05X+l+TPqZrLcjN
         lFrbcDx6ft78ZYRRHCfGraryWx41ogpi0MhjR1rmRXJQs6bYzX5igX4lo+OLJDGBiFif
         55bAs+aybK4wN5/c/CyQo5KDQ7Gu/3eQrlNWp4BJNPnNlNFuM0Y0qTIRyY5ZnpH8KuLk
         CANA==
X-Forwarded-Encrypted: i=1; AL+hErGsAeNUKZEDOLViDrA4pnuLaB5O1xAI6gNDryY/BNgbIdC5TVmrxZuCX3TNg+YCQkefj5a0k1TqPln6@lists.infradead.org
X-Gm-Message-State: AB4q+uEzYitirTmMGwG+aisAdO4t/U09acIxUtGIvgwvOob4+EkTrxPV
	u+GptOqwg7T23TsyUSJ4JWmNx3qUxddsCrqK0c/FBGdLqSJCAkqH37ta
X-Gm-Gg: AZFdTZe8vkZ5yTmXZdBXJs64ZrYe/pVQ1WV1iRbMrbTSP/PoAQBQtBSmlD2PCtUokzy
	rKcLGDkZ8kAPwInbjJHxiw3mh+4sv4aX3pCuRzeVQB4dHR3YsjkZyho7Vr7L96w6E0i02gnIFgV
	zF2dlLudOThuYr8VIXVScpssUPxAnzIHaWWXsrEn5+F7FawpegVGpLV5gV38pYg9j/K6SF0/LLB
	hayt9Pg8jenkErU6I5waVXk390htS01meAYa7R/IxeSuDl4WPrGR+cbZ8nvyOlsHlqIWcKJnwdN
	VqLgsVHnTwwT8h1O6FN2kKY27BnvBtGMhM+zwZarv69wNRdFg3WW60bJsoFFvLhiIZ7YBHujkcb
	47tuFge3PQ3LiwtY5QB19DkNiXxO4qDmn5+4OFljVhIstygMw+cyNuMfC6HmCwHcJsLtwS8DWBm
	8ixtIGxXmQH8/k49/otvCSio1zWr/GXTkQ7emLDSRS09xFGfbJbrWdbMXiwryt0kkvmPjoMmhd+
	wb2i7upDQ4UJfnPwVape/zzueMbbFM1IT2oEnbGTbs27dp8/cj0WTz002ut5/sPyum80WJJhE8d
	R3JNrOdn16D1eAJC5CjsI/mZ4F+wUiSk5VWZZq5OcV4ixZEOx7PExTtYSRBsxI2+RpFRVmYzTK2
	8+CFInHVI2q6M5/attFtVLv8MrErZVlZTtVRjYu9VFzEMdfM84TS/94vYXk9thy10cZ7vf2zJYq
	i5e8sZ8iSagv9mnQ==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_021744_838256_76CA6333 
X-CRM114-Status: GOOD (  18.26  )
X-Spam-Score: -1.9 (-)
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:01:19 -0800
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter


