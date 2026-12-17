Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E957606A6B3
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H7tMfPJd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V3/wDSjU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkaGx3MZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=; b=H7tMfPJdZ8g1tFpoudtKLwaB6E
	Zc5YFUFo5kcIZxT//AhA997AAulnWSkn1iTkxr6a1FJ0HEUg0nTYYMO2TdWG+WMp/D2Nn9zoU9+Cx
	ZjcKkCWsTlFugunpiviPM1GtQhGASFTAEb0oIEvITOu8ktepuatc/CPl1vy0DEX0ty7fZatRMV7+f
	bj+79cYtTnbwpcMnw48VBliYHy6OdyCh22hmhnY7HkcpNo/zJTIO+CjlgkYWDkzMvY7D+Y2YebvLP
	6cW88U7TpmwYRoLwrm2KSC377y/7AK0knOcImyR88bBOR4qlJs7GOMb996ZBMFWUd+1pCaczWRXab
	ADPgAAfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEwo-0000000HV2p-339N;
	Thu, 17 Dec 2026 17:07:18 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEwm-0000000HV1z-1XbL
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:07:17 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccg63862704
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sEvWu3fjbKjFpJTJg1Ooahu
	sM0NSkuDOqIAqc8dw3g=; b=V3/wDSjUDktaUe2B1zAgzKjnaYa+hjhks6Q4a8So
	+YqCfCAhQobWtgnyZrExKT6SboGA3j9RZKvrnII/TQUuxLV2/SuYBidUXJ83oR47
	RifJ/YYnlz6xzlIRoVOVyIECJf3OQbuA1nBxwCHTc22L4OB93evmgPo86x6OY+NL
	bTEZhvucMzepqCbftC5tocLUU4rhUbv2UNZXb7rWFZem6VhRed7HWZJYzUEZ3Gd9
	MwW5BtYQot92HCEWvmHTXYX7566DQozsFEKRrLl5UdOcJVa4aIFy8RisHJnGj8Ge
	yIbNiem9guzMAek5bU61vZS6OFsoYYl9BIPHHqIBZl7Sjg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq68mp6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 17:07:15 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc4149b885so607789137.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 09:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527235; x=1798132035; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=OkaGx3MZhCnfomRdBxRlI81YJEBKUmwn0r1qqpRtepec/QYPJsf2w4jQb2n/t+7nhe
         sm5AuXbnHxiuUls/cOSw1UVSXZa9hOLF8SvX5y4AUwvICyF/oBNiDnpKlfcFuWowWygc
         2nWo6a5qoaWuqGfk3jPF3FD0stGuFlc2dllgk2aPvwb1ZpjBdJDRSuk/cThPPYXDVpYi
         9Pn8Wq28STQSp1qgMxOTFMJsgd1TDV/2m4dweVaugTBzC321hAWD4RtZWEE4EkI458Kx
         D3J7kyojv13e/Tkz96OReu/NzHLj3dtN8SZBaWUgrD5lc8zQqG2vwWKRdbcLLBFfdf+r
         i3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527235; x=1798132035;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sEvWu3fjbKjFpJTJg1OoahusM0NSkuDOqIAqc8dw3g=;
        b=iCOdVjy4FbNvg1LkXMCV9ZPrcIN/2ZDCcRwx8TWyBv+MGf+xc+Ol1ZQygVm81K5ld3
         qdcsLd1Es0UZx5rIVdhBr8tsHVA0NYznxZVieE/m8FlNbmeilf+Wssh++LIppbdVOwaB
         L1oeaauWXiyml6vZ/ATXq3syQD500TDpzrzjHrJ/3CfSDx1EcXIJJXAY9pQyJ9pmfrEE
         qOpvFce7AxLQVPwKwlDkXuxkNnD+/WpkGIDBLvc63g1004tsIJebGBMtbfZa0I0ff2Dl
         W2CWDj9d7i7NDYTNzVSmfK5IWJAqTuDk7ni93nl6zAqTV1cPWdWLvOGvQ64eYPYkzE7R
         2AIw==
X-Forwarded-Encrypted: i=1; AL+hErEItWHiJLo9wA/sXzGxrmwaSL2BrGjj954hZiducvCk6/tdjlA/S/F/vDhurN4VegnAWxllOfSueSdwWQg/c0gz@lists.infradead.org
X-Gm-Message-State: AB4q+uGbAlSEp8oraq5CfWI33R1TMLbRDUaF6blAvmjLQyVkx7HeLCGU
	6gbXtF2ONhRpvUNHkOmTJK5rTp4Oj1m/DLWTVXVqpTk0RuGHkVnOXZQZ7IXWSNKYP8j+AFv3vb2
	7JyA4Um2obI+7H6uo5cgX7BXZaINHWGuSS5yWK9nv+Cl/CLCMfNb2rAUhWcH8j49htqXQRtDTxr
	RTcg==
X-Gm-Gg: AZFdTZc8yZLlnaeSaxOzUkkRybLvp3djqwNGaPSKkdTMRjh+Oz0l0uGx7vImi1GtfXQ
	zBQS9yYYHWu/3M7yKObdkN9dujTN6Y5u6qEJ1dL3NHrEHnNx6OzcgJgsLJFElJQt4zxMUrkfK0O
	FIqhkvl4gN6rZkbhTKyI0McQPY2fhL5wbBQKBz70IXSXoZQuGW4MCESbWlN7dyLy1d/G1xJcD1j
	M7fd/H/N4Om2DeWepHYVqR3s16L/yjiVe1oKf0SWGNyCd2kknVvOP0AVVEtmTf/kloa05QlsAnW
	ui3kH51o8esxKJOFEHQ+4CCNwtQFvfXuTntABBULaVmaytw6qBq8XCVcWlpgh1lR8jGsGwThWP0
	tPyMYw/T8KhIWeVlKVgockWygSK3Lh765axCBRTP2JFAk8dV+0xIktxmbUdF0NETtvge87AuEFp
	Y=
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572163137.34.1797527234520;
        Thu, 17 Dec 2026 09:07:14 -0800 (PST)
X-Received: by 2002:a05:6102:3f41:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7dd6c3567f1mr1572047137.34.1797527233850;
        Thu, 17 Dec 2026 09:07:13 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fd65bsm2414185e9.3.2026.12.17.09.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:07:12 -0800 (PST)
Date: Thu, 17 Dec 2026 18:07:11 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 01/10] dt-bindings: net: ti,dp83867: add
 supply properties
Message-ID: <ayQWvxBXgjn6LDxS@lore-qca>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="aZcw7aU1xG8LAPLd"
Content-Disposition: inline
In-Reply-To: <20261214-shikra_ethernet-v5-1-ea0221089a80@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX7Am+9M+FoNn0
 3854qz+DvOPeHpt89MnPD+aJpo5Ph2xys7MGdI2DtQvMUrHQ9uFgSEe+P8N6el3jsh93jMtz49C
 lqY7osJfvZINI9PGTJQH3f/mJwrU3i9uvp9BA0zjB3bNxLx2p3KxP405NjpB8TZotILz0tr5u64
 BGQMCOIx5steAOFNHajDn6JvCSFptXizHKs5iQe4quXugvS8erOLvaLgV9RW8TJSXE283VKLq3S
 CJCFq4KCiqGeen5VKQ/yO/lZRLVH1Z86Mc00rbDtcU3qM0kiP/e3MwlaU4WfjJOYWbZJu6Mcdus
 IVo9o8ikkZI1QpfokJ/ypxkw/Rk5HOUrcWM+SiuVt/opR6TMPsnZI8+KXVYgpFBNAx8dDraL+ok
 1p0hhk/qDmAjkZ4ybODGm5qlUUC2d9//J9onO9QOdntI/InPtaFv3K1Xe7nkHz5LoKf70AIUjyq
 1pKmwxct3oAOqpp09bQ==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b2416c3 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kBgcdTnnRznAZsmHZvIA:9 a=CjuIK1q_8ugA:10
 a=kbBBzulqT5t3MiJsfN0A:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXx6/MZyUgMIPm
 l5KCdI/uM28Ac5ilxvIUFIE4w6tmkeQ9DpN74pspfWIONxY6K4myWJRh/1na57cnhzneCCi+8SX
 k110vuLLUk/3b80Tv29Cnl+5iY2QENQ=
X-Proofpoint-ORIG-GUID: hwxh5qJOylFpDDPaLqq4KxZ77MxF4Ujk
X-Proofpoint-GUID: hwxh5qJOylFpDDPaLqq4KxZ77MxF4Ujk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_090716_520724_30AD5347 
X-CRM114-Status: GOOD (  21.75  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--aZcw7aU1xG8LAPLd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The DP83867 PHY has four distinct power supplies:
>=20
>   VDDA2P5 -- 2.5V analog supply
>   VDD1P0  -- 1.0V digital supply
>   VDDA1P8 -- 1.8V analog supply
>   VDDIO   -- I/O supply, which can be 3.3V or 2.5V or 1.8V
>=20
> The DP83867E/IS/CS datasheet (section 8.3) describes two power supply
> configurations - "two-supply" and "three-supply".
>=20
>   1. Two-Supply Configuration: VDDA2P5 and VDD1P0 connected, and the
>      VDDA1P8 pins are left unconnected.
>   2. Three-Supply Configuration: VDDA2P5, VDD1P0 and VDDA1P8 are all
>      connected.
>=20
> VDDIO is a separate fourth supply present in both configurations. The
> datasheet specifies that it can either be 1.8V or 2.5V or 3.3V.
>=20
> Some embedded board design expose a GPIO-controlled regulator to control
> any one or more of these supplies. Therefore, document all four of the
> available supply properties.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
>  Documentation/devicetree/bindings/net/ti,dp83867.yaml | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/ti,dp83867.yaml b/Docu=
mentation/devicetree/bindings/net/ti,dp83867.yaml
> index 4bc1f98fd9fe..e78f08ded3d0 100644
> --- a/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> +++ b/Documentation/devicetree/bindings/net/ti,dp83867.yaml
> @@ -118,6 +118,20 @@ properties:
>        Transmitt FIFO depth- see dt-bindings/net/ti-dp83867.h for applica=
ble
>        values.
> =20
> +  vdda-2p5-supply:
> +    description: 2.5V analog supply (connected to the VDDA2P5 pins).
> +
> +  vdd-1p0-supply:
> +    description: 1.0V digital core supply (connected to the VDD1P0 pins).
> +
> +  vdda-1p8-supply:
> +    description: 1.8V analog supply (connected to the VDDA1P8 pins).
> +
> +  vddio-supply:
> +    description: |
> +      I/O supply (connected to the VDDIO pins). The supply can be 1.8V,
> +      2.5V or 3.3V.
> +
>  required:
>    - reg
> =20
>=20
> --=20
> 2.34.1
>=20

--aZcw7aU1xG8LAPLd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayQWvwAKCRA6cBh0uS2t
rHBMAQD96NRFshYZKcKwnBlPdDdYodRdgpPOpFzCzV+ozOOzwAD6Aw/1EQs4UFYk
HsFIAU8SI2rq+bwo8EbU43VaTYiWyQY=
=ZHFr
-----END PGP SIGNATURE-----

--aZcw7aU1xG8LAPLd--

