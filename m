Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D2A606A31A
	for <linux-nvme@archiver.kernel.org>; Fri, 25 Dec 2026 03:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yKvkK24G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVc/Fy6T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=exKeZXRHm4yUA+NmfqHkiuglItJrztL3XMmXHZAj2Gw=; b=yKvkK24GwdihDD8U+95EzLVqu/
	yj5rwh1auDG4ML67g56Ky304Hhky5+BtRzwssytjkGDs4fO/KdGP7o3WfSSCqZMeg+Oc5/ENbu5jU
	GJ+92A/m7iRG/bJqVPZ3zfPt7/TVK0EFforNhY8dAElZuZUwtPczxShXtBRskg47QoFEDqf0e/h0M
	iSl8pGBSnXT1xYClOxY3qo8oOk4IWbPPh5XrGxQ46S02X15JMbMW06hOvQU65MRTzQAxfPBepatZB
	KXzKll4HQFccigAal1U+l8VnN7oLmbTeJhY+N7N9NDmIEf7mPEYh+kSuxXxWtpxFAsmZfqlXl6Moa
	pXcubuag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgw0i-0000000Fx0I-1o5x;
	Fri, 25 Dec 2026 03:30:28 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgw0b-0000000Fwzo-2dGY
	for linux-nvme@lists.infradead.org;
	Fri, 25 Dec 2026 03:30:23 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-953d77ea9dcso385958985a.1
        for <linux-nvme@lists.infradead.org>; Thu, 24 Dec 2026 19:30:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798169420; cv=none;
        d=google.com; s=arc-20260327;
        b=KK5JNeS9UVnfpVkgniKYLiPhSTfIm3nDGgFpGi8/qxQZV9QKEKsMwLrUeqmjCHc9PF
         ZlrI9KE9/MSD3yY7SZ36U/SKZSMO1w7sqISvYVDcE7pdKy0k6S58tlY3Srk2dzbUwkXP
         34+zufQAVevoe81b+cmuoXbeUHNp1iB7Gy9fT8WOHXi5SGbFAjTaTvXV2IhhCYY+9nrE
         pRUTzNtohCTPLwgysKWpHTiMu0fSixHHAd5yokzmjfTsL/mkLyJdPX4dmjg1kiJ0oLgi
         NqSd1x7K8+bDxvceyCSlZD/UNillkA0FksL4lTQ4xwgMAi/DyFKk3w0f3K1u2XpNAXR6
         pb8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=exKeZXRHm4yUA+NmfqHkiuglItJrztL3XMmXHZAj2Gw=;
        fh=OeQB79GM+tQPtrCH3IW/34tY/zUJOV7wZeNLJ6NlJII=;
        b=OSGyZslY/sff9gWxubv/Yy44cSbHKdhBiK/c9+medQPG7ayuOhwBJFcmidQ+gIlS+E
         AJIDYJ/WqPdFMmsi9njfqxGU5fAi9mqhp+TyfJGbw7K45VV3UawZb0gx7mJHnHTpVhRD
         QNE63YWKwCTa/Ee4WAz70HvQQ1d5zQ0Lk20ry3aJ5CUYl/I0uoamvm8e6vWgYTSWspOW
         44NC50698xKBY1JIW75QUD3R6VbMRcgfUYQphI0WyViNuvNsjqPdcfmwsP90l46b8i3O
         uLxj9Y6iLxtGCw6IwgkAyJWQm8gYb1SR0G8CEVFTcKw/thadR/ccFdNo+XONRBv0UG4J
         GfPg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798169420; x=1798774220; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exKeZXRHm4yUA+NmfqHkiuglItJrztL3XMmXHZAj2Gw=;
        b=AVc/Fy6Te6RPPbPK3/pMIKoXvndOdxW8SbAw3/U6A2hELF4ZRxCmnnQK44LFFhPkXP
         PdTUV8aoub0h9nRfHnyRK+an9CiZ0Oj80mWt6d+BJWLGAR5QG7Aoe8v0iW/mM3dh8VKg
         UtNIPOtm3OhRUEyUIYL3KPQ8RrTXK6z41Ya3dHQH8Ib2UKDaPFYXsSPwuRolDUSa8bP6
         sMsALEMMXTE31cg+AcLFHZW55LXiMJl/9nMZAR3eaD6vBxCIlAsQ0p35cMV/orDXWE5S
         R2at+mGZa7q06+POkdP1rI2LGQjBwGBOPsCqUug6TIwzcvhP6Pk0GRgaZRWG35Jq6/xi
         nAHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798169420; x=1798774220;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exKeZXRHm4yUA+NmfqHkiuglItJrztL3XMmXHZAj2Gw=;
        b=TQcWfFiU36HSu3VM/gbX4VNOl+K6keo9uGYcl9/LIigbte0C5OP5L4JMSJeqW2mReE
         TXfM7So0EECxhnXKy+bdd89yBOIOz/WqUzUtYzU/iU7qJaJwMP+x4HfwQO5WGJ/tfXt7
         Hmfwv2+VMScEuXbxlwI5RTgJKnwmYqmj277vrVLCsIPflSwsLh8RYjzeC+XLQwbIP/Rf
         Vrd5VtTLZK5Z7xF9TIDZNW7g2RA1UolkT1T39YHzHUflOmOYNUejmybIULD/7m0+7rA7
         j1WOqcz39cfMEBqWF2MG2hblAJJsjMR1J69QfSjnjURVGxYIZr58k2tR8obDEqRdYCwI
         tE6Q==
X-Forwarded-Encrypted: i=1; AL+hErGxsqnIgRU4MHVHJxnwPN3nSfpaWJ92c+OzoN7j1fcgHVuO4n4hkNLr3l2BV0uF5U5kWmWUdAI/gTta@lists.infradead.org
X-Gm-Message-State: AB4q+uE4o/3twBuwBgeEkDGn09H0ANr//QrPLtuwiuwxkQjQE/UelCCI
	bMlbV6RjGfOvlK/Kzyc40Ga8eDQB2+VT4mr0ffzyege1Ewv9iVq72WOCi6eucLxMTusrhcd8t5E
	w4kLenn+vIxuSghxF9Q96uYbBFTBEZVA=
X-Gm-Gg: AZFdTZfEwE0/06YuTLbtBpl5webYtW8JrXWgg9LG8F5KULXhR54m7Hw9lBBdgn/gA6z
	YOVUdDVhKCY8+GKfn0eaY1P30Z2WJ4ES25NTxyNXp4q1opM/t5xRJeYXCpVH+mUYAveuI/YmCUM
	4/wnEJG1R0NYnoexIXZxkoKVJ9EaZiO7znH/aX7W+cAoSOOJCHq70MOm4EFqI73O7CYFZmiFMFK
	s66QsU55jsUPxvJ2mXYPAh5fbOUx4aZoHcHoK4GBpyrvn3nPEHmChggFXff8zHeDa88IbP1VOtc
	dZqB3B8Mj28k6AD3COzmatYjfXrr8NvuG5MTfIxuX39LQV3YpiokezNFMg2bZIRdrHMbz6aNpAf
	o6ZSf+Af/Veg/mPpwRbLk8kYDKkpSOZWMvRZYthNdJZuwubkoKRzsZSqzSf3GAqSbQcfoXAdqg4
	qYRD2Wf7ch9iS7cv/AkzjVChPDHghS1ipoU1N0fnY=
X-Received: by 2002:a05:620a:404a:b0:93f:3863:268a with SMTP id
 af79cd13be357-9562c6c9e5amr2052176585a.37.1798169420021; Thu, 24 Dec 2026
 19:30:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222113709.243813-1-soumyadipsaha1990@gmail.com> <6117d3af-15ab-43d4-babf-88641e2e8f79@linux.ibm.com>
In-Reply-To: <6117d3af-15ab-43d4-babf-88641e2e8f79@linux.ibm.com>
From: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Date: Fri, 25 Dec 2026 08:59:58 +0530
X-Gm-Features: Aa3M54oArrm5C4d094UiNepI_0MKkFgxcQ_zGqb79EssyNG2uiggwJU5m2ZIs44
Message-ID: <CAF+NdqF-NnWFbd1XprzpUAAgkHdbKuSXrA+vXXZrL0HafbmgwA@mail.gmail.com>
Subject: Re: [PATCH] nvmet: fix use-after-free in configfs string show callbacks
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: hch@lst.de, sagi@grimberg.me, kch@nvidia.com, kbusch@kernel.org, 
	rahul.priolkar@asu.edu, linux-nvme@lists.infradead.org, 
	zhangjiayi1014@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_193021_728566_1F52E306 
X-CRM114-Status: GOOD (  34.88  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> there are also lockless accesses to nvmet_disc_subsys->subsysnqn in
> nvmet_subsys_make() and nvmet_execute_disc_identify(). These accesses are
> not safe either, so I think they should be addressed as part of this fix,
> along with nvmet_root_discovery_nqn_show().

Thanks for the review.

Agreed, those need fixing too. Jiayi Zhang has posted a series that covers
both of them, and also the su_mutex problem in
nvmet_root_discovery_nqn_store() [1]. You were not on Cc there, so you may
have missed it. It leaves the show callbacks to this patch.

Would you prefer to keep the split as it is, or should I send a v2 with
only the model and firmware fixes, so that all the discovery NQN changes
can go through Jiayi's series?

I will test both together with KASAN and report the result.

[1] https://lore.kernel.org/linux-nvme/20261222163222.277985-1-zhangjiayi1014@gmail.com/

Thanks,
Soumyadip

On Thu, 24 Dec 2026 at 21:47, Nilay Shroff <nilay@linux.ibm.com> wrote:
>
> On 12/22/26 5:07 PM, Soumyadip Saha wrote:
> > The show callbacks for attr_model, attr_firmware and discovery_nqn
> > print the string without holding a lock. The matching store callbacks
> > replace the string and free the old one, so a concurrent read can
> > access freed memory:
> >
> >    BUG: KASAN: slab-use-after-free in string+0x476/0x570
> >    Read of size 1 at addr ffff8880088a2e40 by task bash/226
> >
> > Take the lock that protects the pointer update in each show callback:
> > subsys->lock for the model number and firmware revision, and
> > nvmet_config_sem for the discovery NQN. The model number callback did
> > take subsys->lock until commit 0d148efdf0f0 ("nvmet: allow mn change if
> > subsys not discovered").
> >
> > Reading each attribute from three tasks while a fourth rewrote it for
> > 20 seconds gave 3212, 3152 and 2650 KASAN reports. With this change
> > there are none.
> >
> > Fixes: becc4cac309d ("nvmet: fix memory leak in nvmet_subsys_attr_model_store_locked")
> > Fixes: 68c5444c3172 ("nvmet: expose firmware revision to configfs")
> > Fixes: 95409e277d83 ("nvmet: implement unique discovery NQN")
> > Reported-by: Rahul Priolkar <rahul.priolkar@asu.edu>
> > Link: https://lore.kernel.org/linux-nvme/6b1199f2.775eecd7.38754.d3de@mx.google.com/
> > Signed-off-by: Soumyadip Saha <soumyadipsaha1990@gmail.com>
> > ---
> > This covers only the show callbacks from the report. device_path is
> > handled by Nilay's series [1]. The use-after-free reports in the
> > discovery Identify and nvmet_root_discovery_nqn_store() are not fixed
> > by this patch.
> >
> > The fix was written with the help of an AI assistant (Claude). I
> > reproduced the bug and tested the fix in a virtme-ng guest with KASAN.
> >
> > [1] https://lore.kernel.org/linux-nvme/20261118073505.288910-1-nilay@linux.ibm.com/
> >
> >   drivers/nvme/target/configfs.c | 22 +++++++++++++++++++---
> >   1 file changed, 19 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
> > index c60d6c8949d..e26727f19bd 100644
> > --- a/drivers/nvme/target/configfs.c
> > +++ b/drivers/nvme/target/configfs.c
> > @@ -1630,8 +1630,13 @@ static ssize_t nvmet_subsys_attr_model_show(struct config_item *item,
> >                                           char *page)
> >   {
> >       struct nvmet_subsys *subsys = to_subsys(item);
> > +     ssize_t ret;
> > +
> > +     mutex_lock(&subsys->lock);
> > +     ret = snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
> > +     mutex_unlock(&subsys->lock);
> >
> > -     return snprintf(page, PAGE_SIZE, "%s\n", subsys->model_number);
> > +     return ret;
> >   }
> >
> >   static ssize_t nvmet_subsys_attr_model_store_locked(struct nvmet_subsys *subsys,
> > @@ -1737,8 +1742,13 @@ static ssize_t nvmet_subsys_attr_firmware_show(struct config_item *item,
> >                                           char *page)
> >   {
> >       struct nvmet_subsys *subsys = to_subsys(item);
> > +     ssize_t ret;
> > +
> > +     mutex_lock(&subsys->lock);
> > +     ret = sysfs_emit(page, "%s\n", subsys->firmware_rev);
> > +     mutex_unlock(&subsys->lock);
> >
> > -     return sysfs_emit(page, "%s\n", subsys->firmware_rev);
> > +     return ret;
> >   }
> >
> >   static ssize_t nvmet_subsys_attr_firmware_store_locked(struct nvmet_subsys *subsys,
> > @@ -2464,7 +2474,13 @@ static struct config_group nvmet_hosts_group;
> >   static ssize_t nvmet_root_discovery_nqn_show(struct config_item *item,
> >                                            char *page)
> >   {
> > -     return snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
> > +     ssize_t ret;
> > +
> > +     down_read(&nvmet_config_sem);
> > +     ret = snprintf(page, PAGE_SIZE, "%s\n", nvmet_disc_subsys->subsysnqn);
> > +     up_read(&nvmet_config_sem);
> > +
> > +     return ret;
> >   }
> >
> The fixes for nvmet_subsys_attr_model_show() and
> nvmet_subsys_attr_firmware_show() look good to me. However, I think the
> fix for the discovery NQN is incomplete.
>
> I saw your note that the use-after-free issues in discovery Identify and
> nvmet_root_discovery_nqn_store() are not addressed by this patch. However,
> there are also lockless accesses to nvmet_disc_subsys->subsysnqn in
> nvmet_subsys_make() and nvmet_execute_disc_identify(). These accesses are
> not safe either, so I think they should be addressed as part of this fix,
> along with nvmet_root_discovery_nqn_show().
>
> The use-fater-free in nvmet_root_discovery_nqn_store() is different and
> could be fixed separately in follow-up patch (if you prefer).
>
> Thanks,
> --Nilay
>


-- 
Regards,
Soumyadip Saha

