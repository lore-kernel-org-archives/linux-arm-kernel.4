Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BD1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 19:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fOsRGWgq;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nlRGB62O;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dqQgrFTg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M6q+qHKQwArl3Bb00n5iwqZ2+hRkXsRX/LI3jfF6TII=; b=fOsRGWgqO6bAVudTm2XraZIZv/
	dK2AnSRazzkMEnJ6Uxv18UXJ7mm+w6AfT5YZKawZdgqHDQMKvANneTKoxh3oma9vrcQUGhAkPXmyT
	VBNK5U+6PAbn1Yi2Laml+GNDYzfxKL/KntKsUAR0McMG/AHlrJOhV+Q3QkZseiJ8eL5ifgK0YOTKx
	EuilxDddbuJv/+pAXYnOad9hyMB/AbDxBGiQ4mjdAD5/2W2CJPlLIzY0dh8Mku00gdp/ZgykpaCm0
	ydEjU3RXQIlCc34F3L3EfEhaGpF4uVpK9E2X488lKQ/8rRlhpBTOz/2y4kUouYEqrXB7S1ZIGuzZ8
	0acEzLCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpyL-0000000Cd3b-0jrc;
	Wed, 02 Dec 2026 19:26:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpyI-0000000Cd3C-28mm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 19:26:31 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Iu4MC3833872
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 19:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=M6q+qHKQwArl3Bb00n5iwqZ2
	+hRkXsRX/LI3jfF6TII=; b=nlRGB62OS+HAIqAWeEw1m6CODtEqqeOZZMhowt/N
	Gt0fmi0/zlp4v0wvu8W80fnQ2a3HOX4liAaba+NoH9ma2FPr6NwgVF1RYxVHybiV
	oddeCz5GkGVMHJHVvMCGjl/DbyWqmHkBlG7kXmbpsZRzLOeRq1bVUKvT0O75ENJH
	JdU2zUJp+4vu28d8xMaadXvIlUUX9zhPkUHiuL9+Y81LTuU9JVkA2l1hwEksw/zN
	fKJnVsJj4f5sFn1FNIj0PT4on53BGFCKAOjYPXCDxz2PD8FGiQOfaqDkfq3JYPwu
	7WhUerfK8BPcrQb8GPUeqG/K8MjewEUsPwN5hxNUSkrr/Q==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrt8fg6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 19:26:28 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso1682730c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 11:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796239587; x=1796844387; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M6q+qHKQwArl3Bb00n5iwqZ2+hRkXsRX/LI3jfF6TII=;
        b=dqQgrFTgYgVfaIGfj/IW2p71vUzcXAK87saYSpRPSSC1bM8hfG0A+FQWtwla3j27o9
         i0Y7Kr7uEvkLrcmKlEUvIy9ZYYxUVfFSdMMy3UGlNkV2QhIWC5aczeFllb43qzns+QvZ
         ih730kQ4D+1q+/c+ODD2f0ovx+SRQJVYl0zPeQ6qegMRaS1jlPgxSRkiA8J0RoCYnftu
         WVdDGXBY6aIvESoGyTB9YyhcIG3628rmL8yrwdluzIO638R77p8qPi5XO231miCUhziB
         5aZkUQR4LyXE1rYOjE7mpWmEmMqXMdqp1oTacNQqyUArsbrXbhYx9L4OkiSFYBjAHzpo
         CTOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239587; x=1796844387;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6q+qHKQwArl3Bb00n5iwqZ2+hRkXsRX/LI3jfF6TII=;
        b=tw9d63HqiBQqcMZ5MJLhUx0ac76ks6SG/IUkwI2ZtCGLzopv80BCwGHOaol5Jl321h
         mBkcXJifnxuy2XwbFr4z1jhrZiSCogmUMcqHKQOs4KOFhBrDZTCl4Z43KicN9xNhT6sf
         d/1eTWOHut8zJf8woJ4JsYM/xmx4Gqg1bbCawbbbRie/jObX4S/Hh5ks/L+8gSPGr2tD
         71aNkjmfu59cLtxZpm59lGtWvcQAGUo3lUPskeZJEPdFDa6HP5Ut/2xffrd/ElpBSWFy
         IHAHtlEATLQnb7vS/W3FmsC7XRqUsOeYsQ8L/8mRK9gZtV5cnLJgbsrR5oDCbKvgZE26
         DoFw==
X-Gm-Message-State: APuU4Z8oYl7miz3g3DbJCfisIdvqCUPzEEDbmdC+XMLBdX0cHe0WEsN3
	V5ds/kDRImzxXc5GypU+SunI9f9b7Hdac2eXmibqrA7ZYO1b68IE62PpjQ2/gI0J4iGS7H6pMJd
	wiUZwkOwc7mGfODsOHSxod64U2f/JccbBvppO8DmnYDaLZc6wu3k/ww6Xs3stDrcZSusTn1fucO
	C3oA==
X-Gm-Gg: AZFdTZds+mWfrbeFjjmQyBgGMOqMKcmxMrg7yLrYOlhP3leow+jackU0Z+IIl28WTy2
	Zq4vVZJekuRFqPOgA26vnadzUqxRAJZOOM5/jT8rPdjWzoC2In59I9/cxDsKZ/NlJqeKgJq40zr
	hLIeR66i1jPGbnc0NDu/uHuvQLst3YvQ3sS8skdF/KeurS9VEXdHp7Cn3a1mgRqM1OO1okwE/go
	l1VozpQi+LpYoBqdq2iG8UzYJ6y5cwZO2T8dhJ7a6i85s3m4xso6x2Hq0sFpN+isI6I2oGh4ujM
	0TOFxoXH4dPkY/iOdJuYC3Mxl7caec9+DfnyAHKE3TGa203TDOpMWnYIjePeU4e6r2LkjNWUfoA
	s/bsHZihhVnWvXRcPmiODwdtd0sF0sC+Wt1dwzjODdC/CxOWIxmR2smYjrg4CXco3XkhI9zSIey
	Jf0+Flow8MjbCYnF2cNXB7Vw==
X-Received: by 2002:a05:7022:1101:b0:1b3:755a:ec49 with SMTP id a92af1059eb24-1b55694533dmr34917795c88.40.1796239587349;
        Wed, 02 Dec 2026 11:26:27 -0800 (PST)
X-Received: by 2002:a05:7022:1101:b0:1b3:755a:ec49 with SMTP id a92af1059eb24-1b55694533dmr34917778c88.40.1796239586784;
        Wed, 02 Dec 2026 11:26:26 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm93660752c88.1.2026.12.02.11.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:26:26 -0800 (PST)
Date: Wed, 2 Dec 2026 11:26:24 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 07/44] arm64: irqflags: Introduce arm64-specific
 irqflags type
Message-ID: <axBw4Kn1W3rDe1lI@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-8-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-8-vladimir.murzin@arm.com>
X-Proofpoint-GUID: Gef0N-CSHzpIEMRMWsamYBvtNuQbM-LC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX188x+++Lb1V9
 hH+PNNOq6yj0iyQuUtyRfTY/nrFtN8dt9MGPdQvYOCS/QYX4VoQv2eqnngUcVfFne8rEHlXDNeC
 6bCPDuZ/05VTfmrdbhBAxorqo8vlYLg=
X-Proofpoint-ORIG-GUID: Gef0N-CSHzpIEMRMWsamYBvtNuQbM-LC
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b1070e4 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=7CQSdrXTAAAA:8 a=DOUG-EhbaTk04iceQrEA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX3TCgb9p1Z2rm
 0et5cdzzSriJLBz/799/Qd8mBGQ80P5eeSG/yhYkyphs0iNHn+D9wVID3Pb0c79/q9019jtgJEp
 38C/xI2vLMWEwyfJ1i2cgMQ96ucLe9L0Vd6mrBYr+VhZEM7cU/M+sZv7+jDH51wPJpZ1uQ+uyiW
 MTZUr6Su1qN6x51I4QxXsGEpYpSsD47nWPvOh7fjS3Gldn61+YfaYpEErJtmnu534Kl0tBLuSA5
 yylDSTaExojGlZB1nKalgSGQ7w5FQYeJnzOmDvSwS7rXB2MQ5nu5TI0Ons8aLoqkOq91XMbI5Xj
 htEfDHmBFmwxmYyLgvbGrOrt3xFYdNItbkFPjuuiffDmIx5ZOWBNs01keU/O51/pk+oBN2bG4Yj
 jOAiarrsfUzBPQ5/LgjGhKeFq5amU+0tumQgB1JWxPadFSDTxiUHo3QGFYne11rBCRLFDB5YDOI
 LGwkhAtVbZtfOfW9rGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020077
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_112630_677704_26877A3D 
X-CRM114-Status: GOOD (  11.91  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:54:29PM +0000, Vladimir Murzin wrote:
> From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
> 
[snip]

> + /*
> +  * Internally, we want to independently manipulate and track the different
> +  * interrupt masking mechanisms.
> +  * Externally, the generic irqflags API expects unsgined longs to represent

minor nit: s/unsgined/unsigned


