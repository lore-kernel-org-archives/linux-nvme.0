Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F97606A32F
	for <linux-nvme@archiver.kernel.org>; Mon, 14 Dec 2026 13:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R0ubaYbY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=golQqIey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=; b=R0ubaYbYRsFmTh
	ES2xYrmW2ZwLpclHnMiVIcl7zJwlfkyx20PqUDWamXKTM0n/JNyo6lHrVpy5iwPFhKYxAMWKpB7W+
	4jcD2ZWhcLjRwMWZ2n3+9Gj0lzuSvZJvPNvno7nxyumNzItShv+IxiUXqO1uuFfpPivZcTKWlQ756
	lRO5D41QO6YnkFIPUGhR1Liitp4uIGB8X+BplhX0aaxqi2RgbrstC/U8HXBbRGrKew9YlKm0VYgu2
	9bTCa88UhA0GqfodPfRwxMj5iZHDWt8MwlZymLs4JFH7fpjPbX48UZtsV8mEpSgmW2yiaajFyZOpg
	KKuZtEj8bhpltJmQ/W3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd619-00000007emM-47ZJ;
	Mon, 14 Dec 2026 13:23:03 +0000
Received: from mail-yw1-x1142.google.com ([2607:f8b0:4864:20::1142])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd617-00000007elQ-345U
	for linux-nvme@lists.infradead.org;
	Mon, 14 Dec 2026 13:23:03 +0000
Received: by mail-yw1-x1142.google.com with SMTP id 00721157ae682-8b4d07494b0so107607b3.0
        for <linux-nvme@lists.infradead.org>; Mon, 14 Dec 2026 05:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254580; x=1797859380; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=golQqIeyjT9/2EY69ArfTvXm1DTcmBtYR4ln6rOZ2m4s0i6taDlSKZNzpz47MAtwIN
         ZZdlEUEj8qeT3M+47aIAoZXphwhOSPwVWTtKfbFj0qQQx2vonZGRhIoEUVMGAA3mxAqx
         FonoVFd6/24BpVMwV4si6JAWy1bEPGtE/+Y+tEcRHFiWExoJjiRiM5VDdAT6xbjI4kWD
         yQ4QqXdY6bjPN8IBhrkaSh+qE2i9uEd9R/1MEscQ6aKH/x2p8zwoDdFZ/QgqnOHsLhVa
         hWdSObP/uhVRyZJL3IZoYuXR00VxSxY1EKze3Sbvt44/nZ+4YQ9ISyXlHBh0ycWUo/VX
         AHCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254580; x=1797859380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZO9QuT6/nCfLQKuWaTc7Xjqj8wCRM9azre59Wqe/DQ=;
        b=xwcf0xyI5HOArEolMYUkZ9z182elQ9uVMw/mTNxl5p0qDRO4o50tD+rM55elnMSFph
         SNqc5fdAv5HlMCfBBjtP8k+KeFBF65FY3c+W1pfLdq/NLudRD7w0bpYHBNnyoo5azrdh
         6jmT3ECkMwelc7IwP9fMTa22C4ymG8Z7v6BqaImAADs406/J4IPZHXzdCcpuQs7kVr1l
         zg0THLI/OcodWRAM6gjbp+/OdpQwrdwVUOi+3p/RHOXDKobofPjKFdKnZgxqfI/Lo2tq
         xjZUsAK2LVPZGQPTUlgaAgfr7Kps6LTDXCyxwqawtUyuxbBxn5dshY5a6R9JnVWT3Vux
         lSpg==
X-Forwarded-Encrypted: i=1; AL+hErF9C7Zdl27UOEyp0+rUFyt/r3gK8CaHOoVndglDLw+fW58wirziuEOCP0qtpZcQIfF48cePehF19MRF@lists.infradead.org
X-Gm-Message-State: AB4q+uHVT2wJdp4wa2BdmzCvI9zvbXLcAsn0LpMBhoyOBxg/dGhGrFdi
	HxSiwHK9MmFT8tEKhdRLLH3X6ypbS7ZNb8CZjWALfjDqU2HDnQS+lsl6CWP9EeisXXk=
X-Gm-Gg: AZFdTZfVAmvQZHq3j2YP5GPCHpC2SwfzUpVoovk/2kfFGDOQoGJpK7pBrsg4fWKIWjw
	UMO4WOBP5OZgo41wVARSzCWbj6Z3CZCKv105YYkKr3Snz1zq1J6m1BdjNshVwYRPcpYUhuNykvW
	WGMK+3lY7AszNYrWemhKbpeLYfEhaee/bEo50bAdjt7bs9tR3OIMzXYWypx7ozdewQbACkKuDQF
	GxvgyGXLLSt9EjJF75DTzkzCigyy6VPdihDohMGAlm8tayI5vIqb2Oz36IPUkrqAV2QS0Y8XmF3
	yN58ERxQKXD/G+nMY5hn3vMy3mySNHda05kvq6uxAPD30ObU0mTLmPPhgZT13iNVnS+3NACMxIj
	q0jo3pzuOPzmAktwKu6HHoii+fNCvdGF/D0Xx8ppOtremV9HbLxMdZehqOl+rdJSF6PN0SxkG/p
	gXy3z8eahQOy/3XLQzw4PaBX60zH7qYGfu7x2hwpQ6HO0h11sGECVRRrHz1MctNuEUS5BKZf+Jw
	msWOSfYdZf44VWhClygJyDwho4tkAMEtN5X/KIBw5iDoDZUPmQ7ASPbYT47DUdL0FVzjyHnI0ie
	PKUnUvOL/d4/AMO/5YITm/90URO/AF/k4xXa
X-Received: by 2002:a05:690c:4983:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b76f34a42amr32289867b3.15.1797254580429;
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b811ffasm25310257b3.16.2026.12.14.05.22.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:23:00 -0800 (PST)
Message-ID: <0590a2a4-eb7e-43db-a04c-3530e4ee1d20@gmail.com>
Date: Mon, 14 Dec 2026 08:22:59 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/15] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Eric Biggers <ebiggers@kernel.org>,
 Hannes Reinecke <hare@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261209034938.GE2380@sol> <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
 <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
 <c3c6d04e-4462-480f-96c6-3b3081a249f8@suse.de>
 <11d7af44-74f4-407a-9fdd-3721197baa94@gmail.com>
 <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1c025ac9-d69e-4adf-bc3c-85f8dc59f444@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052301_790069_35412CF8 
X-CRM114-Status: GOOD (  19.70  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 07:57, Hannes Reinecke wrote:

> Yeah, that's the problem with the dhchap keys; host and target
> implementations have different lifetimes. For the host implementation
> the current model of using (and updating) keys by reference works
> nicely, but for the target implementation it doesn't:
> We can't update the per-controller keys, we can only update the
> host keys from which all controllers derive their keys.
> The only chance we have to get to the per-controller keys on the
> target side is via debugfs, and I'm not sure if we should do that
> for normal operations.
> So if have no good way of invalidating the generated keys for the
> target implementation, and we either risk of invalidating keys
> while they are still in use or not invalidate the generated keys,
> causing issues when lookup up these keys.

Hannes,

Thanks. For the host, please keep this model in v9: a reconnect
after "keyctl update" must use the new secret. If v9 adds a copy per
controller on the host, please take the copy at the start of each
authentication, not once at connect.

In my use case the storage side is a storage array with its own
NVMe stack, not necessarily nvmet. So the nvmet side is your call.

Regards,
Martin

> 
> Hmm. But maybe we can make the generated keys _not_ show up during
> lookup (ie disable the SEARCH attribute), then we can leave them
> as they are and wait for the last reference to drop.
> 
> Let me check.
> 
> Cheers,
> 
> Hannes


