Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94568606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=id8TURlh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNnOghHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=; b=id8TURlhz+9INb
	zeqWBGIcVP1YEfo1idkyBENU8iJWuFRnwJwDJj1Z357op5lE+rgQmKlwlYp62/l7VgWobLRf4pusZ
	t6K6/SIfWKg2TwqAY1dMzQ28MfwRUMEgo+4eBdTW+/806vUfit333rix8stcN+iZWq7QkKOD+O5Yd
	WTaDBJEvZfeu8FY9Nuyyzc+XSDwPRAxQCMa9eVo7ViPDg2+2izMOq8Pr7z+I750MyuYNdeAzgD8Jb
	tcdv8dOL7DI9gvE5RkIIE8mOdNHJ7Mn35OTvZrRNovrlA7YJ/uq3kOv517qB2HfB1KLRYf9TEYjf6
	RP+rnIu6L5iYjZxTpAaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1P6-0000000Atqh-1p02;
	Tue, 22 Dec 2026 15:03:52 +0000
Received: from mail-ej2-x08.google.com ([2a00:1450:4864:34::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Ox-0000000Atlc-3gCm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:03:45 +0000
Received: by mail-ej2-x08.google.com with SMTP id a640c23a62f3a-c5582d80c51so48931766b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:03:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951821; cv=none;
        d=google.com; s=arc-20260327;
        b=Vj1UcS03AX1wN/6enxnCSajfQMB0ginoJvmOcV5cC1vYHilEhi6xuN/e3kTig2FyV9
         86PzksezZCWPJBOvcNgqFV7JfICO7JhhyPAxrpIcdGldKNZKYzF7zZ6OKFWW24+wmB4+
         JKEq/U5XXaJnkEN9j5vMolWwIP+ekRV37md3CEyJPreR4zL+rbISR/JbeW5cbP/OUPbJ
         wP3Wmov+EwwJOtu4PRHUf1SemieGEm7WQ7ykhW270lKoMRTfmSrU345wl6k9X6eJCmg5
         zCpzMCcvafRkzLSCh6xM54tLXKWHPhqyTJprSDhtSGBwvDt/nOrcgnb8CVuVhqzOxJGf
         BLbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        fh=SFeAegP3pUak00Ok6roWW3APnFJ5OPn3SYC5BPcoo1E=;
        b=TS0bZWGdQhYH10ZsRais3My9DOxNaHbwRvDtQdRVX4RUD7RGD6frq5EWlxZ+ZFx8uY
         E6kKMPGA8nCOfMcy/ZcPzPkdLcEzKJ31TJrWGWNg9e+k7TRUfUIUFmpZwoiIZH7LkBWQ
         aRBRTg/aMff3LR5wc5K63ZjBJvIO3e60xAk44lXv6EbuplZyzTMuSWw9p921SqsCGl9S
         dDa4OfdAD+i6ebji5BmNrtESpmm9GMlrux6AFklrq53tm6o1z32n284Ps31fHLn31Wzy
         e+Xy/Av/1Fpks6aPN/YCnr7xOwkypmqRP1XnCaEDTJIuvUZWOX3f1/cvjQ0jZbHOhuzZ
         T/8Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951821; x=1798556621; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=iNnOghHDDsrCTiGuwJFPMgdD1688KFu30Isc5VhB7aLVsgmjLOgdY4PYRLeR+WmBUz
         kLlSgFffqzWRG1ZYBDWfrOVMITOh4Se3nlMaH3lTZarCv5HEBdDmZIGic8fhUqaFK/wh
         DtirJvjByqdA+9S8rN7pe7JzVUqBGdboSL6exRwT5L3o41Q/rrYX0sO7M/hZrUlvr5Fi
         4uultvb3A9ISSMc2hHji1IhJ3rzp19YGJhpMigI6v4dF4AGu2J4PfRFO7jt7oUXHH9Lt
         w1vDembdHvb48B0sAEuL9Rc873CxH8hwj8qmEpq6os8RKylwiUH9bfIBwrye4P+PIVMt
         zvPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951821; x=1798556621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCaiSxQ57V+Bl/rUNKdjN6mkX1RmWcxz8pw40J2ZpG8=;
        b=xe8fRQcqGECnwZbdMgcLY5lNXOxhGBhoR2vCHz/ViFiMqQ9o5RnN94vpHquafcAe3R
         QL7mk4ncRENSRZGFO8cUvc7sLE6QJdsC4pxqtufpzKJcVo6+3oCvU8XQD2NUiVzYcXu+
         JhgSE2Ph2rG8YMskxOLcWcZSZrgWS1teCjdmSOl1pDYWNZGxtQl8sZCFv0bjJvFpfow7
         GPLjq7tCnhllt0pkoRDyLCtK6VzqaSCKa1y9JSKia+I4nC9MQcOfQ02Q2U3tb4imo0+5
         N3JZpDc91lfZyQidEAFNqGtU+46g2ygJRAE+j50r+B7jo+ZLKiIXaFoPmkxJTMSG0FTr
         GCDw==
X-Forwarded-Encrypted: i=1; AL+hErG2AuFR+iCc3t4Ld/R0o1AGI30nLv0+BNMVBpSi05jK+8dOjI5A0fRQ58NiQguBX3PuMqu1Pehpt5qUq1+5hAmW@lists.infradead.org
X-Gm-Message-State: AB4q+uEBh6jjJsGBuZVwN1+twCvglcJnekT0j8/GzYd//XRZCyEyVnrl
	u8kf1Ve+BWsyrz6M/xlVq0/iEDQE10KNvr/p0jYKoeFDWygXEwU4tE7KPiIPaEk4i/PO8rQ7Y3I
	acz4OVr4wkp1K5r/aVNobqtBmEE5E5BA=
X-Gm-Gg: AZFdTZeURMhqYf4dATSBBGpDbcahmi5QoR1fVTrma8qhw7CypTNGgt8vcTTmnVWhCs4
	/gjPISLdwTuLeE9yzj6NXAqVbMbpOImiFAhBhJRWVKk/CyejxuUvAX4QcKWw0fb7pk6oK8Bh+eY
	Cq73IsLeuRQJQAlB0VryS0A0XKKzF82mvGDjN48EsXwkGCL0uts/0O4hC6Xlx8HJSAF7q/3aKNc
	27Yp/iyRbbFnZlLUGXwVeoro8XNWwYh0Vvkcbd0WtW1ZECjXRIx3B33C5B+lOtaDoRUthrNRalH
	PynyUB8239VOfYiFJp7veqenxgFqUavv2Ayh+kNebGf+MpZ2S0XM/sCB3Ku2LB3xyy4ufs/Fds+
	j7FwUNGrgBMkbTSkjrxTn+d3VNmCFK5QH0oJ1rAG+pFzz4wofwOd26FvKefw4kBnGQ1fLzlZKzL
	CNXrm238v2BxYFT2jQQoEHjXKsUnL3j63Z
X-Received: by 2002:a17:907:3f83:b0:c52:5592:14c1 with SMTP id
 a640c23a62f3a-c59ea94be52mr165467266b.46.1797951820379; Tue, 22 Dec 2026
 07:03:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261017054406.1828061-1-coiaprant@gmail.com> <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com> <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
 <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
In-Reply-To: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Tue, 22 Dec 2026 23:03:29 +0800
X-Gm-Features: Aa3M54oVocGVQC0cDBTpyKIlEYfC6-A4rAXfVPgm4_GpeZWklu0_WAaqNci1lbg
Message-ID: <CALj3r0iXG=v8m=tg8pHKsEuJ9DrfhEcPBbh6RCM=oA7iChFZOA@mail.gmail.com>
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
X-CRM114-CacheID: sfid-20261222_070343_982576_5A00D77F 
X-CRM114-Status: GOOD (  44.82  )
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
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:52=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue Dec 22, 2026 at 3:44 PM CET, Coia Prant wrote:
> > Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=
=E6=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
> >>
> >> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> >> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> >> > SGMII), the PCS does not automatically restart auto-negotiation when=
 the
> >> > link goes down and comes back up. Without an explicit ANRESTART, the=
 link
> >> > stays down forever.
> >> >
> >> > Add BMCR_ANRESTART in two places:
> >> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
> >> >    alongside ANENABLE to initiate a fresh negotiation.
> >> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completio=
n is
> >> >    detected, clear the interrupt and trigger ANRESTART to restart th=
e
> >> >    negotiation process. Propagate the return value of the restart so
> >> >    errors are not silently ignored.
> >> >
> >> > The restart cannot go through the .pcs_an_restart op: phylink only
> >> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardw=
are
> >> > state from pcs_get_state() is already done elsewhere in this driver
> >> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> >> > so the same pattern is used here.
> >> >
> >> > The latch is cleared before issuing the restart, not after: clearing=
 it
> >> > afterwards would discard a freshly latched ANCMPLT from the new
> >> > negotiation. If an MDIO access fails at this point, it indicates an
> >> > unrecoverable hardware condition until reset.
> >> >
> >> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() bef=
ore
> >> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already =
does.
> >> > On the non-inband path the function now returns the result of that w=
rite
> >> > instead of the DIG_CTRL1 modify.
> >> >
> >> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that alth=
ough
> >> > the DesignWare databook says AN restart is not needed for MAC side S=
GMII,
> >> > some implementations (e.g. Rockchip RK3568) require it to recover th=
e
> >> > link after a disconnect.
> >> >
> >> > This is not a fix for an existing mainline platform: the affected
> >> > platform (RK3568 XPCS) is introduced later in the same series.
> >> >
> >> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> >> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> >> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
> >> > ---
> >>
> >> Hi Coia,
> >>
> >> this patch, now commit e42329945d16 in v7.4, seems to break link
> >> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
> >> XPCS.
> >>
> >> My hardware reports the device with:
> >>
> >>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link m=
ode
> >>
> >> Symptom: with the cable plugged in at boot, the interface never comes
> >> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
> >> link down. Unplugging and replugging the cable brings the link up.
> >> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
> >>
> >> My understanding of what happens:
> >>
> >> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
> >>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before=
,
> >>    if the PHY's copper link was already up (e.g. from firmware), the
> >>    result of the last SGMII AN stayed in that register and the XPCS
> >>    reported link up. Now it is cleared, and the PHY apparently doesn't
> >>    send a new SGMII config word with link up unless its copper link
> >>    changes. So the XPCS reports link down until the cable is replugged=
.
> >>
> >> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
> >>    link down with ANCMPLT latched. phylink_resolve() calls
> >>    pcs_get_state() twice in a row when the link is down, and a link-up
> >>    result can land between the read and the clear, so it can be
> >>    cleared before it is ever seen.
> >>
> >> The commit message says the DesignWare databook doesn't require an AN
> >> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
> >> change applies to every XPCS user, would you be OK with making it
> >> opt-in? For example, a flag set by xpcs_rk_create() (like
> >> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
> >> config_aneg and the ANRESTART calls.
> >>
> >> #regzbot introduced: e42329945d16
> >>
> >> Thanks,
> >> Florian
> >>
> >
> > Hi Florian,
> >
> > Agreed =E2=80=94 thanks for the report and the analysis.
> >
> > What's odd is that Rockchip's original vendor code configures the XPCS
> > inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
> > Once it's wired through the PCS subsystem, though, link recovery after
> > a disconnect seems to need it, so the root cause still needs more
> > digging.
> >
> > In the meantime, gating this behind a quirk flag.
> >
> > Are you planning to send a patch for this? If not, I can put one
> > together and submit it soon to fix the regression.
> >
>
> I think you are much deeper into the code than I am. I would highly
> appreciate if you would take over. I can happily offer review and
> testing on my setup.
>
> Thanks for the super fast reply!
>
> Florian

No problem =E2=80=94 you're being too modest!

I'll first look into whether this can be resolved at the root level in
`linux-next`. If there's no progress within a few days, I'll submit a
workaround with quirk flag.

Thanks for offering to review and test,
Coia

