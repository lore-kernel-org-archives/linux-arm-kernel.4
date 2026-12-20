Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E47C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zhdAdInW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UxAgkhSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWcFlGbu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=; b=zhdAdInWpHJ6HqmH7e9Ypnpqow
	2GroibG1X9Y2cje+gdBH0CWNNW/KTVqxhymH+cD3RyRkum/wUEpjq/cHQ5ViJzmembYsNZC4fhKQ3
	OYXw7hN62UZl5PBgPZG3b1MGzvWmAm8fPgw7TFCxZMzenc9tMSon4k4JNhaWuyAyKSj8DICvr86Os
	TPvxM78kobJs7L94cuAJkVQJeRQQU9xW61U6WMeNw/RW6/Sx7OKCr93jDvDftLlSBhSe5ovnz2jk6
	6ObDPkPLzZ6dVBsTrEuilEmLcID821Hnd7HyAgATMX/Tu54NDOKrbXBiu0sM/E2+lXaxnNzzzFc71
	fd4htbxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFt5-000000068av-2nvf;
	Sun, 20 Dec 2026 12:19:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFt3-000000068a5-1mBG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:19:38 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pgDE4181196
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 12:19:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=; b=UxAgkhScR3i00TqX
	A38RJkwqb1gzbq4BqB5kDf+m+c6iXowdpVDLls8jK/6psTFG+A+teSM8UKYrkC8k
	Wl9LWFx+NjZbSA4f95wy0cS+yVCo6UVTxHPCuF+6ACIT1d4JY1ZhaRXaPULeFRNy
	Gu7vvEGNKi0rUfocrV2DMwaIZE+dUTdLsiXDWkPYeC3B2s4+v1ApxTyJPq57T2rv
	0H4H+3TJ41Bnto3wTTpjsrO47ml7d+j5CDFPhg2Algc1Uuc/H4OgKNYlgyunoBLt
	LV2e4dtQvuHRb95UZtXhYXXOks12bTCmBLfaWLaLtjF5QVnVSYNtcRvHkQnaMxVI
	1k/+AQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k5vq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 12:19:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so10663906eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797769175; x=1798373975; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
        b=HWcFlGbuQHY9zRmUB0vgdAd2cZyBhPGf6LuNOOPmYbFvWb0iyIBcSHE4Ob3Pr7ccvL
         O6xRB23oEyK6oNQihDU5c2rEan1QjGnAoQQHqMv6yuuOhe3R+z1uSyAyCBW1E63elRSe
         i3SThXoe+cp+mMPI4p81a4bTIs3cV6FfTsnMUZG3zsB8NQ6fvF1u7LnUiQUYuvCmGRwK
         Um/VZwKe1TJUOCk3W4vyS1XLYqtg8UMcfa3paiDGNgj5mOXk0TwYDJVeJEDLqsL2CKdW
         Qvtx1y0C4OOrTFEkyiJbL+lY4KFfvN4VtxAb1VJiLu+ID5EIiqn1jZqRkxw0ftpATfG5
         S9Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769175; x=1798373975;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4OkRZe1YOuYJMKXrJ2J4z8yalHCuBvG8tKhdIL9Ibqg=;
        b=yYut4z4bRa8kwur3TMjsAyBoopkdGcBiOBYGPe9dk+HdFMxVJS6Qh+6oEjNud77F5v
         9e/UCSTYUBHZaCADMhXQEv2L+V5lsmBPrsmpo5TjZMtZk9wXAupJJLzwc/Z72+rx6Tew
         rRv/E1rwGw4T2i+JlxujXXC02UKTfw9xGaY3yoCHZYzKyp3hMqhu/B04v1o2hSWqWu3d
         OMiml4ykm+VB93ZTZGcewu63y5RNFiqtNHmRgqZVVU9rnY4efAtPy0OQkBl7LOZPVN8L
         yfbUJ9qBgnZ9H9tE94IlwfgJPBhJvdS8N81qqgb0sCmSBwEUJ1BDqZ3HX1RaI+YLHMkh
         HwNg==
X-Forwarded-Encrypted: i=1; AL+hErFft5vIFucC+Nx47nMpx7Mokv4GDcXLJcgA6ks6MVWJ+yKWby/XiupNMS/kmf9hboPngZ5WI2PiU8DD9IccM1FD@lists.infradead.org
X-Gm-Message-State: AB4q+uEm8sxI67pit7BJNuPIp5ixujqypr2r4HpWnSmiEwa7hRw54kPe
	kTAU5cm2D9TUn/ATzc3psG2UQRALKgBGBsYzKl2GeRuVQSO5xIUl/pPOFH1iwX/hGdKjyBrTX3N
	PnbrQPRzpQAm8pDB8Lse43Fmkix9ALwYdkm0jsJKBNvHH5b7m6hhoRjPzHe5R66B4r4GWFa/0mD
	+5Lw==
X-Gm-Gg: AZFdTZc54e5crXYdUVEMNyXzuC/LzW/WPaeZeykYkC84uuy8tIb3gmKbcsCvLJD/3lb
	1Gb8hWlpkzQ2UfqIU2hi4hC7O8XlEpa6iTNPqLIb23OZ4ziJyu7+vSHaNO1Yo4GfAtyNs4dXfvL
	9y6urQsCufF/hCiD1k2wK8Vuucbl1aNjuByQC7whthMnTFOkIO2FIqasi6+HUjRe//H0AS/rUQQ
	JxAX7nlSV1v4etAkeEM6upyfAdepAEAjy4zSgxK8yG4+6yG/kNOyky7fj8p9ruzWhxv9sazpn3x
	clJORPQ2tDmVVCTrfvUdnPMWXdyMyhAzQj/efTXF0Y7QzHANmg3xIcdwUBmxBdzbl9WIZh2kVqn
	Fg3HAjQnEwUTLQ22W2VMgYZdg6b7gSkMhbr2lH4i6zkIN+3kA0i0HEQQEv5lRbImiXn0pGk+o
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr6527029eec.3.1797769174494;
        Sun, 20 Dec 2026 04:19:34 -0800 (PST)
X-Received: by 2002:a05:7300:ed18:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a9cd81caamr6526991eec.3.1797769173894;
        Sun, 20 Dec 2026 04:19:33 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm15108103eec.19.2026.12.20.04.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:19:33 -0800 (PST)
Date: Sun, 20 Dec 2026 17:49:23 +0530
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
Subject: Re: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Message-ID: <ayfHy1jzb3B7QiQo@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
 <179772812273.3147.18286591281008801475@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179772812273.3147.18286591281008801475@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAzNSBTYWx0ZWRfX31onSjp+V9k8
 uWsBI9F8w/OS1LAWjsSkhmt112pUZ+gphM+DKDuKzIBkrhhuXI0w309j+mYl5DsCs+TBoUZPcJ+
 MdGpxoM1rhiexjjxe8pgt77IoEQPsUYdftXRe9YQkMlecsMEFlSFd0oz/v3rNtjo3PF4kTa/rpE
 MrmePddpDfCdHCy4rzIO80vBcKANR+dYuRGy2Q7moqAiMkxVkcJABablB96zK4Afa9iRWlQvAGf
 rLb9gsPj8Wior8APYbdz9Vpq0vj9mNSkBWS9CWbR+uKJeUcC+ED6Pjt3t2lt77h1HzCP1MQRNAM
 /VajdsCIoofjDJC7b32Nsi2glyVLhAYHp/1xjF60Ec5wDQFK+qbAXe/SrwV268GrZ53cy5diHgz
 pJ3OB35kt8Rme85nz1cKEdsToRUd8EY6UXryWd3YL/4esBBHaLDpzeaumUA5hOf9oHBIjOZkyug
 z679feuJCH6vQWHFoTQ==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27c7d7 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=X_FeRXDPelLZ_-Y3G_kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: WD-Vj3RNddY8jysTm1FUfDpnf-iB23bL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAzNSBTYWx0ZWRfX1A+Q18buu2Xm
 RQlO8/vZQfNc4/N4w+gzPcH/y+kJuHSgK9hymr0PSEmuKcOK2858RQISaUOXbbO9BMe8y24WD/0
 f6sFRzOl8ko41v1skcGM8zvk7VbUfgU=
X-Proofpoint-ORIG-GUID: WD-Vj3RNddY8jysTm1FUfDpnf-iB23bL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_041937_705200_E24EFAAA 
X-CRM114-Status: GOOD (  26.85  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 12:55:22AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says "Other RGMII modes produce the shared
>   probe warning and are not supported by this descriptor", but no such…
> - [Medium] shikra_noc_clk_names puts "stmmaceth" in the multi-clock OPP
>   whose required-opps vote VDD_CX.
> - [Medium] Shikra is the first descriptor that enables phy_managed_delays
>   with no rgmii_por table ("no POR table is needed for that bypass…
> 
> --
> 
> net: stmmac: qcom-ethqos: add Shikra EMAC support
> 
> This adds a qcom,shikra-ethqos compatible backed by a new shikra_data
> descriptor. The descriptor enables three NOC clocks (stmmaceth, axi-noc,
> pcie-tile-axi-noc) whose rates are voted through an OPP table, and sets a
> 36-bit DMA address width. It also sets phy_managed_delays so rgmii-id uses
> the DLL-bypass sequence.
> 
> > Shikra's rgmii-id configuration supplies both TX and RX delays in the
> > PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> > sequence. This descriptor supports RGMII_ID; no POR table is needed
> > for that bypass operation. Other RGMII modes produce the shared probe
> > warning and are not supported by this descriptor.
> 
> [Severity: Medium]
> Which probe warning does this refer to? qcom_ethqos_probe() accepts every
> RGMII variant and logs nothing:
> 
> 	switch (ethqos->phy_mode) {
> 	case PHY_INTERFACE_MODE_RGMII:
> 	case PHY_INTERFACE_MODE_RGMII_ID:
> 	case PHY_INTERFACE_MODE_RGMII_RXID:
> 	case PHY_INTERFACE_MODE_RGMII_TXID:
> 		break;
> 
> The only WARN_ON() in probe checks for a missing data->setup.
> 
> After that, ethqos_hlos_setup() installs ethqos_fix_mac_speed_rgmii() for
> all four modes. With phy_managed_delays set, that function always goes to
> ethqos_configure_rgmii_bypass(), and ethqos_set_clk_tx_rate() always picks
> the bypass rates, whatever the mode.
> 
> So a Shikra DT with phy-mode = "rgmii", "rgmii-rxid" or "rgmii-txid" looks
> like it probes silently in DLL-bypass mode. Should these modes get a
> warning or be rejected, or should the commit message be reworded?
> 
> The follow-up commit "net: stmmac: qcom-ethqos: add QCS615 EMAC support"
> makes the same claim and doesn't add a warning either.
> 

My bad, I did not touch the last two commits since they had no change
since v5. However, patch 5 removed the warning the commit messages are
talking about. I will fix that in v6.

	Ayaan

pw-bot: cr


