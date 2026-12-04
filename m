Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D59606A32D
	for <linux-nvme@archiver.kernel.org>; Fri,  4 Dec 2026 18:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iiB7lG+V;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ev/+PYqD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B1S0WUrKs80iiRCL3a5S1YA7h3WLLHQF8+LEZ/mNnK0=; b=iiB7lG+VgvAuCb
	EjJRUKi4P1JhojdvvIqllYtDjrKkU1vS19HB4Kuqtv6YEUpM7zBt7jwieb3mK3Hg5Exb/ZkVUZNwl
	tQH888+u5FIzWRedPB2URLErwYwNnhIdhFjUyUaVC3K0MnL724+FWvg+weJBMvF6x+ct6g3bkU2Ta
	+4wfeNwNCkdtyIb3iydMGoJweVYr+f/sglh5TDHhFjfO+lfYLRp+IKaNkdDjusY8pD7XLUx1lVjAO
	SCr92I6EUZ2iYa9/k1C3r1jF5ujaafns39/JDNF6cWp8mVpnewqyE4oeRiKYd5JL5cCLRLhgc1VDl
	Ykiwc39BKiGdpvYIc6hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYQx-00000001Dsa-3CoP;
	Fri, 04 Dec 2026 18:55:03 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYQq-00000001Dqp-268z
	for linux-nvme@lists.infradead.org;
	Fri, 04 Dec 2026 18:55:00 +0000
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6vVZ1190785;
	Fri, 4 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=B1S0WU
	rKs80iiRCL3a5S1YA7h3WLLHQF8+LEZ/mNnK0=; b=ev/+PYqDkIi88mlIW3Pg0N
	zdqdEyIjoz8Fh9una/fzNVDJ5vuRBv8wP7ksNiwM0FqNSXv2L+zfF9h9cGNQdlXB
	W7VsjTOfFLWZN85fE2un4zuprXdZYBFJ7rQXF1+cFFBGbMuXzSklabK8zDG+jGBb
	5l8KBJ2y4VedrKU42n9741FRmWvp4m1I5utu84yhF9yLf8+mKetG9L/t9azdQoEp
	7S1xeha92imLkkMwF5FfD63xQABdmI+lPHRiXGXG1B+rw50/7CAoFslBL4hKvsAR
	+p4uf988wny3oiw+VPR0LzKttX5sv9g0WAVRg2VInRcXrsOUiwJiPyRMdOFeLi9w
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgcug28-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 18:54:35 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I8bck1369681;
	Fri, 4 Dec 2026 18:54:34 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jbjn9uukh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 18:54:34 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4IsY4o30016214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 18:54:34 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 446E55804E;
	Fri,  4 Dec 2026 18:54:34 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50FE95803F;
	Fri,  4 Dec 2026 18:54:31 +0000 (GMT)
Received: from [9.61.22.212] (unknown [9.61.22.212])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 18:54:31 +0000 (GMT)
Message-ID: <4af6478a-33bf-453f-9e01-0d8895222622@linux.ibm.com>
Date: Sat, 5 Dec 2026 00:24:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/22] nvmet: add context annotation for nvmet_ns::bdev
To: Bart Van Assche <bvanassche@acm.org>, kbusch@kernel.org, hch@lst.de,
        sagi@grimberg.me, axboe@kernel.dk, chaitanyak@nvidia.com
Cc: gjoyce@linux.ibm.com, elver@google.com, linux-nvme@lists.infradead.org
References: <20261118073505.288910-1-nilay@linux.ibm.com>
 <20261118073505.288910-2-nilay@linux.ibm.com>
 <23016086-7d09-4a42-94d4-3270caee36e8@acm.org>
 <5c756c41-9db2-4c30-90f9-1e170621d552@linux.ibm.com>
 <acebc852-60f7-4479-b53d-139015d3f722@linux.ibm.com>
 <68b7b365-0e6e-4cbd-bdad-38981c664bdc@linux.ibm.com>
 <a59d25c7-a9a9-4dc0-9d47-303a2e366207@acm.org>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <a59d25c7-a9a9-4dc0-9d47-303a2e366207@acm.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 0_e9LlOZOSTGUapLWiV1wd8RozA9841F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NCBTYWx0ZWRfX3oLeFTuBbyT7
 uPiuBMcTDx6NRDLz5xw9BYh0eaB+q5FinnPclhgGGXjazYyKQYrziF32heBjnTk2bHux0X/VUaQ
 sCA1a4P2kL8CtUhjHkY9uxAvBGapbZX+Qr0nNnr6f4h7Qs8b4EnXQ/wZ7Ge+b6NaTVBNXbe72hX
 ZNPgwzua8j7ZetcpnolG08AQFWQdLQWj5NZH5kpUxF+NZz5QUbyc2figcjxWTaufhExopovxx/V
 CY/l79/Qam6wGTXc/hIGSVF3wU6azwDXNHaZ5K9k2UMOyLKSBTs+hVojdj7MFpCYj1s6LUrCjfp
 XYDoRwacx/9eBJVPls8eVSE1z03B13Ym1cJwu1F3PgAcjhkdnjeALdEN32I/RrXsBYxM25Fl08N
 cbxHnUTVKRkDnPMAYZRiQ1mEd9UH5Nw/1mhTyb2rPqdHqsP34VWvdD2ugQA60DWMBeCn+0sxspK
 YH3ESUobK0jpJnngshQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NCBTYWx0ZWRfX4rQJJq3gUldK
 su0EN8OsM3xnOr9nLN/d2Vxyl7cR370caNIrLfSjdHw13huGKbobGq4XYSfQPFESAhTHLkJKAvR
 4ZfcdDWmtNM/13fbYvCCqBn7MC234rU=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b130c6c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=GabrbK4hZgoSYNhvupIA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: Qj3D0v-6hw_S8EKrGMr-D6BnDjKkovxy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105456_569925_4CFCB630 
X-CRM114-Status: GOOD (  32.59  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bart,

On 12/4/26 5:51 AM, Bart Van Assche wrote:
> On 12/2/26 9:40 AM, Nilay Shroff wrote:
>> On 11/23/26 2:25 PM, Nilay Shroff wrote:
>  > > [ ... ]
>> Do you have any feedback for using token_context_lock() as I have
>> outlined in this thread?
> Hi Nilay,
> 
>  >> static inline void nvmet_subsys_lock(struct nvmet_subsys *subsys)
>  >>     __acquires(&subsys->lock)
>  >>     __acquires(nvmet_ns_ref)
>  >> {
>  >>     mutex_lock(&subsys->lock);
>  >>     __acquire(nvmet_ns_ref);
>  >> }
> 
> Holding subsys->lock does not guarantee exclusive ownership of
> nvmet_ns_ref (i.e. that no namespace references are held). Several
> control paths acquire subsys->lock while namespaces are enabled and
> have live I/O references, e.g. nvmet_ns_disable() before
> percpu_ref_kill() / wait_for_completion(), nvmet_get_smart_log_all(),
> nvmet_alloc_ctrl(), nvmet_ns_revalidate(),
> nvmet_set_feat_write_protect(), and configfs *_show() callbacks. Even
> nvmet_ns_enable() still holds subsys->lock after setting
> NVMET_NS_IO_LIVE, and other namespaces in the same subsystem may
> already be live.
> 
> Unconditionally acquiring nvmet_ns_ref in nvmet_subsys_lock() tells
> Clang that any holder of subsys->lock may modify fields annotated with
> __guarded_by(&subsys->lock, nvmet_ns_ref), even while I/O is in flight.
> That defeats the write-side checking that nvmet_ns_ref is supposed to
> provide.
> 
> Exclusive nvmet_ns_ref should only be acquired when subsys->lock is
> held and the namespace is guaranteed to have no live references:
> - in configfs *_store() handlers after verifying !ns->enabled (e.g. via
>    a helper annotated with __cond_acquires(true, &ns->subsys->lock) and
>    __cond_acquires(true, nvmet_ns_ref)),
> - in nvmet_ns_enable() between checking ns->enabled and setting
>    NVMET_NS_IO_LIVE, and
> - in nvmet_ns_disable() only in the second subsys->lock critical
>    section after percpu_ref_kill(&ns->ref) and wait_for_completion().
> 
> Control-path readers can keep using mutex_lock(&subsys->lock), which
> with __guarded_by(&subsys->lock, nvmet_ns_ref) permits reads while
> preventing accidental writes.
> 
Your reasoning about control path related changes listed above
make sense to me.

>  >> #define NVMET_NS_ACCESSOR(_type, _name)                        \
>  >> static inline _type nvmet_ns_##_name(struct nvmet_req *req)            \
>  >> {                                        \
>  >>     lockdep_assert(req->ns != NULL);                    \
>  >>     __assume_shared_ctx_lock(nvmet_ns_ref);                    \
>  >>     return req->ns->_name;                            \
>  >> }
> 
> Because nvmet_ns_<name>() does not require
> __must_hold_shared(nvmet_ns_ref) and calls
> __assume_shared_ctx_lock(nvmet_ns_ref) unconditionally, any caller can
> invoke it without holding either subsys->lock or a namespace reference
> and Clang will not warn. In practice this is functionally equivalent to
> __context_unsafe().
> 
>  >> This also avoids having to propagate the namespace-reference token through the
>  >> common req->execute callback and deal with the different reference-ownership
>  >> requirements of I/O, Fabrics and admin commands.
> 
> Clang's context analysis does not propagate capability annotations
> across function pointer assignments, so req->execute does not need to
> be split or annotated. I/O command handlers (nvmet_bdev_execute_rw(),
> etc.), their work/bio completion callbacks, and the helpers they call
> can be annotated directly with __must_hold_shared(nvmet_ns_ref). They
> can then access req->ns->bdev (and the other immutable-while-enabled
> fields) directly without NVMET_NS_ACCESSOR(), while Clang checks all
> direct calls within the I/O path.
> 
> With nvmet_req_find_ns() annotated as
> __cond_acquires_shared(0, nvmet_ns_ref):
> - self-completing admin handlers can complete directly on the
>    nvmet_req_find_ns() failure path and use a small inline wrapper (e.g.
>    nvmet_req_complete_ns() annotated with
>    __releases_shared(nvmet_ns_ref)) on the path where a namespace
>    reference is held;
> - functions that hand off req->ns to later completion (such as
>    nvmet_parse_io_cmd() and nvmet_set_feat_write_protect()) can release
>    the token at handoff; and
> - only the few sites that check req->ns dynamically after ownership was
>    stored in struct nvmet_req (such as nvmet_io_cmd_transfer_len() and
>    __assign_req_name() in trace.h) need an explicit
>    __assume_shared_ctx_lock(nvmet_ns_ref) after checking req->ns != NULL.
> 
So for I/O handlers which are executed indirectly via req->execute
function pointer you suggest that we first release the abstract
token (nvmet_ns_ref) capability after req->execute is initialized with
the I/O handler. And then later when we execute those I/O handlers
(through indirect req->execute callback), we should re-establish the
abstract token capability by simply annotating such I/O handler
with __must_hold_shared(nvmet_ns_ref), correct?  But even if we do
so clang context analyzer would not be able to validate that I/O
handler is called while token is held because req->execute is an
un-annotated function pointer type. Yes once we annotate I/O handler
with __must_hold_shared(nvmet_ns_ref), it checks accesses inside the
function. So implicitly this seems to be same as adding
__assume_ctx_lock() in indirect invocation of I/O handler.

Therefore IMO,
- NVMET_NS_ACCESSOR() unconditionally calls __assume_shared_ctx_lock(),
   suppressing checking for every (direct or indirect) caller.

- Annotating I/O handler using __must_hold_shared(nvmet_ns_ref)
   checks accesses inside the function and direct callers of that I/O
   handlers are checked, but the indirect req->execute call is not.
   Consequently, for the indirect callback path through req->execute,
   the annotation relies on the assumption that the namespace
   reference is actually held. It does not prove that assumption.

Therefore, although annotating the I/O handlers is more restrictive than
using NVMET_NS_ACCESSOR(), we still rely on the runtime guarantee that
the namespace reference is held whenever an I/O handler is invoked
through req->execute.

Are you comfortable with relying on this assumption for the indirect
callback path?
One more point: shall we add lockdep_assert(req->ns != NULL) for each
indirect I/O handler so that at runtime lockdep could validate that
while that I/O handler is invoked, req->ns is not null?
Thanks,
--Nilay

