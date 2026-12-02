Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB25606A323
	for <linux-nvme@archiver.kernel.org>; Wed,  2 Dec 2026 13:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x4OmNdcJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=R+kztd+U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQBSI+Ku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=; b=x4OmNdcJ8VOn2x
	dRgnL+Co0MXROVu8ENGBBg3bMXpKHBC8t1Ia/a6ie9thD4nNn517ay75fxEwJjKiZmrsTgEf/sbUP
	4TkLE2bWDeQ+T9yT5n3ASt8+aRwnFLG6LZvLaEE09wzvTsQhP29vVVSme69v5lzJjkPOxG1UbxTlK
	wPUmsDFhiWr03MaXJkyJRqHulfb1NUXk7gZQ06itJ9JxZIyH0q3fk1MOtIYcZ1XlgisyvYmaDyKwN
	wkoLvQMNRKah10q+zvnn3ihWqAEFthTDtnuK8xLjWzkBwt2LkVcqK6Cm05BitZKOQulEDJI34yx82
	l6bv2Fb+hoUkvo4mzrWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkFy-0000000BZrs-0ebx;
	Wed, 02 Dec 2026 13:20:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkFw-0000000BZqw-3KYQ
	for linux-nvme@bombadil.infradead.org;
	Wed, 02 Dec 2026 13:20:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=; b=R+kztd+U2K5QIf9VQOjW3sMVSS
	JagNQnYYOE6Y/fQeQq/NhJj8p3aYgdR2INc09T5JFLR9KbLEgDG+Tct/bypxklRWVqJaMZGZ0N+5R
	JH0v6bwPXapqTpmSgaH/DwR0Qnlom7+PBH12nWr9UVmcDr8DkjVg4T7GID7Z9958ESB9GQk3+oeTR
	uNDLunOKRFQ3LMcfHWtOitohsS2xS2eMJxl6YHav69T1nTCvWGIfmSf6urGZC3v8PKZBu/sI3rSxZ
	KaD9dneOmnacXgDjzLsWYwwAYt0rtbGGnmJJvTBGBN3jvNvSRWQE1fRoDyQjAthxR49Wz1ktdDC5P
	7MvkogVA==;
Received: from mail-yx2-x02.google.com ([2607:f8b0:4864:41::2])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkFu-0000000CJLj-2cNy
	for linux-nvme@lists.infradead.org;
	Wed, 02 Dec 2026 13:20:19 +0000
Received: by mail-yx2-x02.google.com with SMTP id 00721157ae682-8b50788d48eso17499517b3.0
        for <linux-nvme@lists.infradead.org>; Wed, 02 Dec 2026 05:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217616; x=1796822416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=YQBSI+KuXQJ1IxpL2ZPWDZrA5NhFCE7UmzIKCCAHVVSiTIS1Pz/eQnKzRkRHIWvpUb
         JXQjKkxiTtNZYWI2N/TQdFfNJhKdXETFRoac8EX+y4pAf06l80jSuu77j4vG37q9BIDc
         UkwN3ILYBpHSPDP+JuMoL8pqDT0MpJaly8+rNr1ay/SqpSlaPA/ZKrenshpepy8YN98v
         AtFf0Oem9QmaGfG4ka4tS7VC+94Ih3DpCufMAE6ls4WtHUne5eVH3bE5Znm7fzgSYPVw
         7T5J7fqm8gQ2J78CgqZ89QHFU0K4nNt+pZlHswlT09XSLsoiI1kQusAFITdhIsQk8U8U
         g5ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217616; x=1796822416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWVecUpsBLmVZfIbCxg24rmiuDAsh77jx+hEk5EZDo8=;
        b=L7TZPvsNNqsfSWn98uMpYqdHp2y/40tvdo2xr4zOnqATJtZCh++HiwAcNnlJKdZ666
         n2En2+7UYCKQjHL5qWc3ErnQFIA0p9Das4VT+XvqVJ9JX03R80fOHgmQeXFbHLTp21JC
         LmY/YmEMWURV+ANkgj9sjst38Za68Ne6QSCBAw+Z2eue/1Ib4htGvQfDAkKpmxlnftN4
         aVH5AkJw5C2e4EBsYIBaxX1JX5amWBp5c0wbAGN5U/berlvILgWKuqh0vezf75pd0ypG
         ko01Il3vPNUA85f63HUECMVk3T3j5Lqnq9MjICfUAFC7XwmuIsLmSlkJUTaiYXHaPVUT
         Udhg==
X-Gm-Message-State: APuU4Z8NUP1+WtCD2QMjm0inRTMZuqx0XPsjCdP1zgKMbcd2YOr6VYza
	JEyWyazVU0VZU3o34fF4Hz8JmDoggZAMBf++iQauxkx9Q4kmcBR6n35X
X-Gm-Gg: AZFdTZfIftdx7Ec84hdhECSBc/NHDPIczxlEbFY7xRUsEJLqf0ym4rbSjBt4uZRc8vh
	o5Q/ruz0I6HR/kQKjPZBljOdbi4LCWv7LFsq8Lx2WYICQoSY33N7+HD5Kv4Tkp42I734cjlEHxC
	bFN5ze+b6zTPD3XWCFloZvGFWLP79rk/1py1AaiH3hckmOGjElHhjD2BcD7Wo+bDv52I/8+x2Cf
	xi4uJHX1hKEZKLvMwrV2968AIz8Cy1K68KtlvL0mOyPTYNRLee7cFy2WuVIP1KQ7wgwW9g/UR7a
	BK9+Y/kiD37F+gneR85tewKhHy3YvY33peidcqa0//oZivb32sEFlxJn0KZGCpfCvci+QShmAKW
	w1/UK+bV9jdrF8ds4eupDx/ndaCkDypOxErZhjPX0Cmjm8ERF0M1Nv0A0Ufs8pvFNR7m15hBTIJ
	oyJAWG2zge9P6jAmykwzhPIRu9WtlQVn7NdvCPcaH7YLpo+VTRUBJ6k2szeJ8mO2pysyBO3zCkA
	7FrM8UuwKRARH9Srx/3wf9sBx0U4bSd74So0xhDxo65DphorVqM6krMLX+uvhgiQm3amltlW/zK
	A35sZtZ8rs9HZPcVu/x6r8PZ+dkA7b9JmA==
X-Received: by 2002:a05:690c:6b13:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b5204f1269mr157262797b3.56.1796217616215;
        Wed, 02 Dec 2026 05:20:16 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5c4a41536sm32504217b3.43.2026.12.02.05.20.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 05:20:15 -0800 (PST)
Message-ID: <1476db26-db6b-4c2a-9c50-22081a6b3e70@gmail.com>
Date: Wed, 2 Dec 2026 08:20:14 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 09/14] nvme: allow to pass in key description as dhchap
 secret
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
References: <20261126-dhchap-keyring-v4-v7-0-ee438ffea527@kernel.org>
 <20261126-dhchap-keyring-v4-v7-9-ee438ffea527@kernel.org>
 <17a445a0-16ef-452e-a174-5bb09940d3fc@gmail.com>
 <2900913f-d7b2-418f-9a1d-4c7c5c8879a6@suse.de>
 <92bd7230-87cf-42e6-91ba-05e62bd6f2e5@gmail.com>
 <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <4a471c28-37d6-4473-8985-32ecfcd6cfc2@suse.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_132018_681238_DEF68089 
X-CRM114-Status: GOOD (  11.50  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 07:58, Hannes Reinecke wrote:
> True; but I'd rather defer the naming change to a different
> patchset. Lumping it together with this one will get too
> confusing.

I meant only the two new attributes from 07/14. The existing
attributes keep their names. A later patchset can only add
kxchap_key next to dhchap_key, because a released sysfs name
cannot be removed. But if you prefer to keep dhchap_key, I can
live with that. It's just a name... ;-)

Martin

