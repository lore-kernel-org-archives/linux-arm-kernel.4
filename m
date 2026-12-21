Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649E7606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VQ/mIHjj;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POsK/8vb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=; b=VQ/mIHjjd9ZJOj
	HhhPADldrbGOuoqlsD4jOUbueZTDyKTu6S6xd0c3xXumemc3kdUS5ngmNyrJfWimIDxR6y8G27IIw
	1hpuGNpX8oKMVf8wmDdQdgJSxfix9qDd9mTbdn0Ngd4Whd4QuW3opq7wTosOS5isg1y6DRhwtcNNy
	x6VP5XxF1pCf+a3YRfXz8DcTnCJ1GoxGv3hTBDkv2ds8bEJHTz6K4LnxqCZKPHMQqg5ZVjg4cZtza
	Y+/md3zbuZWOGUviaLIED5lMTPEmBvhMu15cfR7XXadUWL+ErkTuPq2RhaFicVCfhvtn5K9+yvF+O
	wcqFhAd8FhLMbCA/HCHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2v-00000007uyQ-11zJ;
	Mon, 21 Dec 2026 11:59:17 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1H-00000007tQQ-20Mu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:38 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4732705a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797854253; cv=none;
        d=google.com; s=arc-20260327;
        b=qRB7K3cmEsiNjGUjKPDd53FNyeZlK+ESI8M8zrwpOTpy1dmNK9DGKe0VnhtmFHse2v
         vMFxiNkCT9TdTJB3M8VrteUDHb6bnff/1z7boC7BesWWzKd1dJrBOuTb1bv14jlVJ31U
         zxvFJjHojs9sPefvC6R84yxHtuuJrND3AqAGwY8ylZ6QWv/0IpVTK4li2lwGC90PrNKv
         scVFpg6ZzMLt9lH51+VocQGqc/Hm6hSB++EsVEkXUnpOr1XIrAfCYdpQLa5Vxpqq9Eey
         7PVucpjnu+UojhpmFzEHRuDuZLYheHt7tMhIGB3+cNk4orZp4nY/vgKqxsYq5o9r3WQA
         hgfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        fh=mBeyxb6zxTQl2OIvG3Q2NymsOgSbNB3sc7EDldlWnNI=;
        b=ShJ+J40z/lyKjzbCsuGHEspAYcgJHrhq7/TWJMVS/V3dTkov4gK/rA6D20lGgw8ugI
         v6Kc9m+Dhiq3ioOIqAo2YHXHUfFktuGYdgJm9TKQNTKiKb1K3+2vZizSvbEH5xek1T2m
         AeCLPqXR5YDsxBPufXfLzMJa7UG/4H4lTZq3qPOCQM7/F5HVeleh2IH8SmVOAr3TgGX0
         1itTtu8NanYpyooUo+t7Z1FVO0VSQZQuijc/kZo63vc3di6vPJr9pw9KNLa8LyH4/4ng
         OuWyl14RprpI7zwMCWgzsZvrBYs6lV4V0COwbd7pB1zJydFeqzWrRwYlI9MmxHRpBgEf
         sdAQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854253; x=1798459053; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=POsK/8vbpSwtxd9dcwgaa1cFe5DKpGtRcyNYR0NO6WAQcMc7hqiSVprQ+zQkRmhAWU
         fE8mINLwQRMkocKX0aY+y+BBCS9NIogGoU85NWVeLTtvShfUpn8hydVNyyUYmT4n/ZPM
         lEpXzJ5eNyohEGvQdrWaEjlejjKFRrIEgvHnIrnS5Kf0oBFk/R5eM2t84SUv4dl6Eq4+
         wYMO2MvtKfsov5G3GJ0hjDnZsAEdgA/+C33hTWipm0zzxjT1end5FI+7akpn76buty2s
         SsqGEetoRRqdfELsH/q8EI51s8zRgRO2C+lVAppK+YzlD/I8oSMgsvu9CAIHoYaNtmJd
         0Wyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854253; x=1798459053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jC8FQ8JvjwfayeoKJHGB3wE+8slbIMe/BOlerV+qdII=;
        b=fTVqWEWIk8mo0IuVaLe+oibdaV5wHz90bPhwVxTrp0ZIljUNw5l86VjiWhbsJnOW9Y
         Hyua5rtPo6X9cmt2KRDO4QRqBzpCiehFCFqROPlGNULIka8xrGFfq9C1dOrRHuwGnwAb
         4vCd3xX3mnBulHdvD+XkUhmNdXgWGiOTkSs01NyHB4d0UC7JylhJR3vUm6rsUcTLH6Uw
         tNkMyQcLg+ojur2xEFTCY08nhmcSu+OHKXdwblaULYo7dEzfA0Vd0HF/xvE4qC04kdO4
         ct3/98LOePljOXDFuqpdFdjSVZXO0Olu/ulCnlrI1JACgaceEsGCntd3t0U7jTblrblR
         VDyg==
X-Forwarded-Encrypted: i=1; AL+hErFcLAkC8RAJHeE4/dWh14wZs4joFuvG6DHsDfVUJCZSzpwhx6vOIH9g+4fsrAQpeblDg3MxCYPkS8HDDx4AbOOz@lists.infradead.org
X-Gm-Message-State: AB4q+uGf29gZpV5HARqsGaWqOrz/9tzRSwHk1rTGjo6gkKblXxaeTUoG
	00mwcQjkCl8UoQSE3HwxgeKSFUTditlQ9G9O0dQu92groUkoEAcQ3G8zpRMVpPeap0g0XpqPuR6
	pOkuF0Z0xlFPBySUol7vrfG+SJlDiWEc=
X-Gm-Gg: AZFdTZegyZBOyouyRNi+JcgaJ6nW8NOkrlr2yWu58gLM7Cvtux644x6KUToQhi9AAsB
	LIQspt/qCQH3nf4ephO8QipG5plt7I69W58qZrumQxZWYSvVcwAWA2Rla6xHNLr2+DLOjYUYy+X
	oa/gGBTtZY+wnfWM5devvsxAnmM3TPH5yZnxQE+vRyybXdIv0pBvgQuItQpNMuEdd7KI2J1fNo7
	TRB+1BKWFgAsO4u5v7sLSTXhcgFVFZt8KYBFadiU7udb7/Au6WQvigyl3NsF1hnmBOgcnMXR1nO
	VBcqxn5oVR6cEYdlOP5lKBj1h3xDFN3IxUz1q/UDqix/G3UXzvdz7Jn/+5EQPHxlbUX3bc3P/Du
	3f23V3vor2KKg40XPBJTL9OpWTw+xYNPkw9ZIH7mhfCuPANKDSBLblu9FMB+guwJ92TTQ/D6g8A
	==
X-Received: by 2002:a05:6402:2488:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6ce612ece57mr3260828a12.2.1797854252948; Mon, 21 Dec 2026
 03:57:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260810164622.1829843-1-puranjay@kernel.org> <CANk7y0ixo5a3Vfzj_HVhVHRNce2Rsit4pP27GCtXd4jHHzmiKg@mail.gmail.com>
 <CAEf4BzapC=7YM2QLMyKKfyOWGgBTfEJmPPN8e9Jf5xT9SutBTQ@mail.gmail.com>
 <dfa8362e-0dad-4f23-9d2e-dde03cb5facc@linaro.org> <CAEf4BzZ=ahQNtA-1KdZFRONXMOEkV9Nb1OUY==JRQCarkbMM0Q@mail.gmail.com>
 <5c7f4a5f-fe5e-4367-9c60-86f1818346e8@linaro.org> <20261126180214.GB809232@e132581.arm.com>
 <9a471409-04c2-4f6e-aec9-0b23bb9b69f0@linaro.org> <20261127111128.GB861809@e132581.arm.com>
 <20261127112426.GC861809@e132581.arm.com>
In-Reply-To: <20261127112426.GC861809@e132581.arm.com>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Mon, 21 Dec 2026 11:57:21 +0000
X-Gm-Features: Aa3M54pR-76Z5RdDw7DraGuD4p1L1TbjmqK7WvCRPT23vb1v0mHZcE6XGuN16Y4
Message-ID: <CANk7y0hknQTKYwak=nEq0SWVUHQky3hY7Bq3AyS7fD4jm7sYjA@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] arm64: Add BRBE support for bpf_get_branch_snapshot()
To: Leo Yan <leo.yan@arm.com>
Cc: James Clark <james.clark@linaro.org>, vladimir.murzin@arm.com, 
	Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>, bpf@vger.kernel.org, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Rob Herring <robh@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Shuah Khan <shuah@kernel.org>, 
	Breno Leitao <leitao@debian.org>, Ravi Bangoria <ravi.bangoria@amd.com>, 
	Stephane Eranian <eranian@google.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, Andrii Nakryiko <andrii.nakryiko@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035735_539665_5FF8C89D 
X-CRM114-Status: GOOD (  18.64  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 11:24=E2=80=AFAM Leo Yan <leo.yan@arm.com> wrote:
>
> On Fri, Nov 27, 2026 at 11:11:28AM +0000, Leo Yan wrote:
>
> [...]
>
> > > If any sampling BRBE event gets scheduled then the snapshots just sta=
rt
> > > skipping and returning empty.
> >
> > BPF program can be attached to interrupt handlers (even it can be
> > attached to PMU interrupt handler). As you suggested, we can use per-CP=
U
> > flag to return an empty snapshot for the nested call.
>
> I should have distinguished the two cases in my previous reply.
>
> BRBE driver could return an empty snapshot if a sampling event is active
> on the CPU. In free-running mode, a nested call could do the same while
> another snapshot is in progress on that CPU.

Hi Leo, James,

Thanks for catching the PMCR_EL0.E problem, and for the free-running
idea. Not having to mask NMIs or stop the counters is much simpler,
and It removes that problem too. I'll work on it for v7.

Mark, Will, Vladimir, before I respin, could you say whether this
direction works for you?

Thanks,
Puranjay

