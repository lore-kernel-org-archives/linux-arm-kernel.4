Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FBF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4q49D/fL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=algtZHId
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=; b=4q49D/fLJ0auzu
	uU+18xd+UdvlMDPlYZLVky4JfIj8JPhQqGV6+JM2C20sKXIaFFapH+tL4vUiRivR0PUKzy42Q9bqq
	GeYulg0EmVQgowtZIuqvu+PloUtWtjAZDRGVLEAwKJvddOXvB+Ut0qq0yP1yIN37XUrng+hhESFwM
	N16JBC8ApZ4cUHQIB5hWjybvxaXS3aaHqwxcWCCxUQwUZ/sKUpZnEUeFmNO1PleDYHHEepOUc4fDN
	crwEG0Cu2cJsORFR29XlPW5BYgMZssqDcjw/wFvU+A8ZKmV1RNyO+HwJSnK1mVZnWi1ro4zVrnqiQ
	3CP6a+4UgQm24RBwO/AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3P-0000000BpBA-3Fwa;
	Wed, 23 Dec 2026 00:18:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3B-0000000Boye-2ICf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:53 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaEJl367608
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=; b=nG350PPzhNcj9QkV
	LaSVIZwdkRDvN6U3eVIvbHOrgeWOSpGSFCY/29kBQpxVTvV6TmjgAT61BoO9VFsS
	lDXGPyJ3FtEON0RkqipQFZ4+ICzEe/7Eimb/Ui6eyTsgwdHyvPMC0SsLFlx38EM3
	b8NXaKrMRggmoHOMzAg954LKP5zyQT5db7BqRCpy+dC3dCXSUSJdeRoYWFYDCMct
	9o1Nwe1ArJZLxgKDbEv60uqRA6kOvnvbfDoFX1ePeNgyjrV8lHnTYbaPWkxRjLiO
	pD5SKyCODRDfYksjqRLciTQP3MSL5ZknQfQTILQ9fIa4ihO4+ZB68hjS6c3wXc2/
	qu+b9A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-954738da39bso217680685a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985068; x=1798589868; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=algtZHId0CnascF2cU7YtSoEWlZ4eo0dQf6uM6xJCIiSeltfmEXoLrxklHuQCGzI45
         dO3eTw/WoSzAyZMYEMwcSUgX5WgoJMfkCbLKPEVB5IUVHEz505LMdtqAqoe7lxwbCz8B
         j9UtvRs+aNePNedjqqQtCTroTZqdk5mNoSUKWmAobVO4Cjk3i26cpkLoxTjQ4gIr+D1u
         Bxe9BoiOk2dE9LttjIMD/Mst2yXFDMlkBnYjCxJec5cDKQfJsGcIxLBKQDcKudXuRu/i
         hNfJby0E7BB+/bC7+ysNMjyJDtBjVNIQgHpUjq5ZVGmbT7+kH5n4KpopFfa+jwOkli3q
         wIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985068; x=1798589868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=e1FZYSZSNXtZf22QhHGbj7s45A/RnN1p9qkfs72yvb4jYU7S39zzaOtLdFkf6rgR2J
         6zduzAM5tmuomSonMxNNFSHvEErIkCXZdYLy9AJ+xqrsa38+xhrlE0P2nnzgxTQWKRla
         fDSl8cYVcdQqUhk6JrNAq5k88GR4cmgPjrnLxULabz+ERa7UizMb9Ps//Ei1tM6OySeH
         RefFUORXVOpNd24cyS0IoZ8Pacs1lKT2yrCggVBBcgfW6cxzCc/HxlYHda0S+SlLe71q
         0HQ9fMu6wmBl4A4bl48S/We2hi0EtPAUXXljsND+ro7Rv7afql62Z5BhvtrlPr/dXkLc
         mpBg==
X-Forwarded-Encrypted: i=1; AL+hErG+y/C90/2W/BmsKFhwZvr85Gk4V2qBgEAGpSRB9qA1mJ9OQC46e3+Lvd8jB36SuxIDiAt1WNjzYuhwqsb+up8J@lists.infradead.org
X-Gm-Message-State: AB4q+uEy4WLeiXv5W8c+ZPsx/9UxN+mCLq4T1o++9HfT2a+0azPKZN9T
	+6QzXb4dFtoGXjrs8YIBLynxEuFz7n6lB7fuAaGwwrCles0aJIEjw8R61F0Ho35dXg7vf6bUS/T
	ly/7nxuksZDXqOZciQRieD8P//4E1FChFWQIA5HH+QJl2uQtAfbeoyzYlzzpE8OvFlMJ+kK4ell
	3Nfg==
X-Gm-Gg: AZFdTZf5/so2xJOAq+ZkCYM+RWYpULlOSsngoGK+bjR1S4NO8pIIvlAK8Bf4ijZiI42
	iYjiQwPk1EH4N7aTckteWKSiNq2HkhsIpcbuapZ5elBrrxxsPqtq/6bUdMIunmz7AB39KTA6VRi
	jLVSNHj0O+7ok5R2RSwHds5z7ztubdFnNkRED54eatv+Kp1CxyR7fhhXAn3Nji/jWqt38L6Dppp
	MgEil4X/GdTv1pN3iueIyNIf/w1Ey6wK068COzqqhyqcxcbxa1q1EP274zNRj6LEoczYrZsNTJQ
	it76hmwNYLPd5s4biohehSTqYJwXwMj2qv/OKHgGYXrGgbRftBoBmE6yzAyqqctvhjEDpsnAtKG
	bvAxnFskxDUFhCra/oBwtMLh3gNJWwqI0JMDpyCigF/Ho2H+cT34WG+emU4+qnejXH7JeWw27I9
	6uZKKf6NhOznTZ7HfLmcJM6gIgDKK50BH+ow4duHUN+EHXoABO3UjxthiCyLcVEfH4apGr9uFP
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682829085a.51.1797985067952;
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682824885a.51.1797985067431;
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:01 +0200
Subject: [PATCH v3 07/19] iommu/qcom: detach the context banks when a
 device is released
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-7-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1346;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IX4tz/L5KF1QTOcRtQlTAZiNL28OdCn+rq3X7FhvTBw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MEPwI7HsstBJ9hOUMp9G6U+euv4kv0Aa+yMtK/3Tm
 cuO6i3pZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE9sdwMKyOU2e5wh1WN0+u
 Ip35QnimQLWeN1vVDOVVSsyv42MffXXh6Ipe9k3YRNL+5uVDMwyeKbRoMOlGfuX/EHnav0pS1cV
 nYdpHpSe1iqHbnyVlCn33DF27YM0Sp50zJ06vN+N8y3Gtj83D8qSVbldmoLvDsunWSky1Gw6yec
 g3cZ/USmT0OnXj4Q7ja08/ffx23dnNYMr+b9qRrU4dwuXTZJ5KHax/2qXE94J/x3ElrXJpkb/yz
 +U2s4n5LNjcfX6SyyWXJ2qFQaFcl0xCmGcv+5VQevLGVqtmXeNYmxrnJg2xf07qXJ2vfzz//G56
 68vQjjdfPj5feHaRtM7bjcv+Fmqs/mTPVd382r76Y0ofAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: XGaRRMs05YD46RSZAXIn-dy9T_TDOth3
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b132c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=b63D7KaSshglDgVTj1IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: XGaRRMs05YD46RSZAXIn-dy9T_TDOth3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/OyEn9dDX/xl
 s5B5bROcaumOGzGPf4oC20uX0tdpyw3Y2dSEaPeatJZmfinWwtinQRrDC+lUsShNNZpehzeorER
 z85heTCVKIcndAhsnmJRwEZCU71MuvY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8lJBrayLyGmh
 qInSxLd4zmyMnSuBtft7jbWFkyKqz+P3Us9g0IzP+JNASbUJG879UkeRd1lFdLtnRX76m9SHhQg
 DSUjvQcW6IJx0DSfRp0XhXg3ysPcOs2Vs+6yu4+84MMxjsie/M+9g1H1g+WP2dk8hbGjjTPd0ut
 O81lOwVFYw7wqT1doYs+8Dq2rdu6nAYLyHrWpMeUQ6Eth7Ld4tSQNHGZIJtoXfgcLpMOA1uB1Vm
 OREIH1fGvG5HuOLDDzefui0l5h8BN4uaEAAnEVRJyf4tPLVbCGFcZU1SAAm0azUlEENUp2HVbeY
 A43P/eQW//upg+zv2zor9S2H+6x8UdGow8lnxbKlr21qwhzPHhvuKRQRmRRriTKC4wKNNwtTrMW
 kcMtsqIg7/XDyYrWhnJRY30ZJDbYXOEFaWjGXjeSCqfkbZ4RP6DlBjkLDQG44OmpdwFmC8epQSM
 dGSHSqGuBf6/PVZcqcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161749_737925_2B47CF1F 
X-CRM114-Status: GOOD (  15.14  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver provides neither ->release_domain nor ->release_device, so
nothing detaches the domain of a client device when the device is
released: its context banks stay enabled, translating through page
tables the core frees together with the domain, and ctx->domain is left
pointing at the freed domain for the fault handler to report faults to.

Use the identity domain as the release domain, so that the core attaches
it before releasing the device, disabling the context banks and clearing
their domain pointers.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 26a8a94c64b0..841d09838c97 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -640,6 +640,7 @@ static int qcom_iommu_of_xlate(struct device *dev,
 
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
+	.release_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,

-- 
2.47.3


