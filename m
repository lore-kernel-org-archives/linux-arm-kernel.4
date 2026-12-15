Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC3E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 11:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JFew40PP;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NY9/WsFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=; b=JFew40PPP6NqaY
	Hrw/TXFzSKuTGfg+d2In4xL0qtUVTisOUq6gwpT1vVS1uwvmUtL7v2NN6tTHzwHx74Q7r0oZtt3UU
	ijsfeiFsowi01qX3bR42IGGSwXcpnkKYjSm21J/oEHaGWQjukfPI3FrnVSRwqVghmx4fiZpeL99F0
	BOEpByziX9R0ZnjbKTRizOvMoyni2JCbarzOTYAbzMJnUd7/xfuYg1C0xv1B+0+FeJSRyYlgb9KZs
	8iaTP72kjAthTg6iPQKJL0VmkOCA63+FAYHfXDeKoh1pt2RHRpx4oe2r0lxJoJN68oBdHH9dZ/d0a
	KZsMb9+X1xrlih9Bnmdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQIh-0000000AHZv-2HfC;
	Tue, 15 Dec 2026 11:02:31 +0000
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQIe-0000000AHZI-18uM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 11:02:30 +0000
Received: by mail-ot1-x336.google.com with SMTP id 46e09a7af769-8479f46ecd8so219377a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 03:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332547; cv=none;
        d=google.com; s=arc-20260327;
        b=aCkJfjHtY6wdIBLvq9JRbDq+MNqziH7ZBeQGxSRnG1uNq8HJE/3Kkfj4Sc6/pZQwxe
         vWA2z9V1V+cKN0Og7OQkrtMPLSJ2ZOn3prWDxME8xMm6jJzepsEZfAVvN3qcCpSv2o1c
         gv84c1x5zCPUtW0qAjEyF5atBS8FgEcUTTfx2iAy+9NXc1DfDubmcjyc5Ox71YBoUTP0
         bQ+m4zBTm2Oa3RNCKGdVDtAe/4TGMbB41ehIH66g5TyN8qrnQb5t23Th/GEFVI/4cbPC
         8p2bNYZ3XcJYpfCypKyGr/yOoChbG9iiI7vXdWu1YASwhpX7JwVtL1zDKZMv8rzIepxC
         z+Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        fh=dJEexvsTTQVTrwomRCDzuL02RmxdBYje/WEU1Y4LYTQ=;
        b=HkvViytsh85EgxrND9s6/T4syFRZpLObPXeN+jzkGaTKHFhHWdFKUm0rZqdp8giDzI
         CE0pplMzTFX9iJufgZ4rQ0vkdSiK2iY87Q1TMWDA7+lVAJB5IeIBZDj39huONHK3NJsa
         XGvrwzLOjNLgYgbqwh2W2bsOxWAoz/4WmI4LQUgnsiGRSSZGqJq9oeMVcg5/iylkqIEw
         Xye4YwRsZxOGXnTEMvLYJ2FufaGAJbD3fbN3fe2TxrY+0Ob6mZEY7ntFWP4Gx0l0PtaL
         xWi3o8ookeKea8DrvV9rGHW2IHP3cxyMzHJfaJUSFr0TnkJoRIfUlBEPTFNkpb1NEE8g
         MAyQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797332547; x=1797937347; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        b=NY9/WsFlHZhALhS++jJ2SjY2gR1EKdABIyHedRb22YBI+zcEa6l+ne8rOfAoZy7R6Y
         5dTEZwHO+dxmaf7J3omWrRZkXP1JAyTuDJSF77P8/PpmgFJoG3339pDUT+b6rxkHBOvW
         yAf/vGE7pqnThLmWG1xhWfp6WveXMF/gCVwDb2rZM6gaNN86eyMJL4M1V/AEg8x96krz
         k5EYpzU7X4tkFNNCyjlijLO2bueaTe8lCg0qgy3Wwt+pktxyD/xbdCj661+zrLZtJlkL
         w5b/+ssaFjn5zulXb0uRvKFXtmkhAUQky38VUWUXKpHltmIdlOPSro2xKwoZA/PrbnhV
         eaIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332547; x=1797937347;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp9pEYhOD9JZxmPYgk1bSCF0RkjNBgIk4tOnwkHmdiE=;
        b=YCsCOuDjOUrhq+yNhIDy4OKAJ4vnXDDwVe+3Vhh3+MsBUhOI+Cbh89L8AIywI1MRiL
         j6IcR7teJgGrL6tqyWGwi+j7KypWXEdi2NNLJhTjJgK0txz8W6DryQYFIGz54q758q41
         W672NHkkstk+Nd48PWEqUBaqSn2vtlCmkFp3AYJ5u3RdANnIup+Se/sux82g9f42r2lT
         jRl/kEtyAiUJVjqdu9EREgTMBqIsj+f31z1YyDwe+COjAX425tQAbGhsEvomAd4GTEZO
         qpHDxsq3HdTRxEn1msbfJQSZeXDBgZpO7XJfTAKmi8UaSMNDiAJxN5fBRPj3PDTMunox
         WhPg==
X-Forwarded-Encrypted: i=1; AL+hErF51xWvlVEtF+kx64ZIzmiMtwUKKn6/b8hhGYo9O/WwZOxPtzJ86Hc6Lb588O1AaOBGRsDueIsTdduWlFROpGhD@lists.infradead.org
X-Gm-Message-State: APuU4Z/xxJRxLljEYUDx7YyD/8N2Th5pt+6AztIBI6BN1DMON+ExsFj5
	5NKqlXDLrpj5g+E/EKbJyBrlqra2ZthBWvrKJqYpW8YTKoZsGcRKYZQ7blm15q/xV54w0sH/VfC
	HgjJ7N6lyEwc0TWcF1WHIpxLG04T2Qh91Q/32VPcRHQ==
X-Gm-Gg: AZFdTZfRnz59DMY0PYYzOOs3jKvUdwixgShpHEVMvu22LYVpoqYRu0Q4npxEMWvB9en
	zQ1xcC/YpiLy9Xz0UMsghC1IgTJtb1xlx9j/A6X8SdNiQeEvc8y+ByWWbAoRl3yxf7p7M9NKnMy
	sRVTzn7nVQwY/0YDsRWZDaDF86Bm70Xr5cP9wKTknh0OF/VMPRWKfFxrdLxTooyXYKWs7dqExYo
	w5rRk0MrVVaLDZnaiyL/MoEwBq3bKsf5rGMJM+dNjjfpAUFwriM9FRFuNX5nLRy73L0UHKDY0du
	3IbTkgA8Pev12KspjSX0+hbpczPQgIr1p+chWtytAFO/k2fOVX4srstb4bNcdEFSoUaevydYjup
	BjxKWqmZMdqLdrRXdE0hIIznGh32St8O0D6s7jWCkNe6j
X-Received: by 2002:a05:6830:84d6:b0:864:c57b:1a59 with SMTP id
 46e09a7af769-864c57b287amr1719197a34.8.1797332547109; Tue, 15 Dec 2026
 03:02:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1794437052.git.babu.moger@amd.com> <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
In-Reply-To: <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Tue, 15 Dec 2026 19:02:15 +0800
X-Gm-Features: Aa3M54p03GwtqKS0uun0KL62WJ31fqP_a6pC5vqh2FPaBoxAA89Ag7soMawBYu0
Message-ID: <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, x86@kernel.org, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, 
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
X-CRM114-CacheID: sfid-20261215_030228_344438_C9FD177E 
X-CRM114-Status: GOOD (  25.76  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Babu,

On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Babu Moger <babu.moger@amd.com> wro=
te:
>
> Hi Yunhui,
>
>
> On 11/26/26 06:33, yunhui cui wrote:
> > Hi Babu,
> >
> > On Thu, Nov 12, 2026 at 6:56=E2=80=AFAM Babu Moger <babu.moger@amd.com>=
 wrote:
> >>
> >>
> >> Hi All,
> >>
> >> This series adds support for AMD's Privilege-Level Zero Association (P=
LZA),
> >> which allows the CPU to use a different CLOSID and/or RMID association
> >> while executing in kernel mode than it does in user mode.
> >>
> >> The implementation is integrated through a generic kernel mode ("kmode=
")
> >> framework in fs/resctrl, enabling future architectures to support simi=
lar
> >> functionality without requiring changes to the core resctrl code. The
> >> intent is to provide a common infrastructure that architecture-specifi=
c
> >> implementations can hook into, minimizing future resctrl core
> >> modifications.
> >>
> >> The features are documented in:
> >>
> >>     AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
> >>     Publication # 69193 Revision 1.00, Issue Date March 2026
> >>
> >> available at https://bugzilla.kernel.org/show_bug.cgi?id=3D206537
> >>
> >> The patches are based on top of commit (tip/master):
> >>
> >>    c6279551a44c Merge branch into tip/master: 'x86/sev'
> >>
> >> Any feedback is appreciated.
> >>
> >> Background
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> When memory bandwidth associated with a CLOSID is aggressively throttl=
ed,
> >> and a task with that CLOSID moves into kernel mode, the kernel operati=
ons
> >> are also aggressively throttled. This can stall forward progress and
> >> eventually degrade overall system performance.
> >>
> >> Privilege-Level Zero Association (PLZA) allows the user to specify a C=
LOSID
> >> and/or RMID for execution at Privilege Level Zero. When PLZA is enable=
d on
> >> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
> >> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_A=
SSOC.
> >
> > Could you please share any available performance data on the benefits
> > of enabling PLZA on your platform?
>
>
> This feature helps prevent priority inversions in certain cases.
>
> Here is the text from PATCH 1.
> "When memory bandwidth associated with a CLOSID is aggressively
> throttled, and a task with that CLOSID moves into kernel mode, the
> kernel operations are also aggressively throttled. This can stall
> forward progress and eventually degrade overall system performance."
>
> Sorry, I don't have any performance data for this feature.

In the RFC thread you mentioned "We have seen this happening in certain
workloads" -- a throttled thread holding a global kernel lock, stalling
a high-priority thread -- and earlier cover letters mentioned a
customer-identified issue with QoS bandwidth control.

Could you describe what that workload or scenario was, and what was
observed after enabling PLZA? Even a qualitative before/after (workload
type, symptom, whether the stall disappeared) is fine.

Thanks,
Yunhui

>
> Thanks
> Babu
>

