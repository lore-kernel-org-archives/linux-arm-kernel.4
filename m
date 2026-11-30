Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C186606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YkDJUJnK;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YWczOBeH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=; b=YkDJUJnKZKXp3W
	Tdmr0PN+g2NaRyZGCtaXfvF2skEgTQoUCs2uk9ImiWaeNE/i2IwC07zQ6nyJBz6o/d+dn5IwT0/v+
	0NWh2h1e1nS/5daA4ZtotPy2QF6shEd8lD6hr9djzpcCKyKu8SO3eHQrhq26mFzvpEBC/lwIfDjJQ
	XAyC0r94swq0DTZ3k20tV9+ubJqBbVmDx2x1b3miXTBqLkzoarc5ZOD2/rQ4aRNWJ9gjTtdsRnpyg
	Ano8kNnCY/QkU/limYeEspNFYm3NboQJ6FMmMtlyXuC47xMN/TEZmQ2Z2cWSPtcNUPgh41TtRMnFP
	UzLpsGZpF/jp9EWzE6Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvJt-00000003Tqv-3zhR;
	Mon, 30 Nov 2026 06:57:01 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvJp-00000003Tps-0EKa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:57:00 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-8253bc5a613so6409383a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021815; cv=none;
        d=google.com; s=arc-20260327;
        b=hQJVQIBzLQGVQL/Hs6efuTxGc1dG/Rixax6DQIIHXclKcqRrVaS29AmVUz2+KRxtuI
         3ivHqRbwwTYkx/ecZW8nEXzcuT4NPpEoRFxSL9Sf61FhoZ0FvSx0QufSCjIjdbIgmPHP
         S0voN0jEUmdzeRYCWHk6Shjs/SEQrupqOO1Rn0sKiQs81Q+C5IUAlElU78xlWVQkbogp
         Sntda//ZkfYT90Cjmbm+CXRU8nsdkYprVuIJxtj92t5y6F81uvn4OpTTB/DxakUXeccC
         HvlWrTs449kltTKxG/ksp1GdgScFNGXLlvihIH/+qV/CSGjzqvPkeYfBsVSAl6ooulKO
         TUQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        fh=g6UJZVjJsHtPF2Y5ZJYzqD2VGeYhqgf1N+xmFmv8wqI=;
        b=Oyv2bKwlDzG8ebOkLU2OAFsN8ucPijspOfXvtxzSDPupl70QT6IBJtG01kHStHmi46
         8FtwoMevtqOUFMI1NBC9Yz4112RvtMVyoescXrRwny1bjC2hrpBA/KU1vlx1jIVtLiEU
         W/YNqiGv5nwR2MhamVtT1P9LsiJnsay5dNgcYXw836+W8TYI59MkHF0K76s/o3p9rzpA
         0wOsGZqcc+/9Tj6LJ6n4LqnLKEtSUqUnzS4/kGWodtAjWo8lko3AWEyEprC5Mgmub+IE
         yOBqL7geJ/zm/q3GGC7p+a4reasMmsvoq71tbuqH1nlIxV0h1SAyW/KO6g7z5yyCXY8G
         zHJA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796021815; x=1796626615; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=YWczOBeHLmgiFdXsqGQ9dq12wLvhx+DTU1IIH8+koTSnEyDUj5GbT8rs6/R3c2e2A5
         0j6AdP3HcEiSL4MSphs7KIEZ8Rjpt6VjTt6Mwkn/XQTvM6VeP4vfhJanOxOQtVRvnfbp
         OZK3WIdKcXbO+GiAUgvLFA0W9ZreguOIs9DMRN8ROhC2TcJshH4GXR5MVd5czH35azXN
         G5ZQ5F9Hk2uSemUw4WEie0KJnBFd9k2cM5or05wktdzpe4B5cFRYMrKlTnqG/17T5WPy
         uPqLR2T7Rer5bsx9unMQFSf+v9JGrnbd8ZaZVi8cSApeFqd8PdYbAtng/s6V19D4rvIO
         C4+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021815; x=1796626615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=udnd7/l/gdxGj1+EusIXrv8r8/uxc2YAOFz41lOa1xP2rH292iMki0l7+cpRKa2H5O
         X5k2DINev7rs8jd0C2YYoSTCyAbGZCpwOC++tPH/OijRK8WJlQ2UjuiGINX2fNpl8b2C
         qT3GZsV4lIkvdN9zI7+tcqm71ZbH4WuV4BWnimja4QZgmiy3zIi/iEKS3YkPKD2WowMk
         ODMIIGBafI6exHMYhrMaz4nB5YO+2Ik7fXFkctBkkraEYDHXXLkq+e+ZGm3iSmiIfnOt
         S6tzc5GXML4qfV3b3jq8SJ09RmJ7WlyNzxzGtOZyPlratGQC5V+fNhsUCWI1UPdTt30S
         dhcw==
X-Forwarded-Encrypted: i=1; AL+hErFeVrpSqzgupXQqgMKFZg0gTxU10eFQjR53GYW3u+0JUlLlzK4Keavx4SaI+MWSasS7im5ounP2fZnJPrBlvmIF@lists.infradead.org
X-Gm-Message-State: APuU4Z9J4ph2dauomBWJNorOxk+8kw6a7+1sjPcY6u4Mml59Sxc4dhyD
	VtLJH+H36AUJPfZP7iwOR0/V9uWWxzjaK3hyDUC7kLmxlp5w+WdLV0Wjox8T8U9mqSEH2OeRdkI
	/u1sDtjOAXK21mRyN1seKpS/2YHwqR6WgGMbMayrUQ+1/YtKdih9IeAI8QQ==
X-Gm-Gg: AZFdTZfhqdaygnEN0pJ++QjgZ64XB/v28DGdIzGOm2YI6fVLDIqJy2YnkF2ThNXOUxc
	C5nEmgNeCoGrEv+SZZvC+nvctmVfhxXSeaLy9sHLIRPrNIYL61xbD/sqF67W3htOFC0Mwe24PT3
	zUpHvJr2fmn9kmeJaNLS+mCvRRJCnxgddIN6I4mbflJcB96vx577OjT71S8+TzIxkht98Ryicoc
	3uBN1RiRllQV6VH8wLpTBStxb92l4Uh2ryDrdum6ZNQTddkN1XMhsdThiSU0lER2mh3CFJA4H/G
	tOL0y5BV8XvoQNFOFnSGJvBg4jpWD1n9gxhZZp3TlykShSjh8olRxkHJtou+x6FGLIN2Kgt1AsG
	L9DHU4WJSTkSIwUIi2Q4SBmFPIh1+27e5bjZ957/wlKQ=
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id
 46e09a7af769-863159e0b2emr31696005a34.17.1796021814725; Sun, 29 Nov 2026
 22:56:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com> <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
In-Reply-To: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 14:56:43 +0800
X-Gm-Features: Aa3M54obQp_U2UsdgYDIe_2iEx-tI5qYZVCcRNBwfWVIIYS16lsNHrBr34E85OI
Message-ID: <CAEEQ3wkhVy1Zo5pW_JMi7tC+CJ0dzwe+v_DscZNVToyybE+rRA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	shuah@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_225657_414954_8080676C 
X-CRM114-Status: GOOD (  33.01  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jinjie,

On Mon, Nov 30, 2026 at 2:15=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
>
>
> =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> > Some resource controllers can accept a wider request-ID namespace than
> > the number of configuration entries they provide. Arm MPAM PARTID
> > narrowing is one example: requests carry a PARTID, while an MSC maps it
> > to a smaller internal PARTID table. A future RISC-V CBQRI backend is
>
> We have been working on narrow partid  for a long time. Could you please
> drop the patches related to MPAM narrow partid?
>
> Link:
> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.co=
m/

Thanks for pointing me to the v10 series.

This RFC focuses on the generic resctrl logical-control-ID framework.
It is not intended to modify or extend MPAM's Narrow-PARTID
functionality itself.

The idea is for generic resctrl to provide a common lifecycle, with
each architecture backend integrating according to its hardware model:
x86 retains its direct-index behavior, MPAM implements the
mapped-controller interfaces, and a future RISC-V CBQRI backend can
use the same framework.

The current series is based on next-20261127, which does not include
the v10 patches, so the MPAM backend changes are implemented against
the current code. In a subsequent revision, even if v10 has not been
merged, I can use it as the base for the MPAM part and rebase this
series on top of it.

Thanks,
Yunhui

>
>
> > expected to need a similar mapping from request RCIDs to controller-loc=
al
> > entries. Resctrl currently uses one ID both to identify a control group
> > and to select its hardware entry, so the smallest table limits the numb=
er
> > of groups exposed to user space.
> >
> > The framework uses a logical control ID in generic resctrl while each
> > architecture selects a hardware entry according to its own model:
> >
> >                          generic resctrl
> >                         logical control ID
> >                                 |
> >              +------------------+------------------+
> >              |                  |                  |
> >             x86             arm64 MPAM       RISC-V CBQRI
> >         direct index        MSC mapping     mapping (proposed)
> >              |                  |                  |
> >        hardware entry     internal PARTID    controller entry
> >
> > Without controller-local request-ID mapping, the same request ID direct=
ly
> > indexes every controller. If g1 configures only A and g2 only B, g1
> > cannot select its private entry in A and B's root entry while g2 makes
> > the opposite selection. Each group therefore consumes an entry in both
> > controllers. Controller-local mapping makes these selections independen=
t,
> > so A needs entries only for the root group and g1 while B needs only th=
e
> > root group and g2.
> >
> > This series gives control groups logical IDs. A new group initially
> > selects the root policy and consumes no private entry on a narrowing
> > controller. Its first explicit policy write allocates and programs an
> > entry only on the affected controllers, then publishes the
> > request-to-internal ID mapping. Controllers that have not been configur=
ed
> > continue to follow the root policy. A same-value write still creates a
> > private policy, so a later root update does not change it.
> >
> > Entry reservation is completed before a multi-controller policy update
> > and mapping changes are published only after the entries are programmed=
.
> > Group removal maps requests back to the root entry before an internal
> > entry or logical ID can be reused. CDP keeps separate data and code roo=
t
> > entries so the default policies remain distinct.
> >
> > Identity-mapped architectures retain their current behavior, and I/O
> > allocation continues to address a hardware entry directly. The generic
> > framework supports both direct-index and mapped controllers. The RISC-V
> > backend itself is outside this series.
> >
> > Base: next-20261127
> >
> > Yunhui Cui (13):
> >   resctrl: Introduce interfaces for logical control IDs
> >   resctrl: Add prepare, commit and abort hooks for control updates
> >   resctrl: Add a release hook before logical control ID reuse
> >   arm_mpam: Record PARTID narrowing capacity per MSC
> >   arm_mpam: Select PARTID narrowing per component
> >   arm_mpam: Add an internal PARTID allocator
> >   arm_mpam: Add request-to-internal PARTID mapping
> >   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >   arm_mpam: Separate request and internal PARTID limits
> >   arm_mpam: Map CDP data and code defaults separately
> >   arm_mpam: Add kunit tests for PARTID narrowing
> >   selftests/resctrl: Add a test for control ID allocation and reuse
> >   docs/resctrl: Document logical control IDs and hardware entries
> >
> >  Documentation/filesystems/resctrl.rst         |  88 ++
> >  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
> >  drivers/resctrl/mpam_internal.h               |  25 +-
> >  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >  fs/resctrl/ctrlmondata.c                      |  28 +-
> >  fs/resctrl/rdtgroup.c                         |  18 +-
> >  include/linux/resctrl.h                       |  17 +-
> >  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >  13 files changed, 2470 insertions(+), 62 deletions(-)
> >  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >
>

