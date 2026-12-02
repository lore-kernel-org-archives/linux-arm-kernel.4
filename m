Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5A2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mRLCcPBF;
	dkim=pass (2048-bit key) header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=BkXpl6T6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=; b=mRLCcPBFH7A2Bx
	wpDq+9SvTM81faH4vSiENd4V2ho6xo6H2ZDcvLnMc8NItoXKUI/QOkxGXr5ETmUpfuW8dck0Z5Itn
	kaVrd/qyH9F9T043xKCnJ1bKhgwE9Q6/hvSw+7lcpkkoAn1JvfQe7O+EuVDbzjJE+cNXA749gpHFd
	L/QCVu1c+TPcypHRUD/eN1X7yWq8b29ZEvmmhn5zuZNmfMj/gpd28CxZEhBSYD2IPazjeKuQE3B07
	tsBeA2pCU3gQm/rASHg1WWeOafJPhe0dhTh50318WzFx4kTe8CROujoN7zw+Nx3p4FqRQoeD3KsvC
	oki1qWVGa4tQZmrzHqyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcsm-0000000AIRs-2OSZ;
	Wed, 02 Dec 2026 05:27:56 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcsj-0000000AIR7-0v9b
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:27:54 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-6b1afdf5196so5034099eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:27:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796189272; cv=none;
        d=google.com; s=arc-20260327;
        b=KFeM9LLS+y8ajzIr1/4CBFJ6pGXRMf8yBhbi2U6W70sQ6Uw0sNTSqZn0LnUF7tMLhb
         291i+xZ3aRbpFDXxhkLzvE418TCYHPMZHCYcVH/1QTm8Huge/ItEpkfjlhrTsfSGW5Gz
         54EJGFPqwHPkErN4qzxWQe+AiwpK7nfYYpR4XpDGzEYprgclCQdniXD8uJW7HaR6MBkV
         J8E3h+RNyURsfk362Rz29YLRm8HkzJ7MXLsl2FoyFEys+KnU2qpX2iktEWAr5lJTkBL5
         veTv6KE9j3ssLey+o5ZNnwUO9yfIVan4cg09d8XhSy2FK929myzxs9dTqXexpofpKzFR
         159w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        fh=30XZu6DsBSQERQ3rfATDqqswVZmMJSHBoOeKQWUuUdw=;
        b=D2Ydw35/2BOjAr09q0ov5Pw7uENx7Fi6OBhApgKgcuZsVWzJl87+NKbr8/r74/HMDB
         eL3xHQ3Gi4eslXqnYR8pDXj7bMv3KCR0pOOoo+bPq2P7b6XmcTQQy8N1gPP5UBBKK5fJ
         +e1pjU4j822mMnLvh0O91Xi8oC2V//7cG+awNgKKB8Mzq2DRJu/+wjCbpFw+EYYAPrn9
         0zvFnDslqEChvuJAM26L4gmcNsTYox5L9L3b6yHGieIbNef2GOrrnYJ1fFamK2RWaSAc
         rkkFksNepCMJTWzb8cBDOxxtJO7rA9cFvTspgBkZAm42KZN7R9J+MdzrTs1dzS2GVOjK
         THcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tailscale.com; s=google; t=1796189272; x=1796794072; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        b=BkXpl6T6QG8W0CCE0iERdM2+Z/UwgFRgRHFFfnG/s+YfDvp69pH8DbMfz2ZXTFY9wt
         NYQZ5BgogoutvOmuM0W1D3SYnwdu2ht+K4B3z0ujWJclv6vMgScZlrOYdrSyscpXp06x
         LZknSgMowx8SYkrrJ0hcw2rTL/XxO6e2k+ILm5UaUDZ2W0mBCLTiMUnMlucUG5nxhNqt
         ADvU/VKECNOMiwwalJL89WH+V9JM7WsRGlCH9kAVGAnUEqyLflcyZeMdgdLkYljlZUfn
         9sRI9DlKZwtHyNhled57b44IXCovBHehXQmnlFgPooPAXALYSU2Y6vSvxGZtftoY2Bfj
         jfww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189272; x=1796794072;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        b=CI81tc8wtL3YaadorTmxKaNlcLoF6BlbY3WcnmoJlnYv+q/L8nu0wHy3sJsK0NX0pe
         ucH6/JQV2mR4hP5XeBueWU41k8iFBPKj5riQqcQjBR0IDdbQZZqi7j8Lt/So5/bl5Cft
         xx4VJU4fKNCMqjjiwfJHBAg/WZWWuSC57Eu1TFKf4PH1itlNoLkBU83Bg5QazDxpLjU3
         Rb4QrJcLC5HuECPqRtjaDKGC41+dooRuOsHZ+A2TbMF2E3r+QsL69OznyBEyKeAhXPsc
         Y9wjHWsqjvDpFUAoVhXO+JeQUd4YhKiGpTwm8oSGmJXaPPME2jEBHrqRh2W7ubCmqzx0
         8Btg==
X-Forwarded-Encrypted: i=1; AL+hErGbRR3cJxWJXkG7h8NaSyXQmz7XmuT9pLwZoncvr81T6sWqcETM5FCAEhmFlPFNQCqTvn5O97h+QVic7QM85gk/@lists.infradead.org
X-Gm-Message-State: APuU4Z8mZVcoXpcfAJJ7e1loOpteSSf3hzBU6YMOu9nX2yTqIcyF7Mhq
	EdzvkhX75THO+GxbbgUnDCTqpYjYgQ2y07mc1fxtCIsrQbWHxaS3bdWiuCFzBhTrAPykRyLY9fF
	CN7bFKSTmHGH2Y8dDalK5fuxcOch8fFmZKXqiE4SIjQ==
X-Gm-Gg: AZFdTZeme4qwGI3BjRi8T6EjsxFZQrhv2cW031uDGdayC8uXLHR+NuJado95UljGVWs
	nxmbNWZcr00d+oZon2WgeH2RnDK04yYPDBIsrRtLrQpSVHy50jivSQJBfyimVGdfKRS4FXZWEI3
	gUciMeuwn/R6BJERLVowPilzyf6U9oZWB8NmFDhwB7e29/MEWa5bSnGP1cKdRaujdCLhycBKgb2
	t6FaSXiuZMw4Kx6NMYeCJybU7bxAvIZuN9Zip3CSTCyA3gUbBMmxNNZRGcgvGj8LHQjBDIR3azj
	xDnEJ0s5vDvVHMaecHjCS0OixEy0mpEEybCJtGx9brkUODsX588hMLmqK6ryfwUMuGNvrJFh2Td
	hUpH5DV8UXVWGiWR+nY3GxjmR695I4I+rT6MkN5xubGXbWRtTDNThM1sI8xsjF6/2a3uc
X-Received: by 2002:a05:6820:1c93:b0:71b:ad61:fa56 with SMTP id
 006d021491bc7-71bad61feaemr10431458eaf.78.1796189271646; Tue, 01 Dec 2026
 21:27:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126-bradfitz-kvm_lpi_active-v1-1-9ff28176bf66@tailscale.com>
 <86y0agx9om.wl-maz@kernel.org> <CAMkNuKA0ogr-1pkL8Zg+cS_pwsF37mL=He7V-XowhvtUpWL5DA@mail.gmail.com>
In-Reply-To: <CAMkNuKA0ogr-1pkL8Zg+cS_pwsF37mL=He7V-XowhvtUpWL5DA@mail.gmail.com>
From: Brad Fitzpatrick <bradfitz@tailscale.com>
Date: Tue, 1 Dec 2026 21:27:40 -0800
X-Gm-Features: Aa3M54pIHtLydnuFGygP1m6eqDN14Ubnbt717P0y9bgr5ICX3p9s2l0zEVGBcE0
Message-ID: <CAMkNuKBqUQfxujoOxJ5VEUCmJx8km5YyX1jFVJoDQswr2Gju1g@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: GICv3: Keep active LPIs in the LRs
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_212753_279555_BAE28129 
X-CRM114-Status: GOOD (  24.17  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 3:15=E2=80=AFPM Brad Fitzpatrick <bradfitz@tailscal=
e.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45=E2=80=AFAM Marc Zyngier <maz@kernel.org> wr=
ote:
> >
> > Hi Brad,
> >
> > On Thu, 26 Nov 2026 01:42:04 +0000,
> > Brad Fitzpatrick via B4 Relay <devnull+bradfitz.tailscale.com@kernel.or=
g> wrote:
> > >
> > > From: Brad Fitzpatrick <bradfitz@tailscale.com>
> > >
> > > Since commit 73c9726975af ("KVM: arm64: GICv3: Drop LPI active state
> > > when folding LRs"), the active state of a virtual LPI is discarded on
> > > every exit. If the guest has acknowledged an LPI but not yet EOI'd it
> > > when an exit happens, the LPI is then pruned from the ap_list, and th=
e
> > > guest's subsequent EOI targets an INTID that is not in any LR. KVM th=
en
> > > relies on the virtual CPU interface performing the priority drop
> > > regardless.
> > >
> > > That doesn't hold for Apple's emulated GICv3 interface, as exposed by
> > > macOS Virtualization.framework to a Linux guest running with nested
> > > virtualization (M3 and later, e.g. "tart run --nested"). There, an EO=
I
> > > of a vLPI that has no LR leaves the corresponding ICH_AP1R0_EL2 bit s=
et.
> > > The running priority of the vCPU stays at the LPI's priority forever,
> > > and since Linux uses the same priority for all of its interrupts,
> > > nothing is ever delivered to that vCPU again. The nested guest's CPU
> > > spins on WFI, with KVM seeing pending interrupts and waking it up ove=
r
> > > and over (about 30k WFI exits per second), while the guest itself
> > > reports a hard lockup on that CPU. With a 2-vCPU Debian guest, this
> > > happens within the first minute of boot, every time.
> >
> > [...]
> >
> > This is a known bug on Apple HW running MacOS, which has been reported
> > a number of times to Apple (both directly and through hypervisor
> > vendors), and resulted in a deafening silence.

To close this thread, I heard from contacts at Apple that it's fixed
in macOS 27.2, which I've confirmed (in macOS 27.2.1). The tests in
https://github.com/bradfitz/pve-on-macos-nested-virt-fix now pass. I
now see VM firmware version 2167.0.0.0.0. And Proxmox (Debian) boots
under macOS and started a nested Linux guest as well now.

(with same proxmox versions that failed prior)

Sorry for the distraction!

- Brad

