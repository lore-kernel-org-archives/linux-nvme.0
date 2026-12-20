Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA2D606A325
	for <linux-nvme@archiver.kernel.org>; Sun, 20 Dec 2026 07:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxbWyTEL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=at0SKkE+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=; b=oxbWyTELoj5Wuv
	tCNQzJo7pkUqn8Va2l01HyeBJMWUj5v4gUmmLWVDv7MaRnKAOppGjcqBuVna9ll0RvSd26jpWSBqN
	H6FFTxJB1EyWSN5xhPjlthXqOZiwm5nKq6y//V1zQ3OJXR7TXjv686sOzXEPoP1KebZhHxwXyc65v
	gkCbXx702MgJKZ/2Jgmo+E2m42USqvoPu/XfKgUW/rGMc6zwlBdi2CsTHQtsZAqDixfYGwWhWO3la
	/8AnbB2k7i5FRjOBVunVHUzb86FbHni6djiyg9+aQ4IxXd5n3mtKeUCYICJFBPIIkmhJWXDBRtmxA
	i0PxonYajar7dlGlp3qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBH4-00000005na8-11Kw;
	Sun, 20 Dec 2026 07:24:06 +0000
Received: from mail-yx2-x03.google.com ([2607:f8b0:4864:41::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBH2-00000005nZN-00aV
	for linux-nvme@lists.infradead.org;
	Sun, 20 Dec 2026 07:24:05 +0000
Received: by mail-yx2-x03.google.com with SMTP id 956f58d0204a3-681d4cc6a9bso250560d50.1
        for <linux-nvme@lists.infradead.org>; Sat, 19 Dec 2026 23:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751442; cv=none;
        d=google.com; s=arc-20260327;
        b=Cgn4R8yTTY74wz1+Vr6FWkNjIl0WgujSsrapL5YfLtSHzeIGdqkIUK78MgXGC3+eCt
         UdwhzlYAMLUhcsWP4NSNQ/oex0lLbZVxb5VNrA3pO+3Wj1how5inSEMhRTlmPOJ8mJDb
         xx3tKzVWghfsMcfFwHPH8P93W9Xw+kVpUD/QuI/OH/a5LIysRX0/siv1UsbAxcrCkqDC
         Cvo4dqz7JYJZj4u3+XBznjdy3XfjMiZmdbsidF4hTifQi6WqXDfnvlHxAa0xij5MS21K
         bv37sMT+beLuVbA54Zu/lE5CzJ614Mav3z1HBebvtqmnFQ7EWHHtXtlMVH8QOmCLzMVb
         aFsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        fh=pwX7/aal6TGT3Pkl6YPYB8VVUrvS4nO12x2/QbjNxPM=;
        b=J1YfE03p3XwcAaC5swXrQTPqOHz4Imwt2hiXlZ63MNflOgUxG+8HEoLks8PbXnBzJJ
         syqBdxPFvkD3VyD4FXDIEDz1EGUnMVcrPFri4VQBXddW/p2aqWbXkHFDkNvLgvu4tsQF
         wRDMIK6MEADqq855qXx32StHwlV4aVT+tuSfY5CsYF+/8Na1+7oHgLnosF5kWIEeR1Xs
         +5nhPf4N6fJ6l+/sUsiuDmeidWkj2Lje39p0dufXoXSV4VOGRGbg2YVWISFimMafxHG0
         2IO9zg5CRch04Q9/8ILikTeCLyNUZRvNBlUXuT4HRu/07cPLnksKk6+/HF2RamoIv1bB
         jf3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751442; x=1798356242; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        b=at0SKkE+tVz3dzEn9LZ17XsCde2znW/3JSO0RZeFmqN7p4N22sAc7oSpgbiFs5SHte
         6I2m8cjWGmD2161U64aipyLODScxQkFFLpnvX1ApB0bcpAqgGwNrom3HX1arfB3Kf+Pi
         dRuNtZTH6AIWO0AbiR+msroOw24U1SpUz5XjdS/ZQM+g9rvQ4EZYbmDIOKiHQcerto7E
         +q9L0gBrA7qYoUlxpBTJY9NyIgZydvdlm/bNgFM9L4I0RdwFdRHEuxjUGScLbVJ9oFxs
         bjesSSfxIk+5lTPxBxlPFjWlmYVBgmv5Zq7Q7FswGeXIamRQV7ZWULFw3Pw4AwN/Od6T
         w1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751442; x=1798356242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uNFIvTLPfFmkr1XPuyNvbs6uUn6O840unvExb0z/xo=;
        b=YAN2vfs3Qkk/LIq0tr9ZmVcM3+hrVDe6whNW2N3yL+o76wVQPQw1ETqC6PmDK0kR+G
         /ZXKzh58mW/5bsjHglkrzeoibl79nR47wHJRe33EYEbJcyE7+6PcnvI/qdPlBoVzMAzV
         uESBFWUFy+tyaS5b35g0YCV5vARI/nY0WBLz7sIWzNUfuskZ1vDmK7DnXBNRwxK0poCa
         ZjwEzP4mm6Y+GzH+8u/p++HWUkhqPuGSPwVp9dmb7va45kM3DmuZgNVJbwLS+o/0zBtD
         v4lkArgJrEWU/6B6I99Xc6L+xA4fmVqqzW/iKQoRDHY4m0IT3sbOeTl362t3mjnGMAV6
         W6hw==
X-Forwarded-Encrypted: i=1; AL+hErG/eTJFqs7BDmbA+MBrXGVptT8XkzfEPLezya7XOSMwrBzC0fgGjFdL8eifF0mTUpNw5RIJuYGf505T@lists.infradead.org
X-Gm-Message-State: AB4q+uGusBriJ9jOLoWLB5yDKxUfGFmRlW5u7+zUdN17Y/umZRwznYBr
	qdID94e1u7bRwsEuesoxcC+xr3SSqkkBXGf/f+NR44C1/v/CaL9HTiB+Y1Feb7lzVKOxT8qYz+X
	pOCJYT8H0wWFN547WV0OWR/VN9Dgz5Fg=
X-Gm-Gg: AZFdTZf+LxMceRNAsTRwFmew9nmP8mnKKWnS2CbOgl4tt/0IGDCRjsmHnnQIT6dfsY+
	W8Z8S7BxQR+XimzAzcKZtzrzKmjOodNrHufZXpuff2vF6tNIOMyZfE6h2FBAdLNU7PKTJH5zehx
	Xw+E50el5YX6yxO7lMTdmdtucvp9oQbZKG/gtT6IHzsDriu6WGPcskhiyTWtl02Ec4A4F7jziEr
	8Z1jZpvitZKLt4vcbNKZoB5qfpH1DrYBjoAax6zpe5gbzA+eBBuj/PvUwLARIGAPM/hhvG+BKQK
	/x8YIp58vMujRAXyM3+BXJgp1gru2JHRczOfwiyqvgpUE7wfJg+9mZD5gZ/JUY8Ap+vH1flPDxv
	UoiGqOoysLQX0m13Qgt2MZbhd+SDFo3317K29mNdFBivgf7mU/a51kxYw9Y7N8r0b8ZzfMDEWhu
	8ui3PI
X-Received: by 2002:a05:690c:680c:b0:8b4:dca4:56e7 with SMTP id
 00721157ae682-8b8e4e3a5c7mr11969597b3.45.1797751442626; Sat, 19 Dec 2026
 23:24:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219030547.3439736-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219030547.3439736-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:50 +0800
X-Gm-Features: Aa3M54oYIJn_SR8bAWSJCGpUwPURWvZYGyHcO7FxAQxqWEIXkC5ViqBqJAABBvU
Message-ID: <CAAwbnpdxWHVxXYfGya7QXrAV2ZU1BJgyiBE47YvnjO0B7umZxA@mail.gmail.com>
Subject: Re: [PATCH] nvme: hold transport module during sysfs controller deletion
To: kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me
Cc: hare@suse.de, dwagner@suse.de, linux-nvme@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_232404_051874_B61B87DD 
X-CRM114-Status: GOOD (  17.54  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 11:06=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The sysfs delete_controller operation deletes a controller synchronously
> outside nvme_delete_wq. A transport module exit that flushes the deletion
> workqueue can therefore finish while the sysfs thread is still executing
> transport teardown callbacks.
>
> Pin the controller transport before removing the sysfs attribute and
> release it after synchronous deletion completes. If the transport is
> already going away, leave the attribute in place and return an error.
> Save the module pointer before deleting the controller, which may release
> the controller object.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module"=
)
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 77469214829d..c0b957d1c30b 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -496,12 +496,16 @@
>                                 size_t count)
>  {
>         struct nvme_ctrl *ctrl =3D dev_get_drvdata(dev);
> +       struct module *module =3D ctrl->ops->module;
>
>         if (!test_bit(NVME_CTRL_STARTED_ONCE, &ctrl->flags))
>                 return -EBUSY;
> +       if (!try_module_get(module))
> +               return -EBUSY;
>
>         if (device_remove_file_self(dev, attr))
>                 nvme_delete_ctrl_sync(ctrl);
> +       module_put(module);
>         return count;
>  }
>  static DEVICE_ATTR(delete_controller, S_IWUSR, NULL, nvme_sysfs_delete);
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.

