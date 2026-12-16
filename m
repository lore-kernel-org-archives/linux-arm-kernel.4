Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6BF606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xp6WMgNL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QLSl0N14;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7HHfMgQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=; b=Xp6WMgNLhZS9nhCNuKEUKaBTBA
	yc5ia+2esuA/f7EEjew1D3UxA2x9nRRi8R6prfOA4HfF4zsqEe1hp0SVVDj7PWUqfvzoL/OCO6piF
	f6fcBsVY8wpES8Kf8ytb7F4iyhtYfDCoO09QM/wG9EzG4qe58B188sFtHP8OjnNWEr+3SdAAA2e/e
	a+AdYeIV1aDbaK5UVFhijfE1YBX8h0tzIcbNUD1wrbRZGW+EPuQmGNicU4fPbPGySDHOJRR/Vx+DD
	G1B5NhRjrddqzx0UJU0fdl4C/lvRHn+beoeF1Oolj6vvUz+TnQkalSCRH26CbdFeDk9DE6ZkkTdVH
	DEm0hSbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdknC-0000000D1hF-3ncx;
	Wed, 16 Dec 2026 08:55:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkn2-0000000D1bl-2ZyK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:55:14 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B9xY972800
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:55:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wmi3pD4x7fU3L9X/Nwea7oK5
	Dc8ndYKkKFofp0tzbho=; b=QLSl0N1444xiCzmoeB9793/HsvT8orDkL2E6VrST
	QPwNknE1AvAAHcU/bMUVKKfeF2aMJ2/lvxttvSFWN2vQL302ATkEyGa8oi8LnVib
	Pp6jal+6Di4fauGocDyl2ZezjrzWxt0Qs6aUf1e0Q7BJ4dj28geE/kr7hLzU9WHp
	4HRnF4ZFrlPNASPdxIhvTduWYAzREKlF+0fAzCQ47D4LQRbvQVLshqfxB5wOpCCF
	HQv3AZLqws1gbyY01clUlDKB5VW1Xhji5orTi2s0Th+tH/LiAfsAWpSr5rgXMNvv
	4xHgLm5qsu3vwXNA1xTNoiaDHznUxWA39+BYxeTr/qJ2Sw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvjshk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:55:10 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1539184a91.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411309; x=1798016109; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=i7HHfMgQMSDAF5Iib9ReJl6vYEZqgebHU/OVjMAewX1+eVVO5BoIJvsleTUm5icH9p
         rSvAVhqom7POWOPXmp5SnoftfxtBpiAv2r6dqyK1mvtwio9fl3a3jbHU0GnQObQAN1BL
         04KhOw/f4eVEfGS8L+KEfuHK/HOiGTY0H918iZkDnnEOhzgxirboP4pilXCZnRdl7pEI
         CjWiq1RQmnmpoimaNxQ+3kAVriScmDAeMsQV0X+9vGq79ffNI6KX4/XHqn++dJCcPrsV
         Hx/17k7yTvBHdCuta+HLnFX6uViI6FA6J2UjKaOR5bIRaAcv8BqROSFE/1q1/G/7W504
         R/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411309; x=1798016109;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmi3pD4x7fU3L9X/Nwea7oK5Dc8ndYKkKFofp0tzbho=;
        b=18335BnIKcjfYvouKKx7c/ndBb7Q5xr3deufGiOwsk6ZBPl4A+5oreRZvAeZNUOiVZ
         6DDo/ea+hT+aq/T39aANYsvSY+smtHRKZpsxFn2ql6G4FW/6xuKHRVOuK6PczkiQWtJg
         NTrU0//n3Zk5xTAqW6WB3LMrHh/DcWp400U49RNffg05WYjA//tiqxdOLQF7K3YQvt7/
         61xh+PlYXu6RpQSkxruvIiQT/BORfneuUYp31nOap7zllzo4KSuSO+NB7yeXcY+B2exT
         aPSOKDw9PNX2mgqWPGivsGxqZgEbiuab23AxanIaTf+40/5RNvADO7dfPCTn3FW7347A
         m+3A==
X-Forwarded-Encrypted: i=1; AL+hErE2h4PgeDdKtZy0u+dBo7jVRwlrjr3de4nDSIQVCidScycy3jgSRLe/Xw5RPdKGvwaKAkdMtiY3ycjzU4zDknS1@lists.infradead.org
X-Gm-Message-State: AB4q+uGMDzBPq4zsyzbmGfj8U8tfFLh+XBJhrmipPROnNpYlk8JvV38m
	bVZAvAyfqpJhIvpRKbGJ7uqdG9c9+iZN6lzjQLWKrBqUXydaM0tyLjuBp5yxkMM/5zrktjT/BqT
	/qSRZmzMAdiNxAv+GNKma7PGDjVKcZ/qmojSeSuqEKfA5pJZeFTkEz5dz56EcOgv+EDidRN8v3g
	z6kw==
X-Gm-Gg: AZFdTZdCEZd/hXU4XYnufIG1xILbfwt78TG6MG2/b9b9o4EJKPsCoXLqYtvVnC0SpYB
	HsTw6IXE08kOXLcquofdGuAZkz1jmwOi/j4ix7hDHA3reB4UkxMeeDbnPeHOvjvDq5P6ElRn5te
	lW8emRoIeWh6NRmqqQMyumwXuA4RdbYG3gyt7QrOnN16UNVjnZhWi1E2LgXCSBC3ZrXaZrGqvDW
	yl6AcpiyGgZ+6DBJF61M34YriHZmDLc3rO2cUj8cf7R8SdvwMP5G4y4Fua1kA7dvSQoxc4TioGb
	BRpIkm5okG/LoVBV5KTxmONOo6k9uekAG9LKPFwc/2/ed38j3ALw1yDkq5yx/6/5UMLxeJNc1Pe
	XJwTByXHjAC3csMtBKgcqwTUZO98oYoOwLuASxHVDSGXC4qQ+3z/Nppy8dknmJwOYjGRn0Z0OVA
	==
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949203a91.54.1797411309310;
        Wed, 16 Dec 2026 00:55:09 -0800 (PST)
X-Received: by 2002:a17:90b:390e:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b9461864a5mr1949177a91.54.1797411308622;
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm8622981a91.17.2026.12.16.00.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:55:08 -0800 (PST)
Date: Wed, 16 Dec 2026 14:25:00 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Choong Yong Liang <yong.liang.choong@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Coia Prant <coiaprant@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: Re: [PATCH net v2 3/3] net: stmmac: qcom-ethqos: enable 2500BASE-X
 in integrated PCS
Message-ID: <ayJR5K6ZlQz1nnXH@oss.qualcomm.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
 <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SJ2PR11MB84018DBB1F18F07D79DBC5E3E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX2xgCGO2Y0VTH
 VCfbc/FMSMGn+4pv8AqEOSwQ5ng7gxgQlfCqsmxcN0KVyc7frgMDQnf88no0NhYqw+2KtyGR/ex
 c02v8+P/Tmy00QwMxXn4BW0ZcX8iZTc=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2251ee cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=1501eW_XAQY_k9SjNJ8A:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: DvoUoqhOQ2AcQFMgzzCn1Dxi_DJqeDZE
X-Proofpoint-GUID: DvoUoqhOQ2AcQFMgzzCn1Dxi_DJqeDZE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX3Zs+RaVILUTy
 VGNROgh/9jorEOytumGFA9wodZeN9q8zoaVmOShyegVuUGgJFtPPcuyWyOACLuapUi3C71qlvbR
 sxgs8lk2uGrLsF7IakNdUkz0o2t31cGLgj+NjWs0bIcWF6aHxy8UWIN39wF/ssZDHAmE5SkeOlc
 nOb83QlBpFrYwmIoz7EJmfZf87itJWVAdAoXSTOWohx1FSxpxQTkufWvJPdvZDDHGafZRfp4Z0G
 s6h18Fal8xNXDqLaRSml19qcJCLj/1ZlT9aPDjLXjTMqgopX9xE8VUUlJtRBMlb57/yO5B9fdWX
 /OUXd0a8wbq+fzYlwCy6NmymP/L2dFxk+fwUUwkHGop7Kz+wK+CtLkYq8FVlnXRMmysmCMsnaVW
 +b6Wq+FAoMG1rkKrlkVjw1+RcjrYREOSJeFu+WfRJEvUgeEQDrXhyL/jKXqrOknDXoOuzv+VTmi
 m1CZpJVbsPShyUXoqTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005512_789511_FEE97EFA 
X-CRM114-Status: GOOD (  35.57  )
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Sep 18, 2026 at 02:50:56PM +1000, Thomas Karpiniec wrote:
> From: Thomas Karpiniec <tom@wendy.sh>
> 
> The Qualcomm ETHQOS SerDes supports SGMII, 1000BASE-X and
> 2500BASE-X. However, the integrated PCS only includes 2500BASE-X in its
> supported interface bitmap when the platform sets
> STMMAC_FLAG_SERDES_SUPPORTS_2500M.
> 
> Set the flag when the optional SerDes is present. This allows stmmac to
> select and configure the integrated PCS for 2500BASE-X and, once its
> interface bitmap is propagated to phylink, preserves both the
> lower-speed SGMII modes and 2500BASE-T.
> 
> Fixes: 61e9be0efbe8 ("net: stmmac: qcom-ethqos: add support for 2.5G BASEX mode")
> Cc: stable@vger.kernel.org # 7.0+
> Assisted-by: LLM sparse
> Signed-off-by: Thomas Karpiniec <tom@wendy.sh>
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index ac7d6d3e205a..0e07225a70ca 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -786,6 +786,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  		plat_dat->host_dma_width = data->dma_addr_width;
>  
>  	if (ethqos->serdes_phy) {
> +		plat_dat->flags |= STMMAC_FLAG_SERDES_SUPPORTS_2500M;
>  		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
>  	}

Thanks to Loic for reminding me about this.

For the past couple of weeks, I have done a lot of experiments on the
two Qualcomm designs using an integrated PCS: Lemans EVK (same as
Thomas, with the QCA8081 PHY) and Lemans QCS9100 Ride R3 (with the
AQR115C PHY). As mentioned previously, this series as-is would still
rely on the glue to "fix-up" the PCS. So my experiments revolved around
trying to get rid of that dependency.

The main problem is that the two PHYs handle SGMII in-band AN
differently. Both boards use the default MLO_AN_PHY, under which
phylink passes PHYLINK_PCS_NEG_OUTBAND to the PCS for SGMII.

QCA8081 (Lemans IQ-9075 EVK):
- The PHY driver does not implement inband_caps()/config_inband(), and
  SGMII AN remains enabled on the PHY side.
- The PCS therefore needs ANE=1 for SGMII, whatever neg_mode says. When
  I made ANE follow neg_mode (ANE=0, SGMRAL=1 for outband SGMII), 2.5G
  -> 1G broke: AN_STATUS showed link up, AN never completed and no
  traffic passed. Setting ANE+RAN by devmem restored it immediately.
- 2500BASE-X works with ANE=0. This matches the Sashiko comment on patch
  3: pcs_config() sets ANE for BASE-X without TBI, and the glue clears
  it again at link up.

AQR115C (QCS9100 Ride):
- The PHY driver implements config_inband(), so phylink tells the PHY to
  disable SGMII AN.
- With ANE=1 in the PCS (current behaviour), 1G -> 100M breaks: the PHY
  no longer sends a new control word, so the PCS stays at 1G (PHYIF speed
  125MHz) while the MAC is at 100M. An AN restart in the PCS doesn't
  help. ANE=0 + SGMRAL=1 works - the same setting that breaks the
  QCA8081.
- With managed = "in-band-status" in the Ride DT, phylink keeps SGMII AN
  enabled on the AQR, the PCS keeps ANE=1 and the speed comes from the
  control word. 1G <-> 100M, boot up at 100/1000, link toggle all pass.
  However, two issues remain:
  1)While the copper link is down, the PCS keeps the old link state and
    speed. On every speed change the MAC link first comes up at the old
    speed for ~40ms, until the PHY's new SGMII AN takes it down and back
    up at the correct speed.
  2)On administrative down/up, phylink_mac_initial_config() in
    MLO_AN_INBAND uses pl->link_config, which still holds the last
	resolved interface (sgmii), while the PHY is back at its attach
	interface (2500base-x). config_inband(ENABLE) then enables SGMII AN
	in the AQR's 2.5G system interface config.
- I also uncovered a random downshift problem with this board + PHY
  combo (PHY negotiated at 2.5G but then it downshifts to 1G).

I have a couple of extra patches that could potentially allow us to remove
the glue interaction with PCS entirely, but they are still a WIP:
https://github.com/ayaan-anwar/kernel/commits/qcom_ethqos_integrated_pcs
(disclaimer: commit messages may contain LLM slop.)

In short, I am fine with the current series if we accept that
qcom-ethqos still needs to fix up the PCS configuration after phylink.
It at least resolves an annoying user-facing issue where Lemans EVK
reports support for just 2.5G and doesn't negotiate to lower speeds on
its own.

While this problem is trickier than I had expected, I plan to continue
to work on it and see if we can properly fix it. Happy to get any
inputs from anyone here, since it's entirely possible that I am
overlooking something obvious :).

	Ayaan

