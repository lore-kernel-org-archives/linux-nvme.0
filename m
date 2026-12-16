Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A99606A31F
	for <linux-nvme@archiver.kernel.org>; Wed, 16 Dec 2026 05:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VyF9eLJm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQn0qpqn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PuqWHQBwZhsPJ3UzOT9F6/3saIWqvfK+HggTDx9l6PU=; b=VyF9eLJmWgz/AK
	5kEo0nwUB6RMSEq03vldfTtz6c06b8NCz7dMNOZBbZE5TJmIb5h0CDj1gpBQVvNde8UiQQRz3IrD8
	2MzDIFYy1SYyzdF4Tt0rVK4tH+YyFhmDMSEWUT+7yJSFbnGI0bO1uPjh71CwHQ+HfDh1mMOTdpWEa
	J8+iaFsbQgDmlS7XopKq+dwj9SpdsW6oGYQYypW61ttP/Z/tPHAr7bv2zEZVZa+onaj2rD6yrPqua
	TwHyp7D2ksF0j+7UWhAbQij/Z+2cXu2nYzS/qr/Q7FaG60d1izt8BR5hLMkr/6uFpEbO1fEbWxr9V
	HQfHn3z/ghF0EBzGUwKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhWH-0000000CTYH-0pOU;
	Wed, 16 Dec 2026 05:25:41 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdhWF-0000000CTXz-1wCw
	for linux-nvme@lists.infradead.org;
	Wed, 16 Dec 2026 05:25:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB6A243694;
	Wed, 16 Dec 2026 05:25:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A901F00936;
	Wed, 16 Dec 2026 05:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398738;
	bh=PuqWHQBwZhsPJ3UzOT9F6/3saIWqvfK+HggTDx9l6PU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZQn0qpqnVKEwGA1hsfQtjigIcgJqtj0DnIpLzJJyG1Ruzpwk789pf0rnUP4hM1UPR
	 U4kJUpt36/vQjW8cwTT2yDNcaFn+haHeNhvFT7m6b2vuHIHyDbjZkL2vGevKUKHYSf
	 mK2ocQ5XFdmuufH1ocilrCTQlw8gQq4QLvX2zI8xjFvdC1gvXJ5xrVaNcoO8OHdatP
	 vXCJnuDYiSibRE7kHaEwnlcop+fZyRUSd/eLFTupfcV6l14y3ychB0pgEUPSPGFTUl
	 N+3BuHOE5Fup75liXyUiiUGWE9Jc17vkHywFFsn++IaweMPfrYPSX4uESpR7Vvli8X
	 E3Hhl2Cq31WEg==
Message-ID: <sashiko-outbox-272154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] perf pmu: Implement tool-provided NVMe PMU
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261216050448.4104876-3-irogers@google.com>
References: <20261216050448.4104876-1-irogers@google.com>
 <20261216050448.4104876-3-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:25:38 +0000
X-BeenThere: linux-nvme@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-nvme.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-nvme/>
List-Post: <mailto:linux-nvme@lists.infradead.org>
List-Help: <mailto:linux-nvme-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-nvme>,
 <mailto:linux-nvme-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Linux-nvme" <linux-nvme-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf nvme_pmu: nvme_<idx> naming sums gauges and breaks perf
  list
- [Medium] perf nvme_pmu: NULL dereference of count->lost in
  evsel__nvme_pmu_read()
- [Low] perf evsel: evsel__disable() sets disabled on failed group
  member
- [Low] perf evsel: partial NVMe group enable failure breaks
  __evlist__disable()
- [Low] perf nvme_pmu: duplicate term parsing loop in config_terms and
  check_alias
--

commit b338232a60104db46d39416a527a781805861016
Author: Ian Rogers <irogers@google.com>

perf pmu: Implement tool-provided NVMe PMU

This commit adds a tool-provided NVMe PMU backed by libnvme that exposes
controller log page metrics (SMART, Endurance Group, FDP, Error, and ZNS)
under nvme_<idx> PMUs for perf list and perf stat.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index 72f34098e1e56..b3843bd753e85 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -1938,13 +1940,15 @@ int evsel__enable(struct evsel *evsel)
> =20
>  	if (evsel__is_tool(evsel))
>  		err =3D evsel__tool_pmu_enable(evsel);
> +	else if (evsel__is_nvme(evsel))
> +		err =3D evsel__nvme_pmu_enable(evsel);
>  	else
>  		err =3D perf_evsel__enable(&evsel->core);
> =20
>  	if (!err)
>  		evsel->disabled =3D false;
> =20
> -	if (!err && evsel__is_group_leader(evsel)) {
> +	if (evsel__is_group_leader(evsel) && (!err || evsel__is_nvme(evsel))) {
>  		struct evsel *member;
> =20
>  		for_each_group_member(member, evsel) {

[Severity: Low]
Can a partial enable failure in an NVMe event group leave active members
unpaused across __evlist__disable()?

When enabling the NVMe leader fails, leader->disabled stays true, but the
(!err || evsel__is_nvme(evsel)) check still enables its group members
(setting member->nvme.state->active).  The same state can arise in
enable_counters() for enable_on_exec targets.

Later, __evlist__disable() skips the leader because pos->disabled is true
and skips non-leader members, so evsel__disable_cpu() never runs on them.
Its second loop still sets member->disabled =3D true, while
evsel__nvme_pmu_read() gates on state->active and keeps counting.

[ ... ]

> @@ -2033,8 +2044,8 @@ int evsel__disable(struct evsel *evsel)
>  				 */
>  				int mem_err =3D evsel__disable(member);
> =20
> -				if (mem_err)
> -					return mem_err;
> +				if (mem_err && !err)
> +					err =3D mem_err;
>  			}
>  			member->disabled =3D true;
>  		}

[Severity: Low]
Should this skip setting member->disabled =3D true when evsel__disable(memb=
er)
fails?

Unlike evsel__enable(), there is no continue on non-zero mem_err here.  For
a non-NVMe member in a mixed group, the recursive call leaves disabled
unchanged on error, but this loop overwrites it to true; adding continue
avoids that while keeping NVMe members' disabled state set by the callee.

[ ... ]

> diff --git a/tools/perf/util/nvme_pmu.c b/tools/perf/util/nvme_pmu.c
> new file mode 100644
> index 0000000000000..8c9997ccc5170
> --- /dev/null
> +++ b/tools/perf/util/nvme_pmu.c

[ ... ]

> +	if (strstarts(name, "nvme") && isdigit((unsigned char)name[4]))
> +		snprintf(buf, sizeof(buf), "nvme_%s", name + 4);
> +	else
> +		snprintf(buf, sizeof(buf), "nvme_%s", name);

[Severity: Medium]
Does naming controllers nvme_<idx> break multi-controller NVMe setups by
treating independent drives as duplicate PMUs?

Because pmu_name_len_no_suffix() strips the numeric suffix to nvme, running
perf stat -e smart_temperature on a multi-NVMe host links nvme_1+ via
first_wildcard_match, so evsel__merge_aggr_counters() sums gauge values
across drives (e.g. 622 K for two 311 K drives) and hides nvme_1+.

In perf list without -v, perf_pmus__scan_skip_duplicates() also drops
nvme_1+ before default_skip_pmu() runs, so perf list --unit nvme_1 prints
nothing and log pages supported only on secondary controllers are hidden.

[ ... ]

> +int nvme_pmu__check_alias(struct parse_events_terms *terms, struct perf_=
pmu_info *info,
> +			  struct parse_events_error *err)
> +{
> +	struct parse_events_term *term;
> +	const struct parse_events_term *endgid_term =3D NULL;
> +	uint64_t config =3D 0;
> +	bool have_event =3D false;
> +
> +	list_for_each_entry(term, &terms->terms, list) {
> +		const struct nvme_event *e =3D nvme_pmu__find_user_event(term);
> +		int ret;
> +
> +		if (!e && term->type_term =3D=3D PARSE_EVENTS__TERM_TYPE_CONFIG &&
> +		    !term->no_value && nvme_pmu__valid_config(term->val.num)) {

[Severity: Low]
Can the term parsing and endgid validation loop shared between
nvme_pmu__config_terms() and nvme_pmu__check_alias() be factored into a
common helper?

The two functions duplicate the same iteration, duplicate-event checks, and
endgid range validation, differing only in whether they populate attr or
call nvme_pmu__set_info_scale(), which makes them prone to drifting apart.

[ ... ]

> +int evsel__nvme_pmu_read(struct evsel *evsel, int cpu_map_idx, int threa=
d)
> +{
> +	struct nvme_pmu *nvm =3D container_of(evsel->pmu, struct nvme_pmu, pmu);
> +	struct perf_counts_values *count, *old_count =3D NULL;
> +	struct nvme_pmu_count_state *state =3D evsel->nvme.state;
> +	uint64_t val =3D 0;
> +	int fd, err;
> +
> +	if (evsel->prev_raw_counts)
> +		old_count =3D perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);
> +
> +	count =3D perf_counts(evsel->counts, cpu_map_idx, thread);
> +	if (!evsel->core.fd || !state ||
> +	    cpu_map_idx < 0 || thread < 0 ||
> +	    cpu_map_idx >=3D xyarray__max_x(evsel->core.fd) ||
> +	    thread >=3D xyarray__max_y(evsel->core.fd)) {
> +		count->lost =3D (old_count ? old_count->lost : count->lost) + 1;
> +		errno =3D EINVAL;
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can this dereference a NULL count pointer when cpu_map_idx or thread is
negative or out of bounds?

perf_counts() calls xyarray__entry(), which returns NULL for negative or
out-of-bounds indices (e.g. when prepare_metric() in tools/perf/util/python=
.c
passes cpu_idx > 0 for a single-CPU NVMe event).  This error branch then
dereferences count->lost; validate the indices and check count first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216050448.4104=
876-1-irogers@google.com?part=3D2

