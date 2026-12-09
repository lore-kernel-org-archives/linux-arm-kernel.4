Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698F9606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 05:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2J8p6v5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKDCL9Ip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=; b=y2J8p6v5sqExLjzudGHUrxAjps
	D5WKV0hxfRI4AhpiKzpbdn4D1fjQFW22XlLj8MdqqzQ/00QJkkVprf/ex5ta+wtGFgrmEwsQT2i92
	RH/DSRWw/lUdMAygU+87ejNCx5uOqWD+Tkv8i9y+xy0o4rgyPhovsNB2R/0FPABidqdaUelF6ykPh
	ANUqytqdQQ6ItWKRuxW7Nb9lA0At0n9DUQVP6njagmsoD8809GCLnwJQ3L6AMWI7DYVUHFQRjPip3
	XHtvkbmx8Vo1Kzwa037CbTKZd8YRWXhv3/eWzSqHXwV07C18C0IBVrpmbZ5p3YQD6Td7vmgszebjA
	ewUsobHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAXH-0000000AuFS-2fIR;
	Wed, 09 Dec 2026 05:48:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAXB-0000000AuEQ-2KJ0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 05:48:15 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xMId1092334
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 05:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1ctaUL/3UpYSlITWw+OAeYAG
	OdQA6Ot8PV49kFcTSwU=; b=b1a0He1MafIYgFjlC75wnZ18zCHnT+kIYrUfAtm0
	uVm7/oKUtjR9QXKa3DK8SkCzGlJdcVblE+0EE1fPmch9SS044cg1TUFUeTD7b5wx
	1PIXnjnICbNq1e6ieASrZ6BND2syZgOQDUZ4xSIPEN3egAKaI99FXfu8G7udfHa8
	UDbSYWYz9leIV1aP2iYrW21H3MDn+nlQfdrVV+ounUA7tSF1LRnL1wpyj82EhpUo
	zATWEz+6SNleJRZD46D+Si+Fbx3hOio24C17y7vxT9o/FibjvWKUcekiYyNFN06a
	Uliu8fo9Xw7eagpZwh5vhwFwVfryc8n6swmRvsM+jLi5Rw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcgpgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:48:08 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde8c5d34a6so7522a12.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 21:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795287; x=1797400087; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=bKDCL9IpFT3rxUHogeYJmZdmNYGpxKBqLNs6HAaGeyLIvpOeTud1HbzeUQsEjYPitd
         vjUOajtGNgXwNw3dW1mtcPZPxy1YIaqipKl4lIG/KG6xZAjEgxEC1yCN5yJXvUsNr6RP
         alLd/k7wSzPDji6k67lHJHgM73fa1Yp2lOVSAjkHU2GvKwthwOojdHscSi+8lvUfK/F1
         yEqygVsHf8godStw+EMESjvHRjj9vrkDmhSoGDznSRPaNsYgJAX9+O3w0LIQSoAkRFIw
         HoYOArrNrSMkkALVbhGX34f4S48lQVqqi61zeoam6q0I+g72YWOTp2X0NzfjZiC04FJ+
         DAAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795287; x=1797400087;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=tcGgjdPW7CQjSW7hUi9tJkb4HSD9gMl8jnG8vl5DseW2zw6OWjdbTcBmmvCNfQ5GzF
         eXVi1C7ot8dp1OVS0K558Erf8bM4tgBaTrpd8PlVOuYsAu3mHQ9d35Mq6WhXvcmV5IP5
         /7QEhxUz/mu4UU98cmekUnt5Si78/RME2gfmDVT/qUH3XqF3dp9+Hrn2M12h1TacI+XD
         bpCFkSq8Y/ZAiiAvHis6bSwMj3AWXFt4349qc2wE/WEeUl5q+cP5EYL0tY2qPwRVlHJJ
         lKnaPxfBWS5BGFTF12XJUQiakn599iU5FN3xr/gaM5x9kVH9bOlJFGHPlFpgKzcfBO2Z
         TZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErH0VATyL9ewRDCk/bep32hBKfYARtmYLuusTnK0pK9h1xG0xK33RBSjLsyefd34fe5Yl0FJxiT6AMMlsjV2QT7d@lists.infradead.org
X-Gm-Message-State: APuU4Z/CAGVL58pA3DkBcR7UqGqHg29jQuxdInmuVx5wLXbOa4attmMj
	Ad2D7Oyi7pAVonoo9xF7aRFo/rP1LlfHC1aJsHhHyrhVRgETsmUIFtDExD2qJsIVzLCi87E5aUF
	R6upURzZrr7HlHcLYMBOUtegnP1dm39g5pPapiTgg172e2zL2YjfFOnVMOAA+v6GL9yZ46+Htx2
	WnoQ==
X-Gm-Gg: AZFdTZf2dRT3fUYYXs+ZivIKjyQmnqhG3nP/TT4DQq4fsxr9yVH1T523WjNb2n+3PqI
	GcX2099Okp5pHUEAUvnztId69+uhdFjQ+b8+g1W72YolCbfUErhwqgkk/TsO3hzwmLxas/T+8Y2
	aUvp16NTM4rv1xTSGHslGzOk18Nxt/8DEM7yCgja8SIOu30uFxFJnDrM9a3U9NbGr0p1kZ8k9kX
	yosD3nkn4MEQC1U2rq0bGZAnanZBh0P1CIgSQnAwaCDY5fF4j0RyTOSEzqY1P+Cq/PhnM0jms3l
	egW0x2/saA4LTuXCyx6V7Q+8UBWljD5PbxlbZS1bJyhHSKO8msWXtICYZi5AMNazsT3e4Puq4Q4
	MLFItiRFXmMzLFhL/IQi+T5EtZq+OtjvAYadsACb4BDQJijJi9MeRoDHeqlKsOmjvJYRLUNb7Vu
	pyStWQv5/d+l0zHg4O+xVTrHuR8kt2YroBP+RxpILEs7c3/wiFudb1bTH7ku5xvFvOg/TVaKc5X
	X0jIu/QSuvQ6TxFJvivfUmqjmh9
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814548637.1.1796795287126;
        Tue, 08 Dec 2026 21:48:07 -0800 (PST)
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814503637.1.1796795286497;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm752882a12.7.2026.12.08.21.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:48:05 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:58 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
Message-ID: <axjrjnbzIpYrt4Hf@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
 <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Proofpoint-ORIG-GUID: lrUQc802Xl1m4edibWmJCa6drKD1eB9n
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX44x2FSclqybK
 wD6BQje547nLqnLSTnQbXHY6oEI7xRuam0Ygv4mTKw8N6xyscms14vgZFqak9vp/uiHVoeZpBBM
 6EKUA05YJGLGJZVCvuULukbYk76qkZA=
X-Proofpoint-GUID: lrUQc802Xl1m4edibWmJCa6drKD1eB9n
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18eb98 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=cSziVDP4AAAA:20 a=EUspDBNiAAAA:8 a=kdOmtSX-DK5Crf9sfIUA:9 a=CjuIK1q_8ugA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX83Js1hybkOMU
 m/la1gkt9eTtbJQn2U+eLG64ZaQ5baBGLY4fbH2Y8pv0znbZEE08NWKle0fNf/M6+Ym8w+TmCsD
 qyqkGPgOJVtqnUJHn5VnLOOcUZ3PeQIlkdrIDElimnQV+A+jAM3l0T6MxE/ldpp6/QhJjGvhUou
 k5/Tn8sXvVpIHhPbT5bUpmTiyPseAEIcZwU3XL7G7el9PwMxzObd3/Hxmj+M2Bnh8eWYyqyH+GP
 +qnmxf7YCxau+KEd9tWHMUizoQsVbwc636net4nnIrBlfCfRRhsZcrivRB14D1DrsJa5mx9RK9L
 tLIJzYdetU9yUelBIn6PB+BnSTQJIUVnV4AvsJ/4htWZDPjImcfK0mJZjjMea/tsYMtnNFvAfpM
 4cY31LvNVPc+R02SI5hONzqrzgHd+KoYeFDchHELvj5mzTSRaT6LonYtq/zRMmcomZZDUCwMqeB
 /NYdKL9qrLLxRoJL+Ew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_214811_957538_CC82358F 
X-CRM114-Status: GOOD (  21.80  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 04:08:20PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> > DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> > I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> > 
> > Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> > DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> > 
> > The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 90 +++++++++++++++++++++++++++++++++
> >  1 file changed, 90 insertions(+)
> 
> Why are you sending work which was already done by me in HWE branch for
> long time?
I was not aware of HWE branch, but now i checked it is not same, some peacies like mdss nodes are matching.
I received this request from PEs to enable for the ES release, they should have mentioned if some work is already done.
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
 
> Best regards,
> Krzysztof

