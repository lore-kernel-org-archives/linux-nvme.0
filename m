Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19871606A331
	for <linux-nvme@archiver.kernel.org>; Thu, 17 Dec 2026 16:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Z1haK6v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAUrM4Jr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=; b=0Z1haK6vPaAcCf3pDt+3doR7kM
	emhyi5GajY69cdKMBnwbp313UgeIDqhY2rp6Q9SZ4MK3jsw0aEVQ05txGnJV4zi64fch8+XhV3az7
	PgAp8UuuoO5GlrGBLVjEit+udh+AUvGS12A2enKcPVR+/KE6/lc5X3IBZBqihuPQgDgUFE6bAUYzg
	2zN0fpx3CdB7PGoNtdrCoDCSiyVi7B2nTxeDIMLWSFVIow9pkcT6hZQjAitHuB4xvgyMOViY66QXk
	0jYdVNlG1QFGk8ogkgqY3ZS5GBzTucC8nkSlUGn5csOEtdGSsP1EGj0I0/YaXvY8vqQLI8nJbaqJ7
	PaOLv67g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDv1-0000000HGtR-1ZVK;
	Thu, 17 Dec 2026 16:01:23 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8Me-0000000GN62-2NPj
	for linux-nvme@lists.infradead.org;
	Thu, 17 Dec 2026 10:05:46 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso262851f8f.1
        for <linux-nvme@lists.infradead.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=rAUrM4Jr655+HU2/8rwZIj9QE8VdPmJ7yfPG33Kh0JXCOPtoXOS8llzTowitJuvzMN
         DjkUVJ69hsdlaE3sj+46kATmPv4jhGKHY8ncDVO2WDi5pjqJcCMtpygg8f7MQX3pGR2o
         Bf2AJgfW6yutyNSEtB6a6WpKyN+7uLdEKAa52GzzCVnS870kqZXwiWVhyK9yaaOYeQoB
         FWFLLX7Ot+82muPXO1nPGejiTbdZTd8BIwEc+u7+7Ulpa3hrHmdot6Ie9ydchYi2rbpH
         FcgplwgQzrNh+3nb3dr48rcQHykyROW3fb49hKlm31pCQvgwNPlgI/qTPRFyuuIh6onP
         hZ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=iSK/TeHLrAh4FVJ41+2hbwPNjl35GCPliH0rzUJxLIwSOoiee+TQBKjHEZCQDJ0TYb
         V1Auqqb7puTbUIngIVhfGycpuXBNzw1ObSNFVyCxDg+UqW14nCQxtqkANnimpXftHMJe
         9y4CrnQUpibQdGO9JVZ2F/EZKgbYvs9J1JGWfiOsm5dD3KJG7UprK1aXCnslzFfXerSQ
         78//gScgEWaCp2Ol16kK4m8ylQjj7yD80saBK5QachKwwjeirexXK9kkyX4mfE7Ia6U3
         1uPMOBbBz/GjRAfDaa3DYEjDSbA38LBkOPDI/OvAqT7Ax+HeoDDH3ySklg7qGkj1Tdb1
         097g==
X-Forwarded-Encrypted: i=1; AL+hErFF+h+nMN9Hq1PO9hDJ2KR+t02b0gZXks/F/Hg2oClPg5y1/2z1bE1QzTwnoH6d6bYMH4QPW/OLwebH@lists.infradead.org
X-Gm-Message-State: AB4q+uEY2DAB1mWwbpsgUGhENDaTP06MJZi1HBevoBU7Mu529MTDqcLi
	jWU/qpY5OJf7Rluh9mNCBvl0m2cTPZjdpbLFOH7LgcNF8Xujb/8PYAcf
X-Gm-Gg: AZFdTZczomu0sEgP3hUqEkFb+ZQA/ToXIbwYlzVBgDMVnGtbhkhpIXLIBv5vHmqouxn
	gqVQNBIAByg+91v1ahuj9w/rxBIBFu5I6GFHxXdGXGLWu/+30P7lJPj4hOujIbOEuWfLMQnfAFD
	Qkcd6MMIiiazHlvPsj4JuZ2Czh5anJpyX8jPXooi+87IBY02qs9CEn0YseqJK24grs/X9Wcm5Go
	UR57ydBf06VTp8LeZXB9mo+D9XFnMmaL7F6rI70r3D5mNPgQRT+j/g4V/Q43UGBUK0c7gs2zSAb
	Bzi+uAvz6MPeWgupZ23PiGIq9StAnKURRH3xE5UtYQXGO9Sild9qiU203dvPlbapK4siymXJDwv
	CStigEQI0eMU8LUIYvnnwEkO4a31mMG1MZ9qf4xUrTivYL1BHoQXKfRbc03PUVz03KEcz2mOuC6
	IghHN3TRZ3wOEU3yJyqV1U6PVigwKsd1hZvAuLu5eqjWeq12MaCUSgW5bezsJVwpWx6FhdT3MYG
	iy1g/6vpvRk2NaCb8WzWvDYz4cgCG4lTZNBQd0YXN/ty8c/sdpwrqXTpC/Gxlr+hnkKtuc8qK5k
	iPBuBl+z880D+SVXyDc7nIdUtS6f5m6/Y5GQG8zJSNCWXySUqYG1NFdff+yc3BYDwflEEiR8/i3
	VPpUYxj0PBu2jzfZMbjsB9rX1bJRYBuSdRaJC7PRX2itQGdqaFV04OiRu8CAqhbJMMXbriFo6L4
	6cYg4p7Eeh3Gba4A==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020536_605006_4EA8D8F8 
X-CRM114-Status: GOOD (  14.74  )
X-Spam-Score: -1.9 (-)
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:01:19 -0800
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter



