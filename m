Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF480606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 14:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=32LW/fRT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YW2H5SoD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=; b=32LW/fRTwygNCH
	2WO6zkSknCS6+AD9970UygWqkAcefyPCDz/OaUvBl27t578Jm+fB7N7e0BQL+zBpDnInHo2Gc6zMF
	zsszDn88M7ZrxtkzgtwZ8mh4T7Ul2OP6Z1XKpKAmxmkAsbABF8mNYcL+XbJnsnB+aVZS1EAdCdfWW
	V5LwfGzoDV2+4UzZo8dltUXPb6bDcLFq4wNQX7rZT+MGCac+vHKd3sH9eI7nmNuyqGMc9jtMRvnuY
	5COYTnPSGJzQ82w1MV3ojbwOXuGN8SRkKkg4R/W5r/9xsN2fnJqE+D6YmXaHKnC1rq9fzPzu7Z2dS
	AJ/0njOjmmCDd56q2axg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg16v-0000000AsMJ-3Btf;
	Tue, 22 Dec 2026 14:45:05 +0000
Received: from mail-ej2-x0b.google.com ([2a00:1450:4864:34::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg16s-0000000AsLP-3JYv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 14:45:04 +0000
Received: by mail-ej2-x0b.google.com with SMTP id a640c23a62f3a-c56ff147f02so38815066b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 06:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950700; cv=none;
        d=google.com; s=arc-20260327;
        b=fZUsRvIeLOEDfegi6+We3jSv+fUAk4hK9I1QzHpPNXaUqmuC92cRArAPktFXDTkxPe
         PsGZXympObBhyciOWa/mlpCmasHNHce9+ghCRVlBlwR0KBIO9etx+TGq9OU2vm0Ll4vm
         VehtqiMUVuJna2/AX6DVxyuff1AojWENQOz0G5ieQDYE4g0tZTfESj4qtah3g7deMx+T
         i+vJ5YE+0IBHXVhCgO9JGnFK4sXnprSD2JUq7qTiYZrule4aNO5arDnEsiMEkN85HYut
         J0qhgOhLQLQBuPCZRoxkPJuIMvtO/0tEIKSaKINv8CxSU8hwgU3Z6u3cTmYTlKfkVQyN
         Tyxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        fh=OP0jdallMKKJ89K36ZUw5E+1cb1x6nFPrkptoi4BIr8=;
        b=QOnMuJlJR1XKowkSXznrooTLr5c1lbdI0RtzhgpbENSZviAVZna4YB9d+dK8+tOg+l
         gewkj3Qhks3iZonH1BiQqiZCM0jWy3BH1yTT8n+iTxVk8bipn3GRupNqJ3rLsb0b590A
         Q3NFpRZ2/CfKCLYu42mr1tLHttJ/4EVSTRB6KCpjQ0bEu8lfP8FXtI8q+AMCibVuZtEh
         wYxYCPnS29aegMMuALU0QfOq5P3j7FR5e2LizVXJ5MTi+6K6KTw5z0mHhFSo6sHvK5Nk
         r6zaQDMtsAJQOYvhR2drxDGinmYMk47+L37e/JJn8GAffGBgr9bapYmZHCK3jDp495YJ
         bh9w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950700; x=1798555500; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=YW2H5SoDRlGmQ91URYcfRuOrb6YjlmvxAqAFu7kyka47esesPOMiNDSFYSmbreyRIy
         agmrUvE0oBjU4Dvi7/pSUKMWdeGXPSoy9poNtaSduPzEuGnQoHFr4HE2RqTCaVCma6xE
         sfySbkHVytNhPCQ5rn4/ezV+KUlAWY7WiRzYhhNj4ZO54t15JcqrVLj2V7ZTFz1qNjJI
         7T2u/+wQDjTTT1/lJLwY2gIfgeevSNWsNQJ0huI4xJHDzaRNzp++62AhDy/k4AES7Mnr
         hztCEcO/+APqY3SwZ1ULpiuCswEB23/pVT24foRYV2e/4i2RHMDx3tD2KERC2hyjspVJ
         jw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950700; x=1798555500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VED+2Xo++LA7+vgRuVxvWODa/QdUloaZLK0AnM2x9xs=;
        b=Sxt5fviiJWW8Ab0bVH2sMcvfOSnQCemaJGDbe8QZoOUd52KJ2RlRkOYuLgWp5hzJYf
         xfL4qC/Oj90xW43khR8Yffg62XwZeyAfmtSsMIF05ow/Zbna3TUgYW2R4/TWaRZcwgOh
         /Gg+yJQO2dC2+3q0hxj4do9pGURDWkEg/zWC2rm52xiHX7Yrn31NO/s0suAkxAxoy+BG
         lJ7wajXISOmzdSvBihbGZKFLdXjTXUtLSeTHc+rre6jUNTgzPo+ysxBSWtfvzZa7beps
         Mp2UVS+zm6sITR1YeJjGP/XovVILHXYiGv//lJkbMgkX35GtaoH3++w8K8TwzMAzavUI
         22oQ==
X-Forwarded-Encrypted: i=1; AL+hErFXVpHCKS60XlOz34fPzsJvszfyCq0PerR8vuK7EIw6l6ECnKJJp/VHht0dqKmvNBU435LvqSWfu3EjW+7S3C+h@lists.infradead.org
X-Gm-Message-State: AB4q+uGSXCmJE+9z+AIRscemYlmhixqi1d2lY+JAnRe4azk/FtipnLrM
	jZdKFLrWAMm185hLgdjTf085qqb1rbKlNAH09sA+Gl8AkiBAcqasWltacBdA4wrXBXTCbgZysa7
	b+231Is9oNM+Nv5X/hDQoTb8LxodORPo=
X-Gm-Gg: AZFdTZft2ik5lwuu8qGgbS3GAzsWKrDP3Zkj/B6jnvdWjpS8PbDyM3M7Yyy7h9gnU62
	7JY/v41o3g2NgyQ7GJulqx+JeCbji8eGhtMjbJ3H5GnAecfCFm6ua/2aothiCKBc8uBUfPBQWdl
	brhlQNTzj5fwGPQzWQZ6AaG5Iq3lol3cKiMjF1PPGAatFhuX6gey8fE+bdCPratW1cvw3FZ/uxr
	z3JUrfXS5H5/jXFhUVFzjNaFyySbES5YjpGdw7HkBQwumZZNiKe6gK51eI8bTrmziE6ufy7h1Zx
	PloCvW1hZop0ShkR2wSMloOu5Je97Pf8Oa9+3BXPcL76mX/9RajVR4q6GhjiMsafZOckKCDLg6C
	HMtN/rlOCXugiP02SDogfQmFrHGjZGSMO6+KdTNZRgv3hVu/oPN0X9wEEvraVAuDKvAX/0uP/2N
	XtzaRnqpQMQ1LVR0yFP3oKrC5b6cJp9QsM
X-Received: by 2002:a17:907:3fa7:b0:c56:9574:13f8 with SMTP id
 a640c23a62f3a-c59ea948dcbmr159876866b.47.1797950699861; Tue, 22 Dec 2026
 06:44:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
In-Reply-To: <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 22:44:49 +0800
X-Gm-Features: Aa3M54qRFPr0nUsyaVXim-MmbMSRT-obn911G1n--ahouJ-1ewfMGe7u9T_vrI8
Message-ID: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
To: Florian Bezdeka <florian.bezdeka@siemens.com>
Cc: Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	David Wu <david.wu@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Jiawen Wu <jiawenwu@trustnetic.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Andreas Ziegler <ziegler.andreas@siemens.com>, 
	Felix Moessbauer <felix.moessbauer@siemens.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_064502_872542_418A922B 
X-CRM114-Status: GOOD (  37.05  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> > SGMII), the PCS does not automatically restart auto-negotiation when th=
e
> > link goes down and comes back up. Without an explicit ANRESTART, the li=
nk
> > stays down forever.
> >
> > Add BMCR_ANRESTART in two places:
> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >    alongside ANENABLE to initiate a fresh negotiation.
> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completion i=
s
> >    detected, clear the interrupt and trigger ANRESTART to restart the
> >    negotiation process. Propagate the return value of the restart so
> >    errors are not silently ignored.
> >
> > The restart cannot go through the .pcs_an_restart op: phylink only
> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardware
> > state from pcs_get_state() is already done elsewhere in this driver
> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> > so the same pattern is used here.
> >
> > The latch is cleared before issuing the restart, not after: clearing it
> > afterwards would discard a freshly latched ANCMPLT from the new
> > negotiation. If an MDIO access fails at this point, it indicates an
> > unrecoverable hardware condition until reset.
> >
> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() before
> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already doe=
s.
> > On the non-inband path the function now returns the result of that writ=
e
> > instead of the DIG_CTRL1 modify.
> >
> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that althoug=
h
> > the DesignWare databook says AN restart is not needed for MAC side SGMI=
I,
> > some implementations (e.g. Rockchip RK3568) require it to recover the
> > link after a disconnect.
> >
> > This is not a fix for an existing mainline platform: the affected
> > platform (RK3568 XPCS) is introduced later in the same series.
> >
> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> > ---
>
> Hi Coia,
>
> this patch, now commit e42329945d16 in v7.4, seems to break link
> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> XPCS.
>
> My hardware reports the device with:
>
>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode
>
> Symptom: with the cable plugged in at boot, the interface never comes
> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> link down. Unplugging and replugging the cable brings the link up.
> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
>
> My understanding of what happens:
>
> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before,
>    if the PHY's copper link was already up (e.g. from firmware), the
>    result of the last SGMII AN stayed in that register and the XPCS
>    reported link up. Now it is cleared, and the PHY apparently doesn't
>    send a new SGMII config word with link up unless its copper link
>    changes. So the XPCS reports link down until the cable is replugged.
>
> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
>    link down with ANCMPLT latched. phylink_resolve() calls
>    pcs_get_state() twice in a row when the link is down, and a link-up
>    result can land between the read and the clear, so it can be
>    cleared before it is ever seen.
>
> The commit message says the DesignWare databook doesn't require an AN
> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> change applies to every XPCS user, would you be OK with making it
> opt-in? For example, a flag set by xpcs_rk_create() (like
> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> config_aneg and the ANRESTART calls.
>
> #regzbot introduced: e42329945d16
>
> Thanks,
> Florian
>

Hi Florian,

Agreed =E2=80=94 thanks for the report and the analysis.

What's odd is that Rockchip's original vendor code configures the XPCS
inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
Once it's wired through the PCS subsystem, though, link recovery after
a disconnect seems to need it, so the root cause still needs more
digging.

In the meantime, gating this behind a quirk flag.

Are you planning to send a patch for this? If not, I can put one
together and submit it soon to fix the regression.

- Coia

