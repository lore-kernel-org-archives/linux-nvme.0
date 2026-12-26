Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56435606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 05:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GW2vsAXQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WP5K/6Gt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bSVEnwv9DB5yINnUcVxitH59tCrBNVtpcgLxLP3i6Sg=; b=GW2vsAXQyP2nqv7Z+Szx1x4uMF
	hMjcvwN8pJDqTVTk/lIjKMQd27+dHWQpeZIv4y75UEisMrrYH62dQGrTU0WPmtsAiSFdXv15Arp4k
	L8L0CdCT4byciHJ/v5UpMAtF4bae/KvyDJFbl/uf0ZmQRZp110dMLqUoLGtltI8eziMAw0xagjVxD
	emqbiGj7fqeKlMolGL1XiybGI+BJd8YbG3GDB0S1XXZiHiI74mrMfj1pxEKmGXvVV9KCAbXod3mXG
	99bYtbJbxYXEMMwyolV25YpFXS1+G8H/q8M0WBVts4pmDR8Nw9I6/uKDOYpLUKzyK9lb/Q2pacubG
	/gCdZ93Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKCG-0000000H24H-3a5e;
	Sat, 26 Dec 2026 05:20:00 +0000
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKCE-0000000H23w-0InI
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 05:19:59 +0000
Received: by mail-qt1-x82c.google.com with SMTP id d75a77b69052e-56225046fb7so5488621cf.3
        for <linux-nvme@lists.infradead.org>; Fri, 25 Dec 2026 21:19:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798262397; cv=none;
        d=google.com; s=arc-20260327;
        b=s/XPmq+Eh7QcMKj5rORicTiIYESzeZ1ITelgBO8ZHKnOv5/gKXXpnWojMlmgs0m5un
         /H3aQ2opaZiza5kIEYnCIJrwEwFLLPgijW2cYkYr0ShkMSXIlNs8UCoH/8bfcmC41+EH
         if3dtKJVmVTQtFtIUITZ4P3gW7FTkC6MifgB4PDlzBYERK2Jhod6ChvsZ0TRDwj5wlZi
         K2KUtphTWv9emyA/qxLbvG1PfHTSw283/GlyCw82jdRtSXwtZ0e5DJ8lHM+bQCqMPf8k
         e6vGkmtlmKmyKIAzs1pYUSw2Yze7HEIrUab5FfYWlJrR/wy/Ug2Yd4w5SZ8STgg43KlN
         AOhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bSVEnwv9DB5yINnUcVxitH59tCrBNVtpcgLxLP3i6Sg=;
        fh=bOHW6YXvSV7BFXV/2toL71NVJCVr5oA6S4/rXTzT7DI=;
        b=l/nCoqtaQk8MtuopgtZCmEvgEqz8dB0JRtkj169sByP5dAXkQUmxnMYWiCH7OUXT/P
         CieNPbbofnjOhJ9OkHrtIjlo9Pd5wn2zszg2ojErMBFa6/XMHVcZE3gCyvDEnKluh2lo
         XCNVynZL5+0yZw4v7d8KnEGI8JMuy8t+rV2s1lYyu26Pc1zb7Id3ubk7l+CGgHQHRSIS
         h4OfcVweD82dyoHVWi+ckaHTyb2u4ZBXzXf9odLaxHqpA2hmhU0p5KdtwdOXWaSyqJqm
         XM286GUVCNDNUsU/j03R0SS3pRJ5TsaEt0q7XlQevEnik2Hd7gNpyrXeL/FXMiTNO2oN
         M4fQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262397; x=1798867197; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSVEnwv9DB5yINnUcVxitH59tCrBNVtpcgLxLP3i6Sg=;
        b=WP5K/6Gt8BO+HPOiPbJaik55R0rJC5sa4djxyZKsJT8rEQAQLXw/qjv+TIzER7jP5d
         moiPKiKXLenjEyjsO0nCS9dGKYLs9O4FgvtLF7poHSlxAyUB/Lbfper91gYaMur8Z75a
         NGIc+EZtRb31+BeK7RVjlXU8NctKw2x+ndMt7Qol/j8gZ2t/yFGsg3s9YcmVUNu9D7Vi
         M/aIArVMXqSGBXeY/Xi9D8Md7kcidzDa3c5FxdW0iKWszv0CREsFBG99s9d3DXcmnPe3
         Boj692FgnN3KNxdoaFYrB/LHvKmdyU7C9KVs6iJ2alAvHlM22TjtaNl+3kXMfWb/Xoa5
         LmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262397; x=1798867197;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bSVEnwv9DB5yINnUcVxitH59tCrBNVtpcgLxLP3i6Sg=;
        b=omWnmWuCNPal7r32Q+pNLS1lcA98W7LDsOf2KwVj4ddBqRcDOP6e+A6esIk2t5ayGK
         2d0w8tfUGmdFHZfSdtatUCH+TvuqWyofWuZYA0G4RUrJlH8G0sJc6mhIl9seP8CbaSLr
         aPLX0xBL9AVPwjCMv+an7xtLedBQDvPAyfxjvZQyYcJon/JKLnqHnVJroKPeZE4LgZ6e
         3t9AdOSsDtBQdZz21BjxUnY6PQvzSbV19B75mYX/8M1rYLAVVzR+dYp6YRk0kGz8yqRi
         TMNvJiEfZ6rLhEttXJQoReugFuds2bnVdwGlCf0gum7UqV0VNmLoDpp4FonTa1Mz2Tn3
         krow==
X-Forwarded-Encrypted: i=1; AL+hErGmqacIb1HDRnFCnGcIHBdvRQAQk699WWY2uFbuCyNuKaeyK6pg7jcBj1suXwvSN7BQ+FAo1Tyi8SFJ@lists.infradead.org
X-Gm-Message-State: AB4q+uEyyYpdbjHCULzb1BqBXdU5vxrev5OeNAJCfJm1B2KWcyaXQX/O
	hrT4HxEUSfgRlSudnjzt9ByyFYiJ/6xlsAel9TCx5YmsbNcOY0x2BFgKJ1apnziyrfFg0keE77E
	mDCYXo4FUFdUU6RPkgyJsVPQ6syTiPV0=
X-Gm-Gg: AZFdTZey0GXI4aiVvy6HZa4P8+Kzis1ILMYnF5mps/JoKJS79RhZoqwa5JvBzL+H4ul
	Ud5ydTGJZJfuKmL5xx8KO8ACbfyB9ImdGmbUvuyDjSr0/OuzDSvuRkPNciwOxKld5KNkGWSXAfH
	zTFFDA5R5o86KOk4n8jyVUl8pJ1FzI9ejg+Qq6DTqFzZBNg7gciTbLB28GtApY5B/EOk85zN+Au
	kU2Db1u9L9xeOy00hb6YkdELDuggtfU5Ka+v+FkfdaTxv+C9Zk+6oxALLDJF8TMA1Zg8FkHV9aZ
	clGwli1/GsdamgG/H8CmAiDvd0s4NCih+uCdZZIOZgZ8JJkYGpF+9o5NROMkBG68HPHPuwWaPET
	VClrwiN2Xxvfq8dMAzO0zULlx3IH4bQrPivLNOvYPgJ3XylrBFV4EhgIwail7G1A3KSi7eCyZIo
	Lv2oiokkfLtpVOVHIe5N4oVdkbIERBDNWDYyrf0g==
X-Received: by 2002:ac8:6549:0:b0:560:8608:72bf with SMTP id
 d75a77b69052e-5608f48cddamr243952491cf.58.1798262396618; Fri, 25 Dec 2026
 21:19:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222163222.277985-1-zhangjiayi1014@gmail.com>
 <CAF+NdqGn8C2JMjHLCzy49U8y_Bn2pnQ84COkKhwZK2KiwsGfwQ@mail.gmail.com>
 <CAF+NdqFG-QzJePqfj5GM_MX_Tfj5Osm6UeF0DbqVqa-eK0co=A@mail.gmail.com>
 <CAF+NdqHLmGWs_361koTh3CjzQaAQk7X+8Z0StM6s5w2qCWtQeA@mail.gmail.com> <20261226044917.362879-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261226044917.362879-1-zhangjiayi1014@gmail.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 10:49:35 +0530
X-Gm-Features: Aa3M54qSbclrCpuwQEJmZXBfjKUA7kb3ADOHyQSMMxGxpU6C8F4LiV83eTfaCtU
Message-ID: <CAF+NdqFoQNm18wcfONMpUnW8o4_+dS2za2i=hzvZh-az0oKrSQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] nvmet: protect readers of the discovery NQN
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Kaixuan Li <kaixuan.li@ntu.edu.sg>, Rahul Priolkar <rahul.priolkar@asu.edu>, 
	Nilay Shroff <nilay@linux.ibm.com>, linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_211958_125195_6A68755D 
X-CRM114-Status: GOOD (  23.10  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayi,

Thanks, that explains the problem well. I will work on a fix and Cc you
on the patch.

Yes, please send me the test program. I will use it to reproduce the
hang first.

Thanks,
Soumyadip

On Sat, 26 Dec 2026 at 10:19, Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:
>
> Hi Soumyadip,
>
> > Could you add the nvmet_root_discovery_nqn_show() change from my v1 [2]
> > to your patch 1/2?
>
> Thanks for testing. Yes, I will add the show change to patch 1/2 in v2,
> with your tags, and Cc Nilay. I will send v2 soon.
>
> > Are you working on a fix for that? If not, I would like to look into it.
>
> No, I do not have a patch for it. Please go ahead.
>
> This is what I know. nvme_loop_submit_async_event() takes a reference on
> the admin SQ and queues the command on nvmet_wq. If that work runs only
> after nvmet_async_events_failall(), nvmet_execute_async_event() still
> stores the command in ctrl->async_event_cmds. Nothing completes it
> anymore, so nvmet_sq_destroy() waits for free_done forever.
>
> I saw the hang twice in two runs on v7.4-rc6. One thread connected to the
> discovery controller through nvme-loop and deleted it again in a loop,
> while another one wrote discovery_nqn. I can send you the test program.
>
> Please Cc me on the patch, so that I can test it.
>
> Thanks,
> Jiayi



-- 
Regards,
Soumyadip Saha

