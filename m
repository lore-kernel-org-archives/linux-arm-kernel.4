Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70E0606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dmJOWG0B;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFngQ2YJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YHwU5Uy2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=; b=dmJOWG0Bn8U091
	zYIXOTs6xzZc/NKgIhvh6zYrJahmY8bphkSY6mjwdlYe32PTLuYOLpywZWzasC3nbkI/Uv98mm2VH
	9zAdWu5Ad40ZT5cZmdHFxDigwyNEOx6Qw1QtBcg5bNiW7ECHeahArMIZKCz6TfUjGFLw3bUf7SxEn
	Pl1Df2sbRksufXwj5/76DsnTIAO2c0nBjon/BXgZP6pS0xpVftXOZH3M0z7320jLNyi7y/M78+/0e
	M9Ibnwo4AUFcliOeifx83wVJ7dZaFU6Qecrd4Ssr6Z6P2coupYYMvFfNfrBz3VgZn+HxrGkPDtHrf
	QA8OQzkivJViBZ6Cm+5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxG-00000004jrR-1jFm;
	Sat, 19 Dec 2026 11:50:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswZ-00000004jVG-29cG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:44 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tltE3004122
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=; b=FFngQ2YJAe/ERE50
	OhThEXMzxcUlPUNLzprsuwST7XeYB4Ylq0MIQ0q1yL9sdHzvXdKPKbNREZCFDtrY
	3x3WHnZkEvKIXeKD+dkh1O6k3VCeRRJJy9UXlCMT5htJlhobSEL59cckohJL77D4
	/e8xhundTTjhW0zjgeCve8rAz8FdnVVKTVsQbS2LfNrNaG+PWUdYv5e+cWz3IcVc
	EXT6XDEh/RRIZWIHGVd7LRzctNaPpxZKZoWWPRktZ/E+JxZdRPG1RjcxqwtaFjeM
	gNAqKRROqDuJIsuj9NowvrgRyhGsoMk7J2LOh0k1BobiqjpXoSJ+Cxy4sw6Kp3YZ
	NTXcDg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so275932385a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680982; x=1798285782; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=;
        b=YHwU5Uy2eRLCL+NM9fcBdR601Z8lgKn0XuMT+KaJFULSk9U65mFLtqh87CnjJKRmMU
         FHoK8HQMBYc8ym8XGjMddCAnGa9nie9hIzoL9UX4lyMJkU4ypwDaz27zpg3cgwCoTKqt
         hSEbsDD8kZuAByBKNaHZZYkJu8RlIga9dla29vGhhKj6T2SlxQVvqR7EMfMIF3VPCoa6
         RxeYftw92r+tRtuubRUeYkMpPHHMcEz/fR2zS7VxKYjzpm5LY3QArtf/NVmM1or0W1Ep
         9aDbHJkPckra/5KcDBTtbLvihT5rKeXGxMaqu5ojyMMpyj3mrVF7pynU0FWhDDGsKpER
         aBuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680982; x=1798285782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQXhuF575kw5697uitEr+CsgQ4fPk0zD7/ZRQzAMswI=;
        b=daBclta4vwk4PXfYA13XccfLhhcAj8ryEdwwWftg+3v5WxKyl8t3ft/zn5YRmYRzW1
         jkvnuLNJyonSNXGF+gxQFu/W8DnKC3bkvV4liMlSEl0EZC/8CmWWT9BJOQAkzv+mXw4r
         u92+uNtK5OT/vg0/2rVGk9PDRkLYCwWzaSsJt1lWic9NxCnoyw2g+3vXJxtsgI/vdgoE
         UhjMAX4XcBjWnELYIavDwo/bPMIUJF4pn00G2oVk2pU2KclaShdGUPbwj4NWNZWCdPaq
         vk2ljoNeroFz2v9MTHw3Dqs4bLUM4beQt133ZX96oWUp6Jy145K+t+J29dNAzlfR8M/L
         bPoQ==
X-Forwarded-Encrypted: i=1; AL+hErHoBC2j/lUSgKTTDZkVVf7+vTjvDaDAKKuDPQov/RWIlP5m9j9Osgr/LY/1/bU/i+UYMrMMyQindG9nE2Vb4+Fm@lists.infradead.org
X-Gm-Message-State: AB4q+uFw+nzX03G7VV1GbhrIh89tMUlKqTEzTSTp3tXIlSsi2TbdFKLD
	Mv27k9YAAdxfMQscSTZFjH/3FHfB5tdLmmEN6tqmRnY6U5Gd9hSMkCAehaK3u1NFSB8NN7vr/zs
	I2mzAjSnMGT8tfgooWgQBepPwWkWWjtP0S6N4q9o9dW7GuGdgV/HroeloshYXDsgJf61FotZVIk
	YopQ==
X-Gm-Gg: AZFdTZduYs4Z3FDcmTwX0eSTgug15v+FigGE4WANda7GEQ3jimVc1eb18dYHvBn3yRj
	cQloGthtIArcXrBY3pocaDMyYJ/3326SeLDiGEi+BEX8C8Sx5UjBEWfIRMfSEigdQSsTJjTdZv/
	AmzYyRwPZDmRrwaY5GxLR+/ez4B4TnPRVQQG9ewY89rSa+mmAQm882wCd88GcasuxvMgFgvbfZX
	FGK9iDWnYXe1mSHNfptWfC+n4uJgCZyBQT92CKdSpugi50IzhnWgNzaOHjilE+OtIem3p7GZUm5
	mPz4kxY+HI7hTNKwgIJZyrBzOhR2WMakjdUJJExjzXwOmbIcGBttX690ZqYlayvZJeHLCtQH2H3
	8BQtXPaIVBE/SNFXAkNhDumvmrAvPnh0vyZeGlozvg0ia1S5gtUsktnIQioUahds8ler/NpCDB5
	wS3pg5F9X02R8ki3FTdqLQJuQ2E9CNnq8hP5dyw8Qc7L+Y4LCtLAwC3G7aweCqjfEgw9nEyH8O
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr538752785a.33.1797680981763;
        Sat, 19 Dec 2026 03:49:41 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr538750785a.33.1797680981368;
        Sat, 19 Dec 2026 03:49:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:02 +0200
Subject: [PATCH v2 15/18] iommu/qcom: add the MSM8974 instances
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-15-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/annKnJFgDEXOlScb410h0NsUbMqmDbWhVRYDZtc8G8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8uXjuNcJx5As9bDUUHdHB0YpTbvgd/mN9KY
 ElKvX3gUXSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLgAKCRCLPIo+Aiko
 1Q35B/sEIHPRxJX8iFr3ofmvjFCT5gFdTqSP9qK64bdHVflJElRd4hQF7bBNB0zob5dHBLDPbuQ
 42Rmupk0qBc3aPFVUNnuqkibfccQ4VA1Uk9GP8Me30HEnHCq7IB3lgZEOdGWoz/EHyEdIjG1Woh
 00/kgROnenOYoNCbBtrMSNNZjbB1/HE7CWQpEXIpqwljZplO9rZ7ipovPnNsVHuI6VRSxqFlhJ7
 qBU9rq+Mxx39YLLfLN17lObqre8OAaq56xXoFoIK0IHUyBm1qw9aljlJpI07B21BZQbl0a+L6wj
 vgWJTpr7tLzH4IwWtvr5cCKtcjt90zkxn5JNIzrA9FWN+eYI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX3LwogndwQNnv
 pjL7hs66LHQqPC784VOBugd01rmfP3XeJXQ9RNXOSYQpQ1RXdf0uazahyNRa6YvS48bpVEAINHq
 ZhAUVhJCi4nU4e+zpBP0U4ZHQruuKHk=
X-Proofpoint-GUID: zJfQL0VpSCcHXYy9mu8eblNNfC4Bdr-1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxvFCtEMSusOJ
 ycx5+gd7uUPlg9JffA5ah5z7xSkcQymNrUr2J5KBfwdjccF7pP/H336pJiBDKEbX45aB8DrataF
 JvkMXy7yMYjp/ZgYFdPGidR0t+qJiLIzjWMCVY+5D2wQCrwNqfjw3ApcngZ2bPXfjPaiUckZowD
 Tgz1YO3uHudg6JXgKZWbP0zVnCjf5EY1Tr1DfYiyCQS3iGo84NWZLkxRHfYwZ5JJ+IYEIcfOXUn
 26TTSAAjSV7/5ngBH/gNlXMZoDcQXDootVh8HPDTTUYUz6dLWfS76wrp6PurQRKCvjSY9TBpGDf
 i7iP9Qz8Pau5gs6yUeY8aIqdCKVzlP20u5yBFV8fBLJTa5toXkvDM0Kb/jNcWxHvBr+pH72paox
 vYykhqfMcV2R/ParGuTt1+ODxMMwuRuWq5FtKpUz/5DifTG5RTtoQ6uzOsY/AeHvEGqnNhRDkVF
 ShiEa1LJXKjdKzp2e0A==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f56 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GQMCkeVGtYzpGRvxMagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: zJfQL0VpSCcHXYy9mu8eblNNfC4Bdr-1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034943_627208_54C36173 
X-CRM114-Status: GOOD (  15.85  )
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

All the infrastructure for driving the MSM8974 IOMMUs is in place, but
no instance uses it yet, so the display and video codec blocks still
cannot be put behind their IOMMUs.

Add the per-instance configurations for the display and Venus IOMMUs.
The camera (VFE) and JPEG instances are left out until their users can
be tested. MDP and Venus are TZ-secured (SCM secure IDs 1 and 0), so
only their context banks are programmed, like on MSM8916. Both use the
short-descriptor pagetable format with the AFE quirk, terminate faulting
transactions rather than stalling them and halt the micro-MMU while
their context banks are programmed, as downstream does on MSM8974 v2.

Verified on the APQ8074 dragonboard: MDP5 scanout works through the MDP
IOMMU.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 640e8d4e3952..811704f728d7 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -1127,9 +1127,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops = {
 				pm_runtime_force_resume)
 };
 
+static const struct qcom_iommu_bfb_reg msm8974_mdp_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00006800 },
+	{ 0x15c, 0x00006221 },
+	{ 0x20c, 0x00016231 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000034 },
+	{ 0x414, 0x00000074 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_mdp_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_mdp_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_mdp_bfb),
+};
+
+static const struct qcom_iommu_bfb_reg msm8974_venus_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0xffffffff },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000008 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00013205 },
+	{ 0x15c, 0x00004000 },
+	{ 0x20c, 0x00014020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000094 },
+	{ 0x414, 0x00000114 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+	{ 0x024, 0x00000000 },
+	{ 0x028, 0x00000000 },
+	{ 0x02c, 0x00000000 },
+	{ 0x030, 0x00000000 },
+	{ 0x034, 0x00000000 },
+	{ 0x038, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_venus_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_venus_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_venus_bfb),
+};
+
 static const struct of_device_id qcom_iommu_of_match[] = {
 	{ .compatible = "qcom,msm-iommu-v1" },
 	{ .compatible = "qcom,msm-iommu-v2" },
+	{ .compatible = "qcom,msm8974-mdp-iommu", .data = &msm8974_mdp_cfg },
+	{ .compatible = "qcom,msm8974-venus-iommu", .data = &msm8974_venus_cfg },
 	{ /* sentinel */ }
 };
 

-- 
2.47.3


