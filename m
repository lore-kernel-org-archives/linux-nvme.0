Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B52606A334
	for <linux-nvme@archiver.kernel.org>; Mon,  7 Dec 2026 15:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sD7FO2PO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eh6Y33l3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pIj0XAFKh8gQqZW0c2SUQXeDUV+zzhf+by/ZL2AT3CY=; b=sD7FO2POwBwNhq+XzKbBLIAF09
	ogbg8L72eIN1KMjR3pSOd1r0QYqiYPDh3Zud1zNSvmRgjeWRhREJNud0ykzf+ZMATyrnkcTVBMXUV
	hGxY7YX/gdPqSYhY6VenfsFojCVqUDAUDtu0Ao8vnmF3zz95BLYPG+kI9OhWcnPRO/vGTjy++sTVo
	emsNkGn80nNy/Nh014njLcF/FAyNe/eStw1pCdkK2cWykq/r1r/IiCoIolvvY4H16m3Bn5QwF4pzK
	iYjNAQ6aaJdJ74mVXIGmQD2FaUQDKooY/oj4D1EVfU4R7isD63hNuC0y8wsvzo9AsW+aqwm94N9s+
	78PWO5tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab6T-00000006K7V-07qE;
	Mon, 07 Dec 2026 15:58:13 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab6Q-00000006K7C-3kYl
	for linux-nvme@lists.infradead.org;
	Mon, 07 Dec 2026 15:58:12 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso4354362a12.1
        for <linux-nvme@lists.infradead.org>; Mon, 07 Dec 2026 07:58:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796659089; cv=none;
        d=google.com; s=arc-20260327;
        b=jm4eR69uf2LAZm35f9ZyHtIvXKCLG7RaUklWA26ZjcKcNPPyPTG3vfDXXw1th1RQJB
         qo/6PEwZeorxpfrWWivKyx1/tsV95Glk1rtHg8OjydZ4cZ8LPA0YY3uvU4y77R4RzHPs
         QpeO63ILNw1zi1SyhNuJ1tkkH5hqiRDEn/0jEaXpkbcmglJM9H8eU1Ff/bA8zgg45T36
         hCaIF3boMkhKDZHHnKeS85lcDLNsoEY53g5hG9IY6xV2kIY7LH3J2S4QI0aYqCjQ4AEp
         Xr7KXliNvEfuxt9ufJCogAB08TPCAvMMD6yerDKl0Wq3gwbd2kKXvwAVcgaBbGfIOtFG
         tctg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pIj0XAFKh8gQqZW0c2SUQXeDUV+zzhf+by/ZL2AT3CY=;
        fh=6NZKIqgHsGCHCrjbDzbb+RIAQVs564LJJ3J3dmgm4Ug=;
        b=mAXINTTsVN0VaVH/g9Ux93KUYgiZOl094CiS0bEz96wR2wurI97SAHu/E2EKX1PpGI
         XbRABIUoK/fTKNbqWG3pSvigK1TSX49CBJuJNPduLCn8oCoB264dJbej12e4fY+ENYBJ
         KPsjABk1kQdJGvNerEWX36wBcpIhw72OCRoVuB2szBA7x8aWVrxqqk5LrW/1pFwY2mbh
         m73UpPFikGT3r5UW5ib2vKB3o0WLKjLpum2xkIkzNsj29URXqyIrIFufrOoYQuIDPIxX
         nMNpkIVVEnjvWKcUAgcYXIA0iRJQ/nz9EZLSuSrtTqBsQVYdTamh9XK+UJBDhSUI6D60
         A4wg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659089; x=1797263889; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIj0XAFKh8gQqZW0c2SUQXeDUV+zzhf+by/ZL2AT3CY=;
        b=eh6Y33l3NwGfcuoPd+SiAaTQnmzyA34ubbxuyuneLz4M8w0V3AkxgU30Y7D3KSo3xD
         w/+vl+VTmoVcqczPIoFUYH6QWBhLBcwrnwqUffMBlWVSVilofxrpZ6VPADfT4jzdXmva
         53oBHOiXwhjUE10dLMh9Np+hfHPmvFGfCsRGKgNq51bJPWNXvcLwIjbpMMSg2gcSDJTW
         lQn57pmvpOMnOAMfIMxJ00IiwgeDoF233EJlo11ku8UQxIWlIkN0eHuwhhvt6WJsrEDS
         xN4wos2q+6/Uav8hmBQENBYi66CtEkAUV052nIiiNUQhABDgnQ3oUr2BELUUl5Nme5ff
         KghQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659089; x=1797263889;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pIj0XAFKh8gQqZW0c2SUQXeDUV+zzhf+by/ZL2AT3CY=;
        b=i2LinBViLHT4kmJ0hPh3M0MHOwZsVJSOy5YoCo246/ah0Tmew3Pryge3u1zEnn4oYI
         P+Wk8Xu9OXTbCiTjJZeb/iAdbj/n2YMyEAO8owIYFpA2vUgl7tMXGRaYdrjdHWP2b4Pu
         75m7Lowk+/T5Z6NTKpE5AX2Z+7wbfFJZGdoduaiJX9NBGgSEwy5JEeJNG04zOIKoy6Ao
         Dtd1RfjInRfF4RajgtsbteWSxR7r6FYMyhm4nO3ouAh4XVDYlPWWEwVGtpj0WSq5c3bQ
         4euxX/kwopDK/dkwHUGxOy8reFRUt6rVtcevPGMINIHCvnOdL5dRdebXswXmXMISOswC
         xY8A==
X-Gm-Message-State: AB4q+uF7eYSR95BERP2r6U/h9hL7N5fQOwufgzWI/CbKntNfZV0cn8Lb
	R2hjIseBDqMBR6U+xCF1Et21FS/pmNZ5I82CUdMFQj88o2z9Tl9fl+Lw5zqBhwzB6NyeKiGCma9
	nZPc463a8Uljh8eMge+k5UD+TLCTz2g==
X-Gm-Gg: AZFdTZfCpycLTxCU2zjV4S5B9500AyyZ25OP4hsJdbPLD+tKn3l4Zwc3xAom4eM2ag7
	XjPBzlNHcpiBCwAnrU3fwH3MAD8YgVRddURN3iYbPuTV/kTRiQmXPw03gG/cg5lRgOgNrfhXXPv
	LVPgtmfxauC14asuQOAsZA42e0Q6mWw/Yb93zRH4AfuZ4IzNxgJi6glN47N6cfot1Xba7VEO0Oi
	Rmg4c07vhi8DsD8o2M5BR3L6NevYQOteVfPcDnTgRr4TFn58bIXKtdKNL4vUdkovRf4Ej7fi3k4
	cpis790c5JinRp1VSxFA+Gye6YfkBXOXXRo2j9H5SzE2nOwQ0tY6/QDA+E6EjXRW4y0zHcBX5rB
	/aGFXvRl1mHeMD2cK/t0UCyBdeDFXaKR42hlPgJyoVMaQqb6rA7UdSt9mzI8by3o1cuZxv27Xve
	GIK0M5ovGjFoWUwG95kxqvLHaShFTCf1fQ/Q3kKzWzG6ee
X-Received: by 2002:a05:6402:3719:b0:6bc:a422:faaf with SMTP id
 4fb4d7f45d1cf-6bcc192c135mr5869797a12.16.1796659088401; Mon, 07 Dec 2026
 07:58:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261030120300.4161174-1-anuj1072538@gmail.com>
In-Reply-To: <20261030120300.4161174-1-anuj1072538@gmail.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Mon, 7 Dec 2026 21:27:29 +0530
X-Gm-Features: Aa3M54pOjG_3PkQbX0KYSU9bBNX2mCITeX2RkN0gG-skQd9exsacngIH1FTAEHk
Message-ID: <CACzX3Av2Ac6hEi1hHM-6x0yWNN8qpf18gJRJk6MBqY0njWrR+Q@mail.gmail.com>
Subject: Re: [PATCH] nvme: return -EOPNOTSUPP for unsupported dma-buf I/O
To: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, asml.silence@gmail.com
Cc: linux-nvme@lists.infradead.org, anuj20.g@samsung.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_075810_935811_0D66D047 
X-CRM114-Status: UNSURE (   5.91  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keith,
Gentle ping on this patch. It has been reviewed by Christoph. Could you
please pick it up?
--
Anuj

