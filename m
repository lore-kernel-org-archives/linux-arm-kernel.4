Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A665606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 14:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wU+BAtSR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=dQMqrUli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To
	:From:Subject:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B7vmriHtFheKW3FtD9/bHmgTItAEcQmlYGhNPgM4O48=; b=wU+BAtSRzzKmLl
	KQtin3ru7C4vhX5U8y+rTZyiAlZ+ZDdlXMw9Sb+MaNaTraE0t68B4qYxP6Ykxymmv4u59dPcMOwY+
	k7Q1qktQkLmpiw821qBnUBF5ynapy2e8zlPJEeIbAzNU6qF379mExnlA0691HPekd1gO+lIjRW05a
	4k/qc+rxxbjcO6/zggGSnQb/BEeON/MI//JUc5t2gNKyOmVXcSA3CXgHsAp/7HsdR9iQFBIOq7lUq
	9iwIKa8fUE6n3clfxoedyoVoBU+Du8tOCT0+WZpflE1eoNAHQ+Vd3XjN/mMVrFjL1DAEkH7KIU71l
	5cN/pTVmdXZSotZzK7IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Du-0000000AsmK-3iLm;
	Tue, 22 Dec 2026 14:52:18 +0000
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1Dr-0000000AslG-3vRV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 14:52:18 +0000
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261222145210edf4b6a9dc000207c7
        for <linux-arm-kernel@lists.infradead.org>;
        Tue, 22 Dec 2026 15:52:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=B7vmriHtFheKW3FtD9/bHmgTItAEcQmlYGhNPgM4O48=;
 b=dQMqrUliDra0348HScVwZCChRynH2yoyyHoXTBp+PAyKZfWfVCqDjLOL9cyfFmc+MWXyQK
 wvt4FDB5ldoqi6iWE2GsKkbtOZm0uetHDgVvWaje6Ppm++X5bqO+ODM3llgvupsfymtJM8Kj
 J5NwGQ44LOxptJEpDIrsDdPF2mgCo7Zv4CqIcvvEztkTOCRbPk1LkkLkUEezqElencICRxGn
 pGL8fcrwRelESwUIFxKEreqGiPY3SKzxnBrhScncTuZcO+3OtWsFbuvRtIlkauF30Xa5HIqh
 98lJyoYRQvjURiG3iby2EiFeb4c4FLNInEmpsodn3kMYsIj9tmQ2B1uw==;
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:52:10 +0100
Message-Id: <DNRCHEMA0XTF.3CNR7SUGPMSKK@siemens.com>
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: "Coia Prant" <coiaprant@gmail.com>
Cc: "Jakub Kicinski" <kuba@kernel.org>, <netdev@vger.kernel.org>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Heiko
 Stuebner" <heiko@sntech.de>, "Maxime Chevallier"
 <maxime.chevallier@bootlin.com>, "Maxime Coquelin"
 <mcoquelin.stm32@gmail.com>, "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Russell King" <linux@armlinux.org.uk>, "David Wu"
 <david.wu@rock-chips.com>, <linux-rockchip@lists.infradead.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, "Jiawen Wu" <jiawenwu@trustnetic.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Andreas Ziegler"
 <ziegler.andreas@siemens.com>, "Felix Moessbauer"
 <felix.moessbauer@siemens.com>
References: <20261017054406.1828061-1-coiaprant@gmail.com>
 <20261017054406.1828061-2-coiaprant@gmail.com>
 <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
 <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
In-Reply-To: <CALj3r0ieOZKzinAb2KKyjy0E6Weg7wvsjMj=FExZk8hrGZVpTg@mail.gmail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_065216_538437_DEBC86F2 
X-CRM114-Status: GOOD (  33.43  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 22, 2026 at 3:44 PM CET, Coia Prant wrote:
> Florian Bezdeka <florian.bezdeka@siemens.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8822=E6=97=A5=E5=91=A8=E4=BA=8C 22:32=E5=86=99=E9=81=93=EF=BC=9A
>>
>> On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
>> > On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
>> > SGMII), the PCS does not automatically restart auto-negotiation when t=
he
>> > link goes down and comes back up. Without an explicit ANRESTART, the l=
ink
>> > stays down forever.
>> >
>> > Add BMCR_ANRESTART in two places:
>> > 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
>> >    alongside ANENABLE to initiate a fresh negotiation.
>> > 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completion =
is
>> >    detected, clear the interrupt and trigger ANRESTART to restart the
>> >    negotiation process. Propagate the return value of the restart so
>> >    errors are not silently ignored.
>> >
>> > The restart cannot go through the .pcs_an_restart op: phylink only
>> > calls it for 802.3z interfaces, and SGMII is not one. Changing hardwar=
e
>> > state from pcs_get_state() is already done elsewhere in this driver
>> > (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
>> > so the same pattern is used here.
>> >
>> > The latch is cleared before issuing the restart, not after: clearing i=
t
>> > afterwards would discard a freshly latched ANCMPLT from the new
>> > negotiation. If an MDIO access fails at this point, it indicates an
>> > unrecoverable hardware condition until reset.
>> >
>> > Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() befor=
e
>> > starting AN, matching what xpcs_config_aneg_c37_1000basex() already do=
es.
>> > On the non-inband path the function now returns the result of that wri=
te
>> > instead of the DIG_CTRL1 modify.
>> >
>> > Update the comment in xpcs_config_aneg_c37_sgmii() to note that althou=
gh
>> > the DesignWare databook says AN restart is not needed for MAC side SGM=
II,
>> > some implementations (e.g. Rockchip RK3568) require it to recover the
>> > link after a disconnect.
>> >
>> > This is not a fix for an existing mainline platform: the affected
>> > platform (RK3568 XPCS) is introduced later in the same series.
>> >
>> > Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
>> > Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
>> > Signed-off-by: Coia Prant <coiaprant@gmail.com>
>> > ---
>>
>> Hi Coia,
>>
>> this patch, now commit e42329945d16 in v7.4, seems to break link
>> detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
>> XPCS.
>>
>> My hardware reports the device with:
>>
>>   intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mod=
e
>>
>> Symptom: with the cable plugged in at boot, the interface never comes
>> up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
>> link down. Unplugging and replugging the cable brings the link up.
>> v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.
>>
>> My understanding of what happens:
>>
>> 1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
>>    sets BMCR_ANRESTART when phylink_start() configures the PCS. Before,
>>    if the PHY's copper link was already up (e.g. from firmware), the
>>    result of the last SGMII AN stayed in that register and the XPCS
>>    reported link up. Now it is cleared, and the PHY apparently doesn't
>>    send a new SGMII config word with link up unless its copper link
>>    changes. So the XPCS reports link down until the cable is replugged.
>>
>> 2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
>>    link down with ANCMPLT latched. phylink_resolve() calls
>>    pcs_get_state() twice in a row when the link is down, and a link-up
>>    result can land between the read and the clear, so it can be
>>    cleared before it is ever seen.
>>
>> The commit message says the DesignWare databook doesn't require an AN
>> restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
>> change applies to every XPCS user, would you be OK with making it
>> opt-in? For example, a flag set by xpcs_rk_create() (like
>> xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
>> config_aneg and the ANRESTART calls.
>>
>> #regzbot introduced: e42329945d16
>>
>> Thanks,
>> Florian
>>
>
> Hi Florian,
>
> Agreed =E2=80=94 thanks for the report and the analysis.
>
> What's odd is that Rockchip's original vendor code configures the XPCS
> inside `dwmac-rk` without needing polling or an `ANRESTART` at all.
> Once it's wired through the PCS subsystem, though, link recovery after
> a disconnect seems to need it, so the root cause still needs more
> digging.
>
> In the meantime, gating this behind a quirk flag.
>
> Are you planning to send a patch for this? If not, I can put one
> together and submit it soon to fix the regression.
>

I think you are much deeper into the code than I am. I would highly
appreciate if you would take over. I can happily offer review and=20
testing on my setup.

Thanks for the super fast reply!

Florian

