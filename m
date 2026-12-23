Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1EA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoX4oGnE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggrQVX5H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=; b=RoX4oGnEmL+Otg
	cPmZqmuruNjeLqTLziAi/68p6GbSPtB4eMBo+b4jrQ+Z6KCfMyUVRP6w1xQR1sf5mqpkPsxiD9qDm
	uE56ifLy+rgFBDzZ9FgqHqzTLUwfVZdKCFocx2kil3w5fZQGU6Fmjn0XufR6tGatAlZRm0YCp+qqb
	CmS9aWblOamVQMomDdIGFn5ZoCK68L6of3CitiiGZJbt9TFHF3y9vWzWGOGrGimjNARn7jKCF7Ahf
	arpp7P2naxV8C3KmFlzhefQANPBA9LDJgWBK2mDHc7N2RadrRn/9DJVV+NqXAYKuB3nQ7KP9eKlEt
	X7spk44ky24/R25EQgfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA48-0000000Bpq6-0o8k;
	Wed, 23 Dec 2026 00:18:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3h-0000000BpUj-1ta3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:26 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZpmC1548835
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=; b=Tap51SH9aHgP/U7D
	f2If3oN8sTSAsNVOdgEoC2jYsK61o1qdcsuQtVbSVY3IC8xRZX3HzBT34eHxaAeP
	vz675u9OmEq/Y+jQYeh8q9WSJ3sWD9OL88ZUxJjfDKuY/FJyJ/Yvli61JJHLgtzP
	6uzoKJJBi01VAZMYg3Dz48x4hPsQ9u7D4z8sJdjaRzpaPdMlYQGKzrYA6NRsNiBI
	cLclrykK7yYSCZldoI5a6rjETqTcE4e/C6jb/qJUgUQTb61XIYnv928julYiiJpE
	/CORmCtoXHQ0L4oJHJb3eyPrG/SzjOKi6CqBc6t76taP5okXHSHZhmaet7oHoeie
	iy//EA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dtgju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75f10so249333285a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985099; x=1798589899; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=ggrQVX5HVowpHP9mdTtVGS/dxYbGziQpNDLlvUuxvWpOe6Nmqyq/12pCt4S+l6fsEN
         xDiu9XcIF9k3XMWlbqoIrGcdvDEECd4SinyTOMhEv5DRq5+spgGpg5GjCxQ+lJmOUJLn
         F9aeB7huWwXovl+TVDqIp/oAKlD8+Y0diRJkhp8/XnY+3IRZCxJG9ZG6ybtpLKF5UOm9
         cpUfmc+byfolpFcUXlecIH42uJqKHyqaZlK5EkMR2bH1+0UPF7+mMOiiOtX3dwwudvrD
         qiXa5dVGWBTJM7mcumzLBjT3/6Z+l+sC1q2obq0qmY+oMLS1SlQtu3goz/410bb+8ZPs
         pFLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985099; x=1798589899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=GRUML+pQeLYrlB5gNvBYcth218YwnudaRSbQ7MiN8U4BwTUzGlFkh9U5QjevmKJ6TK
         Om0RF+rfb/hFXPjIz2W/SXEgus8QJ5/KEdX4TFhTfbNWiWbjQZMLWdatxWSHe0FyaYbY
         h5P8GoVN6xYeVqWIzXdINHK5W2avVTvQlrjXTV4FwXAWQS0MH7vKBgDeaJtiZ7BMxT5e
         0ZfKaafrQyTrOAafFfXTv+kBJ3EAXrIt0UlhUVY9aLvQIX8NBKFRJpcbQ7UEQLcenrve
         PsZR6IQuTWlN7HqDWhVZWkbmS+vI3HKSIVtMG8UaeLxOPRZq5AJQBFHzjAsinUGjq0Hj
         60ZQ==
X-Forwarded-Encrypted: i=1; AL+hErH9eujh+miXISXxpD8u0N8Q/8QDk4xKRuje6P6Ctqxq1+CCiR1mVv+7sDDNVpeRU5xKWek/7fiXXwk+Z9QtjRFL@lists.infradead.org
X-Gm-Message-State: AB4q+uGH2psgzKAHaU6qKshaeTwePLzVhaCGvcTNVx8x6kHz25N51tTf
	QuXSb+n2maZVjttnOUtMeyEnD9C2L6iikP+P6KH82IGG3gsfUp1jbwqkmPMBoclxudqj6bNq6dk
	BKQKmPNs2O394VVPHEvV3KCOJgCaMuzQrGmQ5ERHacbXbEVoBxWKb2vcxOkenKytnp9AJtC5p2a
	B/hg==
X-Gm-Gg: AZFdTZcgMw3Qv68aK8yctYGaUTL+wAXN9jxTbEAJNd5wnCR5xX1GukKw1TFhOTKfx72
	+OA5CNjKl9XVW/br/Trqujsi0qr7W970pBl6zNjWnx3SRZkT6S0nPkcb+tON+2LUMkI/WrJd2UI
	L+HG0HaKbbkg3aBiarwKOsbsCd5k6LII6UD/0YWQc+f1NshSduays9PUhslCebSXpHvf2WZpEAL
	RDA3dyyhgYBIvyWG4SI/calxGlvJH3eKYxzplMhwP20szW7m3B9PLKhfXRSHIT+qqyxqI7+C63F
	u+LTJB0zD3jX0yVWpdiZh04Ft+krTOhPY5rtBLJy8AHZy0jAyRkO/yCpqA90QfGBS12kVkeB7l0
	NeGY/VZth5+noouDj/IjxZklw8GJk+Qm5jGI+mRDtzlunovTwAR5c7W4S2BtQB8qDnTS5c1rqr+
	dgu9GRVtepgtrg6KZkRnfqlztqFsl4Qpdqp0dXte6uoJ4t46woAwx+qlAoq3ybHuqU9yDJVNx+
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703079085a.56.1797985098865;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703072885a.56.1797985098168;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:10 +0200
Subject: [PATCH v3 16/19] iommu/qcom: add the MSM8974 instances
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-16-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f6wRsAgOaokmuTKIPMnCA6Fr9g+CWLNemn4barWC+CI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFznB0OieTK6DWEE2ZgrtBY/DLaJXkkxfql
 8YzZ+RY/CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1XQzB/9hjP04+SJPoLzHBkFHZW02jCIip1rppjEpk9FXX2R+E4XBnOSD61/8jR8z+Jj5cMtU4/F
 1o21wfAw1kiLRXt8ec1J0wG7UuJA6ESLrkU31KWnohcGrnO3oEoLegS9S5PJc62QzJOP/fu4rz6
 1EnchkkvK6VeEwLfmS0eRTqqHsUuoJ0DH5bFtmbG9aEndKTU5hTXlZDohmYHoN/hA2Cnu3UQhlJ
 LoeMfXt51LrGXCy+EXLv05bptdSutsCuUndOIeaC6R1Ib3wnRoexobVEK1nkSfFfbHA5eMJJ5oD
 wtfUkMYcsK/q5x1FXUnFFgRSmyyqx6n3ZMPuQ+7DZ7bgTi8/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: T4JvIrokV4OVyzenf9njJA-YiDp6UQ54
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2b134c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GQMCkeVGtYzpGRvxMagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: T4JvIrokV4OVyzenf9njJA-YiDp6UQ54
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8cDVPFPvOn1I
 OC1fDIOb3kmfxY4iaadt4p+VcXORTc6UJMxeJ+Bu1+nSy39hbOulgGWaWnoHceM1011CzbEl8vP
 DRUoo1CyLk2n0h/f8BfmJLaXVOrU2is=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxcruh1O7C43u
 GsPqZUeBNmCnLNeOMuHcKGaG45+T0oMhjeF9+rLkOo9jOhOXM+WA8xlzfLRW3Rb2zn7pdVp8y5o
 ptHenupuhrMv7ouMbyd7c4LzMGrAUdMN5phZiGoQS13kxzT5ASWGtQt6NUXZrSVY5vfblHuY2mn
 9vAd8siAOF+AzA13hAvLIOvtzDgY9jxNLyNW+CuzS9UcFeCLSc58yCtNioI2L43PXDj+M6Q1dNV
 T7SIKHCXTtWSNMyIqTDxLT9IPYZlSfOqBMVsavJFs+5svIKnVVGoGnKFfqeDPggW5L7VwIKkKSe
 nHTwA0WkT93ggo1tnZeCRQlM433I39ue2qSSWOmL9i08koKmw+CBkcSJZsGBq8EjxpwaAZxJ0Bb
 L9yVRNsAJ+YEsXhsdW5ledYO+Yra8zKmrzpxrQXVYto5BZt3RMt0IMROpEOB5a/R06AxRsVoQMm
 i1QQJK/nASLDgBsPn4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161821_523456_F728BBB7 
X-CRM114-Status: GOOD (  16.25  )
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
index 09742d3e3afc..c724262d769d 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -1175,9 +1175,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops = {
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


