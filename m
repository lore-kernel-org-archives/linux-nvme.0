Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EA4606A32D
	for <linux-nvme@archiver.kernel.org>; Thu,  3 Dec 2026 17:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ph+C5L2l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UiAY1AsW16kxfe0HB/NNPItmFNt8ZKPS/MIOq0kxkfA=; b=Ph+C5L2lEv8pgyB2JYdV/q78L6
	blN9qeyRkBMTidZkEIlPZp+i+Lycwgz9AVWR9XLnaXSIg7TB82DeRfI9I5yuc8ihyLKWLIcXaZEM6
	3OLIBlrcDRFzHzoqKwJvWQQ1fJ6fnps6ACAtiNrAEGgfZ21qT3aKlvjJCmetm/eYO+OkFgvVFMA4x
	BMx8Dd6CNs6+GnyvMDeC/a97zi7H3Sx2tcxqmE7zUcSkESCMEo4Tg6UZz0PDE+0qesDGMXjZ1Je6X
	BBhNxInATe2DyUv0oGPyGh08jdme1A03nOBJINRuGzSr5/0wxu+b0foQhx4eBwtZZqzRXQ3yKNsBN
	piiJTBMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAw8-0000000FUi1-0CHm;
	Thu, 03 Dec 2026 17:49:40 +0000
Received: from mail-ua1-f54.google.com ([209.85.222.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAw5-0000000FUh6-0tK0
	for linux-nvme@lists.infradead.org;
	Thu, 03 Dec 2026 17:49:39 +0000
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9906870a9baso6982806241.0
        for <linux-nvme@lists.infradead.org>; Thu, 03 Dec 2026 09:49:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320176; x=1796924976;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiAY1AsW16kxfe0HB/NNPItmFNt8ZKPS/MIOq0kxkfA=;
        b=BmbOlQxYK4vi01nsWEmE0hrtVGoMJU40bRdyjBIzbdPMuCl2TtB4PLoDJC6ZjRVkAe
         zfLiOlhV+u6tC1rMEQqzrQtYRc00VKXuC2ju9tbfyfiJu/ASwuGd4OE9E6SkjUP5m61r
         swUJ3dyDkMeeh6x8U4x4Q9K91FfLxqGCZfNmOAQnKmV961neAseFo5uWhLDP9UUuVFP/
         8mJx9ElAHTb22IkVGMn+ZGEw27RdiAnMPYaEPB2MZNkaVaS+28gFnP1HalxDCQBhBKwR
         GwDKdiDjF8VKPok/gqpdsCQEdDSUPQnC9hRfHGR08jzDlTcGxSxGe34jiwtefKH59kUH
         w6lg==
X-Forwarded-Encrypted: i=1; AL+hErEEMEvAi2aw1OIsvHAS+RooQJfR7HHLnegZcQH2DCo23Xt/p877trVexwwoZp45qV7WcNG+WmgQBtFD@lists.infradead.org
X-Gm-Message-State: APuU4Z/ZC7v2OgsmyWQ4z7WfxPGSd8ihCPAMLn9foyDAlZKuxYV+lM1V
	9IEzVLODS0WuMzwY0PyjmhjCo0VqcEqPYpG0OKRCq4zPaimVW1Z0BBAGjYy+GK5AJJ0=
X-Gm-Gg: AZFdTZdvXiNNXJ7Wn1uVctPQHx6gyzWCgfDTNN+3wufhvSI0tvx/9jJDmEv04LvcFTz
	hPDaRgJuVqnSdqu45ve2ja0N/0SPib8cuhZpxOz/oCLpVW87J34EV/rGwqxgskwwPEg7yRSltkV
	DYivvRdBz3gRrgYNHM7kD4NoGzaqLioQQInlpG23ecsmTHMSMF5Ze+ZYu0eaz+uia1yYUCW8Sgh
	x9XF2wKmHT4OjEednzAKR924H43eo9un4KVBxTsreudoaxbjr8xBa1I6J7qpaigo/6BeIGdt/FO
	Lpx5/RRXr7bC4HrGuC6/esDhVDwj0OSoKQIx+R3xlvYr71hdwGdM2OLJ1qtsiQYwHRwAxU7vSGz
	m34FBzgkEcCaVunXxJLzC6Rs/MWETAJvsaJij6LNM+FM0Xr3GVq378NGtq0Huz/CpBnRX2U+rjw
	GY+/6taB4a3D8NxvU6csBvVolLuB/BYFR7peq5siNGMeRkQcYCbGspnuIBW8RPwUUAaz/ZN0izj
	6kXcZ9o+S9QViBrM/DsOYByIbdRWfYNFwbYviW/izI3E+pCoj4qzsrUBPubzVKFfvB1GvufsyXZ
	xjeKSMM4dt1wQHbMP6ZXvf/QD8Tyfb199TJZLR0J8ngxFqoURlSDn3dQ4Iew6eykeR1fg+OqClI
	0QZV/l1mw
X-Received: by 2002:a05:6102:448b:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7d739462bc5mr33336583137.19.1796320175923;
        Thu, 03 Dec 2026 09:49:35 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e033aafsm43828106241.7.2026.12.03.09.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:49:35 -0800 (PST)
From: Ing. Alfonso Kuen Arroyo <gerencia@idkmanager.com>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Ibrahim Hashimov <security@auditcode.ai>,
 Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
 linux-kernel@vger.kernel.org, mlombard@arkamax.eu,
 Kenta Akagi <kenta.akagi@linecorp.com>, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Date: Thu, 03 Dec 2026 12:49:34 -0500
Message-ID: <179632017423.66064.3687495030163187024@idkmanager.com>
In-Reply-To: <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
References: CAHAfc0cDXFSNcm-ekhMLjw6VfCV+3P_MfmxEFSXGvByjdMyrvQ@mail.gmail.com
 <CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_094937_411431_F60C2B0A 
X-CRM114-Status: UNSURE (   8.38  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026, Kenta Akagi wrote:
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.

Thanks for sending this.

One thing for the stable backport: 2/2 is Cc stable but 1/2 is not,
and the hunk here uses the comment line changed by 1/2 as context
("4 MiB arbitrary limit"). Applied alone to a stable tree it will not
apply cleanly. Either Cc stable on 1/2 as well, or swap the order so
the fix comes first and the comment cleanup follows.

With that sorted:

Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>

