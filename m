Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE5E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u7kODQ0u;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KWqFe32S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=; b=u7kODQ0uwya9Wa
	0kSIrEu+AAigWriZK6P/1y4gsnrdYfVkZraVrB71wPeMgr7j4erYAdCPwK+hPLgSIr834FQ1CwMvr
	BV1qplRmRcKcrY7ckcb1fllJ1ftjUvphERY29G6D+ZvY4OvBIDV5emifhk6+OIYJ73Ix7yxhFnQ/r
	tqfV2QBv9g7mynQS2rKKbqYhi7d1WWM4TL+VMnENU2GWwdko3uxjqZ1KKEBjGWRcUa0InHLIhrQpr
	kwXRnGBReSDTIzT/xto8T9ufRQ+iWbiGVlViNvEYxYUnfMEy+mf7ivclZ8+l/HFNaGKBE7TOyLvSJ
	f3qt3KEVppVCXltx0FOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF9A-000000097OG-0agF;
	Mon, 14 Dec 2026 23:07:56 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF97-000000097Nm-3pRv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:07:55 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b589050416so238676c88.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:07:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797289672; cv=none;
        d=google.com; s=arc-20260327;
        b=gHSX+QJekduTdyxJgBcIG81MFGRKhbu83WThFKrdAUVWrqLk6TxMSc4LN7hbDeYVIP
         Evq0qyab/2fEhJ2OhPMyZwHew4Gih21SmpaR9+MBN2kRWf+KKfND+RpKr4daFT9m3MxC
         ntvVDb6iC4GGYVExhKPMBQUXQQmprxzZZd4wh+6JTU9lFX/jUB6ooiiAgRth6cYaAmIz
         AbzAlnPi/hCJNW7+vvcZ0CNJgfhheDApz5SmEUzXoMhyGvPDtGd0nfS5/Xfwu+lyOOhc
         nP3hiLDu0wChyq0Wn5oeNAtcf87AiWLBV9qwOkiwa2m+QPZcIQK1lx2SUk3eqkZCWy6s
         lAXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        fh=otvivKaXVxaJscLdbGrnukLayyG5avx9FJJLQCPLNX4=;
        b=OgOmP/RmsrR3hwAjne5tQFBJz8yVuSCZIdqgrvj2R85q2rHZiNH6qdVCNaA2xzAkqf
         ah5sv5+VgoevLjRD/jXo+xKFpoll4GVeeQyf0mgbjQu1ea4mmlPE60ofQvWzztN/WBVr
         iHWvAKmEmZ7JQoGDJNlxC2dCsSo4SAHfJreCSiVHMWLjiyFmifYiZu/tA7HtSdTG0Y/q
         832uyDEtp+DKOsWdqlFXD35aovzetPNq5HFJIE1fav2d8hkGtsO5Xhc2nZevyfWL64Hr
         39XYtvvs/uWkVNLyMXA8iUQQjA5T1bY7vNC5SXOUQzCZXlL8x92CMT5Wpj2/Kw0XC1bd
         byaw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289672; x=1797894472; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        b=KWqFe32SH5q8yAMR2F8wk5H826IYXef6SrKJmvnoxkB4qaakxdHINQjtPenlySfP5N
         P9dT6fk+X4EiH2cAhNqcvw5VSih6OVx08NtPzDiDh9nSy4lLCcLaQ7krmbFsOSPy8pD8
         lztit6S7+NN3rT2FSJTVZZ7jaCmbkzz9FFjRIZL0DDnrqNrcrWnB4dBQXKUk0MH6Ws/G
         nw71Yt1dcSXgAsYQuKqyYsuVamRlUhblFptvbb5EJJZp9PkG2t5AYIwvbYz4B70I95zN
         5xi72UTw4Oy2mQfEPx8Vjp+N5pSED3mn3f2m5kaYRB+6O9PZGrit2vDIB5NZ2CLNWXi6
         MLBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289672; x=1797894472;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OJZp9roR6x8FHmkXopzqGfnhz3RSVwT+QVTSPRoTSZ4=;
        b=SkGMUtjD1cezaf0pDT1EPujeau87Qq5p2h2DP8MDhk8a36KuDPwevUbccUi3kZLpfE
         9FB86ZMXBlDlTpXSj42KOELnXT3jAs+CRFf8dlr/BNc+jFYwUz0tNksPzPLeEOXGrEf0
         +7l0K8rXKJQelssKXCItekQadZj/xMavcORrvpBaIyaH2O3c1NEf0ysoNtP6fqv4L/aE
         OA3KSvpdoRv3VMjN4cPGxArFkCxCxebFrzAsPE6CKZgr1oq0mpo29FIqsT56Ojjybhzz
         FzcrfJS7WRrn5WxiFN4T1ws08zNPixaC6qZvJBlbJFHGSUkPPxCf32gMV3WPQt2F8wbP
         nAUg==
X-Forwarded-Encrypted: i=1; AL+hErGp9i91TbKusK+w91sjeezxw+1fucfjQ7xLra4h8neCmpd7jQzbgjCxJFQhag8/SmCZrxt6faQpaFpfFMfq13Ge@lists.infradead.org
X-Gm-Message-State: APuU4Z+kiw6iGSjnwTfI7M/QU/OUXfbetYfgpUxVdsiLEIfgVniNXk4X
	v1XFG7ZxZ1smHUhKf0eh622avW3/MyT8BgBPgrUoMnP+3dnel4L7cZwgUgc4VaySvm3SboSqZ2F
	L7cv+uXf1JvMEOnkluh/C7eEwixay3aIVE4M5kwwF
X-Gm-Gg: AZFdTZeypbzNU9rjq+3LLZZi7dpxDTet50yFP/cKd9dJ1/nL+pWDartxZ+dDGlk7gW8
	3h1rqv02atRJQrYYQb7Pb7OFNSeLQA9bw8ipqz9Cf0v+37jquKkqUBsrcg01UIxYv9UU7ip0L4+
	m7HG+R/qR8W+vnLv1xRV4ICPfHnO+v2shJT5LWQBA3rmiwbFng3Lr9aEcY2i0+DkdG9fpEndoxl
	QMeZDCy85koTMntZow4NHfCLEEljPvUh5ZVip2vnVbXQdAKDxsG1q70fq0Xy66pIIueYtXWAmNw
	vwL3OYPRGugQHZhiFbGIAio0ApBozBLeZmkAdLEyDCEWxjAPqIGBjy0Q5i7LpgNovApndUFoT8+
	GlcfBhNLvFqKlqFZkWUSn7X31cKdqJtYOm+M1ZjEoBIE0g3VwvcOWzqOd
X-Received: by 2002:a05:701b:240e:b0:1b6:2c3f:d952 with SMTP id
 a92af1059eb24-1b62c3fda7emr4929753c88.7.1797289671392; Mon, 14 Dec 2026
 15:07:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com> <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
In-Reply-To: <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Mon, 14 Dec 2026 15:07:14 -0800
X-Gm-Features: Aa3M54rPZ-RvnPjEitC53twFchgQfIcdBC4kxVsd-QTYscZNBV6qNyCX-tCdUwk
Message-ID: <CAJpZYjWMi2MZEg1d_DaOqhhG0_y+h-PUNGRZimoTkBttV9Gqfw@mail.gmail.com>
Subject: Re: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
To: Besar Wicaksono <bwicaksono@nvidia.com>
Cc: Stephane Eranian <eranian@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, 
	"linux-perf-users@vger.kernel.org" <linux-perf-users@vger.kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, Matt Ochs <mochs@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150753_963500_1EE3F031 
X-CRM114-Status: GOOD (  28.75  )
X-Spam-Score: -17.6 (-----------------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 9:10=E2=80=AFAM Besar Wicaksono <bwicaksono@nvidia.=
com> wrote:
>
>
>
> > -----Original Message-----
> > From: Chun-Tse Shao <ctshao@google.com>
> > Sent: Tuesday, December 8, 2026 12:33 AM
> > To: Peter Zijlstra <peterz@infradead.org>; Ingo Molnar
> > <mingo@redhat.com>; Arnaldo Carvalho de Melo <acme@kernel.org>;
> > Namhyung Kim <namhyung@kernel.org>; Ian Rogers
> > <irogers@google.com>
> > Cc: Besar Wicaksono <bwicaksono@nvidia.com>; Stephane Eranian
> > <eranian@google.com>; Mark Rutland <mark.rutland@arm.com>;
> > Alexander Shishkin <alexander.shishkin@linux.intel.com>; Jiri Olsa
> > <jolsa@kernel.org>; Adrian Hunter <adrian.hunter@intel.com>; John Garry
> > <john.garry@linux.dev>; Will Deacon <will@kernel.org>; James Clark
> > <james.clark@linaro.org>; Mike Leach <mike.leach@arm.com>; Leo Yan
> > <leo.yan@linux.dev>; linux-perf-users@vger.kernel.org; linux-arm-
> > kernel@lists.infradead.org; linux-kernel@vger.kernel.org; Chun-Tse Shao
> > <ctshao@google.com>
> > Subject: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
> > hit/miss metrics
> >
> >
> > Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
> > rate metrics to NVIDIA Tegra410's uncore-ucf.json using
> > UCF_SLC_ACCESS_RD
> > and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabri=
c
> > (UCF) serves as the per-socket unified L3 cache.
> >
> > The metrics are placed in MetricGroup "UCF_SLC;l3":
> >
> >   ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
> >   ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
> >   ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).
> >
> > Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate t=
o
> > max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and
> > miss
> > rate stays >=3D 0% under counter multiplexing or boundary skew, while
> > keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.
> >
> > Signed-off-by: Chun-Tse Shao <ctshao@google.com>
> > ---
> >  .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27
> > +++++++++++++++++++
> >  1 file changed, 27 insertions(+)
> >
> > diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-
> > ucf.json b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-
> > ucf.json
> > index 9cb964f7c53d..8df2498da49b 100644
> > --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
> > @@ -760,5 +760,32 @@
> >          "BriefDescription": "Average SLC-to-memory write bandwidth for
> > remote memory, for traffic initiated by a remote socket.",
> >          "PublicDescription": "Average SLC-to-memory write bandwidth fo=
r
> > remote memory, for traffic initiated by a remote socket. Includes write=
-
> > backs, attributed as described for UCF_SLC_WB. Data-bearing snoop
> > responses to evictions by a home SLC in another socket or a connected
> > GPU's GL2 are not counted (see UCF_SLC_WB).",
> >          "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_accesses",
>
> This can be read as a count. How about ucf_slc_rd_access_rate?
>
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
> > +        "ScaleUnit": "1accesses per sec",
>
> Could we use "1requests per sec" to match the description below?
>
> > +        "BriefDescription": "Average L3 (SLC) read accesses per second=
.",
> > +        "PublicDescription": "Average L3 (System Level Cache, SLC) rea=
d
> > accesses per second across all sources and destinations. On Tegra410, t=
he
> > SLC in the UCF serves as the per-socket unified L3 cache.",
>
> Both descriptions can be read as accesses made by the SLC. May I suggest:
>
>   Brief: "Average rate of inbound read requests to the SLC (L3 cache)."
>   Public: "Average rate of inbound read requests to the SLC (L3 cache), i=
n
>   requests per second, across...
>
> The other two metrics have the same ambiguity. Maybe rephrase it with:
> "Percentage of inbound read requests across all sources and
> destinations that hit/miss the SLC (L3 cache) ..."
>
> > +        "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_hit_rate",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD,
> > UCF_SLC_HIT_RD))",
> > +        "ScaleUnit": "100%",
> > +        "BriefDescription": "L3 (SLC) read hit rate.",
> > +        "PublicDescription": "Percentage of L3 (System Level Cache, SL=
C) read
> > requests across all sources and destinations that hit in the SLC's L3 c=
ache or
> > in a peer requester cache.",
> > +        "Unit": "nvidia_ucf_pmu_"
> > +    },
> > +    {
> > +        "MetricName": "ucf_slc_rd_miss_rate",
> > +        "MetricGroup": "UCF_SLC;l3",
> > +        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) =
-
> > UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
> > +        "ScaleUnit": "100%",
> > +        "BriefDescription": "L3 (SLC) read miss rate.",
> > +        "PublicDescription": "Percentage of L3 (System Level Cache, SL=
C) read
> > requests across all sources and destinations that miss in the SLC's L3 =
cache
> > and peer requester caches.",
> > +        "Unit": "nvidia_ucf_pmu_"
> >      }
>
> Since hit/miss are percentages, how about replacing "rate" with "ratio", =
i.e
> ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio?
> And on the brief description, e.g: "Hit ratio of inbound read requests to=
 the SLC..."
>
> Regards,
> Besar

Thanks for your review, Besar. Please check the v2 patch:
lore.kernel.org/20261214230214.1487114-1-ctshao@google.com/
>
> >  ]
> > --
> > 2.56.1.987.g2ec0ab4260-goog
>

