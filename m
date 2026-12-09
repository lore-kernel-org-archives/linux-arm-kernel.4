Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02F3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 05:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OkOU11PJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bFLXt/mR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=; b=OkOU11PJGeci5S63tglxiFZNsO
	05I1sOAr7IOFLZFFKzyo6eg4kEM7lztVIvUOkOA+bkt5AMr2SBiQeAmS5YgYANCGP1y1LmA1KnEF7
	Zqh8hA2mUSWOxu+c67KZJiBEVWoXtv2IITAofihjb+4wX4k4muTHiAC8mwzxV02zO3tVvK3KRYd0j
	aPu91mTNDowOtfbHIpH9LP/m2WB+ITrhyG70Y1uQ9Ue+u84AguOLy7F2ClEd0c5+7j1smN7ASd/n3
	h1U0bHHmRQMkFEc+s90TtQMJE0MwbbIkcdZsbC+/nKJqXVvfoappKcIdMstbiOqzzhZdPlnfAKZsW
	mzgW7ayQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAQi-0000000Atn6-1qdW;
	Wed, 09 Dec 2026 05:41:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAQf-0000000AtmB-3uXK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 05:41:27 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94PUqB025612
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 05:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YBLGndzo57qYJscORFjKwZ5g
	lXDtVsLtGKe+D348diI=; b=HAOsiRmBCynMT7DgfPj2QuP1UOV4St4Nt0i6fnYo
	HVM/IYsYat0FWEa57gLbXZ9hE9m16+SnKFWfUkRsI1wlFDtrcak6siY10Fh35CEJ
	6G6LD/LeZrBEF8qZNw/a6Bw1gkiQHWMnDBnDg/VfoFJ6zHg+AF9soOi/HrU5B6Z0
	C+q4fPqgjrRJ5LLyjUWDFRNNEanwDwXRoFWiy4bYZmFdcbTOtIOGs3C9i5bAFp11
	R0BO62QYTIXrsuSj9UR7VMrMuY/UNR9AA3UIPR55mTaazcyAcBHdGcPgfoT/zpnv
	U4yIKvCwvnt1VKYigoz/z9u058oKGOE7ait+HjrkuZ9wSg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer9uh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 05:41:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4748e93b0so102555a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 21:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796794881; x=1797399681; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=bFLXt/mRmqh5h1O5RdAVYBliR0LSE+4e97qKUfHd/EUYzkjhXeR65m5V7gREkowQmH
         kFAhMhm4ygDq9D2IE/X+eEDgEMe+VYDpc1cRtPNVZ7lDQgMsibBVaXmw2kh5u1xkfg7O
         AyfgLyFocp6tiT34P6YQZ1ZMHaf0dZ3nwSAOX7h3mKWXY564kKklwkCBPmCpjD0bg9tl
         BrCSTbB6fBNL9OQmvvCWdwlbo00zlcuRsQFZ6bAeZiclFVgWRqPllrUUs8B7VQpsPaKX
         7tfr6rYa2IpdVYOQYYkcefgCEn5sreIHsnJhcNCM0Krv+BXPdnHxb+AyG/FXUQ6+4Pvs
         KsPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794881; x=1797399681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=KpGiCPmFNioB/rjthpoLrbSi5lph29Bo3VSN1JAZ4HKMiaOLV9ea0XBYvHT+FaibWG
         ybcC+8bAwI/NWORoqD32mv8NYmRhqxWBDl372XMlsagoN0WuBZTn1PMolsoqyiuPPYvd
         tcyLBZtcMaae8beOsnBXopZWSTtbLdfy6tfKe+1x5yfQ+jZK6Vk1jjyV3Jbnd3ykNIAt
         /5YQX64MOHqwnNw/Qj6ovjdGIwhI1YpXyueKRrsIR3skC3eo4BXk+Ke6CkZN0/PbAyo9
         RaA2SbVCE4r0tUZwhrbXWtWcjpJJYTJc1qcHS7KJGL9mFZTp2IiqS+2xZDq4dRIr9ukk
         4t8w==
X-Forwarded-Encrypted: i=1; AL+hErFBIThua5hOeBGzIuZ6FvnWGp/uO7Ndatc/X6nbcV6S7DtHo1osnRBBuJycAhVUluHOCAX77hi6Ddt4Op97TAoK@lists.infradead.org
X-Gm-Message-State: AB4q+uHjyw5+XHMe7Yr2D/y5Vs4BRj2cU6E83Mq07hVdVlnHTlmlCnG2
	vtnRoSnTRhVKL4B3MbqxI+GrwXD75dvKg49m69pOHx8y8dtsz25aHA8OH4wVALMlrB6HU80T2Z1
	+RomboEZwZA93bzw7DPGU6C2huMI9CmJ5x7IH2WH35EZN/RHI9kKfc18o2jTwBMqZS4q3uAGPcV
	wjIg==
X-Gm-Gg: AZFdTZetdk7rcUAlSs6Z2IxDiu5nE5OZvw4R+ud/11xYBNiknw4IGCfgmIgyglZ7buK
	KtPG3hcgPaqTgtDIRJX9H9LSts0ZkHglQQY2biA0VMSKD6UNvK/lQuYcC0L2CbesPn2pUu/VINZ
	hU2QUej8i1Kf/BKJqwWHiaLa/v3rNWrs4pAjTLetSTeZzgjopDt5OkFrU23X7Ra/eEPor6EC2+8
	T4UGYNeV9RRaEW2U/hwAbgWHb+mswf9ACohWc6j4J8dFQcfXMpGS4bXZcl7zT0cqQGJ/zt7Bbar
	zpUa9EzEAQE8yil6KycmEGKfOxIav9ZavCk2/sATWz7qb6aUT05KG18IaKvFSMe2qv9Qav7oqPY
	2HBh2LSPo4Ka+uGn7xY6jqL3aNiiZvMpijZsLervP+Tq77cukrzNksCMYaM24eCvpmcx0M7ZSZ4
	362wKjYb8PPGCR4VoJLKpOM6BwS9K/F3tqmCXk5e8jCZZd7a5T6JGem7AoQVSl24HPWHclI1Jzn
	5R9/mDstc7Tn4pd60beBYTkVRQ=
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128288a91.3.1796794881104;
        Tue, 08 Dec 2026 21:41:21 -0800 (PST)
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128262a91.3.1796794880684;
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm435792a91.4.2026.12.08.21.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Date: Wed, 9 Dec 2026 11:11:12 +0530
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
Subject: Re: [PATCH 0/7] arm64: dts: qcom: eliza-evk: Add display support
Message-ID: <axjp+ISCgtXipvKk@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfXzA4fREIl9jUu
 yILahXHzqopqPHjbxHNgtniR28QAdWsxcitkq0OAZUWOKruZ1FJESiRFpq4dup1A751PSUK7H8h
 fL3BQNicTKwCZDu/JZQEpyD1iVCLpj134SQtNrmCtY7piTYAYOSWdkUmYQUcXI4FMk74/uOj5sW
 UfbbffFoti68plA1oApPviMd4I3h4CwVBT68ESpEG24N7UcW4W3M5MQj3L8YXky+iAHTVcbb1FL
 xvHT7/m0EXu7fFz4/7chcoguMhrxZEEXnxx8bJwuelBI2G+TzZx3gOGVHn9kl9z4HDgguzmgCIE
 2NOKw/mt3V6zdklDUCXowmzTf3Q5MLJWps7A8auTiLCIF5Q+ilQRcYhOxjsMKJlRbsJPfULcZAA
 WnJXzmKLXZ1+TsT9jr1Ld37tIWUPBI7+RiWs/qz1rHHc5OoCaoqoKXe/LfGxKY2iefk79kLsgo9
 G1Zd9YUDjUW7PjX7t0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX/ZURiF6zzlJY
 eV3jmH7j9SeE63IILjJurTczreNXynJLOn+yS/7g3/YVW1PdIVnqD8t1irs9azxzdkV9BkhS+Cv
 R9QwA8a8rSosliZajwYamdhe1NbMH6M=
X-Proofpoint-ORIG-GUID: wjwq1xI-xLWmIzdByWk5l8gIW054X7Qd
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18ea01 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=NEAV23lmAAAA:8 a=cSziVDP4AAAA:20 a=iE-JTsYvWRF6eiq5fEkA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: wjwq1xI-xLWmIzdByWk5l8gIW054X7Qd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_214125_979401_2E1F2A9D 
X-CRM114-Status: GOOD (  20.71  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 04:16:56PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Qualcomm Eliza EVK is using Lyra carrier card which supports multiple
> > display configurations through the DSI0 interface. The DSI0 signals can
> > be routed either to the DSI0 B2B connector or to the DSI0 22-pin
> > connector, selected by the SW3.5 hardware switch.
> > 
> > This series enables HDMI output on the base Eliza EVK DT using the
> > LT9611UXD DSI-to-HDMI bridge on the DSI0 B2B connector. It also adds
> > overlays for the DLC0697 DSI panel and AUO G133HAN01 LVDS daughter cards
> > on the DSI0 B2B connector, and for Raspberry Pi 7-inch and Waveshare
> > 8-inch DSI touch panels on the DSI0 22-pin connector.
> > 
> > The HDMI, DLC0697 and LVDS DSI0 B2B connector paths expect SW3.5 to be
> > off. The Raspberry Pi and Waveshare DSI0 22-pin connector paths expect
> > SW3.5 to be on.
> 
> For more ~three  months this is in HWE branch, yet you just took pieces
> of it without any coordination.
> 
> https://github.com/qualcomm-linux/kernel-topics/tree/early/hwe/eliza

early/hwe/eliza branch was not showing to me until i see this link.
But now i checked, the implementation is not same as what i did
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
it is LT9611UXC, what i enabled is LT9611UXD.
 
> Best regards,
> Krzysztof

