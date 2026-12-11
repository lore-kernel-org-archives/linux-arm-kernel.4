Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D3A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mOcMGjez;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEU6q58L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fne098Kc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=; b=mOcMGjezAZOz05
	iFDhetrO6+XVzLhyMw4lKrfePjt/Ow6PPrtuneJo1o8SITmpZ6fM2TNZE4V4t7p40gTR8Gl4iDjzP
	GzHvcjreRnGK+Tz1jPj7vMV5uHFCpuuqFcoR61Pe1mspvzE8e3ytoDFaGdJS9utJYLYzzeMNOf0SV
	9YmMPsbJbCuld9jxfIif2NmaXsoX3coPxgl+cr0gA6mZ63cDTrd0ovhJf3NFPfA55dA58BLlQoCYA
	+Ytt7r51Fc8/Ci8ypNtX2iHE0ybtRmv6QkALqkoz0yIS7LZpP5tLK02XqaKJkQrdJyEfb+PXrnAJ9
	E2OMHw4YdUmqjqbBIdfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2MM-000000017yH-2IZ6;
	Fri, 11 Dec 2026 15:16:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2MK-000000017xf-0ldt
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:16:33 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvY3p2282341
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=A1d4sXTrDXE
	0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=; b=XEU6q58LalkrOiY7Qe8iys3UyD/
	b1UzPsE8iFn8ih8dDoxbti/DeHLwC1QzFGsO1UCDkDPkfRbeo3ckCaZceOh/Vhm1
	RJNeJXCI+ueCY2CnWnAkNjdSDGMwuDKRzeVb5L+6snusrUmQm5/T2d4hspeADGUe
	ZA/4TKG+pXSGCz4Z1SkVGB63L1mHJSiIjX5GfFO2upKjQiDlCvtJRYyZlnwoZtNx
	BjUmDWXBtzffxzB3yG9JgSSROs7b0sKxgHaBTeZAYrAZAgSSvhrj0A89sXeglvT0
	fuKY7Kks0wLLHM8wSE1vqovf9VEhpWvNwRGknmCT9yXoqsNFumw4SugfG7g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1snt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 15:16:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso869522a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002190; x=1797606990; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
        b=fne098KcJ82X3jaOvlrzcEcGX5r2QxnSctnMZUN96yfNqjXaROiJFDpa6PwO0b9/30
         2s4zBYNxR57G8/Op7G0GFtQ/SiPxyqsFjtczw2xPV8o65uP2modam5x+M0Tpw3nZGOgX
         G7fYFIoFTt5JHi5SiZYzWZIm0100dl2FA1uLkpriEgMwDroRZzATN5W9rPsyg0QzjrYb
         0Co8p4uF21BCgeTb79wvnQsgKGtsmfmqJjDsX7aDIsOpDV1lOD+b5QatDEh7LSZriaAl
         g1D2c8NT0mXGE3ixpAfJYWfrW8wBr30IyEYnQuoAj8nMHFZPtPfKeLSB0j0jztJw2TRI
         3Glg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002190; x=1797606990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1d4sXTrDXE0lCOrnVb8sIEhBAL0cyYVXNtAegcArqk=;
        b=iEVa1MfaRqY0vaiWh+MMsMHUhdR9JCC4vVN5oe+jrM6zr6GXe451DDfkiTXB5JIBtF
         AmmZC98N8tcVNPaITljHhf/oKcuWntrJkGySFErVXovwzrPwv62Af1C+ScQoGSzIGNNT
         L7kr9essLVmeCy0ARCs42Cnoe/gW2fYLpOIjrZlKwwRHnWGoZxJZwJYVZRGqq8qcx5Jf
         fpqB7+vawQtJAiE1uBq7hD2kgcfTY44ErQK6QgGazAlDmC8jrfcbFrYtESJQiTudG8j/
         hK/yGZzfWnIJZIoBmtfW+z6etPM7w2Qms1+OVd4VzTwZWWHxN4/iXOYAqMRcmeYUKh0P
         odeA==
X-Gm-Message-State: AB4q+uFNwgteXP+p/LgTPRi99jB6p/vcVeH7visbSORLjmM3JYID7bMn
	m7WJAqXxd/HdZ9iC4MZgYSEpBCgmIwDaLeMzv5M/xmF/RLMbBgmHHEOyu8930xSy1ozwR5VnRsb
	LmkTWWwJFdrC5Y26a+BCWPvT/mvStB4Ff/wigB+ElI8YXTnZcb8006lKuAT/7Z0JJQMQWY4xokX
	9PHg==
X-Gm-Gg: AZFdTZdiOKgIp1o+0l3pmud+zJns6hFjtbsf7VnRfQVSQRhlbXOSB6++aWbYAl6qdqf
	VjNUB8yctTbmUYdbzsd8DbWej8MlojPKspl/Q6263utuhb4EBXfA6y3Puda+SGUohkwIBFW0iRY
	b07St23RbwajcWcBGXZeKOV3bwKUh6XLP4W1lmwmsz+DYD56lFP9Gj3bcOYEQBkTLjXIUPTBuri
	0JYZ9yeB6amOruW6wiY2R0SUKRSc2hamRliEPSeICDyMfYmD1LJ5q1yJKTa/pQ0LlzXeWznAI7K
	64nNPnPMeG3B1a9CcQ/lx1tg5+mEdbesXsjQTAmlP3mubDrl/T3jpFx0ECHCpWflqogqRMSflg0
	LgQHWx61UVzZ3LBR+0MaddvO7/aYkbSckE7keFqo9hM3abbehrEwMVBow9SFFn/zbwB+NjOGkzf
	efQgNA9hvff3ds4y3lwvTjwg2x5Iy0NjfkvwwlE9E2G8wRsyJkppulwhn8
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr2745487a91.57.1797002190176;
        Fri, 11 Dec 2026 07:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr2745449a91.57.1797002189577;
        Fri, 11 Dec 2026 07:16:29 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm4345638a91.9.2026.12.11.07.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:16:29 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: iommu: Add Seca SMMU compatible
Date: Fri, 11 Dec 2026 20:46:24 +0530
Message-ID: <20261211151624.1275021-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com>
References: <27f6e560a71f770078ef26137207905870c6ce58.1795517644.git.yadu.mg@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX8e9u5sxY0bHv
 AEKIA6LMKW6pGJprrkMV0tbF9jfxWEpGQ1hwJ48n/1lTkQslF2Tqkzszkq8oaELKBqlCXOk3nk6
 +EZfyw+9bcHsKn/939mdwT3EvSXloyw=
X-Proofpoint-ORIG-GUID: UH4h-W3sWtLTeS6LSK98EJU2Xi_wviRc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX44jxzghjlzdW
 lcB7Avi1NfBZu6+KE60IH0cTNvTh8tuz+AE7LPD1jv1SXAS1vWE/rY/P0h0qR2z49YIkvp2ywRc
 XovVFKFbwbf/PtOg05FAw5YqnOJPMnRd2z1uxD8+PR70J+TbKiq14AqTz10gFYfCU6zR6fK0vJu
 QFkbB56a79O7kgLLrMd0tevJLxJfoFxGRApg2YFwtZYXrSFgqBb9+YxnZQV2XhoFWwCG6nYsI+/
 B16cSj1eL5lpfJ5o6VlhwPfGRupRo3EXpyRriUGBHtLcadMxaVMJMtktPniHWoFDQ2wuerqWiM/
 lQTBefhgDs2FYPPJyIhKOi1+CasF49Kt7GEDkcKDjgccg4sWiDcBNPYb+ZCTqGOTU2McnaBmnMs
 E9RztWzq9N4t0T0U9osuMlsbNqfWbYk5IKZx/Sxg017AOXKkdnERmABitS3XdtAiaeLdEc9ck3c
 JWxup2GXp8ozwYYo+NA==
X-Proofpoint-GUID: UH4h-W3sWtLTeS6LSK98EJU2Xi_wviRc
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c13ce cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=oAwfCX5uQv-oFphl1coA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_071632_221563_67EAAC8F 
X-CRM114-Status: UNSURE (   8.47  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Superseded by v2, please drop this one:
https://lore.kernel.org/r/b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com

Yadu

