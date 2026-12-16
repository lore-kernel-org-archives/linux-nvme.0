Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC166606A320
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 17:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nJMK0Li4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMUaVpP3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=; b=nJMK0Li46zocJ6
	T3HApWsl2TUtPpbm3zT+Mn6gp/cvQe5XrXGEHILrFNqvhORIgQ9miphbLw8utAUxDjFa8Di2yd8h2
	flkSaaFdHw6uNZlBDD9Rji/EZDBvNFgY+KXvKUQqbU4VZDUGORQJmd0vCxODQRjt84F6PCY0/ubzD
	pNeU4mFbo+FxOl6TW6k3imA19jHGN1ZDra0l49qVoZLRgXENUeL4Gyhvl/ms5xW7+24vx4xYni8uk
	4N0YYl9w1pfQmVU9l2KDrxfQdWYegjn6vFw4opK9jMh7GQYD1u3DuBhGLyc2HQx/i96SfpgdygfDM
	1L/JPBo/3GKILRMljdZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdska-0000000Eccs-1dSd;
	Wed, 16 Dec 2026 17:25:12 +0000
Received: from mail-qv2-x0b.google.com ([2607:f8b0:4864:33::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdskY-0000000Ecbu-1c4S
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 17:25:11 +0000
Received: by mail-qv2-x0b.google.com with SMTP id 6a1803df08f44-923e770686bso8785746d6.0
        for <linux-nvme@lists.infradead.org>; Wed, 16 Dec 2026 09:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441909; x=1798046709; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=sMUaVpP3ZROz+chZCZqf5wW1lVwRJstkcHHneDyYxdKaxcq+BYwLfxj8ELmI6l053l
         0zBgzAX7zeE2jiOu5F7CE+pQTz2kfSo3tRqpirtWuIrS0ICkdqRLCqIZi11cgOu9yDJ5
         TdQLrIjYtBrWZn3uQfc2ccULhcyhYVgB7Hmf9vvScTRBD87rcRabRBUbX2BXcXqBEsLy
         6Yk0XAcwuvPE4O1rA11IOJltxSrIdqZnpwd7NgEbohx63Faue89EiZpNH6MaCxecuqWh
         7xrtShZ5GQ18sMBn1LwQ2PPR9jji9yTydHtNs80yAoPgvI+T04YwyQDesqw33moejhC4
         gGdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441909; x=1798046709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ifnlqcojvLEDWa5qMDZshvSaM2Rrz4fmPWnaA7LRQ=;
        b=UsiQgzUYLGynR2I5BBF27HWXBLxHm7C2TzaKcAySXjou4iVvuYXZ8lnXnPpBZ0jNjK
         lu7tgEIgv9XVgtjIioBzkDDbSdQhD/KCpdvEVeVUJxEIZJNwdk1MD0unqTVsLxpAWku7
         VbrLTmEgtkvs9VuFvgUbyTRJYGmWidbvNcSV25FKyCeHJ7vSCdlbNA4+f07Yee5mSYoo
         7lJsRhpo7WYoFm0SSpWv6XkKwhmc2NLtmmzI6QwOUBgmPwQtjlk5U76Ww+ELyW4ONLUw
         O+uZpQyXvMVUS13edx/XAkcZyw0LVLe/cFRGVvQbjm5VHMzgAfCVc3WyYXMgQuHiG5BN
         VqxA==
X-Gm-Message-State: AB4q+uFq5GMMlFDhhE6WWPKiTlCawaiYkvvY4anAJts9Aw63T3PA8cg2
	2xsbgKZFWmBpER82OWO/Ft0mcY5vr5ETP/wsDSd0q2OivAMWu+tp4/rF
X-Gm-Gg: AZFdTZfjxVMaZN+ChoxByVwB/UNMRlMi08Z8SfVBLATxWY+SkLuvHfupEfhTurQdhWS
	fGzdj8Mb8/CQ0RH++8qI4AoVhmoLS+DRnkwXghNX7rupuQw5MYXhERgNIdNoL5XSiJYj1W5313I
	wsA5YnnDW7WA+xWx0A7etZv7q7YCeNidLfHPq/qNZKTZA4WEygx7k3OByKAmIh0mmfAvJgHLCnG
	vH1sy7NZtBfFbSs+rY/1Kl1+yw7ucRySVYgt6bc9YfA0NValsaDHrOzc84ib0J02u+V6Afz2Qri
	FkzOQXI1RDbJsnCql7H+NzquaSyeepIiGYzMXiDiAnQgBi0zlQEY1ZkTIvNwG6rb+04q+xWbTk2
	LZMOdvwUm4sE1bT+kUleYmF9eGgrOtBR8hegc+u/1pSiXeuCHyewsshTFy7rR5QLp4f9HdfYQj9
	4hHbUEHX3zqCPtmq0QRBobZQ3tfbaqeVGiRWPW7qrDQ5ZSbh2m3GtwPwogblkWGWCYg+PPf0I2x
	3H50D6V9TGI5ifaV8DzdAl+2tls7DTA5K8JtSwWw9y0Y+5Ou9tx1wRqlKvVjybIkOwwfrLVftwh
	F1fypO21eVCklnKNgsqWCC+nRGcR6JLJrACkogRWPoJ4n4D6Ji84zFHJHZx+sByfeqO/sW6IiD2
	EFg==
X-Received: by 2002:a05:6214:3f92:b0:921:d4bc:944b with SMTP id 6a1803df08f44-924358f2fe1mr54683256d6.43.1797441908784;
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3959sm23232496d6.10.2026.12.16.09.25.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 09:25:08 -0800 (PST)
Message-ID: <fa5decd2-ee3b-4591-abdb-036fb13cb077@gmail.com>
Date: Wed, 16 Dec 2026 12:25:06 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@suse.de>, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <68e91edf-4b52-43f0-830f-75f6fc30785b@gmail.com>
 <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <1709ad56-de03-4e2a-be4f-71a0891fc9f5@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_092510_430020_5D00DDA1 
X-CRM114-Status: UNSURE (   9.44  )
X-CRM114-Notice: Please train this message.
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



On 12/16/26 12:13, Hannes Reinecke wrote:
> We need to fixup nvme-cli, though, as I've now added the 'kxchap_X'
> sysfs attributes, and dropped the possibility to write a key description
> into any of the attributes.

I can do the nvme-cli part, unless you already have plans for it.
libnvme already links .nvme to the session keyring and finds the key by
its name. It only needs to pass the serial in kxchap_host_key and
kxchap_ctrl_key.

I will skip v10 and test v11 when available.

Thanks,
Martin

