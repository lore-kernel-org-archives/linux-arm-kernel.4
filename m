Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AF9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 23:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uWttXeHu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=oizPqUar;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrZpVuk6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=; b=uWttXeHuD1BH+F
	uWMYVPqcmQHjGUTf+qZNTBhr0AaQbff3yKUD+S5mKDlk39F4tCs5xyDEKvOi5l31rBgYlsiKdXyi0
	g6FG9WwlSBjnTzLNtkqHinaXxvFK6Zm3zZmFLMe1us17yG2zsOteoWfbFnayP+iIvpe8ZSTnQ39yq
	1gcTKuMaWLbEHVg3/W/Oj5chj4YkdAcd7j8y8MkRnmMp9zBte8I1QiBSECH+7a9/Myr9bSCAGkaiS
	chRIkY8XUUDY/0KCJQDAqUdDiKH+JFBCWXUVaLGssILFs6W+Rx/oMX6f7AxLFs/DD/Hm+9gzeAWSi
	ClT7s9OblgMh7rbrxukw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9hv-000000029eU-0jOm;
	Fri, 11 Dec 2026 23:07:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9ht-000000029eC-2I09
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 11 Dec 2026 23:07:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=; b=oizPqUarnw9bH4nAnOSFtVeoF2
	GnDTlQ4vBnMBP6lrqhZCPWRdFQyicIkIAxTA3RRW297AKQeNBAer8Bh/ysJXeXnPfXIkSxNXHkfSu
	GOGiCRf+BHWzmzMC7xJ2hbUVEim4tWsT2SvvARjzBYe9Hk+dT6Y2xBxTp0YIZMRMVYnBoC4dSUZ1g
	Sl5HOSvPeCetazDz7ZJ+iCy2Ee1gLFmorC8A2pF3iDS5LSg6VXjxTgxMWBYVV/7cOeUIB5nuzPREy
	V+GEvpSM0c2j34nO0bqq/nstfT27ty1aoEIeHPQcaUA5DRBQho8qJwyFq0VyOxtxbHwj1rjE3wemE
	rOLYxpYA==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9hq-000000038V6-3675
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 23:07:16 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1064759f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:07:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030433; cv=none;
        d=google.com; s=arc-20260327;
        b=pMv7Q4pozOUfiUfI2mqSSkCt6UYzi8SRJs8tGgodrT6e2R0FX3yWS6xNtECOHKYZjn
         XgPDIUmNc49WkFEP1/DkTuWNVBpKGJ/x98b20YIR21DTfUc7vsCLrFPZDycvEfir83YU
         YV5FXx7QmXfKndbew84MRiPyshMj/sTsKeVilqqCSfJO8Ss2+33zShow0IIGytQwnG11
         iiYbsahO69Tk1zbqBJFibUEBFxt2iRGLizhTR19qnKH3W4PFtIpRfeQiI2jhnBKEF8aD
         D9hTxsd6yOvl7gO5p1GrFNr1E8xpmD1hWZeKmuA3PMOxBXf2bFh9JTlCrpEj4/ClMgff
         1Rgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        fh=mxPF67V8ElZqNRyTpNj6O9ZMNGoNVXRqhfaaU7sOniw=;
        b=aWNdubh49CEbVS6RAs3Gn/tuYZGd9JfRSFljUd/wcsGVU5GAj0NZzwPcA9zJCXlge+
         UoWiKSjSQHNQAelgHv4ZBaTQvky0ujKzz+x5zlhpPZA7FVPVCMNiegiHREM4zugaUkNx
         DjJ77+nuIGpdWDAy+z8ez/AZUi7qgYXqNTaS6GI6eMGbBWM4UeQKhhMarzMwwWeESSRB
         LkvL2A+8207/r2/PRSuQCgHIHpyYyicmb54em/5f6XN0qqWuN2ViTr4sfKPvotj8Th9f
         1+UYNJLnLUXZeG7sRmmVKe5meJHkzmguM0PME0btrQz6GtO8yYbiWPSd+IW8f2C1gFbj
         /kEQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030433; x=1797635233; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        b=qrZpVuk6oS8LCQKDwFHnVe7KWPqJz38VBwnyrAV1FkAMQyRXQ/ET/DGHn5rlkGqJiT
         C7bt5VFqwFY4b9Enkq/WVNlBDtqtKOLGjNLs8FMge4WiuxryoFmYEgszUbzdRglq8hgF
         SR1ZECylguWnm6auEk4WUDbg/0Vc+pngU2xoDKuPQ7ei2lz0jZ9a32/+dbsA1k/pBFXL
         I08tCP2C5v5f/X6e+PphPlq0yb9e138urCTsmE7GOC2JTgviu19E5atkA9F41Maiqcbe
         pb3ZuIIRl8ZqwTSLOURgCkIUVffYPl5yIIVtAATenKk0ZuShnf6g37D6EALyLLdBaLDh
         PuYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030433; x=1797635233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpBhELa3d1Xd01bV6kvhZJ+uOQIHwOjDHIU9tp5yRTQ=;
        b=OrDNmDwzeAO1PbeCx8TJPHzGWIompVy6F57KuccRW0306qdoF26cSPObpujOAPkC6C
         gdDx8A0Avs2eLaNLPU0yvt0n/yosyJBSzWhzdHgh4STBHfA4b1psnlInEhK7nRxMRH4T
         /SnkOS/cyWewmWMAWZIlQt+t2bID1VVgn7wpYPseaPvA9deuuj3QcQfgxeGWGKCz4B0U
         Qf9KYLZmoTGmrKWPxjoi1j5kSPRJOJ7jrffMF39mUyAhlSyJUdCPiSmkpQQ+cP0vZ6oQ
         7/TS3vmIbLHVW7TFgJDMDEuPlaGIrWfAhMllDoVj88uG7jsVVMvQ+pIfhkobKBEK2mFj
         4xCg==
X-Forwarded-Encrypted: i=1; AL+hErF5zjrYv5XeEon0Ovihd4l3K4WQwg9LtUl8VYHHUxfa8kpJ0GM89XgEvILFsKzXtYB/eMp1IF4yYFTHn+H5rMuB@lists.infradead.org
X-Gm-Message-State: AB4q+uHhqnOFqZ8LklyKtkgZlpO/VYM1/of7bCc8RZlkoEkNOaU6WTvP
	ewPUAv7dhIi4iev/dTj1dIC/hXmrjM2eXrwI/YlwmJBwxf6y6kbytQpLZmFmFgWpuJ3phakSuH4
	Bn1JGtBCjyz6xet9MCdjQxmwUlYUCK64=
X-Gm-Gg: AZFdTZfbQ3klug4V6jWlDOCXt5K4QbjOqcarqYIxu+y+g31XHLRdUIebOxHXEWW1y/F
	XDClmvIXz/9Ep/taQBqZEcj8dkW5eanJObm2Y3qi8t+JDY8G1ZSLoJkJVR7XNZgICefE9wMucqO
	N9kqbb28OoCBi722S9WFv7HS5q7yTO6UMgTF+JeKmBi4CWFp9QjrWXCivehN9Bv/SW33b0LvZXa
	qlGiXpSDeNztF5x9SBHjYRu0PRSPdGfbS+dOFiY+7WA/fbCvJCWqZJ3ha6APc9PcjDAmc1D7ZrU
	FuueGTWRz06kd6S3iZC8rgvg2v204PAQ3smPHFziO4UY/zXcTfTAQa+jZnnKrU7YjXLrf+VTBZN
	6nkyPOMADitr54LuLcmj81FA7o/X8iLftlyamDR/T2oUKuKydu8+UdqHNjm9N3JpSDHqdgm+VXI
	ZP8Yv6I99tqC4Hc/j5JkuC1vXSLRVCPG+fCg3RqBHr
X-Received: by 2002:a05:6000:490e:b0:4ce:31be:15d with SMTP id
 ffacd0b85a97d-4e33ddecd6fmr8539038f8f.11.1797030432413; Fri, 11 Dec 2026
 15:07:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201230247.73877-1-andrii@kernel.org> <20261201230247.73877-2-andrii@kernel.org>
 <20261203141343.GA3019743@e132581.arm.com>
In-Reply-To: <20261203141343.GA3019743@e132581.arm.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 15:07:00 -0800
X-Gm-Features: Aa3M54oUAUgHIKX3mIZauGS0XHYedFJkPloUwbXWThFMRhXPjyIWduAxZaoVxhA
Message-ID: <CAEf4BzZw_j6eMiU57ORewuEYcyA=BSgzQM_8_t2hwg+TsBcPfg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v3 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
To: Leo Yan <leo.yan@arm.com>
Cc: Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-perf-users@vger.kernel.org, 
	peterz@infradead.org, jolsa@kernel.org, rostedt@goodmis.org, 
	Alexei Starovoitov <ast@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_230714_757958_67560454 
X-CRM114-Status: GOOD (  23.12  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:13=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Tue, Dec 01, 2026 at 03:02:45PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address.
>
> > Mark these regs on arm64 by setting pstate to PSR_MODE_EL1t, which
> > exceptions taken from the kernel never have (the kernel runs in EL1h,
> > or EL2h with VHE). For regs with that mode, kunwind_stack_walk() steps
> > to the frame record at x29 before reporting anything, so the unwind
> > starts from the LR saved there and regs->pc is not reported.
>
> I tested this patch and confirmed it fixes the issue.
>
> ...
>
> > +/* PSR_MODE_EL1t marks these regs for kunwind_stack_walk() */
> >  #define perf_arch_fetch_caller_regs(regs, __ip) { \
> >       (regs)->pc =3D (__ip);    \
> >       (regs)->regs[29] =3D (unsigned long) __builtin_frame_address(0); =
\
> >       (regs)->sp =3D current_stack_pointer; \
> > -     (regs)->pstate =3D PSR_MODE_EL1h; \
> > +     (regs)->pstate =3D PSR_MODE_EL1t; \
> >  }
>
> It seems to me that the issue comes from a mismatch between the IP and
> the frame pointer. Could we update the interface to pass them as a pair?
>
>   perf_arch_fetch_caller_regs(regs, caller_ip, caller_fp)
>
> I've read Will's comment on v1, so I'll wait to hear which approach he
> prefers. If go with this version, please feel free to add my test tag:
>
> Tested-by: Leo Yan <leo.yan@arm.com>
>

Thanks, Leo! Also a gentle ping to arm64 maintainers, does this look good?

> Thanks,
> Leo

