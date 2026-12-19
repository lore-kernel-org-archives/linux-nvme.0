Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622A5606A32D
	for <linux-nvme@archiver.kernel.org>; Sat, 19 Dec 2026 05:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqFteItw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UM7fXRN8CreZdQpuoJUKM+BP+BtqYFAmjUx5rFCnGGI=; b=MqFteItwunSWBOtzPcB9rj/RFn
	ovOwcO0lPYCrxMpllKSf+ecYDFgs90xdK/fcFVBc+ooQVUDD6HWaeJL5CFKVGHNueUpetGKu/IDvW
	qZBrXC8aKR7ArnB6fmPXS1nBrwK/p4WVP1/mswGxZ+UC+l89PaWBEDYj7Rk9SnUGdiDJDgT8v7UOY
	ql8tmDEwilGsiMLGUpgWg0fi13eclHJMgdD0ahZAUgmCFJd4SWTT+DUOrwW2q01ULGSFdU9SodYUe
	hybPCaliHCd0xtwLzPIt/eilYtoVK4IXq6HtHQKlZ0bdcaQ6zbinH8q8hS2zdgez0WRT8dDJvWHzf
	Nxg8WB6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenMe-000000047iu-1nO6;
	Sat, 19 Dec 2026 05:52:16 +0000
Received: from mail-yx1-f52.google.com ([74.125.224.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenMb-000000047iH-1fHz
	for linux-nvme@lists.infradead.org;
	Sat, 19 Dec 2026 05:52:15 +0000
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-680b0717916so2746386d50.1
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 21:52:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659532; x=1798264332;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UM7fXRN8CreZdQpuoJUKM+BP+BtqYFAmjUx5rFCnGGI=;
        b=Mn8Wce39z0j0rQHcpieB3S/pe6pqdv8cFCfG8DJHK1RjgJka6+l8pnoYy2ua1EQsjE
         7HaFSQJmy6Q4YVW6QemlOE6ZgJHDk6hUL6yZ+7sMawGH7UOS8/v2mdmK8sTcYNwDpHPm
         G86sOuyl25D9UTPMQm28Lj3bljX0AKGgMF5kB+kBC5ceZJASG9hO73Q5cESxhlxPsFSu
         Z4nJ8hHpmGFCsIuVw8wQ3i+JQ0XcObisNUh+R4XthEx9K7W1mzAmQTXZpFQnilgVJvfO
         CyJ51esNTFl9eMwLIbWth+Aq6SBrK51ULtbnGemIjOkDmxQjNVTy/v2u9gtzw/+yCxPG
         VFug==
X-Gm-Message-State: AB4q+uHGtwTnpfVSGL1Xxh7b/V0AimOt7eLIoO7Hc0VgMm+BcyGH3c4H
	0Yvl+1BuIdb6/qeHhxRhONAQq3v7UyeRMQ2sW7Bp6BBJl4uXurSt2rBvUlpCx036aGGdPEWV
X-Gm-Gg: AZFdTZcj62iNs6yS7er47uNEZf7KSJVYzLEbi7eRjxMiKv5tT7AcIzB+SGcE9PVVlvH
	ONrp4en17xpZXTfqeuKSSVsXUc9a+CZ/DmB3ZDTA/d/QX2chQjYRYdJbUmzL1YIPppGuMtdLrni
	yoaGUyrWxiOlqsctsiAlN+KmT68QcyYaJuR3/C++gc4o60BWzZ0vLMvFonBXqe4mXrPEB1X6HvF
	WWpVZ4GA6b33cE7yT1jHo8xWpiCYPAPZhx0IuE2vHi2CjRkBnzpmXOCyUIMdEpiarNRJAuk6y5n
	w/88oNPFJj7i5NvZZBQmbHJbOlcuOkwtMsj2Y4hOiCBpGKYoxT3IGUWWBHeEqLMobkQUBUai1lX
	W2PZad5RUPpDetLgvgFF/GNv97EtQe/0nsY5SRwzlJ8+WbBkGM51CloEza7vuWfppcCt76wFUJW
	s94ZJOg9Z7n5dmNXqhwa/PQm2tv3ZWS8snSawy2ath6p0dQK0qlx1UzNn2JBxnbt/3QGH2SNdN4
	yuVOb1WjRp29RjfbCVIrONSESqyRWIgwjXymotmoeCvBOR5EqigDANrQjyeK0IQzRUr37PRX2hR
	aTZ6RhxRUCGu3JRf2jFsFkcstmNhEAGpW0I1Bw3Qt+5J8yJMDUpbYDGy8IuGUP5huztINHvbYwN
	aCYtMFRN0LIHLUdubVFQSYFcaJbIgMIlzLrtB3F7jQccwz3f+BrVm
X-Received: by 2002:a05:690e:b88:b0:67d:a511:5e6b with SMTP id 956f58d0204a3-681da7fa284mr158295d50.128.1797659532157;
        Fri, 18 Dec 2026 21:52:12 -0800 (PST)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com. [74.125.224.41])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6800sm283008d50.17.2026.12.18.21.52.11
        for <linux-nvme@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 21:52:11 -0800 (PST)
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681d7999c8aso189077d50.2
        for <linux-nvme@lists.infradead.org>; Fri, 18 Dec 2026 21:52:11 -0800 (PST)
X-Received: by 2002:a05:690e:80c:10b0:67d:afea:eaf1 with SMTP id
 956f58d0204a3-681da7625ffmr96844d50.49.1797659531418; Fri, 18 Dec 2026
 21:52:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-nvmet-io-connect-fix-v2-1-bb5736bd1105@7xz.dev> <sashiko-outbox-279044@kernel.org>
In-Reply-To: <sashiko-outbox-279044@kernel.org>
From: Sihyeon Park <me@7xz.dev>
Date: Sat, 19 Dec 2026 14:51:59 +0900
X-Gmail-Original-Message-ID: <CAD6jxUc1hjMv4pxo1MjtF7nY-rnJ0ia4k=oCp+AwyrS5RecWDg@mail.gmail.com>
X-Gm-Features: Aa3M54qxkV65SVH-VqlDWgSYzYhgGtb6HGxPTzKmB_osPMjeLh2OCm1HYdIn74Y
Message-ID: <CAD6jxUc1hjMv4pxo1MjtF7nY-rnJ0ia4k=oCp+AwyrS5RecWDg@mail.gmail.com>
Subject: Re: [PATCH v2] nvmet: tie I/O queues to the admin queue's authentication
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_215213_556982_9FD00EEC 
X-CRM114-Status: UNSURE (   8.18  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - [Critical] nvmet: UAF and heap overflow on shared ctrl auth state
>   across queues
> - [Medium] nvmet: nvmet_alloc_ctrl() publishes controller before
>   nvmet_setup_auth()

Thanks. Both look right.

The Medium one comes with this patch, since I/O queues now look at
ctrl->host_key. The next version will run nvmet_setup_auth() before
the controller is added to subsys->ctrls.

The Critical one is not new: AUTH_Send and AUTH_Receive are already
accepted on I/O queues today. It is covered by Lee Seong Hyeon's
series "nvmet-auth: fix use-after-free and out-of-bounds read across
queues":
https://lore.kernel.org/linux-nvme/20261213013009.244493-1-ihopenre@gmail.com/
Hannes asked to re-evaluate it on top of the 'struct key' rework.
Since this patch makes I/O queue authentication the normal path
again, the next version will wait for that.

