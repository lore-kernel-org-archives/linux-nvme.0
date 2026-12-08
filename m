Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C4A606A31D
	for <linux-nvme@archiver.kernel.org>; Tue,  8 Dec 2026 10:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QFyBdSj6;
	dkim=pass (2048-bit key) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=google header.b=ahv0pMC7;
	dkim=pass (2048-bit key, unprotected) header.d=lycorp.co.jp header.i=@lycorp.co.jp header.a=rsa-sha256 header.s=fpkey82084-1 header.b=a+6ENrL/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=; b=QFyBdSj6K93QWS
	flJMwhfrub/waSSkgQQSZoLjaK9GTCG2qewa8U7etbJ0eq41EPuzuOEqWrV+Gy+XNinFZUUFY4nx6
	BVzY7YmzzWX5BN2JOCx+vaBA6BXgVXTQkn6lM92WdtWfu7Kk997e/nAAJBNwLq6NIQaSa4wp44ub1
	AigLWztTGoHARIXDK2DHMBa+LcriBJn6dWy0eU08c39JDX2D7sl0x8p+9YDW98bEh5cwByoxJtb6B
	0x3Tw+yzViB4yyASiAp9w2Y1tzBjHUz861rQtcfGC8PkmZ2ooqUMoCWwNb2eu8ciBp1Ug7dJsLO86
	Wu8FVMtA0+XMM2oMO69A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas9L-00000008jBX-3eF6;
	Tue, 08 Dec 2026 10:10:19 +0000
Received: from cluster-m.mailcontrol.com ([116.50.58.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xas9C-00000008jA8-28cv
	for linux-nvme@lists.infradead.org;
	Tue, 08 Dec 2026 10:10:18 +0000
Received: (from mailcontrol@localhost)
	by rly10m.srv.mailcontrol.com (MailControl) with ESMTP id 6B8AA4Gr3742247
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 10:10:04 GMT
Received: from rly10m.srv.mailcontrol.com (localhost [127.0.0.1])
	by localhost (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8A9vZk3740632
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 10:10:04 +0000 (UTC)
Received: from localhost.localdomain (localhost.localdomain [127.0.0.1])
	by rly10m.srv.mailcontrol.com (MailControl) id 6B8A9vcS3740629
	for linux-nvme@lists.infradead.org; Tue, 8 Dec 2026 10:09:57 GMT
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by rly10m-eth0.srv.mailcontrol.com (envelope-sender kenta.akagi@lycorp.co.jp) (MIMEDefang) with ESMTP id 6B8A9sBE3740551
	(TLS bits=256 verify=OK)
	for linux-nvme@lists.infradead.org; Tue, 08 Dec 2026 10:09:56 +0000 (UTC)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f09a37f41dso42332935ad.3
        for <linux-nvme@lists.infradead.org>; Tue, 08 Dec 2026 02:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724594; cv=none;
        d=google.com; s=arc-20260327;
        b=FzidS62TIJpQOy8fdmC6BwEmMsPqflzV8d5iY1IREivr8YoWBGDksLLMtFdKI2QpxS
         P+cZnT9okf8tuEsYZL+qzPpJxYWrac7VPoKOr+UGe5VPa2xL+s8kiRBCyUK7Y4wgrUoa
         FiO5us7O/pU4LmsZXYunL0g5iG6AMEoDUkda412xJF8RmOY68DDFDsw1XHLhEBj8nhVG
         DOnDdel6fQEmiCa28YB62+9ZRISSbTMW/IU1cq+JrjcoV+tZkmYiktEIYH0W5OM376/M
         3LT0+AEILF91fbQScy1RpHN8zgBXnEqT3S0+ATtCwDj6UMzxX47jHEBAQ0JF6X5pS+Zk
         d2OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        fh=UHjJ9rF6HK8GqE80JXLZ08WKb3lB7NY+DSBDJmgsNhA=;
        b=G4NR2MBv5LA/VGMx2iRFdFuOu+AWaAXFhnuzHiRwqfFqf3ha7QNX4Tx5s7+KO7JSaH
         vnVKMyP0tPzSQQQUXFr0+xGdlRvWUb0oO6jzgtzw8IfDtsIVgQcdyKCFy5z9AJvQ6NoJ
         33CrzkIPPIVCjIPXTK7eFK6vfN87fjv8M9Km7+VagbPp0wk61fLdu96H6mukarTrqja4
         a7ufY8suW//9MI+EsH8FNd2p5Jfg0bk6fthRmoql1ZBzIQnlADWsXhp5NhClN4f7PFJb
         5ERsDlOC43dgYYmgXxn28b/IOutZu29RI8dOhYcQDtbutmHSENYJGX2tDwFTuk+WbO/w
         TMWw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lycorp.co.jp; s=google; t=1796724594; x=1797329394; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        b=ahv0pMC70O5EtElgYn6C2fRjvNq76dL7Td9zGQ+qf1848i5nmmTYGKjUBzDe63Wcxs
         Gc7YwsxcorlCV/4zf5G5fEIuCBOEJz/qVs8rZX20cPnkTlqRhsyuue2vQSobpxeNS8Id
         eWvU7aZoT+PPOQx3rwcljGfBUPdqpyNd5D4e+l+8tKHfKwjeDSWft1XR8bp5W8dL35LO
         u+9xM6Cj9Fh265oiVK1Hxh6kmayloic+9FnP4ieCLGkXzLkoDEEq16MogNlTcVx/Yzpq
         s3F0bhI3X48HDMW+BPg6mD+b97RLmJEwnL01UqvhF9nWxzr0MRmGOTrumYpXDwf0Hix7
         TUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724594; x=1797329394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=;
        b=fo2kbmGDMJILwLLw71J3jOWdJUxB7FrSVxIa2V0Jew5GAyJgXDRPDz5zfVEwCvQahL
         08qaMda/8f6Q5tEJ0Gc5TvhTXlV/BX+ba/U9aMOCDHy3vZLnyB6BpPFSyBIxbN6bdGwr
         c8o52Ca9abYqzSZTsGyfSXQ+NILch5UO73N/BiYp3wDmRQTHQSn8HnsDLw+fH3433fLw
         f11O2zFDM8pgCX/2tNmXYI1ZmgR93CupRTdth/9s2NuF4lAanXD8Vy607rigUpx+3arY
         1Z2QxnnUHL9qOT+LpUfbXGHRy2swr73TjiNVfNNzuSMXf7kHlHmbEpnwGMNRh5hgGZAi
         NCbA==
X-Forwarded-Encrypted: i=1; AL+hErEPEw97uF8Fe/gV5FR3Dp+JfA/vxiA/PKgozU6zOPWZWtYh5O7ncI0rnKTW+i+d0NIiE3jtl5ZbgwLN@lists.infradead.org
X-Gm-Message-State: AB4q+uG3z6rrlaSJkbOzhtsBLaDCny1v5vAkYNA/ZzmcYyz9ABA8G1mD
	7BWEa+Ga/T7Y9d9NYgJZpvVlCbm4HXK3jnixKqSEQYywysZSqZAwpTrh3JZiH7elA+hGSug8HpM
	xcTx+/gc0krBSiy3nIIVUFDhgQTrmTz9qXX3BqfAvaBK1AQ7JQQisX/xtoyRcXnfnICK7F9j1xI
	4xnV4+cxir1q6+T9v7GuQoIz0JJTAXu88fMjOk67C0MxEeYpL891CYLCQytq6pe7U7/LYFWzQEt
	nvhesUB
X-Gm-Gg: AZFdTZd/E+r5/UfIAfFKEjaQmFd+IPkX49L8t0z69kFd0toroprNru5Vp8HEPBGKbHL
	0q9SYUUg2px1yEB1uhUYpZ6WPPrRwPceu+Hg2kxjW8SJFc8SS8qSdEqWY+YdFPqEyqZ2/hnyiKp
	V84LeeMwWdaSC/H6yfvWxRCPcWRLPtscdeGrg4cONn1nlS9St5LVDhM+xSm0c=
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id d9443c01a7336-2f1ba131cafmr145342875ad.19.1796724593866;
        Tue, 08 Dec 2026 02:09:53 -0800 (PST)
X-Received: by 2002:a17:903:32d0:b0:2ed:379:1596 with SMTP id
 d9443c01a7336-2f1ba131cafmr145342675ad.19.1796724593581; Tue, 08 Dec 2026
 02:09:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207102116.70518-1-kenta.akagi@linecorp.com>
 <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de>
In-Reply-To: <20261208091643.GC1483@lst.de>
From: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Date: Tue, 8 Dec 2026 19:09:42 +0900
X-Gm-Features: Aa3M54o0AcbSVnRGOLh0yI7ZCjBWCqgnbhtnIXvgxtYpx8AecNongYIbsAoGO_s
Message-ID: <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
To: Christoph Hellwig <hch@lst.de>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
        Ibrahim Hashimov <security@auditcode.ai>,
        Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
        mlombard@arkamax.eu, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MailControlDKIMCheck: cGFzcyBseWNvcnAuY28uanAgW3Bhc3Nd
X-Forcepoint-DLP-Email: DLP-Accept
X-MailControl-OutInfo: MTc5NjcyNDYwNDpGUEtleTEucHJpdjpQJLKGGFNucrZqI4wIm3CCaRZhGsAMMGXkq8D20PWTKjnVwxFK2+KCb/8TVl1znGzNUtL38yXFRAFsFaourv552iwlYc4jvqKzflxR7VKquDW/7Acg9wAQoZtHooIgjtfFoPy+8xZMIdhaT1J+rFDNCsW1zPN8JyxGN32h9Etw2+6PwuPGV8bTMgA/FudsGlbCQrnwGo58LwZ6VCYSBlqd+yjlpm0K14fk+m8KsnmZYbXgvbrNOuK4XSM25bw73fc5QPTpIioaYR/6HbRxe2y1/pJ73aRjJpK5vG8wUaPVv84Ng63Id3eoOGX48ySsX9vhs0aj5IWbp16KsTVTmIEm
X-Scanned-By: MailControl 20261030100711 (www.mailcontrol.com) on 209.85.214.200
X-Mailcontrol-Refers-To: 6B8A9vZk3740632
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lycorp.co.jp; h=mime-version:references:in-reply-to:from:date:message-id:subject:to:cc:content-type:content-transfer-encoding; s=fpkey82084-1; bh=AlN1Pp0Ba7phPXO7cfdgG/fUnRYzBg69xMsuTdyOmbE=; b=a+6ENrL/h8KQ1hS0jIKKXpnEKfBPOg4y/ka1PL1FEleyT3ecA+lPg6nza/1HrvseQQRyKSf56q4Ijv0U5lK/SeW3IWoQWjkXPWZhdFCbsgEzYoDvd8Lbvv23MbzqvgvS8cwMU75DOP0mK1KX3loJfDr5ubUBbCGjYghYOI0Szquy9KYObZd3iL5Wm5xmkC+D0PSbJNWQCBwQ+B1pu5ImhS1a+foOKbBp/+zz/1PlfftEP3N98BobVHiXElq2TmHliSr6IMivFrg43M5OmXGR/EJcZZWg7P4JSdKgrtofhCPz1BEqUNAtLuhp3yF6hLFxaYFjePWRNtYVOwFZmzSzAQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021011_293281_76E95463 
X-CRM114-Status: GOOD (  13.32  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=E5=B9=B412=E6=9C=888=E6=97=A5(=E7=81=AB) 18:16 Christoph Hellwig <hch@=
lst.de>:
...
> Can we please calculate the NVMET_TCP_MAX_MDTS based off
> NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> the same value based on your commit message?
>

Got it, so you mean something like this:
+static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
+{
+ int page_shift =3D NVME_CAP_MPSMIN(ctrl->cap) + 12;
+ return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
+}

Or would something like this be preferable?
+#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
12)  /* 4 MiB with CAP.MPSMIN =3D=3D 0 */

I'll also add a comment.

thanks,
akagi

