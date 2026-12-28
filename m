Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2EA606A682
	for <linux-nvme@archiver.kernel.org>; Mon, 28 Dec 2026 22:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NdAmGv4S;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=JxdSZKEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fVKfLuUmm7kkoC//4srPFZl5jcMMQIK4tR+Pv4ssvRk=; b=NdAmGv4S0AaFTZv8gJQsdCOpz6
	hp3Emk14H/Q0xVbMeX2dlk2YXPkf/dn1zJ9A2ulSAf/0vaTm56hvBOlgA4DKT9a++VO7FBAtGb+AK
	+r3MgFqAjAIGY4yFfKkLhOeLGjZiHPNsLIyP4Dhpgeul4sWsCOguv+z/D5kofT9AFLMKLJEeHkl6a
	O5HUpXd56YxrFjYqToEUbkgeVpknEKOMDSw11y7IVDgp4YmCurgmVXi4UMqFJTi4UxU/fS4tw6sAS
	4R+FAenpDRNF74JMwTKiUfPCht2VUp6Vv9faHHWjSgwPgZbr5moOhpeQF7sqixtiM5g6WYZPgavmq
	vPXq1jYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIxh-00000002zhe-2hbI;
	Mon, 28 Dec 2026 22:13:01 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIxe-00000002zhI-2y73
	for linux-nvme@lists.infradead.org;
	Mon, 28 Dec 2026 22:13:00 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-387486ad5abso10750608eec.0
        for <linux-nvme@lists.infradead.org>; Mon, 28 Dec 2026 14:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798495977; x=1799100777; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fVKfLuUmm7kkoC//4srPFZl5jcMMQIK4tR+Pv4ssvRk=;
        b=JxdSZKEiuuUNp7aDnqMMklwdBdO7oDTuKIRV3s0qx8D8fJ1eLpZ+uw+/V7Qixkl6SI
         Kl2rtGNMXxefzjVoc3JBehmlXoUOJoP8NC/6OTERo+PV0pcFBzh3r47I2q2ItKbqkziy
         YoGSlfbO2+goMhsGWqnwMHrGDyoWsY/w2OrOUGB/T5WeqM50GeOgKCkalCkGxxi+Zj9G
         vZuHay4/VTw5qQy3oMWul9jKzUEk1QlPmqN90UxsQl5sXakYcyTdYkTrJVA2BM/j21BT
         zuHV+/SrZ3txxCjYrB17wa4yXCrSmGui4Y2Krh7FI1A4aOhf2U/m+NQ0HMYiWrl6KQq0
         zTog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495977; x=1799100777;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fVKfLuUmm7kkoC//4srPFZl5jcMMQIK4tR+Pv4ssvRk=;
        b=ijDsUSP0U4XSMs3bvG+3mDfhc/tVvQAsG1s3LUfHenH+o7UI76Ta2YkDaoCk6nlDR9
         qI5lRyoh0cNWNpv87ZXoLO4ug3mt/Dj7TE95aup+oVvoKSM9wQPSrTPHG68FICs5VXKi
         S7BO0aSdEfVVmsANQK7w47nvD99phdqpBT6pjxjHacrfCuS7mjZ3uwVFk4hkJhmrkZf2
         sCKlE/s5T+H81adSfAlvMBjg/RWLxdxbhltNGbRmnd3Y92c87P/uxQ5lNPwu4mMwQ/r+
         O7To4NX/AL9K6VCNvn5Mprc59OKOr62B18LQEfktpJn8gbPZHh9agGFkDSYx9LfDXl1c
         TiNA==
X-Gm-Message-State: AB4q+uHHsTfkjuW09l8NkhPE0MAD7Luzv2GkYbEnjyBTPdcBjzDQqGpW
	Uuj+vS3d2BYBiY/zOXR7Yq2MMZiJ3fQPlLuMzzxmI84uJ32h1EaqWyajTpwdRPVem8h4ORW7kcq
	q29gu
X-Gm-Gg: AZFdTZcj3LYl6SvluD+aXkav4+cEJ3F5lG293Q3wqve9ZGvThAc0l+b69pGL9KJ3Y/Z
	dgz84g+D5/vgSPBhDojyuvm0O4xUTjl35Z5H9oNc53UHJzzJuBolqLRI7JcS+FmrLpUVDtYcqrs
	N6Wzuc60jA52FUOWXiBHUaxA1ssYJfBWFRkCsZUNz9WPaAFI9smt+i4WIR/v3rGnMubTzAHd+xo
	gjtt2m44QZc/LGsO/3Fx0l5ZwZ4P6+vxhoX2p3CqllHU+aGc3D0PKDq5pONjCXiq89g9OHfd/cZ
	jxu8sv2ujjRJyboyhdAiSW/f4mlswANCVYavjm7ZiMYsh9JMxdvivRmGjsIfy4t+WJOmliuAK6d
	CogcIrw2Im9jT4pli8WS/2SGvgz2TQPEvEcbaLmkNkndHRIW0ZN87+v/9ZroCfJEZwwNlIA1hR4
	oq0jMWeFRcEclLiyHvg3zlKDGd+ACQ2vdRfbYBB0XT8iQM0b2TnwLwxyeuUwPA+/NXeWVL1IT82
	Cr0jbaQ5QSEu6WoLXRiW9ts5VB69YrMembzCXmifMaJWdCynGjxeSr7t9i4fas6v472uVkZB9+w
	i75rKmQcqWJdNJYmA/eF+8gKkM6SXiji9IOOm7AcQ2u076scFAYjiKf1j1A/XNS7TRWukY8=
X-Received: by 2002:a05:7300:434b:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38b27831528mr30134418eec.18.1798495977070;
        Mon, 28 Dec 2026 14:12:57 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm34817976eec.26.2026.12.28.14.12.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:12:56 -0800 (PST)
Date: Mon, 28 Dec 2026 14:12:55 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 04/17] nvmet: Implement CCR logpage
Message-ID: <20261228221255.GD1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-5-mkhalfella@purestorage.com>
 <sashiko-outbox-286857@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286857@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_141258_757833_07020413 
X-CRM114-Status: GOOD (  22.92  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 2026-12-24 04:27:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] nvmet: nvmet_execute_get_log_page_ccr() rejects valid
>   lengths, ignores LPO
> --
> 
> commit 91951935cbaea3b295aa9ff37ff0fc45c61cd89f
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet: Implement CCR logpage
> 
> This commit adds support for the Cross-Controller Reset (CCR) log page
> (LID 0x1e) in the NVMe target, reporting pending and completed CCR entries
> for a controller and optionally clearing completed ones.
> 
> > diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
> > index e383fc63ece64..b18a49a962b45 100644
> > --- a/drivers/nvme/target/admin-cmd.c
> > +++ b/drivers/nvme/target/admin-cmd.c
> [ ... ]
> > @@ -617,6 +618,51 @@ static void nvmet_execute_get_log_page_features(struct nvmet_req *req)
> >  	nvmet_req_complete(req, status);
> >  }
> >  
> > +static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
> > +{
> > +	struct nvmet_ctrl *ctrl = req->sq->ctrl;
> > +	struct nvmet_ccr *ccr;
> > +	struct nvme_ccr_log *log;
> > +	int index = 0;
> > +	u16 status;
> > +
> > +	if (req->transfer_len != sizeof(*log)) {
> > +		status = NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
> > +		goto out;
> > +	}
> [ ... ]
> > +	/* Cleanup completed CCRs if requested */
> > +	if (req->cmd->get_log_page.lsp & 0x1)
> > +		nvmet_ctrl_cleanup_ccrs(ctrl, false);
> > +	mutex_unlock(&ctrl->lock);
> > +
> > +	log->ne = cpu_to_le16(index);
> > +	status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
> > +	kfree(log);
> > +out:
> > +	nvmet_req_complete(req, status);
> > +}
> 
> [Severity: Medium]
> Should nvmet_execute_get_log_page_ccr() reject transfer lengths other than
> sizeof(*log)?
> 
> Under TP8028, the CCR log page is variable-length (an 8-byte header plus
> ne 8-byte entries), while sizeof(*log) reflects nvmet's internal 4096-byte
> NVMF_CCR_PER_PAGE cap.  A spec-compliant host or tool such as nvme-cli that
> reads the 8-byte header first or requests 8 + 8 * ne bytes will fail.

This follows what the existing fixed size log pages in nvmet do.
nvmet_execute_get_log_page_rmi() uses the same length check,
nvmet_execute_get_log_page_smart() and
nvmet_execute_get_log_changed_ns() also require the full log page
length. The host side of this series reads the whole CCR log page in
one command, and a host that asks for a shorter length gets an error
with DNR set rather than partial data.

> 
> This also ignores nvmet_get_log_page_offset(req->cmd) even though
> nvmet_execute_identify_ctrl() advertises Log Page Offset support in id->lpa;
> a non-zero offset request silently receives offset-0 data while still
> clearing completed entries if lsp bit 0 is set.

The same applies to the log page offset. Only the discovery log page
uses nvmet_get_log_page_offset() today. None of the log pages in
admin-cmd.c use it, even though id->lpa advertises it. If nvmet should
support partial reads at an offset, that should be done for all of
these log pages in a separate change rather than only for the CCR log
page.


> 
> Finally, returning NVME_SC_SGL_INVALID_DATA without checking
> NVME_CMD_SGL_ALL or setting req->error_loc is invalid on PRP-only PCIe EPF
> admin queues, where nvmet_parse_admin_cmd() forbids SGLs.

Agreed. I will use nvmet_check_transfer_len() which returns
NVME_SC_INVALID_FIELD for a PRP command, NVME_SC_SGL_INVALID_DATA for
an SGL command, and sets req->error_loc.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=4

