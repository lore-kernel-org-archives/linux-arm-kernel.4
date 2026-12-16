Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3C1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AFSC9eU2;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KF8nYjEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=; b=AFSC9eU2o8BwMf
	/m8nv6qBPr8o/hjBgP87mUvCZmxw2zWZtFS0X5WE5xxyb84ul+LIQB+qtwnWruTGjKWH3H+lsld08
	gfumRIEytKNkqPGb/j0kPOz/zQ0lEeVZ4NdseDMIj/L7C1BFmz81RqSTvFkvqV67a8hFwBZoC3cCs
	HqNf3tGeT3PIBrM0lmRxOCnYm7lQKh+ZbTensc/FqxpGZHdjDK8Rmao3zadptiwx/QSxNbgvsS47T
	dgDi45sE0BuTbi4rPJfdufxynChw99ujFFY/jqCmYaiB5TNeW4eSrWyLi25gCJoVbhDAqclRvDdeC
	P/7bQLEk1Y2x3LngwtKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeJ5-0000000C4XV-1ZWm;
	Wed, 16 Dec 2026 01:59:51 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdeJ2-0000000C4Wh-2cml
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:59:50 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c5578d07096so276802766b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:59:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797386382; cv=none;
        d=google.com; s=arc-20260327;
        b=iJNa8b6uM55OTEBQHtHEpDTXaumXRzHnA0D1MzMu4mcCM4UE7vS8B3FeAdCSVGgEFC
         LoFaIHBAUBTJu3xHmfKxAdfyDcCxD5cMA5UXsoibuc08aQF4wOnfGmtO7+aSDi3T8pqB
         YDg0XiBAyK8XW14SRRcpk+/68yAeSks+6ypS1FhadEGC69Y/y1qQ5Vc4iqsqyS2E81Ub
         aknD6t5mv5/pf83L2NSxSltF6TngwZpRKCHlIojo1P3ry959dwCzMTJGtx6CQvfa8qGd
         cbDNZOwnmdXqsD4NaV54KCO+pM6yBEDYE2DtTjhiYoULmRFF+/Ge3oxDASwK17u9oIPM
         MOZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        fh=+LxllPCv9Sapu8MpLSbmRxSk4zwuNu8Fd3Z7YiMxYmk=;
        b=K9kf/6IBQ4+FW3kkjXn4ARwbV0k+Gz8H4gAeuMUljyXg/H1NVPFbE11qo9Xsa9LUAW
         1Jr5fH7U6ZWOlZ/zBWbaNZHoSXn9PdBIU0aAIk8AwtGacJFQ2e0JRjfwYa4p0ZyqSLR8
         4XPgThB0MbqX6ePSqY4aV3i/K4TkyQ2vfBIztQXq64fuM6DVXUw66pRwisl6IGA25sMs
         BaEQVkFgRy+pYxIgXJgadOqh4Fbg3Dtgivx1I461+7lP/2x/ge2Xa10b9One9AzrkA5C
         D3VSuk8G89ZRXwJAlV3gwayToQ0EUI7ehJOT7yFRIP3rpb/hrG99s5UpFyHfQ0vW8n96
         5fJw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797386382; x=1797991182; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        b=KF8nYjEYqpfYIKGGioTJwsGWjUiZYn5+KcJ+qyCyVKz1QSKOuuNQAW5NlUO6eFDcH7
         qDZMq5WzY8MAMRuQM3n0W3o4deimQaLnUjDgx3ncI83ifrGsHCLfWMQFdDz74Gh0z14U
         ewq4NM2K+zJMVvIASsqkT1/tG8CsT+t7l1LxmICjl/QfPLd0EmXWbEdU3G6uTCHSwVrU
         75op2fjl+xd45Ie4L9utpFH/PsKP6jwMyXeDLUlpeQRGovpsQCZLAv7q2U+vlYonYoWB
         4i3Jpzmk6DdOjfUll6JO5VjnXuyh6p+Q1Cr/gbgX35XqUH3dX26v0QXUdDswVAKClen3
         mB1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386382; x=1797991182;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QX7eAinTemj/SzqXjyITmNPMl5JfWSReSXamu9OwFMI=;
        b=gAu2m5Z6RDcI7diE1qyg1WVfr3QcyY7DJgbTlujuJH6y1wJD4i1l6wXb5EtACtzDkp
         4otyWxqTRcsmGKIN4Umu3tE9Efy0idGAnII85ra66mNaz9AowEW7Ed+bA9W/LVUjvU3d
         xgUe9/LYkCv+/Wt0qZMwFeqoYw7aPZzvEeVDrigXgH8E6zUBn+W0ulYpN8YEg4qHa+vq
         49QJiUUkqfMna7P8mzFhzTArdwwL3zvyCmobaGHKamdACeJKmEuqJqFwgw613pq/ccYh
         6/fCdMMX/rJjzvGP8NNXSUtVAf6PkA7D35+8Fl/AIUrQcF8bZ1rcEy1++EnkVkgpahXY
         gtMg==
X-Forwarded-Encrypted: i=1; AL+hErHvVjZSacwYzinXzpP7GZoU+79brsX+tq3oQWuXqVOAl5Wyg2ilQ/7iA9BsQ381S2GZ+8h6PKUugOVNDLRhUJb0@lists.infradead.org
X-Gm-Message-State: AB4q+uFFXNx3VxuZAzt9aDzKrB7p3EX3P4y/iuHTs4PJPmpPbP0CIzbI
	IPpGM1bj2ni392MAbF9tBWddUdvHco0e5wM7opAIg6kYOR1t9uDDoPFQ+SxEYJw00gdMUcqTbeW
	3SNrnlM6MU8cSqsm/3zQqq0/14llQKZJeWEI0QtiC8A==
X-Gm-Gg: AZFdTZeCBdwtw9tIpJAVNLATZXcKxqQLW1SGwsswSVMGaW3jganv7hc+s7mdYe12gKo
	Qim8YYmfLqbHDItYZbngTqi47wixsHvQVr5HuMxAgsAYFmlL6sLB18baYzVh6uMwQF4pMHZmx1s
	0nRXbiq1I7gYPjNymQ9GRNO/m/fOM5Y647knY1YMGnHOEreSUnxWY9xD6PwPa3+BCuDCN3E8zyp
	IH4X8WaSdHvJa36WVlExErHV1dn5NUw2DvXiGALJrc3pmoG1lCYvnmqWHGB84ELwkmY2yBWStJg
	frkt3ZAxBWRTkDvB97O9gRtYvPCoX5BZ7YCf/Bd4n5TyoYgwl1lhYfDutJ2sZDXW/mekFiyQr4i
	Q3h/lHcgXIlJ8QLhE0TxO3ns3/UnA4IPi4YZuGzM2psII5506wZB0L81SOpwbNaTPUW5EcKjGiE
	8sbguTYGUbAQ==
X-Received: by 2002:a17:906:4fce:b0:c55:5ed1:4583 with SMTP id
 a640c23a62f3a-c5674bb5557mr43913666b.7.1797386382073; Tue, 15 Dec 2026
 17:59:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794437052.git.babu.moger@amd.com> <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com> <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
 <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
In-Reply-To: <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Wed, 16 Dec 2026 09:59:26 +0800
X-Gm-Features: Aa3M54rJC-G4zWh6Jyhoe91j3oaUoKCHwKNu4VAS6rUYEwnxD3eJIn6sLLKcSCo
Message-ID: <CAEEQ3wkZoifo938XQnARQ2+zO9KXJnk1rRfzV6Eo-UxH4SZpUg@mail.gmail.com>
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: "Moger, Babu" <bmoger@amd.com>
Cc: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, reinette.chatre@intel.com, 
	ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com, 
	dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com, 
	jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com, 
	binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com, 
	peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com, 
	prathyushi.nangia@amd.com, kim.phillips@amd.com, 
	ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_175948_900591_2BBCC8CB 
X-CRM114-Status: GOOD (  30.15  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Babu,

On Wed, Dec 16, 2026 at 6:20=E2=80=AFAM Moger, Babu <bmoger@amd.com> wrote:
>
> Hi Yunhui,
>
> On 12/15/2026 5:02 AM, yunhui cui wrote:
> > Hi Babu,
> >
> > On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Babu Moger <babu.moger@amd.com>=
 wrote:
> >>
> >> Hi Yunhui,
> >>
> >>
> >> On 11/26/26 06:33, yunhui cui wrote:
> >>> Hi Babu,
> >>>
> >>> On Thu, Nov 12, 2026 at 6:56=E2=80=AFAM Babu Moger <babu.moger@amd.co=
m> wrote:
> >>>>
> >>>>
> >>>> Hi All,
> >>>>
> >>>> This series adds support for AMD's Privilege-Level Zero Association =
(PLZA),
> >>>> which allows the CPU to use a different CLOSID and/or RMID associati=
on
> >>>> while executing in kernel mode than it does in user mode.
> >>>>
> >>>> The implementation is integrated through a generic kernel mode ("kmo=
de")
> >>>> framework in fs/resctrl, enabling future architectures to support si=
milar
> >>>> functionality without requiring changes to the core resctrl code. Th=
e
> >>>> intent is to provide a common infrastructure that architecture-speci=
fic
> >>>> implementations can hook into, minimizing future resctrl core
> >>>> modifications.
> >>>>
> >>>> The features are documented in:
> >>>>
> >>>>      AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
> >>>>      Publication # 69193 Revision 1.00, Issue Date March 2026
> >>>>
> >>>> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
> >>>>
> >>>> The patches are based on top of commit (tip/master):
> >>>>
> >>>>     c6279551a44c Merge branch into tip/master: 'x86/sev'
> >>>>
> >>>> Any feedback is appreciated.
> >>>>
> >>>> Background
> >>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>>>
> >>>> When memory bandwidth associated with a CLOSID is aggressively throt=
tled,
> >>>> and a task with that CLOSID moves into kernel mode, the kernel opera=
tions
> >>>> are also aggressively throttled. This can stall forward progress and
> >>>> eventually degrade overall system performance.
> >>>>
> >>>> Privilege-Level Zero Association (PLZA) allows the user to specify a=
 CLOSID
> >>>> and/or RMID for execution at Privilege Level Zero. When PLZA is enab=
led on
> >>>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> >>>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR=
_ASSOC.
> >>>
> >>> Could you please share any available performance data on the benefits
> >>> of enabling PLZA on your platform?
> >>
> >>
> >> This feature helps prevent priority inversions in certain cases.
> >>
> >> Here is the text from PATCH 1.
> >> "When memory bandwidth associated with a CLOSID is aggressively
> >> throttled, and a task with that CLOSID moves into kernel mode, the
> >> kernel operations are also aggressively throttled. This can stall
> >> forward progress and eventually degrade overall system performance."
> >>
> >> Sorry, I don't have any performance data for this feature.
> >
> > In the RFC thread you mentioned "We have seen this happening in certain
> > workloads" -- a throttled thread holding a global kernel lock, stalling
> > a high-priority thread -- and earlier cover letters mentioned a
> > customer-identified issue with QoS bandwidth control.
> >
> > Could you describe what that workload or scenario was, and what was
> > observed after enabling PLZA? Even a qualitative before/after (workload
> > type, symptom, whether the stall disappeared) is fine.
>
> Here is the generic scenario:
>
> While ago, a customer reported significant increase in softirq CPU
> utilization was observed on AMD  systems when memory bandwidth limits
> were applied using PQoS. A network-intensive online workload was running
> alongside a bandwidth-limited offline workload. Softirq utilization
> increased from approximately 10% to 30%.
>
> We identified this as a priority inversion issue, where the
> bandwidth-limited offline workload negatively impacted the performance
> of the higher-priority online workload. The issue was resolved by
> applying the same maximum memory bandwidth limit to both workloads.

Thanks for sharing the customer example. Could you include it in the
cover letter for the next revision, along with any logs or
measurements you can share? The increase in softirq CPU utilization
from about 10% to 30% and the workaround you described give readers a
concrete example of the problem that motivates the series.

Thanks,
Yunhui

>
> Thanks
> Babu

