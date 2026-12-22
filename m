Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E216606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 08:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0k2ttDYG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ty90K33m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=USS0NmHeMDYG8pGi7hLrhneHbgQUtLwM9SQUW4QuJi0=; b=0k2ttDYGa11UsR
	0uZGemrLAtFLGKxP+3nfMt4H+SnTBLsN0+2cgHdiAttEUZyeCaTTlNXnTysLhuN956THo7Jmbbzy/
	S3ed96Xw0EWAWuKAf+kkw51OzSdrEDGi4Jyh8VJC3i3QiYaQ8gT24iCOY3cYy3CCePh+DY7Uh6ec5
	p1lpXJePVmHGGyrZQSZwwba6J2U1Ngg+UMVmyqc3/TEbTJzaKrWZ/7J0Nd0a+cC29V43rA/oLMbFA
	dBVRzVviodE8VLcO9Kwh7j8iA6XJibW2bTG04Es4tGrV4aC52seGVJEjfRXY6zlT1nXlv2m2em/B6
	9grgv7Dtj/P3XcTsYBFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvfQ-0000000AAC8-3TnT;
	Tue, 22 Dec 2026 08:56:20 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvfO-0000000AABl-0XKK
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 08:56:19 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b546061d58so1243200c88.1
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 00:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929777; x=1798534577; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USS0NmHeMDYG8pGi7hLrhneHbgQUtLwM9SQUW4QuJi0=;
        b=ty90K33mbtTR9aCwq8OLf5+GdWZwrnaAD7uRwzavW8yQAz3Wdjfgs41quHu1zba9Iy
         KUCMfZbYbrt2hyF3nJ5FECYFJnEC1oiQu9duwshs9817GXytPxI33fPf8CGf7JQIsVCE
         BUJcPxsN6I49nRDj75uY3IYlh3/+DuGG6019mq5gGjaGA8ELjf+JQARv8qxxT7nJhUM+
         m8lt3b6EBVLz9fGNKuLmlb6Z3PgD+braARHgsbdOc6jvN7X7twdNwq4w1YtXB+wHR8ig
         g4pS4BpWxGCtMQax1+N0xS9sTLvuNGyKdH2UzKE8UOKeORNSSa56CeVyq/MKRVvMTvX+
         wfNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929777; x=1798534577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=USS0NmHeMDYG8pGi7hLrhneHbgQUtLwM9SQUW4QuJi0=;
        b=rBvFOP0/RXYpIDLOzptekU5/KrqwKT/Ld2KdxLPGhG3jX9oCY9tcNdSMwtJAupQ/TF
         SXbgssvv2kH3TuFtLJser6pCmNljaPpJJGdcOIK0hsOWbjRRJ8m+Li/okmZWm0hloCZw
         QjvUoawMfQl6j1u+Mq/RQ/b/FOCX5KQCv4XHDSbcSVvqeWc458ZMPlhROiqHQDC8omBT
         HvkjfVxZ2dNPL0Y2Gr1C5EO6QVxdDL10AoUrTauga3NJwjZqrjwkYkf/BqmaVFCA6sfx
         SjIIF49USucRC6Ppo6knkLj9BlW7hG6Cz5nsPcR2f7e32JixP1QIAV+u7aqB9hl2P3tw
         hFaw==
X-Forwarded-Encrypted: i=1; AL+hErHdJDNK9qUzUu5km/HW5p1XYdiuSGOPw+LmUGbJeNKEG4OjZkMiji80VzO4hAaZFszwURnp9LuszkbR@lists.infradead.org
X-Gm-Message-State: AB4q+uFkef0XwxdQYcrLOcjaoyT40QFHJcdXvEtHT1ukwt8MGabwS7FL
	OzpDZy8or3TuwfETTaP4AuBq1xJwCyAJ/wjyGrBf0vL4TeZsFh42QvXkU7GZ2wsj
X-Gm-Gg: AZFdTZdD9z8+ouspv55w9K9pLaGcSnTAzGkhXMut3sFVD7L/aW2L5zhJd1fqw5LF75j
	KzQNfl+NZ8xrffxZomMoLTK7VUCVGTpWsJUEL/P8CPpdvr3Zo8TQcVS5Rrrc1cRkisNhDFjVsJt
	821Cfaxnqt4+hmzMsCdAxnFbuhSyeyk4o2GW9ZEGRwSoCzAr4P1IoLEapH+SiHsZ0arCrTM5wsD
	P/4zyaY18M+Gq6rRgTtqTgDdcyiXa656nh3g/u+b/qjGgcHKAoaq6+tdflkJXIvGP92Ps5QCibT
	JuvgkzoYkH+gL8wYnJDvciweKDhPxgSe8a4YnXdVTwkISbY4E8KINr1C6V2TfMYFfL1ZLIhaVRT
	0lBb7325ltzoSQYsdnTX/CLRjWSt6EEf5p0DMOgGoXyYpiwBEuHy00IKvjLPrK21TH/KTQB6yVG
	jZ0ZN2z7t2k72iyx8kp6SiWwLc/zqxmqdsrKnwE5xP46FGqIvSJ5QWxzOR6qXTeTASdtm9LUV+V
	X4VIiv6pSf77gK9A+xqrZW70PJ7XoMy0Q4yWdVrJLus/dR++OvNVXxgJSKYczXDHKOyM4AP+sJB
	E0rZQYyJ2AJkJVRqcchby9+bN7txSMBCosqIRhTaHl3oI19OaNQeBTLYDBmfEld7FL9aNWQV0KQ
	NN3b5Wg42n8Moc9vw580BnWciYHxlSwvLx++4NvghTCOSK1ACxvhT
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c9b7db2b97mr1366018c88.17.1797929776918;
        Tue, 22 Dec 2026 00:56:16 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm30414587c88.13.2026.12.22.00.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:56:16 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: hch@lst.de
Cc: brauner@kernel.org,
	kch@nvidia.com,
	linux-nvme@lists.infradead.org,
	sagi@grimberg.me,
	soumyadipsaha1990@gmail.com
Subject: Re: [PATCH v2] nvmet: don't export a zero lba_shift for file-backed namespaces
Date: Tue, 22 Dec 2026 08:56:01 +0000
Message-ID: <20261222085601.194014-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222072410.GB8812@lst.de>
References: <20261222072410.GB8812@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005618_168967_0068ADB5 
X-CRM114-Status: UNSURE (   8.81  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:24:10AM +0100, Christoph Hellwig wrote:
> Chung-Wei Lan posted a similar patch before, and is working on the
> proper fix now.

Thanks, I hadn't seen that series when I sent mine. Please drop this
one. I've already tested Chung-Wei's v3 and will test the next version
as well.

