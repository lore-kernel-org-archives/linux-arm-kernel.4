Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8D8606A6A8
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sMoSatcP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVqr8dxF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xRsopmNdnQc0hj2Y6XlzpLPIHQqrX0Un4QXfWuUkfZo=; b=sMoSatcPkRh996cFbpNIWo+1Kg
	++418v/h8IHIiflRGBa2Dg9ZHaqwJoo10j/F4vmusvZTQKmufVIM/Kn296HucwSKaB65ntpyPk3Qq
	8vyQJ2VCsqMH2U23O26AMrheud3q7wuufxWcsNn+XrSKMNhWmHSeY9euIfXQAyTvKLCslSxaizgkY
	oOCieTSmhEuLsP6Dq6Gnsd/SxopuR/0ZGw0Ipfsya69zzpqeE9nZNmVpIWVNhjPiJsPcR7DcQnkCn
	kaymmVjm2EGNbLpjj07qOtg60ZUIvldMVy47hwv+4LfOgkZvfYbQoEb5cV5dQaXw4qV1z96aafYtj
	/dJCNX8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd45V-00000007K7Z-46fn;
	Mon, 14 Dec 2026 11:19:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd45T-00000007K66-433D
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:19:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F105162060;
	Mon, 14 Dec 2026 11:19:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE90B1F00936;
	Mon, 14 Dec 2026 11:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247162;
	bh=xRsopmNdnQc0hj2Y6XlzpLPIHQqrX0Un4QXfWuUkfZo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nVqr8dxFcvlx3wR6Vpn8Wy3hFR8QBPncdZhIeQ9kn7XeloxaOD0jHExzsBs2vzr0J
	 R7lUu6atZ+Bsw57MxNWo5zec7yp9gbe6Exs5lzrS23dtOJp0sxRr5l+BlLjb1SXdQq
	 c19sVSxQrGot1tEJaFNEUvf7kB4G8V/5Vf50V1DTf4FhA+taFuLvZOQKqCDb6RJ4dM
	 4NLVTJe9njsGpBmpVoWQbwkFQv2r+KWTvDIbULcHV5FZia3Rm067VtEqO6GOyNsX/s
	 rMwZ+WGioQxCJg9C1kvkYVqKtBGcbZN/QpVRD8DZUlJJYsTqDWqxfc99JKSvlK60W5
	 UVe49td4HIytw==
Subject: Re: [PATCH net] net: stmmac: xgmac: fix flexible PPS outputs 1-3
 before core 3.20
From: netdev-bot+sashiko@kernel.org
To: jjc@jclark.com
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 0x1207@gmail.com,
 fancer.lancer@gmail.com, jacob.e.keller@intel.com,
 lorenzo.bianconi@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Mon, 14 Dec 2026 11:19:21 +0000
Message-ID: <179724716145.3136.6036174580239834977@kernel.org>
In-Reply-To: <20261210111619.874604-1-jjc@jclark.com>
References: <20261210111619.874604-1-jjc@jclark.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In dwxgmac2_flex_pps_config()
  (drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c), PPSEN0 is put…
- [Medium] On XGMAC cores before 3.20, if PPSEN0 is clear, disabling
  output 1-3 returns success but the output keeps pulsing.
- [Low] On XGMAC cores before 3.20, enabling periodic output 1, 2 or 3 in
  dwxgmac2_flex_pps_config() now clears XGMAC_PPSx_MASK(0) and sets…

--

net: stmmac: xgmac: fix flexible PPS outputs 1-3 before core 3.20

On XGMAC cores before 3.20, PPSEN0 switches every PPS output between
fixed and flexible mode, and PPSEN1-3 are read-only. Since db456d90a4c1,
enabling outputs 1-3 has left them stuck at fixed 1 PPS. This patch
changes dwxgmac2_flex_pps_config() so that, on those cores, enabling
outputs 1-3 clears output 0's field and sets PPSEN0.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> index c43e8c597a09c..aff2db4139bad 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> @@ -1181,16 +1181,27 @@ static int dwxgmac2_flex_pps_config(void __iomem *ioaddr, int index,

[ ... ]

>  	val |= XGMAC_PPSENx(index);
> +	if (index && !(val & XGMAC_PPSENx(0))) {

[Severity: Medium]
This handling only runs on the enable path. Can the disable path still
hit the problem the commit message describes?

Earlier in dwxgmac2_flex_pps_config(), the disable branch returns before
it reaches this code:

	if (!enable) {
		val |= XGMAC_PPSCMDx(index, XGMAC_PPSCMD_STOP);
		val |= XGMAC_PPSENx(index);
		writel(val, ioaddr + XGMAC_PPS_CONTROL);
		return 0;
	}

On a pre-3.20 core, XGMAC_PPSENx(index) is read-only 0 for index 1-3.
PPSEN0 keeps whatever value was read back from the register.

According to the commit message, every output carries the PPSCTRL0
fixed mode signal while PPSEN0 is clear. PPSEN0 is clear after boot, and
after a MAC reset clears MAC_PPS_CONTROL.

In that state, would a PTP_PEROUT_REQUEST with on=0 for output 1 return
0 while the pin keeps putting out 1 PPS? The path is:

stmmac_enable()->stmmac_flex_pps_config()->dwxgmac2_flex_pps_config()

with enable == false.

The commit message's diagnosis, "sets only the requested output's PPSEN
bit, so outputs 1-3 stay in fixed mode", seems to fit this branch too.
Should the same PPSEN0 handling be applied before the STOP command is
written?

> +		u32 version = readl(ioaddr + GMAC4_VERSION);
> +
> +		if (FIELD_GET(DWMAC_USERVER, version) == DWXGMAC_ID &&
> +		    FIELD_GET(DWMAC_SNPSVER, version) < DWXGMAC_CORE_3_20) {

[Severity: Medium]
Does this check leave XLGMAC uncovered? dwxlgmac2_ops also uses this
function:

	.flex_pps_config = dwxgmac2_flex_pps_config,

hwif.c matches XLGMAC with .dev_id = DWXLGMAC_ID (0x27). That means the
USERVER == DWXGMAC_ID test is never true on XLGMAC.

Before db456d90a4c1, the enable path set XGMAC_PPSEN0 for every index on
both XGMAC and XLGMAC. That commit changed both to
XGMAC_PPSENx(index). This fix restores PPSEN0 only on XGMAC.

Suppose XLGMAC's MAC_PPS_Control works like pre-3.20 XGMAC, with only
PPSEN0 writable and acting as the global fixed/flexible switch. Would
outputs 1-3 on XLGMAC then still put out 1 PPS after this patch?

Was XLGMAC checked and found to be unaffected? If so, could the commit
message or the comment say so?

> +			val &= ~XGMAC_PPSx_MASK(0);
> +			val |= XGMAC_PPSENx(0);

[Severity: Low]
This isn't a bug, since PPSEN0 is a single global switch and the driver
always set it before db456d90a4c1. It does have a visible effect that the
commit message leaves out, though.

Enabling output 1-3 now stops the default fixed 1 PPS signal on output 0.
The code comment says "PPS0 is then stopped", but the commit message only
describes the register write.

Nothing clears PPSEN0 again later. Disabling index 0 sets
XGMAC_PPSENx(0) again, and disabling index 1-3 keeps the PPSEN0 bit read
back from the register. So PPS0 stays stopped until a MAC reset, or until
output 0 is programmed explicitly.

Could the commit message mention this for boards that use the default
PPS0 1 PPS signal, and for stable backports?

> +		}
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210111619.874604-1-jjc%40jclark.com

