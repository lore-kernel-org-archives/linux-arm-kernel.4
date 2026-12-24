Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C8D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 22:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fEGd2KyB;
	dkim=pass (2048-bit key) header.d=psihoexpert.ro header.i=@psihoexpert.ro header.a=rsa-sha256 header.s=dynu header.b=KxHjIjXm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7qjWhmz+NoIBFtFzSbLLObUHaQmVgqZWUmem4We1Rrc=; b=fEGd2KyB7fLw/kfeGya/GNPmCq
	cilIQN3fK0xIw9Jo5EA8LafT5Te0f/RBpbLu25QU1J4KyC0FOzq4BXyhbh8KIH2zgymw+LoSmr7rT
	HfrxHXcPBfWoBtu3yErdI84ARcjrbGRKxUyuOQT+5jsU0BjKLYN2LG2foFrE/7Lt9KUB+j7+fBu2A
	enznmlf97eqpHrZXDyAzu2h3bpQIJvRvs5n2Rsec0f+rauIHvp6SwiklRNU7VVnzFo5iwVGc1I86A
	nSruloPmqjnQ/LbhsL+NibOthL/17tsNdO06U8VfE4Xxq5ZMSNCTvi1r0xmoMM4vWX5NqjU3kgm0V
	5dA0J6qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrLT-0000000FkfN-20I6;
	Thu, 24 Dec 2026 22:31:35 +0000
Received: from mx1.wiredblade.com ([162.216.242.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrLP-0000000Fked-2QUd;
	Thu, 24 Dec 2026 22:31:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; d=psihoexpert.ro; s=dynu;
	c=relaxed/relaxed; q=dns/txt; h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=7qjWhmz+NoIBFtFzSbLLObUHaQmVgqZWUmem4We1Rrc=;
	b=KxHjIjXmN4anBLciGSF2u/2AeJUO1MsuplqAroW1JndT9FOgnqYWR042i9K857/RrON0Cho5ahQ027zZUN9NhFB4A2Fq2zpecdrpUHa3RxP4XauwarX+OGjHtn38DdUVEFhg+TOds8TjBwCcJwdrYA1iSX3x6qMzHCfTpZTwpSXWlC5WNoGZIINK+OLtS2CXgoNQ5B288MJXua4MXCzPgTc0OiFU2fMEHSfAGH1mTVBNVWdhsbdF3roELc
	W0ydeV0uHKNCwPUdw4TEowPInNob4AA3DenJlQ2bC4F194ayX38Pw2svnH1agwXzI4TisDOrxh2KnUiQXHCzMXxM9zhw==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=Idf2iAZUYatJZpCEPMO2CtS0yFo9zOWewXUzQ+Pfu5Jno+5/uG8TxrGkUlzEXWfOaPImIMrBDzue1lBBwec5vzvjCm421Sj5rKrRvX99LNZKwYehG6GTC3e1XbwdUDcPeZNvqVCacD5X2pyAgxmRsQ+wLet2ORza69DkcHXbPO8fEMz9Eq1d61D9ht2t0bhzsHd3zBcRruScB66sLYUkiY0imDqZw8W1ZZccfHhtesaA/3u0Rh/nfmwFu8
	r4cVlTsCjt0suVMcC2PZwcbRKbpcpeoP/cNVqg8U1Je7J5sPv5xDRz2RPNORN4o8xoizaDfbhj4uBe6G+Ca70/3k9Xkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Subject:Date:Message-ID:To:CC:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=7qjWhmz+NoIBFtFzSbLLObUHaQmVgqZWUmem4We1Rrc=;
	b=xrPesXUZ+ykbRfAwPOyvay2GSk5SwmnO2ElFr7iBW5FAs76LRP3qEwSWnUzqkp6P8H/5fYDoi3IR7rYO506S88zFyHvX23GFLvqlPj6sXRrX8i73SyVKsSHRVX1PEkssdCd2acXPNXc43g3SOx27o1AtCX6ayt5iFdbN1GIsGB2uAg21ORI2h4tK9wGNsf12w1X3xaeA1L8GIXKmhVChCdCeeW85bCQ4N3hJkc/lpsb0tY5ibg/ZdO78k0
	er7AKA0FT4jD2KvgUxy/plJheZ0FIZxyfSHKidnrVSY8mK+LKXdH6Xgy4MHE7eYWJFAzGr0UmD2CCW8kp1Q2evJ0sfcQ==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=fail
Received: from GRAPHRT (188-24-193-1.rdsnet.ro [188.24.193.1])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256)
	; Thu, 24 Dec 2026 22:31:18 +0000
Date: Fri, 25 Dec 2026 00:31:14 +0200
From: Marius Dinu <marius@psihoexpert.ro>
To: Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
	Coia Prant <coiaprant@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Message-ID: <ay2dMrHm04OVbaD8@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=fail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_143131_674718_F4D78479 
X-CRM114-Status: GOOD (  29.56  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-24 15.38.19 ++0100, Heiko Stübner wrote:
> Am Donnerstag, 24. Dezember 2026, 12:27:37 Mitteleuropäische Normalzeit schrieb Shawn Lin:
> > PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> > DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> > enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> > PM_GENERIC_DOMAINS_OF.
> > 
> > RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> > HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> > PSCI. All devices with power-domains then fail to attach to a domain and
> > fail probe when CONFIG_MODULES=n:
> > 
> >   rockchip-rga ff920000.rga: ignoring dependency for device,
> >   assuming no driver
> >   ...
> >   panfrost ffa30000.gpu: ignoring dependency for device,
> >   assuming no driver
> > 
> > Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> > driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> > -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> > dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> > ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
> > 
> > On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> > glue driver, but it no longer forces genpd on. If the XPCS device is never
> > instantiated the driver simply never probes; if it is probed without genpd,
> > dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> > 
> > Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue driver")
> > Reported-by: Marius Dinu <marius@psihoexpert.ro>
> > Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> > Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> > 
> > ---
> > 
> > Changes in v2:
> > - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead of
> >   adding a Kconfig dependency, a conditional select and an xpcs_rk_create()
> >   stub.
> > 
> >  drivers/net/pcs/Kconfig | 1 -
> >  1 file changed, 1 deletion(-)
> > 
> > diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> > index 108d47257bee..19ae5af2335a 100644
> > --- a/drivers/net/pcs/Kconfig
> > +++ b/drivers/net/pcs/Kconfig
> > @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
> >  	tristate "Rockchip XPCS controller support"
> >  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> >  	select GENERIC_PHY
> > -	select PM_GENERIC_DOMAINS if PM
> >  	help
> >  	  Support for XPCS controller on Rockchip RK356x SoC.
> 
> hmm, I'd disagree with the solution I guess.
> 
> RK3288 also has power-domains, which I guess are currently broken due
> to the HAVE_ARM_SMCCC_DISCOVERY thing there?
> (same for rk3188, rk3066, etc)
> 
> Disabling PM_GENERIC_DOMAINS is just hacking around the actual issue
> that the arm32 power-domains are currently broken I guess?
> 
> 
> arm_smccc_1_1_get_conduit() has stubs for when 
> CONFIG_HAVE_ARM_SMCCC_DISCOVERY is not enabled.
> So I guess the nicer option would be to just set 
> drivers/pmdomain/rockchip/Kconfig to
> 
>     depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64
> 
> I guess, as the ARM32 SoCs do not care about the SIP call to
> trusted-firmware at all.
> 
> 
> Heiko
> 

The rockchip power domains driver does support RK3288, but it's not visible
in menuconfig because of HAVE_ARM_SMCCC_DISCOVERY dependency. I removed that,
built the kernel with the driver, and everything works, net and video. No
errors at all.
My system doesn't have SMCCC/PSCI/TEE-OS/BL31.

However, "depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64" does not make it
visible. I had to comment it out entirely to see the driver.

Marius


