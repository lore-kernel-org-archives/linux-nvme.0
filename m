Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB21C606A31A
	for <linux-nvme@archiver.kernel.org>; Sat, 26 Dec 2026 08:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vxUi9Yq9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeHoaj93
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=slu4VoaHctnmtgbeFY9Xp1KkS0qs9ahR5JV+WbrZeNE=; b=vxUi9Yq96STfJZ6Df7XFRNe+aK
	EFpi9mfd/Os0VY+iXn9CZP1PrDrofUrE3quvjYtDazHjfG+sNe+FJUdM062/PjKEyYBgYYyfXdWJ0
	bFt7UcqU5jJSha2Hd+jRRGMzGLaf3AZXU3e3OnEfjVv7zPOd/JaNTJDgBE/sV9RC23qdPjRCWn3N9
	cdjg39JC8hnSc+uJ7wOEA19pQgtUkkqsXPdKnBPK00SJefg1jtyT/LGDLVRrE6O4bHyqrmzRPC7KB
	bDShUP1dwXmIOEvSNciFQdAp80N5hxbyDw//wcYLz/dPN4AqlzR3n5VVSpkdLEKjagkQZhOhJVmJR
	SDCEGBEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNLi-0000000HDox-0h0E;
	Sat, 26 Dec 2026 08:41:58 +0000
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNLe-0000000HDoY-3Ztq
	for linux-nvme@lists.infradead.org;
	Sat, 26 Dec 2026 08:41:56 +0000
Received: by mail-qv1-xf29.google.com with SMTP id 6a1803df08f44-926505c05cbso29678296d6.3
        for <linux-nvme@lists.infradead.org>; Sat, 26 Dec 2026 00:41:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798274513; cv=none;
        d=google.com; s=arc-20260327;
        b=alv/g4dfP8pYkmIvk2+DXwG6kXzLXjR4AYpDXUhkYVbYed9rBR6nN7HRFDqFsEP6hK
         BxEZV+JHmYK4I6cVIH0c5Yd9iqape0RIBLA+Ksy/BWPjtlAd+Cn6CGZPOoy1JWHVKhkk
         M4CsTxKWYkJFRvbHIu6sBqksB13/OfWEyBULs2n1ot4iVfx1kmtUcTXQNasSvoOoUuAq
         9Kc9hOBg9ABBWDQIRRzLvmeNgR7Nroo9FW8Crc4yNfl9+NVJlEUxU4UjcDc90rf1l+Kh
         gccknB/sUVCaoQb/cBw5ofqZdge9V/chyS8iW8G6oOREQjzFHmSPtuXsqG9OcKPNpH0v
         nPug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=slu4VoaHctnmtgbeFY9Xp1KkS0qs9ahR5JV+WbrZeNE=;
        fh=9rIbRPkBBLR3J+06HCKdM1IXqoFEQqchujGywUnsxzg=;
        b=Sbngoo9nUrWSsXo0+mqhWVwaogwfdYBagjafWG0wMhK+kKxO3OMocGbGviFa3g49Fw
         4EwnYTtKENXLBUaHdUP9S5kmKgoJ0uWcCZ0zo5OFi4pzfUt/HvmVvjSo4GkXPVlO/VGF
         U85m6jw6X7f35cdDUP8IGUZiXNKTk0nf5RKIsozlEoYyqKSwZmxxLPjWN5E2x4xCzlJ+
         98LmmXk0Vd5p9srh8+Nob0tSvf8UEUhNgYzcAUsoKYZp9Ly7+3cGfWei7xY+u/uv91pn
         nLPcMWKyAYhK78v9z1/rAFLxo4H6hOhEH4JvT/hpVQ5fTSCSipFz3iW0sF9MSTYqmPEe
         7y7g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274513; x=1798879313; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=slu4VoaHctnmtgbeFY9Xp1KkS0qs9ahR5JV+WbrZeNE=;
        b=AeHoaj93ms2ckHXkLgv0N2ZBDgMPZquheMzWOnkZzURPyTSU2+KLmgaz2PzHjBlq9J
         4jiP3lcxqkaq0rbpsh6rKpQgM28Pfo8oPt2HQ6BtwKbWWU5S9GMfZl9m0yBEErrqwjv4
         ay2hAwt0Ql/vxvaH7epS460x5eQlQc1I00RbE3Siqnn9jLwE6T4x001UYsAguaQ4KJS+
         RNYHX8ET6YJh8Hw5JWrIxH2/g5T1zgY5A6qKAO3zN2k1J0s09SqrHXGr1Spw2QFj3zPK
         r10fd68hYWfZrXCkPX/VAzHKlyeGCZNNrPkNaDr1wQpdZ5BSrk1PUkJA3J1tlrm+UJKo
         q2Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274513; x=1798879313;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=slu4VoaHctnmtgbeFY9Xp1KkS0qs9ahR5JV+WbrZeNE=;
        b=ualPz1C9VNfP7rurcMXGFvte1Ee3ZKnCg8FvCMV8po1leYCpTIw3hN47lZcjj18uJQ
         LweFEvd8sofm73llHwLJuoOAdGEw03uov0Jt7zTzLbAKXiLjzPAWDkP9hvmwOcJmgqMk
         tvKh32KnWqyiFO4EF6kZub/Zq2ZHh0ul0kP3jFtmJELxPxsVKHXN/hv3MNoE2jq4r7l5
         Kmraz2GwpPBNIBkGnYr1qnoOUZI5u11Bkg0BTbQi4RqTRcwQTUUpTSyjLo0HidzZ4vhm
         xAMYPiJRdMZvnm33gHFKqI/Wz1HLJ9DAwipJeRGRRyqelgGBNIVFD/Ruy/F1tJ0mHJAq
         LaZA==
X-Forwarded-Encrypted: i=1; AL+hErE190IUdrhDalVatJmIkGMMuCpl2CsMS5fbyYgEtcNLXNqQLec2KrVi3yTr6gnhxqJewUYh/yTU572s@lists.infradead.org
X-Gm-Message-State: AB4q+uGXFhP5ajrvfOVrz+eeLzNnqySN4D+YxfRZ7g9c7/fhbYJjAXsk
	K6uccKvB5Y6z49l3yU2ABX8un1LLTlxZ9DiF5CgMI5N0OJxA3igROWjDBgAmTTZkUv5q/3vORCd
	v4G1EUxN37cLopJ5szSIO1PL29BSlJJLUzsKns50=
X-Gm-Gg: AZFdTZcg5D629+z0f6+aDrhG0MMjk+RpZsT4w1O/+REGTvvX8k1qfA8lZWwDD/Fx96r
	aTbqOuXGP7MW9mbFMtaRlCC9w+ZxpZZRpriXzwKivCUKyNhd6SDpMeAfxZQph3x7CsPLomM42Zq
	ZSIGztC5QlMHPFMfFFSrkHAHCv5zJbY7sbJ3ELVGe7E00QVmjOlHm5Ol+rXUEvgmU0olczVWZbV
	U3YE5jG2zvcQ73S1ukkRG9U7f7qLA8iB9h36EqjF/xMN7Cxu8L5DCnAA48mGFF6TSYQBowb3t21
	jDo0OYn+bIGKbvuOninAwmdyF0SnFd0fTwVHuHu6JDW7EnpHOk8yd7AYXgo5HZIICc0vyn1HOBV
	ZXYheRAxAidI7+UkjCj4WT1/RoKdXM1Nu0AErA/rDfE6uzpp9WM4l3wC8V7YGHiXNr29R8G8F5x
	ttV17WBS9GH8KFHvGrjT9e9694SH7MP80wmwpvxzCbbMZmDhzdS/xgFuIDEmgNTRBlPO8PCNHkj
	0SR+dFEccBVXU6PTBwN2yY=
X-Received: by 2002:ad4:5c87:0:b0:926:613c:2728 with SMTP id
 6a1803df08f44-926613c275cmr89355196d6.18.1798274513489; Sat, 26 Dec 2026
 00:41:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226055119.18189-1-soumyadipsaha1990@gmail.com> <20261226082755.2120071-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261226082755.2120071-1-zhangjiayi1014@gmail.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Sat, 26 Dec 2026 14:11:32 +0530
X-Gm-Features: Aa3M54rY7ds4v_mh7EGZUZJsFRtt0yKtTKdXx_KkfHlENeewD-t0l-jh7fHCC10
Message-ID: <CAF+NdqFJr=DVsHyXp7SPVOw7NHOKFiy4Gy2gngyZ7mXvzBq3jw@mail.gmail.com>
Subject: Re: [PATCH] nvmet: fix hang when an AER runs during admin queue teardown
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>, 
	Keith Busch <kbusch@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, linux-nvme@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_004154_903141_717AE185 
X-CRM114-Status: GOOD (  15.66  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiayi,

Thank you for testing it so quickly, and for covering nvme-tcp as well,
which I had not tested.

Thanks,
Soumyadip

On Sat, 26 Dec 2026 at 13:58, Jiayi Zhang <zhangjiayi1014@gmail.com> wrote:
>
> Hi Soumyadip,
>
> Thanks for the quick fix. It works in my tests.
>
> The kernel was 7.4-rc6 with the NVMe code of nvme-7.5 (aa83af9da4f6) and
> my discovery NQN series, with KASAN and lockdep, in QEMU. Four threads
> connected to the discovery controller and deleted it again for 60 seconds.
>
> nvme-loop, with nvmet-wq limited as in your test and all CPUs busy:
>   without this patch: all 4 threads hung in both runs, after 12 and 13
>                       connects
>   with this patch:    no hang in 1903 connects in four runs
>
> nvme-tcp, without these limits:
>   without this patch: no hang in 779 connects
>   with this patch:    no hang in 835 connects
>
> There was no KASAN or lockdep report.
>
> Tested-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
>
> You already have a test script for this, so I did not attach mine.
>
> Thanks,
> Jiayi



-- 
Regards,
Soumyadip Saha

