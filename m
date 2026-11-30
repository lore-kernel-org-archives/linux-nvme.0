Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C551F606A31C
	for <linux-nvme@archiver.kernel.org>; Mon, 30 Nov 2026 00:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFRDNBHf;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=gQdiFWVA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=; b=lFRDNBHfm/PwUkjpFx6GJr+gOc
	O9GzbUr7seeA1iuqxxX79KjTgEos8tFwiSOsZekz7bFOJf3iPfn00D+/QQnntdP2hYDClhLZWmxuq
	RAJFe97WlkbVeUTJ/Bbpm2JYvipwtHgHyuJP//TllBtqWAKL+4wZDPqeScdqyxKgWa0juLwU+xy7I
	I6dkbLTXZ1O64463OfHdcnCZFF3Ffj82CeQ+qNTRU1gG/1LltAf7T07IEmmP5t4PGBMrQetyBi3y8
	q8RLHZbNehMO2yXox3ufpcDTN6tLXEPP/vW+ls5IO4DryrLMSYQ6+uVzgJUaBP6+k6sANUxw4sdg7
	vIuQjwoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp8I-00000002fOz-25dT;
	Mon, 30 Nov 2026 00:20:38 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp8F-00000002fOb-2p3W
	for linux-nvme@lists.infradead.org;
	Mon, 30 Nov 2026 00:20:37 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67db89857abso10073075d50.0
        for <linux-nvme@lists.infradead.org>; Sun, 29 Nov 2026 16:20:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998032; cv=none;
        d=google.com; s=arc-20260327;
        b=T9R1c9IzryRqI97SGDdOFTedKGXseb9+jV1v9KLmYag0LYp3I+fl11vdcm6/+engZU
         xk0XbcdZxMZ01ZSHgiUH95X+bIsxUmCuw0s+TAVLjoPEamxw1KxV1N8WKsIYOjRMVFvD
         bryRsFCGWzhlXS6mp7WnGonQcDY5Fjntg9DH/rKRzq0G6hzSMszMRV7SQUjNjCubsQy8
         uIHJh1QDmjPtPilVdpLYPBO73zmVxtXd0Mq2itEbZ1aP3ev/pwHmZmUazDPEgYMHjdFx
         7BYx+2bIq87ct9W6FDjEKLelxIh8OqTJpv6qwonx71ZNr930WKnTUw5/8OP4mletF+UF
         4TEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
        fh=k9ht3LH6XZvealCCOZJY26cYVFAoIO9aByL02YuIuck=;
        b=cG7gIaSPwJiHo0orjdG0GwLjp0erZk7oVvH/eUFVV2d5N1jEDtzVVMZdkkyPihaPfx
         F+bnviWiEqaSYISRZy3tJGpMbAWU2IKqWy1yzLy08lgtS0Adn/jvMYoRUtUzUyXNZRG+
         AfoxZ588GmVSroh4XlDm6vIx0INHsSbf0haKflXAVckHoHsGRL7QfjW5Wibass0Bclm+
         upBxGSNRL7xWSUDigFLYESU+s1roB6Xv0TZj08FfUbyMs4ZSiGqRhTsHphHcPsCDIMpG
         w0ztkNJDu9UMZliExa9FbwFWa9sS3FWwueR4YBHWkKaYbi1gIxwzYUywyuJIYWY+Fx3H
         68jA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795998032; x=1796602832; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
        b=gQdiFWVAKAGSwMRjmEjvt8RJgIMUDu3wz3X/NvhPE/u3oVbAZ9D+m7LnTIO/r8fJdf
         aPgZlmVoDVqSY2E37YlRIhzckrPzNxRoF5ahVuRdEvhxCxA+OjsgpNXNn+pcIpKN16aE
         C6DO6Lqbb/PF2bQ8oOBvvgtam616sqQmleeOM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998032; x=1796602832;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+aivzp16wRhXp3Ycp5j6KAlHcqXF79zqRc6cVFQvgfg=;
        b=L2oTJjRbU00EzuzP45dKcmtUHtXzoM+T+MEOY+VrpJlAtIPDl7u3QH1fvvo05xKx1t
         N6eVP3o+DHETnzUT/T+yzpZmhMpLXZrJIy3IqicXLoiVq+arZ8gtf2hWsGnYksvkM0Ul
         X094omzpZkYVg28w3zTvgfl5p3oYj0vrE+ydKpAmn5xUTCzMR3sT2DyERAW8KO5xlUP7
         ni39QVm7lsVVCdzFIfgpYZW+y2+RVAdksHr9Vo1ve2L2xCTuxCDtWf8VkAZov3zHLcCu
         Ny4hKrYipkRUZsB/4RPE0NpYFxCo+i6T+6oTN9Fa5OzI0IHHPxhgQgHwLIy61LzRnQBp
         Kjyg==
X-Forwarded-Encrypted: i=1; AL+hErFzXD6/MIXjBkeDO5AtXWiJsU4xyA+yFCEr+5OmDPPBIUOo8dvGzITAZ+Vn9CIbByDoVQAIQOcKOHCb@lists.infradead.org
X-Gm-Message-State: APuU4Z8oFbXStqP5EHOfoiMPEsBXPk/euGowBpxhmole9SnEX3FKVJ6a
	9huJKDv9z/yFoZqTTHdfHOiSevfsuu3wm26BO7RHRVdk9+k1dT9XIiY7QT2uNJ9e9pD+OOGGISo
	HED/U8PsQ5HZywR1/9yWGYFbKOTFbbOy2aPFKYOBmtw==
X-Gm-Gg: AZFdTZdTrtZgSYrmWKbFX+u1V+75qQcztKNb1592Nn4uC0NXMBAt/h802uFRWgyt0Pv
	SdY0XFQDjHEH8KK5FAv5xG+jADDP63LKP+qMc+GuyCJ+aZi+JF2sn6CMRF1EsWrzrlBwR4AnKFe
	tXhQW5c8jvIixTzU9IOCgceA2qRKqPz6Ci1UuRbDt0cHrlVmKNloYi5vfYMo0Ah/aIulvgCYJ/j
	Dl/22+z/v+v7QrnnnF+/rJtCtLjFESZ3Wsbv4d9GfmTpgsBpZbs+rUZNDnAZrpc5zCdt1egjbp7
	Gxu1nLWCQADn5+WSUv3iSFc3KHPYxyf9mhgq7lLFukLU31U4O+ZUjGaTgNd+NbmLY2ldS5LouHz
	GDlFcUEdNrOi3BuWsnPgRTFw4ItyUsjFbbpllDL82pfdT1Xwwp7YvAUFUMJnDwHsxE6xcV9IoK+
	y7FvGp4DL5G0+Gm1+NxjWYCe1WG1HdV65gYaWibQVLUwsTCCT7q69KpwmaQz+65TUU0ElL9Zu7U
	+rwKjcLrMXO6VvRXmoI8NpPIbNtX3kHIyc+
X-Received: by 2002:a53:d005:0:b0:67c:8ea:be19 with SMTP id
 956f58d0204a3-67df44c20c3mr8631602d50.104.1795998032086; Sun, 29 Nov 2026
 16:20:32 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 18:20:31 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <2026-11-28-1-daily-reply-0023@kernel.org>
References: <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com> <2026-11-28-1-daily-reply-0023@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 18:20:31 -0600
X-Gm-Features: Aa3M54pu-2NbRzWYSeY59HA6gWvjVRGZ5WKkrzVFSYsjvFYBtAmyNG-4z3ADvPk
Message-ID: <CAFaZ9eq6=+xDDs36buZG76hc9fXaG157AOQjrqTR3ME735CjHw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y] nvme-tcp: sanitize request list handling
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Hannes Reinecke <hare@kernel.org>, Sagi Grimberg <sagi@grimberg.me>, 
	Christoph Hellwig <hch@lst.de>, Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@fb.com>, 
	linux-nvme@lists.infradead.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_162036_563139_2D43CDAE 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 06:59:50 PM +0000, Sasha Levin wrote:
> Could you send the 6.6-style backport instead: d6b3358a2813 ("llist:
> add interface to check if a node is on a list.") as a prerequisite,
> then 0bf04c874fcb ("nvme-tcp: sanitize request list handling")
> unmodified, so that 6.1 matches 6.6?

Done, thanks! v2 is out as a two-patch 6.1.y series: d6b3358a2813
first, then 0bf04c874fcb in the 6.6.y form, with only the 6.1.y
three-arg nvme_tcp_queue_request() context differing.
Message-ID <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:50 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > [ adapted to 6.1.y: open-code absent llist node helpers ]
>
> Could you send the 6.6-style backport instead: d6b3358a2813 ("llist: add
> interface to check if a node is on a list.") as a prerequisite, then
> 0bf04c874fcb ("nvme-tcp: sanitize request list handling") unmodified,
> so that 6.1 matches 6.6? This one open-codes init_llist_node() and
> llist_on_list().
>
> --
> Thanks,
> Sasha

