Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E37606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BFIXzX9o;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gckvxozG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UnMs4nh0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=; b=BFIXzX9oLdUgYjrZ0RHQJhC7J5
	B1ZPjQel4Wz4RSzNVCEaW2wqeGhbuPPgZutWlViobrLHJCvLgrS+Pd3UgIF8c0Ab/VixFaP46Ii3W
	JqZ49dxGxMIcu9YHb0En3CsR3og+1NrMTtnHB+86MXJw/5c8dY+iTcHgyiQXl4ZnUBzCEllRfoOiV
	NEFxMQpuR1zG8NZ2VEqTXID+ny34gz3OIoxLm0upbrSzHc4zF96Ce02XgHR4aNrcQ++V3WINSybBo
	g8hIBSh8YoY/GNAy/LtXuZpmWgwc+LihuC5ovq+uaRYRsHbjFPUh7DneJimKHQD7VF8g3KsaOMjQm
	qEOq3hwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUAq-00000001moX-29W0;
	Fri, 18 Dec 2026 09:22:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUAU-00000001mle-1eWB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:22:31 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pwhq1844581
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:22:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=; b=gckvxozGScxN1Vfn
	DdzjegSFjgdIvSySF+yZed5VUWkUxq9gFz+7ppBeBcOqER/pGkuArUaLnyE6LSFq
	kT4Zh2xLySoMxPgzpx5XMr0S4yNTL/m/C01ytH7ZuFYWzbIyF+9ws/fKW//PA3Rz
	XLmOtib7sRcnXj54YtIERgfTIou5EzQZGUK+VkvCvE+2ugCusuAEbVaLJM/HO5yw
	x1RRQp3YSjEfdfA02Z80cnpWTA42ruHHVyMMK9XRCqgqZtpRoFT8i1sS3/Mh/+3U
	gvO2qyvOrZcZ1a/Ddagdoj5G7XStvTT8MaWkmlqMjzdkLfWwVm3TlQJBlQYE7RGJ
	Mq9yQQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0qug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:22:25 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f531930252so24243845ad.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585744; x=1798190544; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
        b=UnMs4nh0MwfB1zM4LmiV3KvRdpEfMwu2FcJTZpoHbN0oaectWKnVezw5XrDwLde2uX
         XyFdzmdUsXCDHE0XBca+FtlwweoWpiWDwyIsMg1v0/6gYg1KCNY8Kk0ULJ5i83uan7fB
         bQLl8WtCjM2zQCaTL+C4d/c8ClYsdFM5KdaBI8ADqCKgh7wwOBeb88SoscPE0r+ZLf4U
         ndbIF5u9QBGL5x3FznQyD5XrPp45e7lvLFAQTzTqbkBJAo2V159W7aOrzDztBdxmZnlz
         ddN0rrWpF0Z4AvL5BOgLmtQj5EjZSSq1M64ZcTubdaUqtcN8lrLVtLPIEjBYm9kM3qfW
         lEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585744; x=1798190544;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o52Zcso4ctqT/OIZaS2YHAqGFc6D50YVos676Es6jWI=;
        b=HnlqIFNYA4krN24X8M3pPzJ+WDdB/5Cs9h+yLiIqswcvnXckxhTyP6oKSNGSqMjdke
         41cYg/e7S/sNXXkbCU/aw6sH4bMNS15AhVVqzRnNuqCWvKnWGAb22/X6yM67l1YyZDDl
         /gVWR6+yDLdmC96teESdN0M85JAWRHwn/w1BqjOVELihGgV6TbwlmPdNEWzeAJQ9YjBB
         D3+DK1Xoc8tF71mPIXTBwYV61RQQUgfInT++KbqnkeLjIOoGevD07xdCVqF7Hd/ilup1
         gs+8kANe4imVjk6R3KAPxClDZYi1XzTl83/ikgHzVtbeU94ItKdHX/hdgo0dJkMAkwvT
         xrAA==
X-Forwarded-Encrypted: i=1; AL+hErEteQ10vcoy5PvEF7Mlz+lFcL40Zdyr/2doXff5RnOOIKAHyeYc536zoZS3oS6b6y+HeOLtTODvWQSRFfmt0F1/@lists.infradead.org
X-Gm-Message-State: AB4q+uG7haMBoPc+zeOYx4CvjK9SkUDASNto5qOCRiiJ/ED6ZblBXeIY
	51QczTcqz5t07bZ2iUwf4dP2azrUflNAuyW3MUwEBOZpbqBKnDTe7QYHa2CXWZBAUBrl16lE3kj
	GKCl458OxP81tLD7L+Bi1oyW5TZlCKXiMKoffKLk+W8/m8sIfTsx4mVJFOJ2OlQT+TBCU4QBuTT
	FJDQ==
X-Gm-Gg: AZFdTZeXDwtyRRjRnXBV6ZDjwBnEpHOsaJzRm+Vrg0jgWggFYfUEMcJ3D/KYrQKxbOf
	pK5O2PFBJcNzLlAJVCSUXp5/qkwkSWB7sCjfNrKlgzqd10wGV7j3+fUp8D9oAkT0en/TVALz7t9
	88muEW0Rldpm4heDEaD7M+BOn2YxcZMvvRmRri4FpFSI0grJyacCld8PkGEAVtLD8Dal1hF9S/4
	kQvKKAa9iRJE0pNumlccFe9nuK37sAbadh0+wYV9QRA7YvcrM72gdTSEcW1R3rFKifAndadJ1Jv
	nu32n60QC5nI7aTiNWeDhSNW/zMByhp1u6cIPLQGEImxBD8i5juy3rptnsflzDitOzd+IX45cY5
	0l8QF+xvDgu/JsapHmXy5N00Btd9jDacLVUXnLQn0yoIikUmCxo00sXOhUjWl9LLmC6zbVw+o
X-Received: by 2002:a17:90b:28d0:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b98f6b8b32mr1415334a91.49.1797585744213;
        Fri, 18 Dec 2026 01:22:24 -0800 (PST)
X-Received: by 2002:a17:90b:28d0:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b98f6b8b32mr1415284a91.49.1797585743535;
        Fri, 18 Dec 2026 01:22:23 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm20930834a91.2.2026.12.18.01.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:22:23 -0800 (PST)
Date: Fri, 18 Dec 2026 14:52:11 +0530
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
Subject: Re: [PATCH net-next v5 06/10] net: stmmac: qcom-ethqos: set initial
 RGMII link clock to lowest speed
Message-ID: <ayT7Q5CEspGcgj9b@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-6-ea0221089a80@oss.qualcomm.com>
 <179753000402.3147.6549717750969515177@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179753000402.3147.6549717750969515177@kernel.org>
X-Proofpoint-GUID: xmOGmyfWz5PDGlmf_lNaCsjgT7nY9oVV
X-Proofpoint-ORIG-GUID: xmOGmyfWz5PDGlmf_lNaCsjgT7nY9oVV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX/Do0kKF/E/TV
 09OOvbvahbiQR1ALVb4/PBmCL01/24kyWl5xMfcDG/7HiqNSuYFE4AB91gzPMnC2Pbzgy3frK0s
 TjIn+ZqcI9/gSphZulQ75T2aPe4GrUBDYRRgfLXdgZF9xo7xNY0HiTttXh5kJrzRUMO6kIkF9F2
 4iItu5x8Uo8C7U9fga67XxWsPPaUwyqhig9gMZ2gTcMbIeYhc04iliayrw4vjBlDv8eOMJ9dG6E
 D95T8x8KwFY5KLFetyoWjH6x3w5jcezaybPkiXmbstv2X2H9WrcDBCXrPaekhi0YOO6N2MJBH8B
 DBwdqVasxXE/cVU/iRidcAaxk1qoPVwcpsNrVQO7iiAajR/ZkHl5SodIeby39HkxUaXxKSFQyoF
 HpOsZi4mgs37EARs/LmRBWPQSkVNwywV38aJqa1K1FMVoCKkcg9WvGd5k1TjD4wPCii4aZ92wXN
 pAc3AO4ttOBtxxlvuDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXw/OHsKRr2XVp
 ZgjDzbF3D41i5JVElQXSmedK2NtaGdXCoZWlU9ePZBu7Bi+NCDh3Iaa6p1aFJTP3DqWxmtpUwHk
 X14wmv23njp8mvDRC8Zafva9Iu9TGK8=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24fb51 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=gPLMXtZiQuq0WBafkTYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012226_612756_887D2795 
X-CRM114-Status: GOOD (  43.07  )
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

On Thu, Dec 17, 2026 at 05:53:24PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] After this patch, the first 1G link-up after probe runs the
>   RGMII DLL lock and DDR calibration while link_clk is still at 5 MHz…
> 
> --
> 
> net: stmmac: qcom-ethqos: set initial RGMII link clock to lowest speed
> 
> At probe, this patch sets the RGMII link clock using SPEED_10 instead of
> SPEED_1000, so the source clock is not left at 250 MHz before a link
> comes up. The commit message says that set_clk_tx_rate raises the rate
> once a link is up, and that DLL locking does not depend on the current
> clock rate.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d14bfbcabbdff..3c5b0acbb2dd4 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -829,7 +829,7 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
> >  	if (ret)
> >  		return ret;
> >  
> > -	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_1000);
> > +	ethqos_set_clk_tx_rate(ethqos, NULL, plat_dat->phy_interface, SPEED_10);
> 
> [Severity: Medium]
> After this change, does the first 1G link-up after probe lock and
> calibrate the RGMII DLL while link_clk is still at 5 MHz instead of
> 250 MHz?
> 
> In stmmac_mac_link_up(), fix_mac_speed() runs before set_clk_tx_rate():
> 
> stmmac_mac_link_up() {
>     ...
> 	if (priv->plat->fix_mac_speed)
> 		priv->plat->fix_mac_speed(priv->plat->bsp_priv, interface,
> 					  speed, mode);
>     ...
> 	if (priv->plat->set_clk_tx_rate) {
> 		ret = priv->plat->set_clk_tx_rate(priv->plat->bsp_priv,
>     ...
> }
> 
> For SPEED_1000, ethqos_fix_mac_speed_rgmii() resets the DLL, sets DLL_EN
> and CK_OUT_EN, and polls for lock:
> 
> 		if (read_poll_timeout_atomic(rgmii_readl, val,
> 					     val & SDC4_STATUS_DLL_LOCK,
> 					     1000, 1000000, true,
> 					     ethqos, SDC4_STATUS))
> 			dev_err(dev, "Timeout while waiting for DLL lock\n");
> 	}
> 
> 	if (speed == SPEED_1000)
> 		ethqos_dll_configure(ethqos);
> 
> ethqos_dll_configure() enables CDR, polls CK_OUT_EN twice and sets
> DDR_CAL_EN. On non-GE3 parts it also hard-codes MCLK_FREQ_CALC to 26.
> With a 19.2 MHz XO, that value corresponds to an mclk of about 125 MHz:
> 
> 	rgmii_updatel(ethqos, SDCC_DLL_CONFIG2_MCLK_FREQ_CALC,
> 		      FIELD_PREP(SDCC_DLL_CONFIG2_MCLK_FREQ_CALC, 26),
> 		      SDCC_HC_REG_DLL_CONFIG2);
> 
> The clock only moves to 250 MHz afterwards, in set_clk_tx_rate(). Nothing
> resets, re-locks or recalibrates the DLL after that.
> 
> Before this patch the probe rate was 250 MHz, so the normal boot to 1G
> path locked the DLL at the rate it then runs at. Only a runtime 10/100 to
> 1G change went through the low-clock path.
> 
> The commit message says:
> 
>     The DLL locking is not affected by the current clock rate. This has
>     been confirmed with actual hardware testing as well as the fact that
>     the existing code performs the DLL lock first before changing the clock
>     rate when the link speed changes.
> 
> The ordering it relies on seems fairly recent. Commit 9192320a65b7 ("net:
> stmmac: qcom-ethqos: convert to set_clk_tx_rate() method") removed
> ethqos_update_link_clk() from ethqos_fix_mac_speed(). Before that commit
> the link clock was set before ethqos_configure() ran the DLL init.
> 
> Which platforms did the hardware testing cover? The existing RGMII users
> (qcs404 emac_v2_3_0, sm8150 emac_v2_1_0, sc8280xp emac_v3_0_0 and sa8775p
> emac_v4_0_0) all run the full DLL lock sequence. The new QCS615 and
> Shikra entries later in this series set phy_managed_delays. In RGMII_ID
> mode they skip the DLL entirely through ethqos_configure_rgmii_id().
> 
> No later patch in the series appears to change this. SPEED_10 stays the
> probe rate, and fix_mac_speed() still runs before set_clk_tx_rate().
> 
> If a variant's DLL runs from link_clk and cannot lock at 5 MHz, each
> read_poll_timeout_atomic() call could busy-wait for up to 1 s and then
> only log an error. That is up to about 3 s per link-up. The DLL and CDR
> could also end up tuned for the wrong frequency at 1G.
> 
> Would it be safer to set link_clk to the target rate before the DLL init
> in fix_mac_speed(), as the driver did before commit 9192320a65b7? Another
> option would be to re-run the DLL init after the rate change.
> 
> >  	qcom_ethqos_set_sgmii_loopback(ethqos, true);
> >  	ethqos_set_func_clk_en(ethqos);
> >
> 

This ordering is not introduced by this patch. The stmmac core calls
fix_mac_speed() before set_clk_tx_rate() on every link-speed
transition. Consequently, an existing platform switching from 10 Mbps
to 1 Gbps already performs the 1 Gbps DLL lock and calibration while
link_clk is still at the previous 10 Mbps rate.

Initialising the probe-time clock at SPEED_10 merely makes the first 1
Gbps link-up follow that existing transition path. The DLL locking
sequence does not require link_clk to have already been changed to the
final 1 Gbps rate, so no reordering or second DLL initialization is
needed.

	Ayaan

