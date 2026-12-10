Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BCB606A68A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HF0ZJvh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+jBTKHU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=; b=2HF0ZJvhVNDO06
	iHL6oV4G7RiFNIIdSIYyUy9AZqGTjJq3HdsLLR8SFGgXDcWTpPAtiwmgr6/n6TR7qcAZpbvaIVnAL
	DZ2lbPhkwyU1KVdyHITMlvxQyTkdXbOSMeXjRDeFcr4YWL1qmyMsq3q9gs+GWCvKjHFt8TRY2yymE
	e47eUFiwvGeGI71a4qxI6+dVSjfS3YyexlW8CrWkET6d/KtWNoRtEpDu5DpbF0kYCystjo30mw4P8
	0hLkV2ORTpygdzZmO7fNi5rAo6QoaIAGFOeMkq1d0oEqNnwXjzsrNN9DyTFiGnYkOp7L0Tm9FHRLt
	aDprxNwjg4rDR4paLd+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgF1-0000000Fn6L-0t8L;
	Thu, 10 Dec 2026 15:39:31 +0000
Received: from mail-yx2-x07.google.com ([2607:f8b0:4864:41::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgEy-0000000Fn5K-0C1A
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:39:29 +0000
Received: by mail-yx2-x07.google.com with SMTP id 956f58d0204a3-67da3aca3b8so1034557d50.1
        for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917167; x=1797521967; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=Q+jBTKHUYygn76dm7ZtXl6e4ciJfbSPjQxpHUjXJwd9MonP0lJe2AO8tOqE7loqU6y
         PXkh3HEtpWfoto4LJSUqrxKd4o0FFBSf7eNzdQhH26BS0YtX02DGHOmMkMLtdKtrCr1j
         eSzT9yuRB1qErMchpqto+eLa4rwltyyVoIqV1rja+7F2UYmG5tZVSCuErP3b/obBqx+u
         o5wEMpR9AnEI+7tVBx6KYmz3sDAL17JpY1sg2h3n2iLy9MINwHte/yFTdv4P8XzCKBMs
         f6SryzITOwR+PqZffHD3qX7A/UyLakWQWjoivpHLTKNesTASxXiWqVSGJOvAWn6B7Ocl
         MdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917167; x=1797521967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=CAKeyWrrq09OOcwapwbhnaDu5akkOwxoIOquLm3l715Z6BUwiejX0qiAwlpHXNrGQ3
         NNt2EBpasBTLVnuL1gCt8DqqHZADcAyqknNW3mXeKLd6mlmEdo6DcWB6FskamvZYBRkn
         p3Qn3lDXTaGDARHZrQx2aX6zWPvLRwsIVYhr+37Pf8iNyFYU2NBk1ORkQtAy0nsJUWz5
         51Lt/aDQj4YQj+c/+J8XbLCwheEXzS/rUtY2f//oKrU+Gv25ENYDScfb+AfylWvaVSS3
         SM2s9ftHydqlJZbNDEarIj+Y0E9JmIUcLsX0p5ukRTNk+oa4pYUySPKyWjyWBA/044IU
         R+xg==
X-Gm-Message-State: APuU4Z9BBEY4kHXRd+DRYCQHnfOygAOKR+HfhLbnExBUbySEUwhUQgVf
	Lyn39sLdGSi0A5EKZlv57tJE6QNuBrW+P1rThZ5TpZ+lL+G7zPqWEhmJk+QbRU/5
X-Gm-Gg: AZFdTZd0JTD9GjZtINgAwPejzLMhk9HPqcOQ2DXXLEvyBhNdTZc9pHg/XW0hKek2xEH
	rYT5AqBWW9bVV9ve1tWP76CzD7cTV6/oO5RKfxaBiRWz3Jtx+alYB4771fLcbqDEH/zyQIvkRd1
	GaQ5YR4hxyFd6lWmwxlYqLXswzjtkg4bY5cJHsv3dc817pjp7ZXWI20nQe+s6a6W9z2FM+gfsWO
	5HgvwNIQ+e1X5uHPK+vxiPIOsb0cVQtd2Q3PfxOhVBdLu/1TmJ4qW7hb5gcJ5DHpMvvoSVfr0sU
	FzMbOoZ7N97IeJLLiual8zrDP3hhnN4hTRBbHqJD6NXxXl9sot3UEmiKJ8MjmVU91qO12cCQUrH
	2ccPQ68ALLtq8lyhZfMUQ3gvqz3TJmuHpaOR7q2HjQ/ytX3ZHlILupLVWaKPOsa22CxF250ZE2v
	uicACqdUgMWPZzCYXYTB2S3PRqrjVarEcnxGc6mPYvTeGQuYIfLpIAUYZe+WtOAg3QkNCzc8Bl1
	tfkkd/uO87oZmHJu70xrfFCXMW75IIRtHOKk0ktrJbmvnCu+HmvG+qjJZ9Vd/aW8+50T4udBSUE
	jAfCdfxZdqU+JP5cuQ1zTbtMdC4ZUossD1E=
X-Received: by 2002:a05:690e:1286:b0:67e:8104:676c with SMTP id 956f58d0204a3-6802db11579mr3509599d50.85.1796917166693;
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm3011696d50.19.2026.12.10.07.39.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Message-ID: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Date: Thu, 10 Dec 2026 10:39:25 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073928_127718_049DE038 
X-CRM114-Status: GOOD (  12.59  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 07:21, Hannes Reinecke wrote:
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -166,7 +166,9 @@ Description:
>  What:                /sys/class/nvme/nvmeX/dhchap_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_key
>  What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>  Date:                June 2022
>  KernelVersion:       6.0

Hannes,

I would like to come back to the names of dhchap_key and
dhchap_ctrl_key.

They are new ABI, and the file is Documentation/ABI/stable. After the
merge, the names cannot change any more. Before the merge, a rename
costs nothing.

I see two reasons to use kxchap_key and kxchap_ctrl_key:

- Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
  use the current name.
- nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
  they hold the secret itself. In host sysfs, the same names would
  hold the key serial. The same name with two meanings will confuse
  users.

The existing dhchap_secret and dhchap_ctrl_secret attributes keep
their names, of course.

Also, the new attributes are added to the existing dhchap_secret
entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
the documentation says that the new attributes exist since 6.0. A
separate entry for the new attributes would give them the correct
date and kernel version.

Martin

