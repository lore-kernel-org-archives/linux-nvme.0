Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416B5606A31A
	for <linux-nvme@archiver.kernel.org>; Tue, 22 Dec 2026 09:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oki+Ku1M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RNullm0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jaKEGygkDGH4+YV0ZWUtqYAgctvsqipm51CxtY+WgO0=; b=oki+Ku1MJfkIsv
	yBnX998o/D1UR57etwJXlZPhs9vMaL6QsTbxRc0ZmmlAz066FNzY897Tn1mTHLeRjHkboBRC80tm5
	vUdTyyG0t0ATPxu1AX5Kq5EcwIbKrctC7ZjknXQAiR+Y4rhIyhuCMxG6ic5JGJBpOvSy5KvNINx4l
	A42fIpW/OwMtJDyF22EdI1tx1+4xJw+wPbaMGdhC7l7cSmlgmHPr/6ZfLqhGy8pxwdKjr03CVeQrn
	lYpg1/IipP+8zHG3U0EG10UeT5ZvueK912qCWOp7L8zgNqiKyWRyZRABxfAtmt7RMdNhMSnwYvtTS
	oCRdGVvt48aqFL6MBwVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvpB-0000000ABbL-1vOj;
	Tue, 22 Dec 2026 09:06:25 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvp7-0000000ABaz-2XL3
	for linux-nvme@lists.infradead.org;
	Tue, 22 Dec 2026 09:06:22 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33fb4680717so1463070eec.1
        for <linux-nvme@lists.infradead.org>; Tue, 22 Dec 2026 01:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930381; x=1798535181; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jaKEGygkDGH4+YV0ZWUtqYAgctvsqipm51CxtY+WgO0=;
        b=RNullm0x7Tw5tY98/m6eSqXbD0dmqs5b1Sw5Ap+KZe97cohlAlyQjX24EBL60HOjaS
         b9WeQ+xOg+eXvSHF8JXVK1EnpCgy5nZdTY9K4I2QqP8KxICKJBLscLnzAiqVKIdcv7Mk
         hyhsOCXmMes7NJ37ooC7thyQq3SzbWQrIq6YxGmHsX/4On3FiOlJ1hziOhQiotaIe7cX
         xernym9HZjLww/mg9/90Z5BQV2ruvn61++qGI6qRYd5U39v+FZrIaq28EhK7U78m1SoL
         prapC4uogqj+ScIhwihpIKc7uAGxOTIdzsjU7J+auLaiC0dmmGxLfu/QlaW6h9HWjsp5
         G/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930381; x=1798535181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jaKEGygkDGH4+YV0ZWUtqYAgctvsqipm51CxtY+WgO0=;
        b=xfd4EMeN995fxTslclXPN4lSZ/AkoZoD6ZUn9GWULO86iJVPvgBWf5J7ADsBNovseb
         5TsEJgQK5N2S8Gtv70uEKXF48DUvlv3nTfGtyfJKlTaRQ3RHT2bhmBTvhuMJ9Ud058Et
         INwgBtLSdOQkAcpyP9M9U66M/joCCB18D+MV4uneXpXkVyPnIN/6OlLecjDnmC7Wo2+0
         xgWAbUJaKGIE+E7MbRCSleFzj9tLzWRpNojFMNjQxoml+87CBSZ6+CC12QlaucYaIOkO
         Hsf/t8DN/HsAiHcdTsEeNeBFyPbuzWT0cN7CwUySXIGSdo0AKvPaAObtCRhReleGV/1z
         Sgvg==
X-Forwarded-Encrypted: i=1; AL+hErEtJwwGfd80TNStq1+0Azb9TWdCj4L0zyYajvplTQss8iWerlIa1ySJ+kJpYnj4BRGvftWBPUKb/60X@lists.infradead.org
X-Gm-Message-State: AB4q+uHm0x0VHczLcOLorr3HadMHePC9PhmwpJy0hh65iNZIf5HVx3Fg
	HLVwFGyHftM33FftY7bRUp5NX60R/QhHbk3/666PnkfoQLaiJq1WMOsK
X-Gm-Gg: AZFdTZeZa4uQQ/09WXnw8d+pQph//34i+FEVEsuf6bCP8n9yfDTwHkGVlm1US1TOQR5
	dMBjzmIna/52QmENwfyKDQZo7P6IO0c1FVFGwW6L8ZMoqTOHlmwcL2VbZgpocA+x9TZdoUPVhBy
	k524zLiYeCUhm5n2Sgd8NSmY9NhqVBvaP/rsn9iMrNkCh7Tm8uA3ppM2EewwZ+K1xtQ8Xi3JDDj
	UcrPi7kslkPG+x4gqewyJbXvmWp77GzUcXDibk/CvoxRSp3Yl06CFwsXECwwM3nHPHvU/YnFPUX
	jou+dEUGna5QtC4om4UmIZuWJX8X5GXZ6Duu61qzwg89R1HRwr32s2n2NVWWBRlI+cPqYuMotzT
	ssuanX2cy3HeMBljQY48dNJiYB4ixL19V8fqgNLpCYQTz0rwYbtggOprP7Ih2pcVR0y0l6vWwWD
	RgfKaFZ2zABqtKe8XcLip35m/4Vs+9ex8vr/2sdNjibl+Y3wnwxnyfPYGiLvQEpuj2Hn6PMh3Yf
	lAnTTEok513kIIstJULC6EVOVbBeHBRef0RbDVmCWvuD7ilSQYufPQ3KAhsk6l12+pyCR2ke4tC
	EOPowzZ4L+qUejGkSwZrtbKKWTeaZTtxAjYm8HdZvn4naZb2qCWVbIWV63tykVchIlGTc5beCN7
	9hv6703yV+JookrhhqS5CqmisoN42eupym1MtMiCPNFA/l6yqzb6e
X-Received: by 2002:a05:7300:d70b:b0:38a:9f0f:35df with SMTP id 5a478bee46e88-38b27aebe58mr2052242eec.28.1797930380684;
        Tue, 22 Dec 2026 01:06:20 -0800 (PST)
Received: from greatness.localdomain ([117.205.38.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm31335751eec.16.2026.12.22.01.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:06:20 -0800 (PST)
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
To: zwwe1f@gmail.com
Cc: hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	shinichiro.kawasaki@wdc.com,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>
Subject: Re: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Date: Tue, 22 Dec 2026 09:06:01 +0000
Message-ID: <20261222090601.197534-1-soumyadipsaha1990@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
References: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_010621_646394_DF4828DC 
X-CRM114-Status: UNSURE (   8.66  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-20 16:53 UTC, Chung-Wei Lan wrote:
> Back a namespace with a file on overlayfs and check that the host shows
> it, with the size of the file and a logical block size of st_blksize,
> capped at 4k.

Tested on x86_64 in a virtme-ng guest with NVMET_TRTYPES="loop tcp", on
nvme-7.5 (aa83af9da4f6) without and with "nvmet: use vfs_getattr_nosec()
for the size and block size of file-ns" (v3).

Without the fix, both transports fail as described:

  +the host hides the namespace
  +logical block size 512, expected 4096
  +size 0, expected 1073741824

With the fix, both pass: 5/5 runs each, and also with
nvme_core.multipath=N.

Tested-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>

