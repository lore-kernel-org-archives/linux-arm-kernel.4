Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3962606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LwfsaCAJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o0Rz6ls5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSDyqzVw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=; b=LwfsaCAJHijs5I
	yM07Z3Unj1rBuRxwrC/2T1au4CD3sMeOReO2g09umVY4echSXuzPaxDcXMGxYh/2rWVWjIQjszRk6
	38LOXBKdOh2ti+4yypcK+3976zKYPE2TdCZ9FOlbtmAvz7+/KYJ6ruejQiDbH1kleI/6x4gSvYRv4
	iHNUd5RKqg3m91bxoBiG1oaVqG+DtIS2+FaTxscXyv7Rv7U5Bn9IFg+KEjJ4ZtYqt03x/yS9TlrP7
	oJvx6m5FJJEQiGiJkImJIAwDh1K+uylyQkEHpQjrd7Z1uH5CsxdKOEvox9vt0piuSywE6WBSJoUL0
	APLNVZJ0afCK8PreCM0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxH-00000004jsQ-0IDT;
	Sat, 19 Dec 2026 11:50:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswc-00000004jWz-2r5p
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:48 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uBjN772527
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=; b=o0Rz6ls5yoLBp+uv
	Wi7yGy3Nr2Ht0leS21qpjZcWZv1fbrSZ+MZvXpOc8xWHjOUex5CozUvzcRK9du6o
	BZET38B0bqqXfqHRc/t7XMXqxOUh9NK2LCxH0yj2NQ10kAu6ywjL0ly2op4sDfUV
	6tQtZ5OIKXPNYLgp0qZSJlNjyqtTdnzQjcHxV/pTUAsLZ/6sYWqAUEkt0GrCY7Hv
	X7hTCsqwch4n44NsUZiP9DKVwtwDRVRJlddbiWDJdMD9oIexYwNbloMk/1q1UyxC
	X3CqmVNUAWN3PglUFUFXZ7vTvWoJn9kNUQz5+0cLQ7JIoyeU38O/e7unmmGtmPEP
	D2Onng==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so571259085a.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680985; x=1798285785; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=;
        b=DSDyqzVwRMsdVm/uqGClG50mhMbl3qzrPj8ywWMBYZ5r7K6ljDgnJiYCdWTrgl2LgH
         Y2eb0xXr3H0SmIbBX6VVsp+FROR21JjPjQnPDGIXaehQpvlKu+MYwxrZ+VQNA/Tea4ky
         Nfp1z9k9czX6645LwqwHjBBsjR8jaUL+kir3JmfrG90nSFrPEmaqbX+wIV/0VB4iIANr
         IvrNPfMVp1v93VYR73l5dxclfB/ADkg90yIer6mmyjnUFmaQsNCZ1ToaFccmwKykwf6u
         6zBXoB+XGmZnZUyh4SSwdDWVfWQtjulpbnz+0EtwyYQ4E6htvCsy99mE5huuBTHaGYaW
         Vq4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680985; x=1798285785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHH+wwhLktvCWtDglrjzV3SQeiT/txUrZmScQAm90R0=;
        b=YJU/ak7SR1OtFC4B9d7LNDLVciTqR9aKbFRkpNYmFMxniXvQ1QIjiMKNErEjPoW+j5
         diHyH6flIHHt0Qc24kf0oSXnC9cUA6kVjFFbrX0imWhzaGJjjGLzFxVCv8ozUHz/L+un
         JJgRwQMjP4LggqfIbYSSe0oLrrRgEIoWVWm56UHzqGBDbV0FuuLIKaF3XlplYCmM+Y0W
         2mA2CpzGovA6+cu8RzNxXr/DfKknd1BhMZbsOUnI1H0ZAa5d8E1TD4pJiycqfIdGfQ7J
         AzxPT9lJvVmr7C7b4gKgjHXp3Rzlx/qIr7WjujEbXtPWUjpLEGW+QDytAOm2kbNs0Vtt
         MJ2A==
X-Forwarded-Encrypted: i=1; AL+hErGeuowOp8kX+r29uh/kr4soSzcGNjXgqxr/v34TqlE3BOOSxpeeMzB9EL4pwu8Tf3RZMXrekGNk8NVHbvJksvF9@lists.infradead.org
X-Gm-Message-State: AB4q+uHYLAEQhn3Otz3NakyU2d6ewSOPQ3AcgoCg91hDuh9osWlW9TdP
	KWjCFluVpggHM+Se/h7ZVB5rJHYMRtkaIZg8cxve1VnCEmi3y/N84ZndOT2bE/EZ51Un0VTlNhA
	sbTHr9Zo1vYTYMU+ushaGgf51A5VrfeLEXgrCHpOTqtx54uzay2b/Pba2c8O54F3ThS42YlaX+c
	S5Rw==
X-Gm-Gg: AZFdTZfHq1zeb8mLgWYbznGfH1s39O99sdCqTTfQEleCAdtYfpknzMuNtGzMoCMxqwr
	xeu3H/GsuB60p9oU0ivJ0h5A1rtPFpskVoSByQck5qdu5msyai1x4+BQo9MA5xt3t5geGHwwzDg
	1FDiupLwZLCulrHYByUb2wUfTNGdYxxAuCRn/3Hij9+E+OykpWlLfquNqfL7h+aypmdb4Txg0kb
	Z05uw3DYrarlf9rHFRYmjHcdAjfowH3188O99DIUkkWKYEZYEusfxsBUMZc+21V6Goav9Ez0cbZ
	SciqTCaQCNlvdm/8/J+6f3H7c3zeMGRoojzL7kVXyn+XzpE8dGgfgQ1IN0S+0JNL4uQF+OzjnWP
	XIkmuizEqmpSzLuWNbPGw+6c/XW1bzjEiWiuufhLdVdKjZK/cQrEtKurqCjfhFOXvY1xb+y5UjJ
	Nu3j70jfY3oV39mC0R2TjcA8hU7aNey51ne+0ZRfyrtL1RD4vJlJgL661GXfHPQmMe1AtPl2N6
X-Received: by 2002:a05:620a:6301:10b0:939:6de9:4cff with SMTP id af79cd13be357-951dd3c8431mr174467085a.45.1797680985211;
        Sat, 19 Dec 2026 03:49:45 -0800 (PST)
X-Received: by 2002:a05:620a:6301:10b0:939:6de9:4cff with SMTP id af79cd13be357-951dd3c8431mr174463885a.45.1797680984755;
        Sat, 19 Dec 2026 03:49:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:03 +0200
Subject: [PATCH v2 16/18] iommu/arm-smmu: add support for the MSM8974 GPU
 SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-16-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7710;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZaYaC2Efp+PQaB2xscKJeb2OZSWyZFzdWQUX0Vwjf5E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8vH5Roq//xqOUplcLwc0Bophxy7wdniCvn6
 2haii1ul+OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLwAKCRCLPIo+Aiko
 1brcCACCzfLILpxP/iCab43ERnW6PW468mzu3IaIPpWNcQEmLX6jAWXzFjexg9FeyMF/FApv7+S
 HuceK6wK4H70BhyeePplvLujJCmbVsdUXLEeczxpPtuYqCSRiEybDP2uik68ky0YpGZe0z2GQ2j
 MND/i8sAN+1NpUVaP1aJB4dYF7JVr1pW9pVKN2N1KCwURYz//g/0waRe9YIXJ8lDuyDtjq2oIxR
 +YERbibfzNOqlnSkk8ymLp6cB8J12yfLtG3smqFehK+qipt6AkK9BSyX6La6Jok8W8TYwgGljbj
 2qzUVIa3SsbP8iEtmJoXahXU5+a63NHqFkrlLs390mmMTJOQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 6fa21hR1a44w1uOfftfcsedENbTxMrq5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXyhZTl4DxdEOC
 cvcFAHu/nVWa+xSn5ThicAROPSkHk7nQuCpWzrMD0UqIuulyCmFCcd4OAvuJo57ob/++9pvDHz1
 nWGXdGiUKh/kXTVRQRUKnte8FMTxG05V0XSygvBBFqCkYET5nmG6HlKvD/Fde6xwWVRbI+tB9Cn
 H08QBbA5O2n4YXfA7CLbsARvq/s78fyL59bT0xodjAnaMZ5Vn+Zh7ZjpGMarBPeoQ25WHKfUT9x
 3moEo00I7KXHEiLDKVP+pXGFaOG/IJRFXs5jo+FTL1VtWMBNTC/zzdwaVT4C6Rgh+8XImqceUF9
 NrMhjGnQC8QCpw1h0pigH9Z73fXAD2NQhzuMLGXQJsLjQmYtxEVIJ0sm2JweSejNDOkZoHx7CRQ
 3mxdE1tkUF8KS/WBOQh5T/Q0++HDKmdar9Xdz5lr8HULVy+QFMjgtW4sCRxUl43YXRyjDKy2OD3
 A9sqc4pScykzM8OUTxw==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f5a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=IHufOSAsIvXSf21eMb8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 6fa21hR1a44w1uOfftfcsedENbTxMrq5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzMqKLfRB7UnI
 SKgtYZHWfPjo52s5RYFY6/SrddXcs7WvLnuKq1SLavJZz5h7i2b5cKl5234bQE1Z1tbPdBNHfpn
 vIwlO2bmLebJ+nwRo+N59x7E5gQCMkY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034946_750783_B1354F2F 
X-CRM114-Status: GOOD (  30.42  )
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

The GPU on MSM8974 has never been usable upstream because its SMMU
cannot be driven: unlike the display and video IOMMUs, it is not
managed by TZ at all, so qcom_iommu has no secure configuration to
restore, and nothing sets up its stream mapping. It is an SMMU v1
whose global register space the OS owns, so arm-smmu can drive it,
given a few implementation quirks:

- ID1.NUMPAGENDXB reports 4 global pages, but the context banks start
  32K into the region. The SMMU architecture places them right after
  the global space, so the hardware has 8 global pages and only the ID
  value is wrong: correct it when ID1 is read.
- sACR and sCR2 need to be cleared and the implementation-defined
  prefetch (BFB) registers programmed on every reset, with the values
  from the downstream kernel.
- Context faults are only signalled on context interrupt index 1.
- The table walker raises access flag faults even with the AF set in
  the descriptors, so SCTLR.AFE has to stay clear. This also rules out
  the LPAE format, where the access flag is always checked.

The short-descriptor format is what arm-smmu picks on non-LPAE
kernels, the only ones Krait can run, matching the downstream kernel,
which only used LPAE on the newer APQ8084 IP.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/Makefile           |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c    |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c | 138 ++++++++++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h         |   3 +
 4 files changed, 146 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/Makefile b/drivers/iommu/arm/arm-smmu/Makefile
index 2a5a95e8e3f9..07c85d036ca1 100644
--- a/drivers/iommu/arm/arm-smmu/Makefile
+++ b/drivers/iommu/arm/arm-smmu/Makefile
@@ -2,5 +2,5 @@
 obj-$(CONFIG_QCOM_IOMMU) += qcom_iommu.o
 obj-$(CONFIG_ARM_SMMU) += arm_smmu.o
 arm_smmu-objs += arm-smmu.o arm-smmu-impl.o arm-smmu-nvidia.o
-arm_smmu-$(CONFIG_ARM_SMMU_QCOM) += arm-smmu-qcom.o
+arm_smmu-$(CONFIG_ARM_SMMU_QCOM) += arm-smmu-qcom.o arm-smmu-qcom-v1.o
 arm_smmu-$(CONFIG_ARM_SMMU_QCOM_DEBUG) += arm-smmu-qcom-debug.o
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c b/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
index 4565a58bb213..4cfc18d0c2a6 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
@@ -220,6 +220,10 @@ struct arm_smmu_device *arm_smmu_impl_init(struct arm_smmu_device *smmu)
 	    of_device_is_compatible(np, "nvidia,tegra186-smmu"))
 		return nvidia_smmu_impl_init(smmu);
 
+	if (IS_ENABLED(CONFIG_ARM_SMMU_QCOM) &&
+	    of_device_is_compatible(np, "qcom,msm8974-gpu-smmu"))
+		return qcom_smmu_v1_impl_init(smmu);
+
 	if (IS_ENABLED(CONFIG_ARM_SMMU_QCOM))
 		smmu = qcom_smmu_impl_init(smmu);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
new file mode 100644
index 000000000000..8ec2998e8f16
--- /dev/null
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/device.h>
+#include <linux/log2.h>
+#include <linux/of.h>
+#include <linux/sizes.h>
+
+#include "arm-smmu.h"
+
+#define QSMMU_V1_IMPL_DEF	0x2000
+#define QSMMU_V1_CB_OFFSET	SZ_32K
+#define QSMMU_V1_IRPTNDX	1
+
+struct qsmmu_v1_bfb {
+	u16 offset;
+	u32 value;
+};
+
+struct qsmmu_v1_data {
+	const struct qsmmu_v1_bfb *bfb;
+	unsigned int num_bfb;
+};
+
+struct qsmmu_v1_device {
+	struct arm_smmu_device smmu;
+	const struct qsmmu_v1_data *data;
+};
+
+static const struct qsmmu_v1_bfb msm8974_gpu_bfb[] = {
+	{ 0x04c, 0x00000003 },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00000000 },
+	{ 0x15c, 0x00000000 },
+	{ 0x20c, 0x00000020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000001 },
+	{ 0x414, 0x00000081 },
+	{ 0x008, 0x00000000 },
+};
+
+static const struct qsmmu_v1_data msm8974_gpu_data = {
+	.bfb = msm8974_gpu_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_gpu_bfb),
+};
+
+static const struct of_device_id qsmmu_v1_of_match[] = {
+	{ .compatible = "qcom,msm8974-gpu-smmu", .data = &msm8974_gpu_data },
+	{ }
+};
+
+static struct qsmmu_v1_device *to_qsmmu_v1(struct arm_smmu_device *smmu)
+{
+	return container_of(smmu, struct qsmmu_v1_device, smmu);
+}
+
+static u32 qsmmu_v1_read_reg(struct arm_smmu_device *smmu, int page,
+			     int offset)
+{
+	u32 val = readl_relaxed(arm_smmu_page(smmu, page) + offset);
+
+	/* ID1 claims a 16K global space, but the context banks start at 32K */
+	if (page == ARM_SMMU_GR0 && offset == ARM_SMMU_GR0_ID1)
+		val = u32_replace_bits(val, ilog2(QSMMU_V1_CB_OFFSET / SZ_4K) - 1,
+				       ARM_SMMU_ID1_NUMPAGENDXB);
+
+	return val;
+}
+
+static int qsmmu_v1_reset(struct arm_smmu_device *smmu)
+{
+	const struct qsmmu_v1_data *data = to_qsmmu_v1(smmu)->data;
+	unsigned int i;
+
+	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sACR, 0);
+	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sCR2, 0);
+
+	for (i = 0; i < data->num_bfb; i++)
+		arm_smmu_gr0_write(smmu, QSMMU_V1_IMPL_DEF + data->bfb[i].offset,
+				   data->bfb[i].value);
+
+	return 0;
+}
+
+static int qsmmu_v1_init_context(struct arm_smmu_domain *smmu_domain,
+				 struct io_pgtable_cfg *pgtbl_cfg,
+				 struct device *dev)
+{
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+
+	if (smmu->num_context_irqs <= QSMMU_V1_IRPTNDX)
+		return -EINVAL;
+
+	smmu_domain->cfg.irptndx = QSMMU_V1_IRPTNDX;
+
+	return 0;
+}
+
+static void qsmmu_v1_write_sctlr(struct arm_smmu_device *smmu, int idx,
+				 u32 reg)
+{
+	/* The walker faults on the access flag even when it is set */
+	arm_smmu_cb_write(smmu, idx, ARM_SMMU_CB_SCTLR,
+			  reg & ~ARM_SMMU_SCTLR_AFE);
+}
+
+static const struct arm_smmu_impl qsmmu_v1_impl = {
+	.read_reg = qsmmu_v1_read_reg,
+	.reset = qsmmu_v1_reset,
+	.init_context = qsmmu_v1_init_context,
+	.write_sctlr = qsmmu_v1_write_sctlr,
+};
+
+struct arm_smmu_device *qcom_smmu_v1_impl_init(struct arm_smmu_device *smmu)
+{
+	const struct of_device_id *match;
+	struct qsmmu_v1_device *qsmmu;
+
+	match = of_match_node(qsmmu_v1_of_match, smmu->dev->of_node);
+	if (!match)
+		return ERR_PTR(-ENODEV);
+
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
+	if (!qsmmu)
+		return ERR_PTR(-ENOMEM);
+
+	qsmmu->smmu.impl = &qsmmu_v1_impl;
+	qsmmu->data = match->data;
+
+	return &qsmmu->smmu;
+}
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..fb97594acb37 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -38,6 +38,8 @@
 #define ARM_SMMU_sCR0_GFRE		BIT(1)
 #define ARM_SMMU_sCR0_CLIENTPD		BIT(0)
 
+#define ARM_SMMU_GR0_sCR2		0x8
+
 /* Auxiliary Configuration register */
 #define ARM_SMMU_GR0_sACR		0x10
 
@@ -542,6 +544,7 @@ static inline void arm_smmu_writeq(struct arm_smmu_device *smmu, int page,
 struct arm_smmu_device *arm_smmu_impl_init(struct arm_smmu_device *smmu);
 struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu);
 struct arm_smmu_device *qcom_smmu_impl_init(struct arm_smmu_device *smmu);
+struct arm_smmu_device *qcom_smmu_v1_impl_init(struct arm_smmu_device *smmu);
 
 int __init arm_smmu_impl_module_init(void);
 void __exit arm_smmu_impl_module_exit(void);

-- 
2.47.3


