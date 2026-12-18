Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847BA606A32D
	for <linux-nvme@archiver.kernel.org>; Fri, 18 Dec 2026 15:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWCkaQnY;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CA4P0Sa3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=; b=UWCkaQnYpWQiKK
	a/JhJLVhSMOm29lsZFsY5eB5qWita4JAyyKePwPfOkB9tgMAldDP9xcQqvabQ6aBcXAfDAE4vk9Zu
	WlgPbkWxea2pWiQpJ0Njgb4kB2JuS0Igh06Ltp58qV0Y6Y6fPwVg82YPzvni1MiIeQASsZFMKzolJ
	Cz6GWzNBVBUvOqkbTa9qVg/HAB/FbuB+HF5cyj6ku2lY5bWTaVsE5prFE7/Hy+3L8iHUBbk15Zwy4
	yb/6TXZlWw4Hr3Noh/DTxEfWlGZZ0ajP8SMBb/+RcgLzGyTF+oBohOMOlkEJ0qzT9eJhPAosEjsEX
	4NJU+TVWpgORU8xopi6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaHc-000000030R8-0fiz;
	Fri, 18 Dec 2026 15:54:12 +0000
Received: from mail-oo1-xc2d.google.com ([2607:f8b0:4864:20::c2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaHZ-000000030Q5-34Wy
	for linux-nvme@lists.infradead.org;
	Fri, 18 Dec 2026 15:54:11 +0000
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-71ad099391dso1153313eaf.3
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 07:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797609248; x=1798214048; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=CA4P0Sa3N581PauXBtsDoHJUlu/pniKknc4FL9Ppo4yE/n4B0Pgyr4kvrylnjIlkMv
         mkKPolDu8tWpiyeFNI387CD3EPGrG+rq/YPZ4n5L7teWyuCJmNzHgWHmRdlGOS4JXI3v
         OgrQhJDTgbKWCH+8YVjYm+wYwIwvapmH7AlO3hOUzcFBw61XG7xarUaBO4Mfp4OvyJvW
         xIykMBoJ04q9Q+GLmf9f9hMRFZxaHPqFmuUc+6eX3gst6YZzL1Hc5xxDDgyFLFONBpjS
         p7BT3Meo12bRxnO24YljfNnpuQU/OKRveGjscTY1NGjRLCUPqB9X1alFaFM01bdfbBkY
         dxIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609248; x=1798214048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=N2YAI4E7a9R5gdjBptIDqbBrYyWRBrAFRi+EFjQDK6ZWJsDaXdPG4xTt6RSQYqO0j8
         30+XEic40cD2dX3QOVnRNxpEpVfPGW2oDsopRFpNtn68Gj1ghhjeaSBzJaINWMibw66f
         djsOOvl3P/sV4C6y0RKo3JxaP53uoxmIz79AFS0ER4UVqT0JO8QcISkzhSEKgi91YMke
         bwPZnPGP7PRaWS/tBHEMLLeiPoMSFMjLe2ITE7+QzblNH4QNMV7Dn/NqzkKBz2eHV8er
         numq4PlOtduRGrmWP2njNPh8+mREyskGeRgIjvkk2VcE0+lAnH59BC4s7odtyaMDmbfs
         bnJQ==
X-Gm-Message-State: AB4q+uGGAfSUB5evD9yS1ggl7HrzOfAOge9kfVSmoTl3PidKuoAx7MA/
	XtjkvXaksOdKUS5EezHnpO1pGFxnli+iESmauZZ9w+P6gIfSM20DNKm+wj5Shmjea+2qoesSPWt
	YSvPn7jQ=
X-Gm-Gg: AZFdTZcPlfu9infTUO/WTwu/9XeOn3akOKHft5fx76tE+OI7Q0Rg/mFOoorpkrJXQLE
	hNVjWMH+oE1I1HyXTgyrwHvYiUl4KsJ9vU2zihBIcAsxBkpwwdIBqEST8Kp2i5gMMd55A0sUsfo
	xCLCxvRWPwLB2QO5aZE3pjll/3VTUAb9yGrz6vNg9Cm97zhp2EsoXxaj3hjw38F0pDVZbH0ULuH
	qjVsxCsMwi6ap7fLsPbUpBggvJRx1yGSgWFfrNZB9o017U7mN2yLjKukaZZs+Qxrijrb/UNojWF
	rdBjIqa2IaBPqJjnGwZwfO8zbZ5QU1ROvVuSIj6X+vp0K2frUZyzihaWNJYneBlTI8VzLXspFVB
	egAM2lOr+6rOyCKUu2Eig0GHUqDQdp4yXd7R22mbojSFhHOfNzssAqcikreePZ1ecrxn/w2s6bP
	TWsdaz4VPV1OKCRYIXnO+UoJ5pIaZMs1H47dT+CxPBHed23lH2wusi81EIFtfdU5CaCu8ExK3eP
	9uELOq7y5C58pMEzVWcvm/HBzr2rLYCcl+Q+g6JUC95Y0I2wPX8BJ07Loq1putQHGr+XrgkQ+xJ
	ZurbVPEYG7lhvpMM0nltgYoqG1pQAD9qQ7X7qx6+8Z7BbhISw8Q4pr/QoNlilo7JPSueOqP9CJg
	nKn7CHLI/cSo2+BCTS1aH7yf1KxPQiGKiThxXEo9/HTTzYo0gCoxeKAKocMW/AHXC5DLT
X-Received: by 2002:a4a:ee04:0:b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-725d510631amr4030217eaf.36.1797609248331;
        Fri, 18 Dec 2026 07:54:08 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm10802622eaf.12.2026.12.18.07.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Date: Fri, 18 Dec 2026 08:54:05 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>,
 Ben Boeckel <mathstuf@gmail.com>, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_075409_788924_C60D6F73 
X-CRM114-Status: UNSURE (   6.09  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Will you stop respinning ours after spamming with a v11?

-- 
Jens Axboe

