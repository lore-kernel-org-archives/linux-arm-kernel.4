Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C376606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 05:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zPycsRMF;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=QiKzQd88
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OxWiaLJxgPGkjIy8dRzrCHyCX/gYvqMPzuT/Ixxu2/0=; b=zPycsRMFnC+SgS
	bcZY4oiA/gddIof5TGINXKj/5DAGyJRBgZUSlXmRhEb4YaGwkBwcalx3obUViFfyCTT7gpsWrOEce
	mi0tMvyMxW0oKBPC+9VjGllZnzeic2DV+JfNW9cgw3icjjH9cR0wSl1aRLhgeKj3QcQuTZLDtLB1c
	/fVDVdnDaWPMRYTL+xxA31SKkoty7ZgVe52A/qhLynvTcDFl4oOYBgjqw+BGCrsyLP16k+k+aiefo
	XpwFyf3+PcEIBFFncg1Oek4gHw/AaXsIkfMQdXhDErqqIZk/tODSB8dkPqZC0xYyPglR/FtZScOuY
	aoInDpdzKnjoiaUmTSYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKOR-0000000H2oJ-0DXU;
	Sat, 26 Dec 2026 05:32:35 +0000
Received: from out162-62-57-87.mail.qq.com ([162.62.57.87])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhKOO-0000000H2nL-04T1;
	Sat, 26 Dec 2026 05:32:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798263146;
	bh=OxWiaLJxgPGkjIy8dRzrCHyCX/gYvqMPzuT/Ixxu2/0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QiKzQd88a35lbjpTOTJ5eYmVd03AKGF4CTOjGmaUJkAatc146SEnHX6kdH5SQ0Tjh
	 4CepKLA3abA4DfdQLHYlnJi1eDSEnyTgNv+EM1xfIzW6H2Rwcj850dmjs8Fms3BDdf
	 qY+AmEXKoci4a2mSU4KnCB+An+yXA4JRuXGpB9BA=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 818A582B; Sat, 26 Dec 2026 13:32:24 +0800
X-QQ-mid: xmsmtpt1798263144tlhnf5rxw
Message-ID: <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+SCXf9ZDjb50/20KtKoQPLhOUW7GYVrOp1Y7G38ab6jjyH8sIvE
	 F7psbu46rg3LNLWDZy70ZXH0cBLb89nMMnoyJRZS2JadXjW5/ER3WDQ6i4m5DiiyWU9zgUwtKe61
	 7FLEQk9ae5ccIrKiVsJLeOVSV9ydkzn9HWUl/biL/s7CjczFuevCpvaF8oOcg9ChZbRCPxENuFUR
	 xGHzG1s3gWA06J7CLFSVn7aV41bo3+7ZoTZjcgo/KePzSU/VJqprf7q/enZX8xQTOyGYRE++u8Gb
	 q5+GL5BVCKnXnLl+zJ4J6Pt83REu1rVSOVIYUQFCdlIX7lAgGrKOua9fjYVuFpdFGlOKP9JwF+Xv
	 Crhp0TbqCIvyt4x+VXzWqqUGCqa5nTe/qP2DH1exlsRORr/iErZ/qSiMwMM48IC6grklJAGjLX8P
	 r6E4LkQahz9NC/z2wZwKpjQqMBJa8tb6QH809v0ReC3HwGXuHzVH1MX2SF9zF/vgeUDXNY71lBru
	 WqjiuaGRputhmVuTeUZ6gXfy8CWlcRGChthHKBrevelOLtSGfFpI77SnO8PxHB0VWGQluKPtnl4c
	 8zbirwjidLFxuHA7RD84wV5fsuSuI0Gab96UG8b1CxZUseHGJo6+PChdhTgvlNSANGJOWyYjR98/
	 fX77UyayrvqPMknHjvcS+Rc82VnMIUjqSdkAncWB6UCANn+Rzv9e7tw2D+VwIQFOmH5rzasbJ5Rs
	 t3TC3UipNMepXcDt9V6S6xjnclHmoO+C0Tnc9BalO276tQCSdgQgaWoAvEhN5KtQ/eENcY6VmTj+
	 WMnDp0Uw6uGL5gIrDiR0VqDAbd3EnLLKHKJanz7hPUSQl7EIGFFLvCjNw9ygio7e4DT+cSx9SUU8
	 E5Pmmm+ZSRQa5XD1Z6NpHhjxUQSgWotjDZD02ITyCRBKUI4lT6qz7FkUI72YDNB/Y0k3KgF6m8lj
	 tHEmaQmxCi+/w5aC+l1tZiriMx2RIwsw9FS8eSsxaAAe0GPWSueSdDbrYALEWh01dT1/Vj5pDRTT
	 0nEtqpNw+EpzJYP7pvwaP0MBbrPv+2EXoS4tEZg3P9Pin0MVe6zdYiaX//5RZoOx70wnT9mg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
Date: Sat, 26 Dec 2026 13:32:24 +0800
X-OQ-MSGID: <40e203681ac719632a4606a422daa6f4@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
In-Reply-To: <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn> <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_213232_612914_88786B1C 
X-CRM114-Status: GOOD (  11.49  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 08:39:31AM +0400, Alexey Charkov wrote:
> Agreed: before the affected boards get fixed, applying this change
> would make them unusable, so my series (or some variant of it) must
> land first, and backporting should probably be skipped (the
> alternative is trying to make sure that DT and three different
> subsystem changes land as one block, which is fragile)

Hi Alexey,

Agreed completely -- let's hold the RK806 fix until your RK3576 HDMI
supplies series lands, and drop Cc: stable@vger.kernel.org.

> FWIW, this PMIC fix is exactly what I did locally, but note that more
> rk8xx variants are affected the same way, not only rk806.

Thanks for the pointer. I audited all 8 variants in
drivers/regulator/rk808-regulator.c and found two more affected:

- RK816 (4/10 rails, Fixes: 5eb068da74a0): all 4 DCDCs
  (rk816_buck1_2_ops_ranges, rk816_buck4_ops_ranges, and dcdc3) use
  regulator_is_enabled_regmap() on volatile write-masked
  RK816_DCDC_EN_REG1. Note that dcdc3 currently shares rk808_switch_ops
  with non-write-masked RK808/RK818 switches, so it needs a dedicated
  rk816_switch_ops (which can also wire rk816_set_suspend_{enable,
  disable} using the already-defined rk816_suspend_bits[RK816_ID_DCDC3]
  instead of rk808_set_suspend_*).

- RK801 (7/7 rails, Fixes: 3e10bbd9c8a6): rk801_buck_ops,
  rk801_reg_ops, and rk801_switch_ops all use
  regulator_is_enabled_regmap() with ENABLE_MASK() on
  RK801_POWER_EN0_REG / RK801_POWER_EN1_REG.

(RK809/RK817 already use rk8xx_is_enabled_wmsk_regmap() everywhere;
RK808/RK818 are non-write-masked and RK805 uses single-bit enable_mask
with enable_val = 0, so they are unaffected for is_enabled. Separately,
drivers/mfd/rk8xx-i2c.c also omits RK801_POWER_EN0/1 and
RK816_LDO_EN_REG1/2 from volatile_reg.)

I only have RK806 hardware for testing (no RK801/RK816 boards), though
neither RK801 nor RK816 currently has any in-tree DT users. Mark and
Alexey, how would you prefer to proceed:

1. Send RK801 and RK816 as separate compile-tested-only patches now
   (or let Alexey send them if already queued), and resend RK806 v2
   (without Cc: stable, with Sebastian's Reviewed-by) once the RK3576
   HDMI supplies series is merged; or
2. Hold everything and send a 3-patch series once the RK3576 series
   lands?

Best regards,
Ruiqi


