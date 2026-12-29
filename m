Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2256606A31F
	for <linux-nvme@archiver.kernel.org>; Tue, 29 Dec 2026 19:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4nxVcMYF;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PV6gzrAS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s4rypVS2vpYicXbWnwTCswbH9RzzHip4tW0VIhLJFb0=; b=4nxVcMYFwwUdx/SLKY29FkQUUo
	bqedlN73tqJCMAY4Uw2a1aCKY++BRystn+dVLT8hMrzkn8SXMDpjxat5SV7Es3Jv8fLP3d6lc8We8
	or/dZFa8+pI+tmzYoT+o7QHyhe1sI3BaHZdatGL0lmPHrHI8kLdOBiQUTpwy5n1l6eP24nLsAawxu
	i6XMy+MpxZqn7qKgfnEsu+RJv1JQMV/K2oxWBJpD4q8bVloe+QZmJH5tveLDYTfEfHVjt+CN3TpqA
	a67CFzX6MxcDgsbztHFowaCs9cJdKPUyvFPusgWPfTBPyCqDalcCHqQYm0UHYVJX1h5E0FQN+869n
	HFf4z48Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicgJ-00000004SvM-1mgh;
	Tue, 29 Dec 2026 19:16:23 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicgH-00000004Sux-1E9b
	for linux-nvme@lists.infradead.org;
	Tue, 29 Dec 2026 19:16:22 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1a2761c69fbso12855346c88.0
        for <linux-nvme@lists.infradead.org>; Tue, 29 Dec 2026 11:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798571780; x=1799176580; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4rypVS2vpYicXbWnwTCswbH9RzzHip4tW0VIhLJFb0=;
        b=PV6gzrASNPWVVEol3q4MpmxYouGf9O2RavX/bXi2AhmuHaS/bY8tzmyzlruCPce5Jh
         u/llpIkHY+qfU66EOcoDUWIU3m4u9/ret4BiZBuCIccDA+9WD4kxlVMM9mjIlnPEPF/V
         wEyV71Dtt8AToBFAIaZUrVvgJ2vtd3gHcCF/1s1cDaB+b7tdbalzxK3+VAfKqKvOAnGh
         Dcz8FY8W/kh+hnJtn7KP2cCQ7H7mgXXFNOuqJzB0mWFeJyziwUV0uPPqws6JIqLkcTQ/
         6jxGTKEgg+H/X1uK5oXGS0JuoOhXwziOpr5kna023toyPnd5m4ml8MlQErBftL4LItVu
         RiFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571780; x=1799176580;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4rypVS2vpYicXbWnwTCswbH9RzzHip4tW0VIhLJFb0=;
        b=Wwukxyn874S5jA5+PXgWJ5kiYQPv/HUFkHlG5ERRZlsUEJnMfXu4300Lb8+KjOrQwN
         V5HYv62Wprvd4AU3DD7PDM+9wPwyMpje2P9eQCd0rrBQq6KLjTyPwt+/9G98wd/82jiy
         MpH2LDuNYERkXNkXMEUiIIukJtwCyeTmkZAlAncOhJ934H7I8DTWI+O4ygI3Ywz5vhYd
         dzf5JzKDtC1yIcEH4GcmljaAmRri8T29imHx0CS1emZvuvQyrJRT5VRcle+XkjVA7cFg
         5MIXu0bRJVyflcuMqIHGGskRs42Fb4q/dBKtgoe7IVTUUSSyvaXB+HBV52aPYJIDCo1f
         m4yA==
X-Forwarded-Encrypted: i=1; AL+hErE1/xgs40OfiYQooTgu3LnpKJCaIouzAy+aRS4xP4r2gjv39VMGO4uzkEEmmXByo4jVfuyCdBp0ArqQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGzKHq2GjHcks3SCHKADEJ1+4Q6w/GCs8yKMzDoTwD8Eap67BkV
	GYbzSro14bFdODnrdcRXDpU7S+gnRwGvYp7WnhrZ4RQ82S/kSDjecMCudRLCqmH03oK7kixfa0L
	882ZO
X-Gm-Gg: AZFdTZc+pTuYwd/U+0LZxq+n8d0MAzyMVDQ2hYl70AfpAUSuWSWzMYdvEY3aeGQkGAt
	cVWhWqyWjlsXOkF4mbIDvXWVsyOd6aigteJo76gBLLApvv/Fo+jyUk2GOH0mqV2Q0IfbX7LKswT
	4/AhomaUt+KrCFI1tt4+T6TfgaBKF//gjJ2JknnkMWdWyOf0izsGw3XA0VG6z0qavyTBQ7ff5sF
	cHnyKURotQ8YUSi+CD/2pnOy60msT/D6NyiLb4RLmWPWDHGxc1eUmLKktnprWpayNhscsXI8C35
	0zNfwcTSF4nMPV4UmFvVZOis0Yz7qYpZ/OReUNscJ0I44CvJkkINAMTlf2ncCpdKG9QUa+Gr/Gt
	+JczNFMcwMneNpCQ0bmGnsKRey7I11OGsQzF3tWJz2tUD/wfIyVUU7mdr0d8P0Q2AYv0wcTPD0a
	cYXmT3IRRN2OhyGOCaj56ujX8xVgB+UpYl4mtKU7BBto1QnjovUM9AA7+1iTeS6RngKFhZAeX/Y
	z8LBQ6x3cjEt6O2DnLGK5J/n5iUpDAKsH25uwMvwZf4r0NRr7Jir5BXkdjWqQaTzVP8pj1EQBOb
	4Eoi7Gh50A1YYNn2cIpzn/wqOPxcS9xaq9OuKeP/EpzusSMopV4U6u0EQh+W//fxN0SHKdo=
X-Received: by 2002:a05:7023:c9d6:10b0:1b5:3616:5961 with SMTP id a92af1059eb24-1c9b28bb813mr24186932c88.4.1798571779474;
        Tue, 29 Dec 2026 11:16:19 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm99722411c88.10.2026.12.29.11.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:16:19 -0800 (PST)
Date: Tue, 29 Dec 2026 11:16:18 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org,
	kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	nareshgottumukkala83@gmail.com, paul.ely@broadcom.com,
	hare@kernel.org, shuangpeng.kernel@gmail.com
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in
 nvme_fc_fcpio_done()
Message-ID: <20261229191618.GB1108563-mkhalfella@purestorage.com>
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-289205@kernel.org>
 <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_111621_329591_BD216EF0 
X-CRM114-Status: GOOD (  17.73  )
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 2026-12-29 16:58:55 +0530, Soumyadip Saha wrote:
> > Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
> > hold it across queue_work()?
> 
> It is correct as it is, but I agree that it is not nice: today only
> nvme_change_ctrl_state() takes this lock.
> 
> I used it because the state check and queue_work() must be atomic with
> the change to DELETING. Otherwise ioerr_work could be queued after
> nvme_fc_delete_ctrl() has cancelled it.
> 
> A flag in struct nvme_fc_ctrl would also work. The delete path would set
> it under the nvme-fc ctrl->lock before cancel_work_sync(), and
> nvme_fc_fcpio_done() would check it and queue the work under the same
> lock.

I think what is missing here is a clean way to drain the LLDD. nvme-fc
counts the ops it aborts using ctrl->iocnt, but nothing waits for the
ones that are already in nvme_fc_fcpio_done() when the teardown starts.
IMO, a cleaner solution is something like ib_drain_qp() for LLDDs, which
returns only after done() has returned for all outstanding ops. Then
ctrl->iocnt can be removed, and cancelling ioerr_work after the drain is
enough because nvme_fc_fcpio_done() can not queue it again.

That needs changes in all LLDDs, so it is not for this patch. I was
planning to look at this next after CCR work, feel free to work on it if
you agree with the idea.

