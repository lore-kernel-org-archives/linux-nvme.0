Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA00606A31F
	for <linux-nvme@archiver.kernel.org>; Fri,  1 Jan 2027 15:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gFH9DNH9;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dDjTi0VK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:References:In-Reply-To:Cc:To:Subject:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MjpY3nALkFM9RoAb9ooLFOdZgM6b8IA61OvARKpq28M=; b=gFH9DNH9NamTdW
	Jj0BPkMAXhKzyH8IMkoO8RLBcXDl0UISIMKv7OOB/uxkqVe6aJQzANmPTPjjy7MT1tuHp3AypkC7X
	3kKej+YNWiiB9VBgukrLbgm0BqlgySs8em5Knszu1rk4PRIPJeqsUZNpradh87lApCy3CnzUjvrCP
	SJDPlbiDiuabC4jH/41DEU6T6o7xlzCTZmkW7LPwtxABJDvBrOs4hKNi+lYWZaqWZglN+lp75iuBv
	1FgzVA2eZYGDlDC9ByufdB0yR+toTvmZYJCffrFaQlngH2CXjFHY9IWGP4NgMkCdmTbvLVt1rd7ei
	qUUjDAJCE4PkzywjTsAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjevY-00000001e04-0y0a;
	Fri, 01 Jan 2027 15:52:24 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjevV-00000001dzh-2CT6
	for linux-nvme@lists.infradead.org;
	Fri, 01 Jan 2027 15:52:23 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1a3c08d6928so10586793c88.0
        for <linux-nvme@lists.infradead.org>; Fri, 01 Jan 2027 07:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798818740; x=1799423540; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjpY3nALkFM9RoAb9ooLFOdZgM6b8IA61OvARKpq28M=;
        b=dDjTi0VKFcDO5Dz/YHLGCSJIJLkqZxeufs+02VWBiU7O9kVlUV3BPyXNSa18Uit22e
         WzsN5OHpPBmLqbdbX9yD5Naebpg2dI5nOvqjIxergWyGIFhDhKDqid1jLyXIbuJh6pDh
         Z3tYPMQmwSjwycLgCuJuywPEXh/9pMPbhDufZSbc3j5G1vc4zF9LK2I7fJCIb2XsoF9B
         xfSjaaocA2ZhrBnPtoynwo2IDdtQ2BYF11i9NdehMdDrzXHiFRjWi2RVjRPKCvP3Z70H
         Po5TvaqDAJrmAxMKXW4ozPMeCozhydNGf1xihKT9GD+SYXMRXEzbIAcFChSJ5Ady3a96
         zuvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818740; x=1799423540;
        h=content-transfer-encoding:content-type:mime-version:date:references
         :in-reply-to:cc:to:subject:from:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjpY3nALkFM9RoAb9ooLFOdZgM6b8IA61OvARKpq28M=;
        b=mNY2dalHaskktbEHxq+VCRcRtWKpslM5EdFNJK4DdL5j6Mendnc8PBawIt0q2m9Abj
         Tbvlp47EOs/dZbYmv9hAVRpRvgo84FHl0bzEwhSHdbMxKHRxuTeRYF1P1cNJvcKXXv2G
         1+NQgMReYU36CxYJMABAVPTkbHjN+aA7hE35w0vB8smzOWZbEKRSeuFIioWOykyAMZc/
         Rn0Fh9v1ejw3sauUDxJdqNBUxpwBTdXgn3EOH4mh6zcb9cKfkB/ZAZT8Su+byX7IE6b6
         nBlLudvSf9GBpei0NEqcCaBc/QOGpr9KBQeoH9ZvwAIgXVXIlrmL71pjlR6IWDrO5etc
         C/IA==
X-Forwarded-Encrypted: i=1; AL+hErH2l6BOJ1d5WQS9lnY/1615h9ru1IJjbSVh5kmOWClWc6BO2m/tZdACJA5g4aUkT1WrIw0gvyI4ps/N@lists.infradead.org
X-Gm-Message-State: AB4q+uF9T28NGHhaPr5TrWbNuMo+qqXHIi8Yb7KNGi3lY4BTNtoEKG9V
	pzuA7DxE+6xU24fwf7aIsUD/BOyJu2kv7ouSBwOal2Ur+Cj8SG8nOln34ky+2swMybU=
X-Gm-Gg: AZFdTZekvm2E5ksat49wTe9L1wtxvw3KRUPwJ/jKcVf0Uu6VUVOn1xttbaFm0NYF0jf
	kZqqiswrcWNpZbH6vnDa/lkFsjGTZ1ii0pyUW8d/tTBk+Ve3PimD1MghbkXiL3T4Fe0hufgVnxa
	0XHsEvVURaoOQMYb+LyW4LrvdHhpQRZkDMBA4CtsJ4R5zDJOlILow13LHYJ1XsJ/vZgwBJPAw2J
	9cK3eTg9m6oJrhPNPpClr1I/yVnQDXSOr8GEvnHiOLe3nSkIMc27BCN0I9v8Vm+e12yXnEp9eLO
	8eLWgJ2Q9J+MPMshghmARq02A4SWSTMHrMtnC6u9F4udhyXwrqm1ie1RJyd4EusaFozIfqdxApZ
	9ltLi5asSFwbYmcytnBvqymtGH67jwx9VGfSQRnJ07Y2GbwpCQ0DB5pEkrcg5JVXtW6oVl8V+RK
	LKFL/nzHSMI0bq4VQQJPlYVfvf7wCOGR7D+Qsz12gjHM/C2j1g8zu4JJ4/UIHvjo7osS+jmf+x0
	abGuaYPBnjIA33bxS39jO8QaG1kiYXTx+jp9PeZ0gwGmFBHIu1W+dPASSV9oEMxSxgnQBhulcvX
	N61FKungJ4bzhl37xI85La15w3LTMEkOxic9vZyZaxDwhigXI80UexZh5skMZn9x8ALWh0qYaeU
	sEXq2nwyomvEVyYMCLh9rpKt/64Eo4AGPJOvzLqykibG9ixvkh7IzPna6QcexYtOwjc9u
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr28507147c88.6.1798818740548;
        Fri, 01 Jan 2027 07:52:20 -0800 (PST)
Received: from flectar.local ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm113493958c88.12.2027.01.01.07.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:52:19 -0800 (PST)
Message-ID: <1hvketqnebue184eh5oygalrui@kernel.dk>
X-Flectar-Submission-ID: 1hvketqnebue184eh5oygalrui@kernel.dk
From: <axboe@kernel.dk>
Subject: Re: [PATCH v3] nvme: use XArray for namespace lookup in nvme_find_get_ns()
To: "Cao Kai" <ck@hitmux.com>
Cc: "Keith Busch" <kbusch@kernel.org>, "Christoph Hellwig" <hch@lst.de>, 
	"Sagi Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>, 
	<linux-kernel@vger.kernel.org>
In-Reply-To: <20270101150729.837996-1-ck@hitmux.com>
References: <20270101150729.837996-1-ck@hitmux.com>
Date: Fri, 1 Jan 2027 15:52:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="flowed"; delsp="no"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_075221_816519_2C3C71E5 
X-CRM114-Status: UNSURE (   6.57  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jan 1, 2027 at 8:07 AM, Cao Kai <ck@hitmux.com> wrote:

Will you STOP resending every few hours? Jfc... And fix your
commit message, it's crazy long and unreadable.

Christoph/Keith, let's get a 24h embargo configured for sashiko
so these LLM submissions don't just respin within minutes of
a sashiko review. That's what I do for io-uring and linux-block,
because otherwise you end up with noise like this.

-- 
Jens Axboe

