Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B252A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 03:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WJw4LQoH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmLkrcpk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRNtARak
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=; b=WJw4LQoHSsKyiH
	rCiq/q21c6NEbeD6buY4Fftg909IIsCNm9zH5WVnKurpxWBA5fqBUr+HS2VHzvzRE5VYHmvxKZPFa
	vbxhv5TP2+wpNYEhbrt7X2MvypxeufuHSqSfGUegKEb7u25OPdeG3Q93ZCM6878ViFGBmsW2ujg7h
	WPz6oxoe5twEOLVm3LFZocXwqup+if7A6hL6YOM1bzcOwnIXAZDOc+HGlp2/wT9z+elkALVT37B9l
	UMg1AIB59d/c3wI08rxwpHyQgSoSASyifksn4uvWSkejSNSTMJ/iaA3nOT0V2BOPMnIE9cpRnqk6u
	P2UQZ52FHFcB/79usp2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikPM-00000004zvK-1jlE;
	Wed, 30 Dec 2026 03:31:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xikPJ-00000004zut-0oCu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 03:31:23 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbjBV1618376
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:31:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=; b=EmLkrcpk3uleLVNo
	ik+Iy4hRS7EoO0pbx5XFeW9wQnMVrV2YrnDOwwClrDadLGDCBuAl4K1KL30lNZ5d
	2lgYMGQ2EA+Ud2wzEF+76P6BTHSMvGwNGCq+qdSBAbVHIGTsZLX+s+rdZnTRylsL
	mWY89OR60CIxFJJ/u3tQEFShvx/KR6yihZV0FtnIQNMtr/wjbsiS8Z0S1tT78KAY
	2GPgfcc8dfML8m0Z9L7qhrVzxiqgKQFi1UvIZL6ijPaLvS+G/T0PUKq/K7qq1+po
	sBm0/Heqp58moZeL3FzWvD42Pu5nsrcAGg6NlKwky6SlB6G7PiCDgg8es2j6NobU
	m1LAAQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xa105-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:31:20 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b8e4531c29so100607117b3.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 19:31:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798601480; cv=none;
        d=google.com; s=arc-20260327;
        b=NqCr9bLq9poeZ/VS6DAsNWprQiwJZbMmWkeV3+MqlOVh1TV+c+R7/wxxMAU36jNXRD
         blgvW6V7cfkwnmups2ye3V74um5qYTHI0bH8ea+UycW9I6MhPBDPRI8zz+NJjWtEANY9
         /88J6bPfJuCnX5KNZAeuFop1pruYioGHAOai130HOE8qVnhfdVG3YbeejcyP+BOt3onj
         riseHAR5DhLb8bMEszkaXhPHKJUeScl4skyvh4nT3iBwB6MF0Qt3KFJE5FMDy49GUY4B
         zcOWOIwWUZoy72SR7SawmeqENVGbvi1BDZfb2PWWdKF1ALhI1dspSLDFoGCebJERqyS+
         3aZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
        fh=aSTr8uZIvZ8BPy8T037SngAJcVrVXdKoH6OQIOosC2M=;
        b=IFVaqgJ3Isz3kTHyA5obEQwc6UI9kmtGmEHZoo3A3GuaFBCj6M3e0RUpxdxdY2m3A3
         MDztewTdrrwcalBd5FwUOVap3svrHJkRzLz7vLx6Yv4BibjhtESYU05HXiYKKIAAHFLI
         h7HiV6qGfbZROp7h95SOUhQ3c0HUVgMvR0Zh49OkUegQQumxPokHROrmHgeDVuvw8Tj5
         wqAFogdjYM/PlLTALWvAq3a05JeMZ8ddhsHlcp4kBNzB5duamBcgmsYsUJ5CgeVjutFN
         gUts4C2xC2Iz/yJfWwUEcyBbg6a0Uh9gZ1LW9Y77W9qq0TdfAi/7h40KrMzTYYjcM2R+
         cU7w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798601480; x=1799206280; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
        b=eRNtARakOhVUUJwZ1p87S1nxOKfSy7S3Otp41Lhgq0EsKsqpSHyjKritSJ3ev6XwtI
         iV9hXaUd+nupmphQDrZvtjYsvBjG0oVv3D26BDL/AO4xzXgTtDxQd6Q/lvMBHkfszdK0
         1O5kJgm59kXYbA8EHjNFz9Mv9Vy4ZVFe7ocilEKmc9JP5ZdAm9eERAz26OFmLNjReJsk
         GQ4HjKY+4yOjF28wiMU6TR8uoQx2z0+eKEqB2l8qJIeAWxbKp5baXVCns3G6LgpTfwGx
         x4BrhRgkBIDkM14hw4I8YSYu4jviEuklnRJs+jgj5Dqt8hBYjoCbkMWZBzxGqxmjqamm
         BcbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601480; x=1799206280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cK3oAdj6VA5G/jePHwVSD5ndAe8jyIVEV500Lt9kMv0=;
        b=DWVYQrwFbjxSxS3+u8ONXkhfVBwM2G7qnbARXUx1fVCRDPLnyd+8iwV0MBreplFC4x
         q3beDzLaDVfkaQDDp7bzWYChsqBVONxOCz63FPXWHLzsQZZu9U1QPOsv2KKewXVqqGcM
         rSe4e3fx3vkVZlLkCqEz5o+ec14ILG87qPQb5HctHxYcCzRnOWnJKt4fTbWWZZoETDc+
         d/bdb3AoGsDIaTRelI1narNoxdtsOTtm8CASwM7cyvSjekK8LeF98JyftZkbi+3zrttT
         +QoS466Cc0Ck/t2gZZIeO1PJIEZmUWSq2a0JgFnd1jkLPlFD0B6bT28e21ySEqunDApT
         qvkA==
X-Forwarded-Encrypted: i=1; AL+hErHdTZVGPqplTUDwLcx0XSN4OULwDej8pZaL1uuGluSp/DeoFe1kX+LaSLeYr9CpK4BBS/ptAoVUqd11ekMfsfcU@lists.infradead.org
X-Gm-Message-State: AB4q+uFL8hL5YcYVy1ZaKl2eUZr47QH37umrHor8D3m5704ef3dI0PA/
	aR0gd5Ar3YtsUfWN6ad4OytmYbxG3+o7AT7O0/DqXbV0dGDe2Xwb7ASz+cBZN/LMCzXSKaoQ2L9
	fP3zSjCzXuzVcs3mm2XtWTFN7kklOR4r3FUdBKamToTanZ0T8pP7n2aBDR4ld5RHA5nuziIPNhL
	q5e+w0vfP8MAquwmPxrFxpotFTh907o9gkkfYt/JaN38lpHPKuz9I9
X-Gm-Gg: AZFdTZcKQQ7hINLpO1HTixrKn+d/6dhSag/h20yXrKN1z/Vvj528WKQeiTL9vSOFwpX
	HEddUrqjUXVukpkFXcRZIFf/mA6QRDBy7FZIs47T8Nb4Kr4SDdz89OBMGSXlugPJplBF032f9oz
	c8NtgJTUcgGmFo8Ez9BpD3CkuOZH1o30fccWSuAc946LDJON7aD8+EGwhqSbcOemn3SWuT
X-Received: by 2002:a05:690c:fd1:b0:8b9:263e:350f with SMTP id 00721157ae682-8b9263e3d11mr55538697b3.10.1798601479485;
        Tue, 29 Dec 2026 19:31:19 -0800 (PST)
X-Received: by 2002:a05:690c:fd1:b0:8b9:263e:350f with SMTP id
 00721157ae682-8b9263e3d11mr55538497b3.10.1798601478909; Tue, 29 Dec 2026
 19:31:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225-stmmac-safety-fixes-v9-1-5545d6eacf21@oss.qualcomm.com> <179854097889.2435140.13947464375205690153@kernel.org>
In-Reply-To: <179854097889.2435140.13947464375205690153@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:31:08 +0800
X-Gm-Features: Aa3M54oX0Ifj3wYyu1KWarp0LfBPyNylgCSMd-Kaa1yBWgPvx463eZkf-5NxWt0
Message-ID: <CAPTcHHReu3yak4-cZhbSd5oe2=2j8=7K39T9Jh8UPtBhJjMxEw@mail.gmail.com>
Subject: Re: [PATCH net v9 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
To: netdev-bot+sashiko@kernel.org
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
        davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, mcoquelin.stm32@gmail.com,
        alexandre.torgue@foss.st.com, brgl@kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, linux@armlinux.org.uk,
        ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
        john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
        yong.liang.choong@linux.intel.com, vee.khee.wong@linux.intel.com,
        andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 5jZzy0OAbXFK4zWl36zhZvw3enbOO7EY
X-Proofpoint-ORIG-GUID: 5jZzy0OAbXFK4zWl36zhZvw3enbOO7EY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX9W94bmWCz4ZJ
 CNlPxYCfYoDKSICEznpPacd8+3DE8WIVsR6GiLyaE2myTub6eObMUnlTSrHrA8hts2gm4ujx7tQ
 DRdrQlA9qq7AzPsLu4rLI9hoDHpoQiqoR/aCSyt7SpUJBU6NsmRsCJl+n6Lg2zu0xsLmVaDAfbP
 skQyLbAIPUg3VLmSsts1BM12Ip0ksd6rAfIvKvwBTV7TSORcfvqS4sGyQBzxBccC/14BVco66k5
 4Az0tLUx/CGGTeXtke26D3tiJmCn89D0JhYTG1ht5CghxNny6o7OTUj5FUU/PBFzCY+5TPzvaB0
 vnQL8WHB99087uj9EkjydmqWLHZ4v3un3mtLOS6FVGrui9XyM//dR/XRJovS4G8inf2N/NJmWUU
 0a70ORbWqDN6mYkdH6w0XU1Wxl5FT1YLfip06xidcbmWTzXQ6pyoiNa+qWlEKKlAHsLtdMjl8/X
 DOMusA3Zm74N3E9LdOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX70aPUr0qn4av
 Ii6xdyZykCeQ3RN5RrmfKG96n4Ey4yB9FUacYG/3/bg+pvW1ZWQ5Lvrf+HicEHwmh+3CN+2QI+8
 /4sjxPm58Cm5zz4Ifhtk8e2Gcl6XByE=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b347b08 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=9R54UkLUAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=MKB36-VgFaUzJh0R7VwA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=YTcpBFlVQWkNscrzJ_Dz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_193121_357901_7452715C 
X-CRM114-Status: GOOD (  44.51  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 6:43=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The new pre_reset hook can silently skip the loopback it exists
>   to enable, so the DMA reset timeout this patch claims to fix stays=E2=
=80=A6
>
> Unanswered issues:
> - [Low] The comment above `plat_dat->clks_config =3D ethqos_clks_config;`
>   in ethqos_scmi_setup() (dwmac-qcom-ethqos.c:851-862) is out of date=E2=
=80=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   stmmac_reset_subtask() consumes STMMAC_RESET_REQUESTED, blocks on=E2=80=
=A6
>
> --
>
> net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error
>
> This commit adds a pre_reset hook to plat_stmmacenet_data, which
> stmmac_reset() calls right before the DMA soft reset. The Qualcomm ETHQOS
> glue driver uses it to enable the SGMII loopback and
> RGMII_CONFIG_FUNC_CLK_EN, so that an RX clock is present when dev_close()=
 and
> dev_open() run back to back after a safety error.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/=
drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > index d24509a4b4d7f..7968b6445292d 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> > @@ -632,6 +632,23 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_p=
riv,
> >       ethqos_pcs_set_inband(ethqos, interface =3D=3D PHY_INTERFACE_MODE=
_SGMII);
> >  }
> >
> > +/* The DMA soft reset needs an RX clock. When the external PHY provide=
s
> > + * none (e.g. CDR not yet locked right after serdes_powerup()),
> > + * needs_sgmii_loopback platforms rely on the SGMII TX-to-RX loopback.
> > + * ethqos_mac_finish_serdes() disables the loopback and only a runtime
> > + * resume enables it again, which a quick close/open does not go throu=
gh.
> > + * Enable it, together with the functional clock, before every DMA res=
et.
> > + * On other platforms this only sets RGMII_CONFIG_FUNC_CLK_EN again.
> > + */
>
> [Severity: Low]
> This isn't a runtime bug, but should the older comment in ethqos_scmi_set=
up()
> in dwmac-qcom-ethqos.c be updated to mention pre_reset?
>
> That comment sits above the clks_config assignment and describes runtime
> resume plus one explicit call at probe as the full scheme, with only the =
very
> first reset as a gap:
>
>          * Register clks_config to run on every subsequent runtime resume=
,
>          * which stmmac performs after the power domains are on but befor=
e
>          * serdes_powerup() and the DMA reset. This alone isn't enough fo=
r
>          * the very first reset done from stmmac_open(), though: probe()
>         [ ... ]
>         plat_dat->clks_config =3D ethqos_clks_config;
>
> The new comment says a quick close/open does not go through a runtime res=
ume,
> so later resets were not covered by that scheme either.
>
> The comment in ethqos_clks_config() about preventing the DMA reset timeou=
t
> also doesn't mention that pre_reset now sets the same bits.
>
> The explicit probe-time call still looks necessary to balance the
> ethqos_clks_disable() devm action, so only the comments would need to cha=
nge.
>
Acknowdeged, comments only, can refine if there is a v11. (v10[1]
didn't change this)

> > +static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
> > +{
> > +     struct plat_stmmacenet_data *plat =3D priv->plat;
> > +     struct qcom_ethqos *ethqos =3D plat->bsp_priv;
> > +
> > +     qcom_ethqos_set_sgmii_loopback(ethqos, true);
>
> [Severity: High]
> Can this call silently do nothing on a needs_sgmii_loopback platform, lea=
ving
> the DMA reset timeout reachable?
>
> qcom_ethqos_set_sgmii_loopback() in dwmac-qcom-ethqos.c returns early bas=
ed on
> ethqos->phy_mode:
>
>         if (!ethqos->data->needs_sgmii_loopback ||
>             (ethqos->phy_mode !=3D PHY_INTERFACE_MODE_2500BASEX &&
>              ethqos->phy_mode !=3D PHY_INTERFACE_MODE_SGMII))
>                 return;
>
> ethqos_mac_finish_serdes() overwrites that field with whatever interface
> phylink passes in, without validating it:
>
>         ethqos->phy_mode =3D interface;
>
> That value can be PHY_INTERFACE_MODE_NA. In
> drivers/net/phy/aquantia/aquantia_main.c, aqr_gen1_read_status() reports =
it
> when the PHY system side still reads off after the poll timeout:
>
>         case MDIO_PHYXS_VEND_IF_STATUS_TYPE_OFF:
>         default:
>                 phydev->link =3D false;
>                 interface =3D PHY_INTERFACE_MODE_NA;
>                 break;
>
> If phylink is restarted in that state, for example by a jumbo MTU change,
> could this happen?
>
> stmmac_change_mtu()
>   __stmmac_open()
>     phylink_start()
>       phylink_mac_initial_config()
>         link_state =3D pl->phy_state;       <- interface is NA
>         phylink_major_config()
>           ethqos_mac_finish_serdes()      <- phy_mode becomes NA
>
> When the link later returns at 2500BASEX, phylink_resolve() in
> drivers/net/phy/phylink.c compares against pl->link_config.interface, whi=
ch
> never changed from 2500BASEX:
>
>         if ((mac_config && link_state.interface !=3D pl->link_config.inte=
rface) ||
>             (!disabled && pl->force_major_config)) {
>
> So no major config runs and phy_mode stays NA.
>
> The next safety error dev_close()/dev_open() would then reach the soft re=
set
> without the loopback. If the external PHY gives no RX clock at that point=
,
> the reset times out and stmmac_open() fails before phylink_start(), so
> mac_finish never gets a chance to repair phy_mode.
>
> The runtime resume path uses the same helper, so it would skip the loopba=
ck
> too.
>
> How often the PHY system side reads off at a link transition could not be
> determined from the source.
>
> Would it make sense to gate the loopback on the fixed board interface
> (plat->phy_interface), or to avoid storing a non-SerDes mode in
> ethqos_mac_finish_serdes()?
>
> > +     ethqos_set_func_clk_en(ethqos);
> > +}
>
This is a valid observation, but it is not specific to the new hook.
The phy_mode tracking in ethqos_mac_finish_serdes() comes from commit
05b3ea7346e3 ("net: stmmac: qcom-ethqos: update phy_mode to the resolved
interface in mac_finish()"), and the existing runtime resume path
(ethqos_clks_config()) uses the same qcom_ethqos_set_sgmii_loopback()
gate, so it is affected in the same way today. pre_reset just reuses the
existing helper.
Seaprate patch may needed to address this, will cover in this patch.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/e=
thernet/stmicro/stmmac/hwif.c
> > index c0560109c90a7..0723589664604 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
> > @@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
> >       struct plat_stmmacenet_data *plat =3D priv->plat;
> >       void __iomem *ioaddr =3D priv->ioaddr;
> >
> > +     if (plat && plat->pre_reset)
> > +             plat->pre_reset(priv);
> > +
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but ca=
n the
> safety error recovery path that leads here race with an interface down or=
 a
> driver unbind?
>
> stmmac_reset_subtask() in stmmac_main.c consumes the request bit, waits f=
or
> RTNL, and then closes and reopens the device without rechecking its state=
:
>
>         if (!test_and_clear_bit(STMMAC_RESET_REQUESTED, &priv->state))
>                 return;
>         [ ... ]
>         rtnl_lock();
>         [ ... ]
>         dev_close(priv->dev);
>         dev_open(priv->dev, NULL);
>
> If another task holding RTNL brings the interface down while the worker i=
s
> waiting, dev_close() does nothing and dev_open() brings an administrative=
ly
> down interface back up.
>
> For driver removal, stmmac_dvr_remove() in stmmac_main.c only drains the =
work
> in destroy_workqueue(), after phylink and MDIO are gone:
>
>         unregister_netdev(ndev);
>         [ ... ]
>         phylink_destroy(priv->phylink);
>         stmmac_pcs_clean(ndev);
>         stmmac_mdio_unregister(ndev);
>         [ ... ]
>         destroy_workqueue(priv->wq);
>
> __dev_open() in net/core/dev.c checks netif_device_present() but not
> reg_state, so it does not reject the unregistered netdev.
>
> Could this sequence then use priv->phylink after it is freed?
>
> CPU1 (service_task)                  CPU2 (driver unbind)
> stmmac_reset_subtask()
>   clears STMMAC_RESET_REQUESTED
>                                      stmmac_dvr_remove()
>                                        unregister_netdev()
>                                          takes RTNL
>   rtnl_lock() waits
>                                          closes device, drops RTNL
>   dev_close() does nothing
>   dev_open()
>     stmmac_open()
>                                        phylink_destroy()
>       uses priv->phylink
>
> Would a netif_running() check after rtnl_lock(), plus cancelling service_=
task
> before phylink_destroy(), close this race?
>
> >       if (plat && plat->fix_soc_reset)
> >               return plat->fix_soc_reset(priv);
> >
>
> [ ... ]
>
Agreed this is pre-existing in stmmac_reset_subtask()/stmmac_dvr_remove()
and unrelated to this series. It can be addressed separately. Will not
covered in this patch, this patch focus on the DMA reset issue.
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261225-stmmac-safety-fixes-v9-0-5545d6eacf21%40oss.qualcomm.com

Best Regards,
Hongmei Xu

