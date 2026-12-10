Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6414606A31A
	for <linux-nvme@archiver.kernel.org>; Thu, 10 Dec 2026 15:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a9k9UjMi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6qBu0xG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=; b=a9k9UjMiWXVJx+
	XVpNLHapwConIINrGS94g2azj/wotYHhq6hQ/iAmeq4E98nZC2MSQDB3dgUZUKRmAD/vzNxJDKL2L
	JPZ4b3lZghYzqbB3YjVFw70Ohcx0tHV6uVNluwzcfaK/+HnF6l0u061FFW2Sd9+W1eiSIyLdmZ+wc
	mqKHXx5htCY375CZSE/NCqlegID8JwlP033/5VoFNQ5VIOCcFsZPJb5K6tkcF6aiGnOjYaEa4cfzh
	8wGhNrA6uFqZnmWaj/Mk56jUt8lGhOSKQX4lfWZNC1t8yMfy9KQygwF2sGj4Waww2bjNsJyrvcV8E
	Imjw8fSiytT+JneENAvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg26-0000000Figf-34td;
	Thu, 10 Dec 2026 15:26:10 +0000
Received: from mail-yx2-x08.google.com ([2607:f8b0:4864:41::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg23-0000000FigG-1LVM
	for linux-nvme@lists.infradead.org;
	Thu, 10 Dec 2026 15:26:09 +0000
Received: by mail-yx2-x08.google.com with SMTP id 00721157ae682-8b74ecc7ac7so1323837b3.0
        for <linux-nvme@lists.infradead.org>; Thu, 10 Dec 2026 07:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916365; x=1797521165; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=K6qBu0xG6QMmi2YL8XePwRq7XYKcUsVgs6v2s5qKZPgpijyQ+kRXwQNmKRnzaw5L3P
         7KMe0QNrv1xzlfYYun9QTWsUtyqd5fWMakQybwrM6J/0GwyRUAd0Y25dxlhh/dK57c9C
         4mTDH0didC8gJfWaLuSRcAw9HWjkSIAxLsZCjPgikbuM3jx0wkAFBtASTCwFQrg2QuSi
         EFhrQbWxrCZLhzyRv40Wp9yvPT8VXcPMUJzkZWuPpNtD0EdKbSMha74ihIDi4s1ZPjV5
         2B1lzRXH8amRWmkxlA0+72Rgz1pai3gMeY5pVyi/d5e83Sgn4+2R7y5lyNi3Tp9e/r/S
         epOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916365; x=1797521165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BIqrtXicieUMTRf6TaKWnJOrCEgVtEwSWHzP9EN2B8=;
        b=2odSrOd4m6Kutm3mhtZYZrR3dMtEuXO3EbEatuSYsfnJJmd50+VwOzZcbhzC6+cjmL
         UWsVGiTCsKdz8A/I85dcxW6Dc4mjauttTMwak7IZNndDWZM+eK5R8yQ9JYII2V7mkSdO
         MvJxpQhIff8qJn+n4/aWCZCeUj0eWQLD+3QtnZFLDAPWofJUNIUvDYRiqCPYB4qhjeB4
         phH7VjpQywNE0XDABxOBJ2lACxrPJFqlGDTQHKouL13kSI6XGrfVKd7adGkpqWYjkfLb
         IrpqooWHZUaVCN707ewrFIV3bePWXRowftRrHiV33h9RW+qkaUqLQKBL1wHzKuAas1bD
         IiPg==
X-Forwarded-Encrypted: i=1; AL+hErEyFuaiUuDse1Y0pDXJmoxwN65ics93x7MLI26vcpsTjkAJc2UN7ZmqWRFJ/B7z0PmLQyTDSIHqSTUP@lists.infradead.org
X-Gm-Message-State: APuU4Z9O6nLAZY7nuiowfo8/+FFcFOv9lEmld+eFnOFzdArrXhWcwLoj
	Oo5mqhFGo2Toj3lIAgRE3x85Kqwf9sqym1sU2H1v0LzmW0yvKHGgQBZR
X-Gm-Gg: AZFdTZeGwRXFCsPxixzQ686PdZcF2RCFZL+rgZpXFy2z6NRRaTmRu/3kkbhxYx22oWQ
	3Sqy4IM/LzTsT4DEg+AqS+lFk6Y5HzrJFTipv3TNDGOFnD7GBa18Drwo/rDD/cBYjUUP9LYZGmW
	OKsvRYU5L5TOR3q2MXBaUVPStKu02ONBd7uJpQ1bIkSj9PKnOkaRdW9x4fLZo7CWcy+MHPUABp1
	T+VTSsx9ETWuhfDlrEY2jUF0wgH93plAYXc2uVMeNrKK/YyRqTBSMXAq5XfIwRJq9/7HQbI8YQz
	V7TQP+SZluz5brwbgs/yc6i6wIm0VsMoweR+/q6nxGY+DX+fl/tWW9bWN+7caRWbFuESHGYBFkT
	//VNtzKtL0gdj6wZjolDLTRpxLz4khO7A4oqaF/ZSfharz+sL0Si+eHPlDUAcdpZeiU2dRnC2lQ
	ePPzloMyzNBg2LUNyJOXcYZcuohFw29r9iba90BqL6igOss+5EiktTiGdt6eS4FY1acqX5yjww9
	pSnyHz2aZf9RCGVUfDpIuL/I2neRXopZp738WCIp9KDJZ/Ierqa8/Qs7FVeL2WY8F188exfwl4D
	8VRta86fv1kApz3COlOYD7B6WVJ4SEfeByE=
X-Received: by 2002:a05:690e:12c8:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6802d9747c0mr2612840d50.22.1796916365329;
        Thu, 10 Dec 2026 07:26:05 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm3020069d50.13.2026.12.10.07.26.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:26:04 -0800 (PST)
Message-ID: <0df6c252-2172-490c-8085-3aaa5c158be9@gmail.com>
Date: Thu, 10 Dec 2026 10:26:03 -0500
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
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <d434b118-fc9f-4f24-962b-64975b146927@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072607_371747_694BB1F6 
X-CRM114-Status: GOOD (  15.63  )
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



On 12/10/26 06:15, Hannes Reinecke wrote:
> I don't think that your argument about mismatching semantics
> between the key subsystem and the storage holds here; for DH-HMAC-CHAP
> authentication we only require the key to be present during the actual
> authentication protocol. Once that is done the key itself is no longer
> used, and in particular a removed or changed key does _not_ affect the
> running connection. So lifetime issues are not really a concern.

Hannes,

This is true for the transformed key, but not for the secret (i.e. the
struct key in the keyring).

In v8, nvme_auth_init_ctrl() looks up the struct key once and keeps
the reference in ctrl->host_key and ctrl->ctrl_key until the
controller is freed. Each authentication reads the secret again from
it in nvme_auth_transform_key(): at every reconnect, on the admin
queue and on each I/O queue, and at every re-authentication. Only the
transformed key is freed after each authentication.

So the secret is used for the whole life of the controller:

- keyctl update: the running connection is not affected. The next
  authentication uses the new secret.
- keyctl unlink: the controller still holds a reference. Reconnects
  work.
- keyctl revoke or invalidate: the running connection is not
  affected, but the next reconnect fails.

I would prefer to keep this behavior, because it allows rotation with
keyctl update. But the lifetime of the secret is the controller
lifetime, not the duration of one authentication. The cover letter
should say that.

I found this by reading the code on your dhchap-keyring.v8 branch.
I have not tested it yet.

Martin

