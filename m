Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7946606A337
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BAf7rlD8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G/oTOnbl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=; b=BAf7rlD8SX/trW
	/DwVFfhkAF1FaM7aWD1e4qeVOgCM+WRJTvLSVTcFbtPHV0bC7l+JUypsjBBeRdYyj0ZY8301Ueh/9
	De+5yW8kERVZ+Nb3SnyTlFVjmOecLz+6c9A47aMrpHF0hr9pyuL0LY7YJOeQZ9itnrO5WwSPGPL9T
	dHvLh1EYv/h9z0kgLB3WDg16VVdb3apUZ6agDuZEud2dh+ej8jZk4DPNDW6GO85wf1sQJWS/lfX16
	wUPULp9q6lvaHjF2Tj5Yx4IKwVd6E1GRi3oXyXkB7ggQVB2MabRDlcitf8bArgGHoKWfW9apMGd/Z
	yaZWcL4Hr0XaVHLc9LHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxD-00000004joE-2pu5;
	Sat, 19 Dec 2026 11:50:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswK-00000004jHU-1ktS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:30 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tvKx2715881
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=; b=F9SUpRfxwsbQKdVd
	zANyrQMnWjzi312+3HMPIG27xIjZYcK36NTs/5cSB8LatcT+VeFi2RGI/GOPnTgc
	8Ao7uuZtrh266iDUgR3NhffW/hSde1HbV2j4G7y1iAyHJGvGwYTEGofSkD4+NMQb
	qlBz2FtXTioAD8clpFdnNdomaVu+4jrwKC9Ocl/363fUJxw8TYA8xjJGaqvon/y1
	WD2NAVdu3bWSqBAsOz0n8aBktP++QTUDrqFscstNqHNP7U7qE2Xy4ybQnIzSGc3m
	CJKHz+np9aXxRCObJ9ZZxHRISvQMWtUX3eyxMJiFScYEMsLuogGAutPrQG8Kuahv
	mg9wVA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpf8qp8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94d50bd21f9so615115785a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680967; x=1798285767; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=G/oTOnblce7OFU6Ibtr7KRlaM1ixRM6aypjFus/iPxDtJNe4Ir8wwSb0FT7mwCgIiD
         WzL4H5zuExXbmwGu0M1F1SGuuUyEbBK9V7tetKZpMPx9vbfrwU8Fu59FLTMlF/JrhV94
         r/7I7FGBXGG6PnNs4ww/sj8GEu3kQUtqBa/+AUL/1yHk3wmXENyaawZAHmvEHPvRdWXF
         LM0PMT32msQzEkqy5kigXg5EC54HrJdd0EOd5ZF5/2Zhkt12Q9tODVYOUInAeWrKxwLA
         /q51yukv4vQGzX27eKQEDgtfFTaPgO9d1yna8eKgRHoFr+alWYM3UhZKAvzhT2DP7rg2
         lJyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680967; x=1798285767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=DnG9pDyMxe/ikcwO8ywVKT2RGFNV6Jux2pGw6IrVi8mNHmrNcJCrNO1O5esvsCRw1+
         UxWoBNpLW9xRduPEWJqznZj71nXhIMpHGywRVEzbPJMZrhxgr2UEe4rj7lJJcuAYNud8
         R2J1vzwR74YXyofD/qRlE0tuZkKAa8S4gczwqtT1MUVaKaYgmb2N92Rprq0kkIgS74Il
         PDCyWNYNMmQlEiUypb8srHlQgDyXbj+xe2luy7A1qHGCGXWx+gcPNhUvKBa+FQh78Jgh
         6jlXZ3Gj4aEQdmo1cJJWT8682jEd190i7f+2S2TBmENy3i38r/3b8X4Ot1ZP1CNUqlNl
         Nr1g==
X-Forwarded-Encrypted: i=1; AL+hErF+jEINrGiA3TjNnhvZZtYzFJTtlUCH4r0Rov2Gz2aIQ2VOfTl6QqVQtcjKubquAC7BAsyEUlzppYr2+6rf4t8C@lists.infradead.org
X-Gm-Message-State: AB4q+uE0aYLmjwQeWtKJOIpOjc2r+LAWjhmdXsDcTVtAhHzRqil9qpLi
	rE9F4gwQ4TbicGBRgZk8k5zZGb2yJSEYeWGOYv/UCl/RwlB/Zo6VnDsbQLaJrOMrxC/3Ndt6Vs5
	ykpWg+vp55T1a77MpqsBwNPp1aNPGxfAssrJf129CuNXHLP4JZoReCt8AOtsSLUV5bVLpEwKnmL
	9bWw==
X-Gm-Gg: AZFdTZdw17mpuVvWJOPU/yueDRtUSCjSZavap48RdKP9X68K257+15eo7qegnCdHtVk
	wiuiENYLFXHIWHT0AyaPPXUexrb8xF3pgJbUypmLhKL2xN/pGYOU4R1tXGc9M0S6y0QYt/nkSXY
	975DVwZEfrLfN6VsndzDlUjOWdIQh8sXnA+ncyBeBjtIRjXysEXdeKIXxwHDCF5s8iNWQnQ8+yb
	ofVUZQv9ZPja3dhICdxhNceK+QhHpTj5fgCqJRyy/YelmaO+h/JNXYVnDehY8GALF3nj7Fb7Z0K
	EAEudzW63mdIk283rxACsBZUole7sqos2bwhbiuw5F1o33g/uJ/EDbA+cgk2j9hMTeaJt+Ic4cc
	jQzs5EQshJeqZpQsyO82upx7EYmVMqHjCcoe9VV2iwYhJjLICjFW4Ls/izV28zoOo2zm81Uo2qW
	NTtSNZOpxtpJEVcCv7CVkGYWo6CItHbte90K7ztHBGBkj5pAryLgIElPZJ1NhOqr+spS9ct2FX
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247146585a.3.1797680966792;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247143685a.3.1797680966408;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:56 +0200
Subject: [PATCH v2 09/18] iommu/qcom: allow disabling the access flag check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-9-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bHohydVGqKJ03ku8hHiI9hkF7Ylv2nqH6FPTpvcriTI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8rP7rX0ylpxUsyZTfduFqNW63ubxu7Vm4pG
 FcXdIKM6a2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKwAKCRCLPIo+Aiko
 1W9jB/9QIMFe/6JzkKFAlfQRNNyBIHIxApAMOMi91T57ch6rxyBxDq4dS7xrEDRbnmhgOivrEUj
 s1k3lNGimeoRRHmDiqzxfX9Hq29u2XLKSDUk53Va98m8IkCzznkQyjEGykVtAwIQAXkCrBaJVfu
 SwqjAs4U5J8Oo381jA6ao/4XO7b14Kf3VhQaDCtD6ckUO1SQ8/rgb9iC21lztkcBo0yXD6s+Bcc
 IFACLKcvMQBYV9hfqRx9zN3e+uV/dBRv6FGVe7MGKWoitmuhvD1amDNLXnNr8q2pfqFypPPnGo4
 cOcvWlu8phz3lAXGyOWIwuf2oravc2hUyKhOSUMmBpQkBQCl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: T24ycuwfYqgJYXxZFUNdB753GybvQLAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX733iuzV441rx
 vmChT0GKbh3jFb5SNnJ++abfIEqvceHsMlOn+xnEDuHMEmhtIL7Kpd61qlKcQXIppydVGzNvArP
 4ccfRJSL0qw7iByxQVyHTAA+ZMR/Dvs=
X-Proofpoint-GUID: T24ycuwfYqgJYXxZFUNdB753GybvQLAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX86JfstcnCZtV
 x6OuFx4JT3WORQa6J4wgijLmfxfHiGmBFe7GIJPronIBNgDtS/34eREmSUAa0USqebNPvcSz88F
 5IheKRAQDLfLqvgJM+IP+5oPKdfNhLapqkeY8SeSDgzEEDYHy3xiDzOV2DKJfCslC1x8vD/slky
 Y9nUaCxjt5u0CNo0LRKeHg8/3FCFquPbD5tdpAPwtx4iei9dYxjzAaiJ5vtPLWqTCQ63jCu4NUL
 ZYLJbzEZS1ti7B/KyF8Oea4uszy3T3aRFA9vlz0he8DoVHndg3q7HyfwIKV+j21ZeRlOakOmdKo
 Q9kOfPGp81KsO8Xzwvfw1KyHPJqw08JSBmUlTORwDOZS0MsBAmHDs8xbxcH4DJWeBjnJdTjD2xE
 muaeZQE5lTFiMm2B7bsYzoRkcufmuzpW1Xi6R/5vixRJM3K/tOPDWkOtRRCruE8SMuwsxokpCgi
 rnQ6ZlxbsWXQp0xCd2A==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b266f47 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034928_516907_59B19241 
X-CRM114-Status: GOOD (  17.22  )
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

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 799a2c712d9d..38a4f493d290 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -354,6 +356,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3


