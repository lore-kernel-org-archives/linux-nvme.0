Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA96E606A31A
	for <linux-nvme@archiver.kernel.org>; Tue,  1 Dec 2026 11:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1meumZ6G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsRK3G1t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=; b=1meumZ6GrwOroj
	+qJJ1toUiAhPAxZ9oXlKKFVH8mJj42xOP8TJJmYceMhNeJr1AMCQBEuzgp6uCTtwY6RygEiWOv5KN
	qHcC4dNFRBe/Vsi3oSNLTXeBG8nW1j6g6OTugNFuRQ4gSiMpl6ZHRNxEcpVEXP0AzgDchvqtIlVLG
	BPjUwmnKJbLmfE/uCWqmZ4KxfM1pGzke170NgVdqW5EcICNOAEGsNXM+6nvYPt/kCqKsoAmTNTJEz
	gQyCThcnKMfbabsSQ9KTpl6rMe5isQZeZNYc2Q04HPcb17SxjMOrHoU2OvGvoAm9X2lAcSjEMEKQK
	2bxnoCB69+T4JidsAeKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMLB-00000007eRE-3ouY;
	Tue, 01 Dec 2026 11:48:09 +0000
Received: from mail-yx2-x05.google.com ([2607:f8b0:4864:41::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYML9-00000007eQn-35h2
	for linux-nvme@lists.infradead.org;
	Tue, 01 Dec 2026 11:48:08 +0000
Received: by mail-yx2-x05.google.com with SMTP id 956f58d0204a3-67a3d39e406so4800497d50.1
        for <linux-nvme@lists.infradead.org>; Tue, 01 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125686; x=1796730486; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
        b=dsRK3G1tmBjJPxW1I9abvnlY2V4AGuAz3z28+NXmDEkV7TQDVUulucX9CCfVyaIHEr
         rRM3oCfgzW8By2C2E9cAzC9GDG2H4lRvgORwPYbHK9eMoDTooI5Yp09dkYXLmQocOMzk
         AkYQiHRdt1/McB4rdL/h/gO7Dwi2+0+Qyp7Rv7o5ar+GpSFE2hPR/smWlla8zutAj8Ye
         OISVmgrx4ZvkksfnYZ2OYItySBv0MM/oPGldGtLoRg3P68O06ZQyrVy4yB1t5R3Hw6xd
         HAVrQ2OLox/zeogGlcAhCh71IenJo/8zrfpf4F6nABErfKWb0ubQw+/BnxCmG1elFTfS
         cbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125686; x=1796730486;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbyVGHmp1Y/HYy90qOk1Q1gPIPKVLvcd2tskUd605iM=;
        b=nHzSjvbhP7qbRfDPAmKiE1kK8WoplszGB8WqqZHgA4Di6hHobSeQFsN0nalOq7G4K5
         ZJulZlk1e5WETm7QSic+UBeRrJZ63AxfULL+PsQZO88vNWtwwImakukNdYN/FxiyOHzW
         Lp0FU1YwXnT5WcEYOxNam2SiA+yazeC1euTgKaHcMgPDRWmbZj/x4bj6OKYBKLvBH/Jk
         H/eg/AwtP8HjxRNn4luzrRg0M0gG4TBTFODhW/V4U6ivBKV87RNQHf3uvpPZ8Lipcu+e
         qNfmKuJKy2vNO6gn15zmyLkKJ2QsnBGUWqlawD53Q9mcORGhP9TjTZon0Syt8W5FeTWT
         BnDw==
X-Forwarded-Encrypted: i=1; AL+hErFhC2bo2P/1zdVQZeMYcu1I9rfCuIev7G82VVL77aEFw6IQTKVYhM2HWoofudfDTzHbKJNhbt8MCtf9@lists.infradead.org
X-Gm-Message-State: APuU4Z9Vf5kd7zzaOyyleuQrjRFcjUTxGrpmgk2CpcK5ekyPODTf4MXp
	dtbXg5Q8Ilr6KIaM37mzzKHE2WNJJQEyLHP0EjPrCwQXF8OvubTEK+5j
X-Gm-Gg: AZFdTZcXK0rgU2K3s4ylefrgnfpfINh26vIxbNh5WUHLEsOKVhfoYH762vzRf6hO60c
	WGztSPXPMOjojkKFl48bvgA0VW1Gf8VxD7rqF6okH61AXd/qRQa3MEaCO11d1XF+tEV/M6kuJOw
	Rl/jzn2ACWdoEcxuwNu65tKkQXwZnZrfZSnHdvUgbu7M53U0kSs7BzMDMwBJfH+CoNg533vQDW6
	L/13RcHJgcLH3dJ5d1Ir6d/7idMO5hAQG0AAY6p662TBtN0IaNM4GtUMYsklIzZvaJkwwoGnLkd
	KqagNsXvgzC0rkItK++n4UwmH6NP3uAUH12nMRGsrDb32bOy53fFyP+aMkqdNdMcS3u2APb28Ut
	m6V5nhp8xgNS2Ck/bsn6YLgDjVS4AEqbZMPAWIgxYHQwOZOtYy+U5fojX83kWdcHxQ1LLpispK0
	1cJUowRtbl6FPyXpuWmbYe+P3wxEyiJXpLIs7S/ymIVcApIhh8WjS4kDD6r5I5I1L5jljxyF731
	KMMPsZtapFcHC7GN+kzHCEvkabcMPm2cezKqBBoE30Hi8Kx3cian1A1ld4ueClPu0qr7kEvYMqF
	OdgpLdETwP800007Tmb1aC///Wehey69lA==
X-Received: by 2002:a05:690e:4393:b0:67d:c305:ca20 with SMTP id 956f58d0204a3-67df441f410mr12118865d50.45.1796125686626;
        Tue, 01 Dec 2026 03:48:06 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm15845495d50.14.2026.12.01.03.48.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:48:06 -0800 (PST)
Message-ID: <2228d9a4-4c13-49e9-a29c-cc89e2734de0@gmail.com>
Date: Tue, 1 Dec 2026 06:48:05 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/6] tls: perform TLS 1.3 KeyUpdate in the
 kernel
From: Martin Belanger <martin.nvme.dev@gmail.com>
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Hannes Reinecke <hare@kernel.org>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Martin Belanger <martin.belanger@dell.com>,
 Daniel Pereira <danielmaraboo@gmail.com>
References: <20261105-keyupdate-rfc-v6-0-99b695f9eb4f@gmail.com>
 <au5JP__7P_PzwDUe@krikkit> <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
Content-Language: en-US
In-Reply-To: <7f9b7ab9-9728-42be-a5c1-9e8e62c23ab9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_034807_791732_113562D0 
X-CRM114-Status: UNSURE (   8.81  )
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sabrina,

I hope you are feeling better.

When you have time, could you say whether the case in my reply above
changes your view on KeyUpdate in kTLS?

The series is not only for kernel consumers. User-space libraries
benefit as well. A library above kTLS cannot count records
precisely, because the kernel splits and merges the bytes it writes.
It also cannot place a KeyUpdate at an exact point in the record
stream. With the series, GnuTLS or OpenSSL can register the traffic
secrets when they install the kTLS keys. The kernel then handles
KeyUpdate in both directions, also for sendfile() and splice().
Without the secrets, nothing changes.

If the direction is acceptable, I would like to post v7 before
net-next closes for the 7.5 merge window. v7 drops TLS_TX_KEY_UPDATE
and addresses the Sashiko findings on v6. If you still have doubts,
I will wait for your review and not post v7.

Thanks,
Martin

