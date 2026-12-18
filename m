Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4D9606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VnLwSG3o;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjhm3XKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=; b=VnLwSG3o+tsL2fQWGEFIpTu//6
	hRNS6uAc5zkU+OdFbshEkae1Rc7NV1vtZ2tOIJdjeOEIEQMp9BPa3d7bQaIMXXyvydIArKQ1d5OiG
	spYZFWBsfzSYuYJrWMQgA0pO7gePDVgWRHWLfUeJ/7jdMwjbS6FNJ42f9LzG45j+3l8QwAFNTUdeQ
	z13roNQSqltLlZh/DLL36ItEIuIYaSAv7KELzq8SP5y4bAZz3bvZIYwvJ+/72f6dCBOJti33u6nFG
	aTwyA+6wrjfGW0uOUvsxImntfXRQtUn8YcJ3smeGrHEDm0TvV28px7RANNEXvzvQpwx3hQW0jbkue
	kFON22EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU9N-00000001mYN-3iku;
	Fri, 18 Dec 2026 09:21:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU9I-00000001mVQ-2FqR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:21:16 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgFG3768035
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:21:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SSxuOL6oWmQxYA3fG7tQHvSr
	D+jAx6QsRzzeYF0u2/s=; b=JdfeiJRewWrcR8FbVjVtU93XEll0LU322YHgO+UM
	6PlX2LwLjKSYZPs2dqzUTtw9F5pBrFKQeaOKKn3DQ+yLGa4iriCgm1cgfq5Tavee
	tzECz9spqQhmyisnUJLdGnzSYSDVJ1Jm6Xp/tdGXgqCc+LG+Udhd3z2UUuTJb86E
	ZIokpnZKbsp6flt3YCg4zr2PZGFfiZdbl4oT/A3GRy06shcitfmpgNUHykhdlhBj
	3mG+vs/uQjl5EMDlkNItqakVx4N5qUI3fprIPoiJIIPLfgxS+fvg7cnRDTNMcBmv
	CnRiu1FTxIq+bGaBit1x5L3Z4HfPmQF8PFf7OPmcfTJWWw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v13y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:21:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so12272775ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 01:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585669; x=1798190469; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=kjhm3XKySc0OK9T+LrqLZah08jihdiFe/zmfJsmLncdrmm6tD4TGMUNIrUzdXq+Vfg
         zMXJIQLtbGJIeX8w7MCgHe6L6XBebJf0dRGlJGG2+vljGm8wvUg8ebPnQFBs3XnSrk1R
         yKOUiiJRTvoJ/PqgM1ZM/JxY6oIf9Yq6f+57NNJwYQ8xy/PFvE8Wu1igRsQNV5jJv3Qh
         qzogoeQoELAzhogbtDJwJ8lhfwGoNB31fSaFH7Aqs2p05TGvyAwMVnT+z+/683RDHKXU
         baIlqxPPS4rKHgpWiOExAk3F2YeOa2roYw/Kzjxp82FyoGI5LyaKv5Q0CLrLD33MUQUs
         XjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585669; x=1798190469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=nRqClAC6hS2+c9m0R/ARtZ0Qx5xJHN/RGyi8j5tyUzv06u6Gdo+3k+JRtys7wbkpV0
         a8BCzvr+ntSxAm2oKJ/M3vcAf8InABZinKpfz2PBOeVdoTKHJJOJDvn6eLI+kjrkXJYR
         2zlZ4fWiNQLskOz0CWWKMJNQeX5tq0VdGHYGCl0Cze/dxhgocBPi+CRrUu7vprUVcTOA
         PyX+IebcjZVAuIvSATdUCAP5s3zlw9GmjVLdkzJV8MuSStWKBkpUBgR5L2kSpodqfEMT
         Xk+FLI6yhDTq1Mztg/BvuTF5wIKldrkz4/dAnMPy56djnIh8vhbVPQhFuzG3yGXVeap8
         6QZA==
X-Forwarded-Encrypted: i=1; AL+hErG5Bh9yPUn/jmHvni6DgX8uwfVU58/DIFvdZyUOWYAMTi6aGpNFT44QvP02yFkNijBMxYvwiH1KLKRYsjtoTWwS@lists.infradead.org
X-Gm-Message-State: AB4q+uGbS+kChdXMqZzyTso8Adw2My7q6jmp/e3IUQv4AJB0szBONYn6
	a4d/Qxa3MeEwJkwVqSZEs3f6PPqLhSIylG7VampGdp0xEFPjmtiVRxehWDIeNxusBaOm5Wq6ERG
	vSroVpr6hJB1TxffXCQ73RlmUP9MpP6mQn0iPrJJUL7aT6K9gdK/xm09bhGfFj6nOTyict7T8JR
	e7sA==
X-Gm-Gg: AZFdTZe7vqNYf9u2oDgBXxQ3vSENTLbGxkkQzu5PIdPH1rPjbbLIixwkUtPBH8wo4Ah
	c3eMv0Cvhhcl3+3v3QCNYrA2FtNlZuQHgPo1WP44Gtiv+rUVA/s5moULx7iBssEVLVRI549hmdA
	16cuA7+pKkoOYOs9mvZJ2/91qnAeBlD460cHB0x24chEvVdycficKtj2CLz3djYVQ/9Hf64sHTn
	/28qfFu4jL1L+oKG4M4kuHVb38TIfJIdI00WdCpDFBIuzWK5RuuqM4UhUgWBpRquQ2+lM5iTlYx
	0c/LbD6fGvvQE3xmYjUf/ygY9NM+5nZC+FWi78RLDx1RlivPlK58vmdsGt4R5kUGQqQhcLarsEm
	2R50hFWqx7Hab06G6k8NwuIY6Z5v1luuImV32fL+LjXxxh1EyYX6gKBJLqpTo6ZhfPPGQv7h6DA
	==
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080405ad.56.1797585668488;
        Fri, 18 Dec 2026 01:21:08 -0800 (PST)
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080025ad.56.1797585667812;
        Fri, 18 Dec 2026 01:21:07 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52bf8788esm60865475ad.11.2026.12.18.01.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:06 -0800 (PST)
Date: Fri, 18 Dec 2026 14:50:55 +0530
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
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayT69+S3yuANx14Q@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <179753000205.3147.3982694006368345416@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179753000205.3147.3982694006368345416@kernel.org>
X-Proofpoint-ORIG-GUID: BUYHr-3Ut1nYxM1Yanh_kc3gd6KJCdEx
X-Proofpoint-GUID: BUYHr-3Ut1nYxM1Yanh_kc3gd6KJCdEx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXy5/BUigEenr1
 uh6ZRL8uVmmtvpfdGLqIbDQ7IgRSUl/nTy9ltuRELOAFbepNxvkbH1h0LfeKnxWKZPZuyGfDp3N
 gX5MbUoLYu7d/Bt/W1j/m2U1/CXqLTp6I+S3I6ZUPapjcdcIIY9dpmt8vBmtXV/0bJdSPWSc9m8
 Ykk5bs5jAckh+2aoPmEo/leEwYJKEl/thTK9YT08uizhlv8HoG+LO+9bDJJilY6D7dpSQXUFzZv
 1DtbuB+uFVWVPBwAycWKlwCkxlRHp1vLDt0fvjo+Wgv19gfqju336g+dL6CZPjLxN534ABgegYf
 o7S0Tj9r/qycfTnAsAfpETfWF7xcnq0SNWZzMsElHJz1ffbC2RIPA1yEO2+0WK2673hsOswAZ+F
 edey0ngV3FeannevZKLcjH+d/sv5MOUO20m68Zu+wWZ8h9sbHIly139yKO9j7x1quGIRD2d4H4z
 BTjAVu5RUspF8NcPSMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXyikW0sXCdElV
 aW5uNPf9Y5Ju/ffvIZyUp/V/vWAiUF/FOLb0Wqj8/CC1R4TlxHKzcZJ7s/39VO2i/VpXn97bCGY
 NI93UFYFT/KGUoXLwarIu6CPEUjl1EM=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24fb05 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=4AaRwo7DHhY4PtaQh5wA:9 a=CjuIK1q_8ugA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012113_529669_3E1DDEFA 
X-CRM114-Status: GOOD (  35.27  )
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

On Thu, Dec 17, 2026 at 05:53:22PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > +static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
> > +{
> 
> [ ... ]
> 
> > +	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
> > +		      RGMII_IO_MACRO_CONFIG2);
> > +
> > +	if (speed == SPEED_1000)
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> > +	else
> > +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> 
> [Severity: Low]
> 
> RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17). At 10/100M this line
> therefore sets all 15 bits of a field the driver names as reserved.
> Does bypass mode really need the whole field set to ones?
> 
> Everywhere else the driver clears this field. ethqos_rgmii_macro_init()
> always calls rgmii_clrmask() on RGMII_CONFIG2_RSVD_CONFIG15. The POR
> tables also use CONFIG2=0x00002060, where bits 31:17 are zero.
> 
> If the programming guide only needs some bits in this range, could they
> get their own names? Another option is to write a documented value with
> FIELD_PREP().
> 
> > +
> > +	if (ethqos->data->rgmii_config_loopback_en)
> > +		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +	else
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +
> > +	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
> > +}
> > +
> > +static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
> > +{
> > +	ethqos_set_func_clk_en(ethqos);
> > +
> > +	/* For rgmii-id mode, the PHY should add the required delays.
> > +	 * Therefore, power down the DLL and program it in bypass mode.
> > +	 * Program the IO_MACRO as per the settings recommended by the
> > +	 * programming guide for bypass mode. This will ensure that the
> > +	 * MAC core doesn't add any additional delays.
> > +	 */
> > +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> > +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> > +
> > +	ethqos_rgmii_id_macro_init(ethqos, speed);
> > +}
> > +
> >  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  				       phy_interface_t interface, int speed,
> >  				       unsigned int mode)
> > @@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  	unsigned int i;
> >  	u32 val;
> >  
> > +	if (ethqos->data->phy_managed_delays &&
> > +	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> > +		ethqos_configure_rgmii_id(ethqos, speed);
> > +		return;
> > +	}
> > +
> >  	dev = &ethqos->pdev->dev;
> >  
> >  	/* Reset to POR values and enable clk */
> 
> [Severity: Medium]
> 
> This early return skips the "Reset to POR values" loop.
> ethqos_configure_rgmii_id() only sets three bits:
> 
>   RGMII_CONFIG_FUNC_CLK_EN
>   SDCC_DLL_CONFIG_PDN
>   SDCC_USR_CTL_DDR_BYPASS
> 
> ethqos_rgmii_id_macro_init() then changes a fixed set of IO_MACRO
> bits. Is it safe to assume the other registers are already in a usable
> state here?
> 
> These fields are never written on this path, so they keep whatever the
> bootloader or a previous kernel (for example via kexec) left:
> 
>   SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY_EN,
>                           EXT_PRG_RCLK_DLY_CODE
>   SDCC_HC_REG_DLL_CONFIG: DLL_EN, CDR_EN, CDR_EXT_EN, CK_OUT_EN
>   SDCC_HC_REG_DLL_CONFIG2 and SDCC_TEST_CTL
>   RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_2, MAX_SPD_PRG_9, GPIO_CFG
>   RGMII_IO_MACRO_CONFIG2: RGMII_CLK_SEL_CFG, CLK_DIVIDE_SEL
> 
> The commit message says:
> 
>   The retained DLL and DDR delay fields are outside the active timing
>   path while the DLL is powered down and DDR bypass is selected.
> 
> The existing has_emac_ge_3 10/100M sequence suggests otherwise. In
> ethqos_fix_mac_speed_rgmii() it sets BIT(30) in SDCC_USR_CTL, which is
> the same DDR_BYPASS bit:
> 
>     rgmii_writel(ethqos, 0x40010800, SDCC_USR_CTL);
> 
> ethqos_rgmii_macro_init() then still programs the external RCLK delay:
> 
>     rgmii_setmask(ethqos, SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN,
>                   SDCC_HC_REG_DDR_CONFIG);
> 
> If the EXT RCLK delay stays active under DDR bypass, a leftover
> EXT_PRG_RCLK_DLY_EN would add a MAC RX delay on top of the PHY's
> rgmii-id delay. Is that possible here?
> 
> The has_emac_ge_3 POR tables also use DDR_CONFIG=0x80040800. That means
> PRG_DLY_EN (bit 31) is set at reset, and this path never clears it.
> 
> Later in the series, shikra_data (has_emac_ge_3=true) and qcs615_data
> set phy_managed_delays=true and have no rgmii_por table. So no baseline
> is ever written before this sequence runs.
> 
> Should this path explicitly clear the DDR_CONFIG delay enables, the DLL
> enables and the INTF_SEL and MAX_SPD_PRG fields?
> 

The DLL-bypass programming sequence explicitly programs every register
field required for bypass operation. With the DLL powered down and DDR
bypass selected, the retained DLL/DDR delay state is outside the
active timing path. The remaining untouched fields are not inputs to
the documented bypass sequence, so neither a POR table nor additional
clearing is required.

The RSVD_CONFIG15 value is also part of the prescribed speed-dependent
programming sequence, rather than an arbitrary write to reserved bits.

	Ayaan

