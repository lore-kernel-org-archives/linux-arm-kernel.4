Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1B3606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=isrBEmlh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RSWq3nXI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PikeBKKE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=; b=isrBEmlhX/IfFhBN1D+ecONRrc
	26Me642cIwRzPA7vnNBTcwjWMSM8uPlIitLd+QCNICOgLwaVPpzC3w4ZuhEEpgc8ZWcpOoyhfexNN
	qkzad4QCx5U6BkEj0+vN+SGeAG/IpUGYGW2DjfIPnYs4MdY01HGnq+0zcA5QOOMO62Dj/c0ECa6Fn
	9yr1v+ZC2SdRhR07slL4OpQjNBmkmc6C8+FfUbl12vrA07nuttmiArGxCIFJnhwIeVRbXZ9qoQzes
	zJD4EX1Q0HMMqP3KQQyrhTKCd8FkSxqItqGtdf0BYwSiqM2jSQXMTyDTyA5veBv7yVR5lAMwv6/MQ
	Cu4gFwdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUFq-00000001oQf-1YfO;
	Fri, 18 Dec 2026 09:27:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUFN-00000001nrq-0Tun
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:27:49 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0KJ923013
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:27:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=; b=RSWq3nXIEyxRCRx0
	wjeUfAoZQcIyyq7AzqGmtzf71Rpgmt8MAoiL0DRGcnOO48EqkZKaPNNagzli0DfB
	yG6mBrddVSE1esd/D0ALz+u1cM+hyLxV7tPSle0yaZIJqNMC/4cuaFt1Ngdawp2Q
	swGx95H4dHDSNSCHOJ6M+1Jle+g0Vhn5ylVsSEfK4GKvOjUS8FePcIg6WNc5CEUP
	6KNvMFZKkmkGjpMjkjpsLzLwZdh/LfK+6IxqKY62H909XCwAbriq65WSb8+djDgt
	LPxIBNufRS7ufReCIaRAnAAW8hByLcM81UCcGEDwl91EbbShbEy2vYj1+ZI9uefn
	aPWpHw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htwes-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:27:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1808120a91.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586048; x=1798190848; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=;
        b=PikeBKKEw6QN6pI2KoWXGjot6pIzK/NE2MMPjznESdrcYtk4a0bTcKLDH2MoMDFb6h
         MF7tw67uYCcFSZx7o10yjHBy3a2FbcZlRfAfe6L999YLnpU5UAUOU1ythhVzjdgB4Ib3
         YPPuzmmeBcfbccgPzdDYSmIFqFRF67FTdK19bdjfKJh2HP2ZFueXFmM8f1Z5J9DtyPjm
         f/TeYQH86v3p/dv6slGImCt82MgsbdQ8qVgZFmHWnwdAev3rC6ti7Iiv/eKFM0sL2W+d
         LXY2mYSVm/O44Ife3wju66+vFDDrYVBT6YGwV5S9n19jFleU49SLNOO65kNs6gbDcU4S
         E6vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586048; x=1798190848;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nJWvx5+U9G/F57wcQYd9Tw0M25ye8L8OsqbtYSrA8Y8=;
        b=U0Zo+QOb39bo6q3F6XUximdqSg8bIshxAXqnjjqgPyxYE1PvEcrvHU37H51/RHwq9M
         HQho/ei0LeyLvvMoLltbosl2m+Gbe+GpKQs0INZgHsRD8ZcPpPJTzp5P8VhqC6kREaV9
         p8fWGYbHsTnRQZp5JjlAuz5LZDTDUrQmhFmV0yzxKpuRIKJMmc8HnMdgJYpvYS1uf1WE
         zAEJIpyWAK8R7RCTVCF2oBj+4jmpvVvO3tbBHdmUIYD9e/9pB46el3mLLgohScRzJLpj
         EdITBnvdVxp/bOsx1FHPhXOQwmWodGi/9mLsCkiK+8iTYrtKknO6yzmWx9LZgeBp2ww7
         kY2w==
X-Forwarded-Encrypted: i=1; AL+hErFcOrn4Gg1aQX6PFOobM3Ejwfm9bjaMSV0r8awqAkyCaw6xO+lhncMIYnwHVfSL3BBa4JxtwPUPp6goavA7Qxms@lists.infradead.org
X-Gm-Message-State: AB4q+uGn19kAdlTt53yJHZQ7AJK3uEyqhVJaCvr2kRWt8IUAb4Ljqzz+
	5Ut98mily/SMxFOjwJP4vAjxKTITSiwfR948jSHzWaYQR0oaXSp7TT0C8JpsKFGBUHR3Kizf71L
	mL0f39dcTP8O+B4VAim/zzGOoKgxGeFS/MsImB0gjdYS3fbCN28WmovIQf4tanvyDjP7/9Jwh0+
	lmHw==
X-Gm-Gg: AZFdTZfiNQZUIVxaMJZTqOkgMOWJBnvrgaGbA3tvMCYpIQV9qexzZDn47DuDrKZYS5+
	xEA2EFCKUCa3ccxZPRmQ/ehM/WI9yIjvMtOWhPaWq0cET8OHEvTg7Zp/lNeSzt9usjiF8kyFzXV
	hsDihgy4cS8llM5UUvdcO2QwdQrk4ZJfW7G5ZApHSPXOdUAatnPRcQDbp2QBSK0ekL9KDLFpJPT
	XYuiwIOJuAKp2nFoh6fEC/72G7NHad69L+lJZWtQOENgcdGBWiSKDIRp0co3ke1/+L45YIfTKGi
	NSsl6GV0MIg7RqzwANiHzgjlYUC43cU8U+K1aRlGbwSmnfRkCdjkLbkubNC7lBS4QDRdCqLW+NA
	pckp8THkDFsW/H5llUQNrCGu3rZDuGISLkW0dgzyoZgRejAdYoUH4fli9CUDpwSV1x5s8zekndA
	==
X-Received: by 2002:a17:90b:394d:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b98f679451mr1162549a91.21.1797586047369;
        Fri, 18 Dec 2026 01:27:27 -0800 (PST)
X-Received: by 2002:a17:90b:394d:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b98f679451mr1162512a91.21.1797586046621;
        Fri, 18 Dec 2026 01:27:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20431420a91.8.2026.12.18.01.27.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:27:26 -0800 (PST)
Date: Fri, 18 Dec 2026 14:57:16 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch,
        hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
        andersson@kernel.org, konradybcio@kernel.org,
        alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
        joabreu@synopsys.com, maxime.chevallier@bootlin.com,
        mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayT8dIRLYSF+9mQT@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
 <179753000846.3147.14512233554136034376@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179753000846.3147.14512233554136034376@kernel.org>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24fc80 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=N3Ghvsu_S9CnnUvtkHwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 0t6Go5HdPY7BAavsgPB0vCEoaT3r2d43
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX0esqmJVkX3kt
 B7no4IrK0r05I+gJw2aD5wp0l7zJc0MR04fQfUJLqdsBj9FHUl3V/uDNtryn1XJS1L0OwK0wo5R
 TUv4H5rMdrCxWCxrwguP8Ns4alVisfC+tbjNrAYfeC3lUzeVXVR8JiHLK55Qmf/mVAEymjtYsgE
 Fau01qwr9YpUFOSYvu6I322d4x0ms+C89QfM/7xf+8SU/uxIeNtl3BoClHogkqn9V4CWFFzVWqN
 CEzknEF9YJoHmrnfxbDr5BoR2JN9GcKETSth9TScFm0qcVFZWMBFEEKmSYiK28YR+t24AyZc44q
 8pNS5Sg71JhKFTFejLxmqbtYAePsrCy6UbQvTLyYfnXusRHuP9B522YJ4d3i3PMZw73F79hSNYt
 UjuMrUYK+9AKkWYa3q111MsJmwduMymhXGP6Ko2AqiCzq1Zm8i8J5APek51xikZALNVua80UYfV
 yThx0gyoxxWeR/RpLDw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXzJS2ghrOrroP
 lblqdfvo1UblWxPErCWSNeDLJJw/gZTiLCtImKRDBTBe0JF8Neco0UFNDfmtMOJI/jepfEaHpAx
 AOAlFUcRgIg2Wi7GITC1JBGGsCnhWRo=
X-Proofpoint-GUID: 0t6Go5HdPY7BAavsgPB0vCEoaT3r2d43
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012729_483891_0B0A8665 
X-CRM114-Status: GOOD (  45.89  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:53:28PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Shikra puts the core-owned "stmmaceth" AXI clock in the OPP-
>   managed clock list (shikra_noc_clk_names).
> - [Medium] With qcom,shikra-ethqos, a phy-mode of rgmii, rgmii-rxid or
>   rgmii-txid is accepted and the driver goes on to program the hardware…
> 
> --
> 
> net: stmmac: qcom-ethqos: add Shikra EMAC support
> 
> This commit adds a shikra_data descriptor and the qcom,shikra-ethqos
> compatible to the qcom-ethqos glue driver. The descriptor enables three
> NOC clocks (stmmaceth, axi-noc, pcie-tile-axi-noc) whose rates are set
> through an OPP table for VDD_CX voting. It also sets a 36-bit DMA width
> and phy_managed_delays to select the rgmii-id DLL-bypass sequence.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index 1da727fb8c592..0201ba2e3158e 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
> >  	.setup = ethqos_scmi_setup,
> >  };
> >  
> > +static const char * const shikra_noc_clk_names[] = {
> > +	"stmmaceth",
> > +	"axi-noc",
> > +	"pcie-tile-axi-noc",
> > +	NULL,
> > +};
> 
> [Severity: Medium]
> Can stmmaceth run at the max OPP rate while this device holds no VDD_CX
> vote?
> 
> Listing "stmmaceth" here puts it under OPP rate control. The stmmac core
> still enables and disables the same clock (plat->stmmac_clk) on its own
> schedule, outside the OPP vote.
> 
> On runtime resume, the core ungates the clock before the glue votes:
> 
> drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_bus_clks_config() {
>     ...
> 	ret = clk_prepare_enable(plat_dat->stmmac_clk);
>     ...
> 	if (plat_dat->clks_config) {
> 		ret = plat_dat->clks_config(plat_dat->bsp_priv, enabled);
>     ...
> }
> 
> The previous OPP set left stmmaceth programmed at the max rate. On
> suspend, ethqos_clks_config(false) only calls dev_pm_opp_set_rate(dev, 0).
> In drivers/opp/core.c, _disable_opp_table() drops the bandwidth, level and
> required-OPP votes, but it never lowers the clock rate.
> 
> So the clock is ungated at the max OPP frequency before
> qcom_ethqos_set_opp(ULONG_MAX) runs. This happens on every ndo_open and on
> every MDIO access that goes through pm_runtime_resume_and_get().
> 
> Teardown has the reverse ordering. stmmac_dvr_remove() calls
> pm_runtime_get_sync() and then pm_runtime_disable()/pm_runtime_put_noidle(),
> so no suspend callback drops the core's stmmac_clk reference. The devm
> unwind then runs:
> 
> ethqos_clks_disable()
>     ethqos_clks_config(data, false)
>         clk_bulk_disable_unprepare()   <- drops only the glue's reference
>         dev_pm_opp_set_rate(dev, 0)    <- CX vote released
> ...
> devm_stmmac_remove_config_dt()
>     clk_disable_unprepare(plat->stmmac_clk)
> 
> Between these two steps, stmmaceth is still enabled at the max OPP rate
> and the CX vote has already been released.
> 
> genpd does not seem to cover this window. The driver drops its own vote
> before genpd_runtime_suspend() saves the performance state, so genpd
> restores 0.
> 
> Probe has the same ordering: stmmac_probe_config_dt() enables stmmac_clk
> before ethqos_hlos_setup() places the vote.
> 
> The commit message says:
> 
>     Set the NOC clock rates through an OPP table to ensure proper voting of
>     the VDD_CX power domain. The stmmac core enables stmmaceth before the
>     glue driver applies the OPP vote, both at probe and on resume.
> 
> This covers the probe and resume ordering. It does not explain why
> running unvoted at the max OPP frequency is safe, and it does not mention
> the teardown case.
> 
> Should stmmaceth stay out of the OPP-managed list, or should the vote also
> cover the core's enable and disable of that clock?
> 
> The QCS615 patch later in this series only adds a descriptor and does not
> change this.

There's precedence for this order in the current kernel: sdhci-msm and
spi-geni-qcom follow similar Qualcomm OPP ordering.
sdhci-msm drops its OPP performance state before gating the clocks and
enables the clocks before restoring the state.
spi-geni-qcom similarly restores resources before applying its OPP
request.

ETHQOS is more conservative on suspend for the clocks it owns: it
disables its NOC clocks before releasing the OPP vote. The brief
core-owned stmmaceth enable window therefore follows existing upstream
practice and has been tested on multiple Shikra board designs.

> 
> > +
> > +static const struct ethqos_emac_driver_data shikra_data = {
> > +	.dma_addr_width = 36,
> > +	.has_emac_ge_3 = true,
> > +	.noc_clk_names = shikra_noc_clk_names,
> > +	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
> > +	.rgmii_config_loopback_en = false,
> > +	.phy_managed_delays = true,
> 
> [Severity: Medium]
> What happens on a Shikra board whose DT uses rgmii, rgmii-rxid or
> rgmii-txid?
> 
> The commit message says these modes are not supported by this descriptor,
> but qcom_ethqos_probe() only warns and continues:
> 
> 	if (data->phy_managed_delays &&
> 	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
> 	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
> 		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
> 			 phy_modes(ethqos->phy_mode));
> 
> ethqos_hlos_setup() then installs ethqos_fix_mac_speed_rgmii() for every
> RGMII variant. Inside that function, only RGMII_ID takes the bypass
> branch:
> 
> 	if (ethqos->data->phy_managed_delays &&
> 	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> 		ethqos_configure_rgmii_id(ethqos, speed);
> 		return;
> 	}
> 
> For the other modes, the POR loop does nothing because shikra_data has no
> rgmii_por table:
> 
> 	for (i = 0; i < ethqos->data->num_rgmii_por; i++)
> 		rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
> 			     ethqos->data->rgmii_por[i].offset);
> 
> The MAC-delay DLL sequence then runs. That includes the DLL reset and
> power-down toggles, a DLL lock wait of up to 1s, ethqos_dll_configure()
> and ethqos_rgmii_macro_init().
> 
> These read-modify-write RGMII_IO_MACRO_CONFIG, DDR_CONFIG and DLL_CONFIG,
> starting from whatever state the bootloader left. Every other descriptor
> that reaches this path writes a POR baseline first.
> 
> ethqos_set_clk_tx_rate() also doubles the 10M/100M link clock for these
> modes.
> 
> The Shikra if/then block in qcom,ethqos.yaml only constrains clocks, the
> rgmii clock name, operating-points-v2 and power-domains. All rgmii* modes
> pass dt_binding_check, and so do sgmii and 2500base-x, although the
> binding patch says Shikra's EMAC supports RGMII only.
> 
> Elsewhere this driver rejects unsupported modes with -EINVAL, both in the
> default case of qcom_ethqos_probe() and in ethqos_scmi_setup().
> 
> Should probe fail with -EINVAL for non-RGMII_ID modes here instead of
> binding with a delay configuration that has not been validated?
> 
> The QCS615 patch later in this series adds a second descriptor with the
> same warn-and-continue behaviour, so it does not fix this either.
> 

As discussed with Andrew, v6 will just check phy_managed_delays and if
its set, it will hand over the delay handling entirely to the PHY.

	Ayaan

