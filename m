Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E01606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhVghkqF;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fxO2k8EG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=; b=dhVghkqFBIwLnG
	+wW8SaAdyEjTOBFRMDhZyPCcUoWKFA5ybRarvGEqjAaHjKe6233NX+wZPyqkOWBcR+Gu2J8v2vKx9
	whKiLfSswSC2ZJjxXW6Z07dGPB9hzF1Q9YEtrmjzNM/ry5lDt9IWwn7X7Vp8ZFCtfDptdbBWZ5P2o
	MfJUfFQ+4lKtk8m3b9TAXyLMSed8WrBHP905YAZlgtFTPleREsBoftTHjAZKIatNE/k/tEYmC9bAg
	yTwOsoLD41dPrnxmrtfWyZmc/rmupUOuoew6/YmQICBTkabXkAFFtlecIIiJ455q42sdL/OSeJgxx
	WG/RlumNGeQ/17gsE79Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY256-00000004peZ-1tc4;
	Mon, 30 Nov 2026 14:10:12 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY250-00000004pcm-1KoZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:10:10 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-862bb0a189aso4491204a34.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 06:10:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796047804; cv=none;
        d=google.com; s=arc-20260327;
        b=qbz5g1kMvnEBZlFhOkV471kvEevv10htKDi9xXnRuCIk6f/t1MeQ5aVW+P62B10Odn
         GHYY4By6lKAHsEBiiIJO3lsT7VlIKnax1NrYbXVOR6wwdj7iWr5mIczewnChSc8haeYQ
         eLZR+Z9DcMsIkbw2aze8Ig2KvlWSfOlaIEkvhaMwOKSWcQ3HJoQE/ONCbSA8+ubBKwPM
         VLqX7NwyXAnbTnE6SakJqen05wGYCCzYeNl7amgXxqNnO+nQC+x1ZMrFC0dfpe5FSaHZ
         ruttjT1WhCwnyZ0mytlJFx0JRKHScovmCKNuYOaUDueOUZ53vqefmZn6AMy/yZlkgfkv
         W3Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        fh=35cnVYwtWl1tgL+qoDxu8cV+k6rPievPAKBPB/NJ/iU=;
        b=A28uKybi0GbVClSYJwqwqx8r2+QsHF1L1xoF1wlqpy3b0m/4HIzyy2P82bEVmrJ+ob
         X4HQUQGV3IIRNF7GXfdeorlQOlVCVOVZQPbX8V2ruS//KvNlWc7X1rT/bBZ+2SXd2usG
         UpglGWKD8du594bX1PVqY+5TKrrXdfpwSbgfeiWlXm1Ig5QkqAA5ot1ocj1se6tAxpLd
         Gm6Te1i3gx6XO37dxzESH804oYZE+PwhFK4mDx71xvW6m/qglzWfqNQkM/N3ZyiWdRNw
         w/f/3Qm+TrQAsviMp57uXrfy+2jDyADxJh2GR9RkxwhK183ths5bLzO5JMokO7kcbTtW
         qfXg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796047804; x=1796652604; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        b=fxO2k8EGyVTZRohS5InTzyzm2ofPAqqELfw3y1UvK0DNGuy/jeF/gDkF4Qm3OMlClr
         VThEtajgEhWnsDh0Yag0f5cEJJBKeiyg2MHo6BHOJHN+JztYP1ouLb29v1BnBwPSkxdM
         2r/YM/N2j1LgnL7YyAOH3n15EFDqIzODbHrszvd3IPl6UmYqhM8cwG56YR36aBEU2to2
         DfeYGv25TUN3kM5x2yG+xmoV9tRGYvNF1Upfpb8nPHsXRBE31jnFmmrdu0Uv6dYxTLmv
         ea9rk/j6IyUf1izchSceiGYicaFJoSZ/Y+M33sVWIeabYQMWGqobx44Eu8zXiRBFSQ5P
         mx/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047804; x=1796652604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSwE06Q5bCdNRDKCz0yQZxvN6HocY2elcFOoCwnovr4=;
        b=1vYu+zAGgmQuuy6niLf5EhucUmis840FCLt/pxe+3jWbVvYuBZo5tNTc8WxdEEbNWz
         J7IpZMpWpOBopZ2nDCyb8evVCfyIMjoxFCRLWgAjNWqY7ZlMij4iQ/d/yKUiClVWuzr6
         Sqc2DOF4xaheOK4StN/bCwfBASt0pqjZ3Dj3yGBhfWzTL5CxWY5r7SwGbzV8SG3CxYRM
         TZowzPJ9vO7Kx8LYAe8+PakD5eyhN63mawVn3zpjFfNPbhhem9pvHc5z4qT/OM0m0nHV
         SW8dMPJwKvQBGb2OIWI/QF6kxBDJ8Y45kHof5Nk9W7882UspEjfNV0WykVcaKAB7NcJG
         spoA==
X-Forwarded-Encrypted: i=1; AL+hErEj46yM+Jl4XsKuGG8TNFHkmnO1JhIijyrZsVD72YK7X4hv0E9Cp87Ivsf6NfpB7Qh/HPXIssWlcXOiDTsdEqDS@lists.infradead.org
X-Gm-Message-State: APuU4Z+hJRDAVuM4AAHCAj9Qd0JGl5QBDoROeDz2ePnROTkwFO9+Ux4j
	s5A3AzIogj+9UVZeFmrDDTii5TbjgerzhVmkqOzOiXPfjrmDbTnra24g/IIoYZcHVGQ/0pNqis2
	WZxnVTMhJrn40ywivSLfeA5c0VljYYw5bQr7Ogj+bPg==
X-Gm-Gg: AZFdTZfDEc3NY1b44s3y70bzkG+WSiy4l1vPJH/eFXDm9tVyZY1IMLQqopfjn+MTqXo
	3GxfiKtb9vwLHliDY2Q4lC7Re748QGM7LoCE0swFpmEPNCVZkNwBVQ7eD0X+TffAs/H2tEq7l3n
	Sq7mmlHmmxLOYtlyFQ4HzNuSSx+KH7ZxNVGrsDpNL512YzPIEPI4lsF7fzCH21gLOiD1+GeGmi9
	/v6OlMFbDIwlEzQ6PXbxRRurtUrItXIVxL9CCflJAjRnsO38vYi6E/oZs7IxdTVgxYozHlVwbxh
	GAWPbytGYVv6Fev661XCLr6if4hoLveAJaUtsJiY1v83Mrdul/sEGEiE6/0GfdtDofBKjvJAOUF
	Yw5gGQYB5a1n+kTMDr2z2KD/66W/aldZbLAEEMJn0ePw=
X-Received: by 2002:a05:6830:34aa:b0:862:b979:866e with SMTP id
 46e09a7af769-86315674ddfmr41095171a34.12.1796047804163; Mon, 30 Nov 2026
 06:10:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
 <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com> <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
In-Reply-To: <668e9486-6671-42c9-a2f4-ff1149e40b4e@arm.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 22:09:52 +0800
X-Gm-Features: Aa3M54pFVx5CxMWArrtKDkrjvHdVuGY-3IqTSY5J80wGedreBnSQIYN9brcSoXA
Message-ID: <CAEEQ3w=LN-Wo98Gqn6mTTbCRCtiwiTDfRZe7VN46BDCqgRFPxA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Ben Horgan <ben.horgan@arm.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>, tony.luck@intel.com, reinette.chatre@intel.com, 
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
X-CRM114-CacheID: sfid-20261130_061006_672753_0F115592 
X-CRM114-Status: GOOD (  58.07  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

On Mon, Nov 30, 2026 at 7:22=E2=80=AFPM Ben Horgan <ben.horgan@arm.com> wro=
te:
>
> Hi Jinjie, Yunhui,
>
> On 30/11/2026 06:15, Jinjie Ruan wrote:
> >
> >
> > =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> >> Some resource controllers can accept a wider request-ID namespace than
> >> the number of configuration entries they provide. Arm MPAM PARTID
> >> narrowing is one example: requests carry a PARTID, while an MSC maps i=
t
> >> to a smaller internal PARTID table. A future RISC-V CBQRI backend is
> >
> > We have been working on narrow partid  for a long time. Could you pleas=
e
> > drop the patches related to MPAM narrow partid?
> > > Link:
> > https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.=
com/
>
> As I see it, there are 3 different options for the use of PARTID narrowin=
g:
>
> Static mapping.
>
> A static MPAM PARTID narrowing mapping. Jinjie's existing PARTID narrowin=
g series [1], is the latest
> posting on this. This is an internal mechanism to the MPAM driver to prov=
ide more RMIDs to resctrl.
> The MPAM driver uses (reqPARTID, PMG) for RMID and intPARTID for CLOSID. =
This works, without
> altering the user interface, resctrl itself or the interface between resc=
trl and the MPAM driver.
> James also has a prototype branch [2] which has some known problems but d=
emonstrates that only the
> MPAM driver needs to change.
>
> At components without PARTID narrowing non-aliasing controls have to be h=
idden, e.g. any MIN or MAX
> controls. The number of controls needs to be sanitized to the smallest nu=
mber of intPARTID in any MSC.
>
> The static mapping is useful for existing systems without many PMG in har=
dware and that don't have
> important non-aliasing controls on the MSC without PARTID narrowing. If m=
onitors just match on PMG
> rather than (PARTID, PMG) as will mostly be the case in MPAMv2 then the s=
tatic mapping doesn't give
> us anything over the default MPAM driver policy of a 1-1 static mapping.
>
> Dynamic mapping.
>
> A dynamic MPAM PARTID narrowing mapping. Again the MPAM driver uses (reqP=
ARTID, PMG) for RMID and
> intPARTID for CLOSID but it changes the mapping at monitor group creation=
 to allow more flexible
> placement of monitor groups.
>
> This was prototyped here [3]. Similar to the static mapping in that it pr=
ovides PMG constrained
> MPAMv1 systems a way of having more monitor groups. resctrl would need to=
 have an arch hook to call
> into the architecture on monitor group creating so that the MPAM driver c=
an create the mapping.
> Similar to the static mapping, the non-aliasing controls at MSC without n=
arrowing must be hidden,
> the same intPARTID sanitization is needed and is only relevant for MPAMv1=
.
>
> User-controlled mapping.
>
> The MPAM driver uses reqPARTID for CLOSID and lets resctrl control the ma=
pping.
>
> To make full use of MPAM PARTID narrowing the mapping of the request cont=
rol ID (reqPARTID) to the
> internal control configuration (intPARTID) would need to be made visible =
to the user. For each
> resctrl resource (L2, L3, MB, MB_NODE)* there could be a set of internal =
configuration, e.g. for L2:
> red, green, yellow and for L3: owl, robin, nightingale and for MB_NODE: w=
olf, dog, fox... The
> internal configuration would determine the actual hardware values, e.g. r=
ed could be the cache
> bitmap L2=3D0xff00. And in the schemata file you would specify the intern=
al configurations, e.g.
> L2:0=3Dred;1=3Dblue
> L3:0=3Dowl;1=3Dnightingale
> MB_NODE:32=3Dwolf;64=3Dfox
>
> *L3 and MB will need the same mapping if they are backed by the same MPAM=
 class.
>
> With a user-controlled mapping there is no need to sanitize to the smalle=
st number of intPARTID as
> each resource/mpam component can have a separate mapping. This allows hav=
ing a heteregeneous number
> of controls at different points int the system. Non-aliasing controls, on=
 MSC without PARTID
> narrowing, don't need to be hidden.
>
> The user-controlled mapping still makes sense when RMID is not scoped to =
CLOSID and so the only one
> of these proposals than is potentially useful across architectures. It is=
 however a big change to
> the resctrl interface and would need some good justification.
>
> From an MPAM driver point of view the static mapping makes sense to conce=
ntrate on first. Any
> changes here can be fully within the MPAM driver. After this we can consi=
der whether a dynamic
> mapping would be useful or if a user-controlled option supersedes this. T=
he MPAM policy for when we
> make use of the static mapping and if we need any flags will need to be c=
arefully considered so that
> we don't make future options harder.
>
> Yunhui, does your series fall into one of these categories? I haven't loo=
ked in any detail but it
> looks to me to be a constrained version of the user controlled mapping. W=
hat's are the motivating
> usecases for this series?

Thank you for laying out the three options in detail.

As I understand it, the existing Narrow-PARTID work primarily uses
additional request PARTIDs to expand the monitoring-group namespace.
Please correct me if I have misunderstood or missed anything.

The use case I am trying to address is the control-group limit imposed
by the smallest internal PARTID table. Consider a simple example where
the request PARTID range is 0..31, and both A and B support
controller-local mapping but have different internal table sizes:

Controller A: 32 internal entries
Controller B:  8 internal entries

The control-group ID is currently tied to the hardware entry number,
so the whole system is limited by the smaller table:

num_closids =3D min(32, 8) =3D 8

This allows only the root group and g1..g7 to be created.

Under the current model, g8, which uses ID 8, would need to select
entry 8 in both A and B. A has that entry, but B does not, so simply
increasing num_closids to
32 would not be sufficient.

Similarly, if only B is configured for g1, the desired result would be:

A: g1 -> root entry 0
B: g1 -> private entry 1

The current ID 1 instead selects entry 1 in both A and B. Although A's
entry 1 can be initialized with the same value as the root entry, it
remains a separate
entry and consumes capacity.

The approach in this RFC is to treat the resctrl control ID as a
logical ID. On controllers that support mapping, all logical IDs
initially map to root entry 0.
Creating a control group allocates only a logical ID, and a private
entry is allocated on a controller only when that controller is first
explicitly configured through schemata.

This would allow g1..g7 to configure only B and g8..g31 to configure only A=
:

Controller A:
g1..g7   -> root entry 0
g8..g31  -> private entries 1..24

Controller B:
g1..g7   -> private entries 1..7
g8..g31  -> root entry 0

In this case:

A uses the root entry plus 24 private entries: 25 entries in total
B uses the root entry plus 7 private entries:   8 entries in total

Neither controller exceeds its local capacity, so all 32 logical
control IDs could be provided:

Current:  num_closids =3D 8
This RFC: num_closids =3D 32

My intention is not to expose internal configurations to users. The
existing control-group and schemata interfaces remain unchanged, and
the kernel establishes the mappings in response to policy writes.

Controllers without mapping support would retain their existing
limits. The intended change is only that the internal-table size of a
mapped controller would no longer impose a global limit on the whole
system.

I hope this clarifies the use case I am trying to address. I would
appreciate your thoughts on whether this distinction makes sense.

Thanks,
Yunhui

>
> [1] https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawe=
i.com/
> (Same link as in Jinjie's message)
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/morse/linux.git/log/?=
h=3Dmpam/narrowing/v0
> [3] https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@huawei=
.com/
>
> Thanks,
>
> Ben
>
> >
> >
> >> expected to need a similar mapping from request RCIDs to controller-lo=
cal
> >> entries. Resctrl currently uses one ID both to identify a control grou=
p
> >> and to select its hardware entry, so the smallest table limits the num=
ber
> >> of groups exposed to user space.
> >>
> >> The framework uses a logical control ID in generic resctrl while each
> >> architecture selects a hardware entry according to its own model:
> >>
> >>                          generic resctrl
> >>                         logical control ID
> >>                                 |
> >>              +------------------+------------------+
> >>              |                  |                  |
> >>             x86             arm64 MPAM       RISC-V CBQRI
> >>         direct index        MSC mapping     mapping (proposed)
> >>              |                  |                  |
> >>        hardware entry     internal PARTID    controller entry
> >>
> >> Without controller-local request-ID mapping, the same request ID direc=
tly
> >> indexes every controller. If g1 configures only A and g2 only B, g1
> >> cannot select its private entry in A and B's root entry while g2 makes
> >> the opposite selection. Each group therefore consumes an entry in both
> >> controllers. Controller-local mapping makes these selections independe=
nt,
> >> so A needs entries only for the root group and g1 while B needs only t=
he
> >> root group and g2.
> >>
> >> This series gives control groups logical IDs. A new group initially
> >> selects the root policy and consumes no private entry on a narrowing
> >> controller. Its first explicit policy write allocates and programs an
> >> entry only on the affected controllers, then publishes the
> >> request-to-internal ID mapping. Controllers that have not been configu=
red
> >> continue to follow the root policy. A same-value write still creates a
> >> private policy, so a later root update does not change it.
> >>
> >> Entry reservation is completed before a multi-controller policy update
> >> and mapping changes are published only after the entries are programme=
d.
> >> Group removal maps requests back to the root entry before an internal
> >> entry or logical ID can be reused. CDP keeps separate data and code ro=
ot
> >> entries so the default policies remain distinct.
> >>
> >> Identity-mapped architectures retain their current behavior, and I/O
> >> allocation continues to address a hardware entry directly. The generic
> >> framework supports both direct-index and mapped controllers. The RISC-=
V
> >> backend itself is outside this series.
> >>
> >> Base: next-20261127
> >>
> >> Yunhui Cui (13):
> >>   resctrl: Introduce interfaces for logical control IDs
> >>   resctrl: Add prepare, commit and abort hooks for control updates
> >>   resctrl: Add a release hook before logical control ID reuse
> >>   arm_mpam: Record PARTID narrowing capacity per MSC
> >>   arm_mpam: Select PARTID narrowing per component
> >>   arm_mpam: Add an internal PARTID allocator
> >>   arm_mpam: Add request-to-internal PARTID mapping
> >>   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >>   arm_mpam: Separate request and internal PARTID limits
> >>   arm_mpam: Map CDP data and code defaults separately
> >>   arm_mpam: Add kunit tests for PARTID narrowing
> >>   selftests/resctrl: Add a test for control ID allocation and reuse
> >>   docs/resctrl: Document logical control IDs and hardware entries
> >>
> >>  Documentation/filesystems/resctrl.rst         |  88 ++
> >>  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >>  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++=
-
> >>  drivers/resctrl/mpam_internal.h               |  25 +-
> >>  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >>  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >>  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >>  fs/resctrl/ctrlmondata.c                      |  28 +-
> >>  fs/resctrl/rdtgroup.c                         |  18 +-
> >>  include/linux/resctrl.h                       |  17 +-
> >>  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >>  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >>  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >>  13 files changed, 2470 insertions(+), 62 deletions(-)
> >>  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >>
> >
>
>

