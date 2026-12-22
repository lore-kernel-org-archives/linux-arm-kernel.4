Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A30606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 14:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZZFKs1vR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=florian.bezdeka@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=gUKffXXu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y1JoCUoqQsrq9jJm0f1DmoMCWFFXObvk6drNEPmI6iM=; b=ZZFKs1vRnJmKwT
	zXJxDtXDjmCQW4zleOO9UP2plbRC/tftkfzv3Wj2LRFar+j1lv4dJ5r7tloXXw4YepM4Ozr+ryEY/
	5R7ijh+DJwalksImEI92i85HA7IO8+SC8VP1mzOb9Y/kcKY/wsrTuNGySF+9Wllx3we+v13Gz3p5v
	xyk2MDCRv3Q5ffUD1a/0GfylUSFJntvNKj5p26f5gyXJ8UsAMzG6iUOuW7leSSF0BfxHhLsjZ0W1n
	Vn2NWR7FaKGtRcH3uWw+K7UOyQtOqXaocO9FtnvhBzV2Jrt15/oAa7EdFqPNCoxaa/rkYqocmWzhk
	EEmR1ONJO9gNmu7UYmzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0uz-0000000ArTl-3bu9;
	Tue, 22 Dec 2026 14:32:45 +0000
Received: from mta-64-226.siemens.flowmailer.net ([185.136.64.226])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0uw-0000000ArS4-0gy3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 14:32:44 +0000
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261222143236e450e6ea6400020752
        for <linux-arm-kernel@lists.infradead.org>;
        Tue, 22 Dec 2026 15:32:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=florian.bezdeka@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Y1JoCUoqQsrq9jJm0f1DmoMCWFFXObvk6drNEPmI6iM=;
 b=gUKffXXuxvhxIQUcsD8T4ZibKGGtxG+d3yjZSf5OXld9qUe0HOZDcrJWm6goqOi+Z/kjp6
 VlKAtkxd2gLcwfMRictriCcJdo0mdKZ6mAuKV6saB1IT/cfIh9N2joWoRDCdQrX7z/hjMPYN
 aDT4mrP+fEBOGP2KsWBnI6I0GKMt521MCZANLt4G4BOuffQ1UJ6wH4b5Gs5vnvxNO4UdXvNC
 e+Rn61VAJHCfREYk8WgTSpI644TVieclF8acXF99p2faDxDxl0A7q/xtNQoo4RFxPjp6aNJb
 UgoAJzNZn44RxWzjSEYneDDfjAtCEr/laYj7iaR/U7gk6QMO6g8dNkzw==;
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:32:36 +0100
Message-Id: <DNRC2FBY4452.2BZXRJMCL6CTI@siemens.com>
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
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
Subject: Re: [PATCH net-next v12 1/6] net: pcs: xpcs: add ANRESTART support
 for SGMII link recovery
From: Florian Bezdeka <florian.bezdeka@siemens.com>
To: "Coia Prant" <coiaprant@gmail.com>, "Jakub Kicinski" <kuba@kernel.org>,
 <netdev@vger.kernel.org>
References: <20261017054406.1828061-1-coiaprant@gmail.com>
 <20261017054406.1828061-2-coiaprant@gmail.com>
In-Reply-To: <20261017054406.1828061-2-coiaprant@gmail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-68982:519-21489:flowmailer
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_063242_763553_88C2EB0D 
X-CRM114-Status: GOOD (  24.52  )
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

On Sat Oct 17, 2026 at 7:43 AM CEST, Coia Prant wrote:
> On some hardware using the DesignWare XPCS IP (e.g., RK3568 MAC side
> SGMII), the PCS does not automatically restart auto-negotiation when the
> link goes down and comes back up. Without an explicit ANRESTART, the link
> stays down forever.
>
> Add BMCR_ANRESTART in two places:
> 1. In xpcs_config_aneg_c37_sgmii(), when starting AN, set ANRESTART
>    alongside ANENABLE to initiate a fresh negotiation.
> 2. In xpcs_get_state_c37_sgmii(), when link is down and AN completion is
>    detected, clear the interrupt and trigger ANRESTART to restart the
>    negotiation process. Propagate the return value of the restart so
>    errors are not silently ignored.
>
> The restart cannot go through the .pcs_an_restart op: phylink only
> calls it for 802.3z interfaces, and SGMII is not one. Changing hardware
> state from pcs_get_state() is already done elsewhere in this driver
> (xpcs_get_state_c73() calls xpcs_soft_reset() and xpcs_do_config()),
> so the same pattern is used here.
>
> The latch is cleared before issuing the restart, not after: clearing it
> afterwards would discard a freshly latched ANCMPLT from the new
> negotiation. If an MDIO access fails at this point, it indicates an
> unrecoverable hardware condition until reset.
>
> Also clear DW_VR_MII_AN_INTR_STS in xpcs_config_aneg_c37_sgmii() before
> starting AN, matching what xpcs_config_aneg_c37_1000basex() already does.
> On the non-inband path the function now returns the result of that write
> instead of the DIG_CTRL1 modify.
>
> Update the comment in xpcs_config_aneg_c37_sgmii() to note that although
> the DesignWare databook says AN restart is not needed for MAC side SGMII,
> some implementations (e.g. Rockchip RK3568) require it to recover the
> link after a disconnect.
>
> This is not a fix for an existing mainline platform: the affected
> platform (RK3568 XPCS) is introduced later in the same series.
>
> Tested-by: Jiawen Wu <jiawenwu@trustnetic.com>
> Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Coia Prant <coiaprant@gmail.com>
> ---

Hi Coia,

this patch, now commit e42329945d16 in v7.4, seems to break link
detection on Intel mGbE (dwmac-intel) with an SGMII PHY behind the
XPCS.

My hardware reports the device with:

  intel-eth-pci 0000:00:1e.4 eno3: configuring for inband/sgmii link mode

Symptom: with the cable plugged in at boot, the interface never comes
up. The PHY reports link, but the XPCS doesn't, so phylink keeps the
link down. Unplugging and replugging the cable brings the link up.
v7.3 works fine, reverting e42329945d16 on top of v7.4 fixes it.=20

My understanding of what happens:

1. xpcs_config_aneg_c37_sgmii() now clears DW_VR_MII_AN_INTR_STS and
   sets BMCR_ANRESTART when phylink_start() configures the PCS. Before,
   if the PHY's copper link was already up (e.g. from firmware), the
   result of the last SGMII AN stayed in that register and the XPCS
   reported link up. Now it is cleared, and the PHY apparently doesn't
   send a new SGMII config word with link up unless its copper link
   changes. So the XPCS reports link down until the cable is replugged.

2. xpcs_get_state_c37_sgmii() now restarts AN on every poll that sees
   link down with ANCMPLT latched. phylink_resolve() calls
   pcs_get_state() twice in a row when the link is down, and a link-up
   result can land between the read and the clear, so it can be
   cleared before it is ever seen.

The commit message says the DesignWare databook doesn't require an AN
restart for MAC-side SGMII and that this is an RK3568 quirk. Since the
change applies to every XPCS user, would you be OK with making it
opt-in? For example, a flag set by xpcs_rk_create() (like
xpcs_config_eee_mult_fact()) that gates both the INTR_STS clear in
config_aneg and the ANRESTART calls.

#regzbot introduced: e42329945d16

Thanks,
Florian


