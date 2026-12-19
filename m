Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5881606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ks8HAXkN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MUWTz3ps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FS9BKwuO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=; b=ks8HAXkNHS5glD
	MUx3JawLdt0PRtfda+GEdJDnqFzVTwRYP4PxEa8GaD9g56g6dI8HR6vFXIgmAM3Hexzv29VEsmd/7
	+2QNvi5JI+qjVyy5ziAlecAW6Pg6klCXqcBR6Uvx1xLyobyyCnzNP04xDuyMx09pDx/Wfh9Qvfw0r
	248icthQoFep3UE3FrHV8jAkjZJYRstLOdNG7rVahgJq8Lq/fUahY5rZcfqpk7ThZH6LWGRMStTXj
	B2o4uM4MmcizIy1PrPmHelgk7MQU+PnHdd9tat+1EjCqiIO2bYXQDfyxBYBVl08HBzh23j609YVoh
	EGwiEDxDhpT2evseJ27Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxC-00000004jnT-3sjO;
	Sat, 19 Dec 2026 11:50:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswI-00000004jEp-3DZ8
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:28 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uKgH774455
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=; b=MUWTz3psaFWEyGov
	VTGrmYOAUBHbRbPcI5t+tNTAxdnd/SuMbc8Vp1/s5Rs5KRK/UtokhthlXxWtDyns
	XV16T4e9/dTt7QW5DiuAG7g/rF9pvwn0Hi7a5PoRkZ6mXvbyc7t/Izc9xORDpuG1
	3TGCunl876M9liY2MG13TbgYmYqiYU6dZHKb/CNPVzeITRnI59BPABeKJGH0pM1p
	nA0wVNWee55+J/JKtGZgJ+8mJVj/xxmL8xzx5EO1QqTvCLSVZUcNZdGcqUcwqLXf
	TB/U3teRiYT8j/bpeC1O//fInNnhFbOz39UpluMSfuvRnrYhx/mX592ea4cW8GjU
	wJnvWw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6sh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9523d235933so21120785a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680965; x=1798285765; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
        b=FS9BKwuOvlkapL517tGhkuXhgE0Oxb9Wb+FwXac0VPRI6MKDu0C6b3fqv3pta/S+wB
         NuXoZZ4Bc5WfD3nybZhMh6DTTKUBNAjjIsjqvMUpCIj+JHOq9fbSmfT25PF7K6GToowi
         Y0hH3B4BJ9osvMZcqzCCeMbQ7I410T1GpT7mPTlopvj+6/GzsUXq69CTP7XLKma6FPxh
         EiXAFaiwNHcXwJiskQQeQy+cBaVqxsnCpXWBjtx+w3SP5yhrGF9EGr1iXVz/WoO58xJI
         wKUd5THZik+qd5dNKMOvRugz50yaNUALse7htubpyQMtirVZ9q8v0dUq/SCvUN8lFCJp
         foew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680965; x=1798285765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
        b=2QbzxYq9b/hROa5w9k26OzewBAWDAgENpWCGwE3UoLUmchPaJ948Sk6avxdlubMh8X
         yraOwA/1iFvWFvtq/kb3zWUUMgGbp9er2v1kI2RPg45BI2YSMsAtB5rzcLyN8GSa+Vkt
         QgvX+PcgEQwZCztwpEgRWZICJ960ijlf1O6BcuGdx/lFXNaVz0QeSAknw/TIqKrqUbZ3
         /G0VPg2DtcE6SxmwnylgBtpf4eAzLI0DIVSZoohPE55V+7I0wFg0C6wOap4CNzNWuWky
         c31nZU1G2jZYfE+3let41YXsFpr8OEjIztBRBxOglmb+8kh3hhzS0zVnQKAF9w1RShBW
         An6Q==
X-Forwarded-Encrypted: i=1; AL+hErHxQA9f09nu0xovgMAGARzPY+Kp24LF785wmn5yygOCM2tiW+WOujlYVIGT3w/CQAh1JyP/1dNzg33/vMqfBN6j@lists.infradead.org
X-Gm-Message-State: AB4q+uHtdiycDNMs5o4nR9uSGHVcOexdpn3uMQlRA3ZjN6hOoEtbNxH7
	QSD9D4hxLQsZCPxnRO+9KfbNcvh354W2K7COehcK/sLnyghZskb6qHIvK9/hnXs7Bnj+llbrazS
	d+u3Bs1Uvx5f5mfK67GbE0aI6IH3TCdHVexQPeLm9opEPJngaIuwiDn3bnc/aPFq0T1w61fji3x
	EduA==
X-Gm-Gg: AZFdTZdbvq2fYnOVia7dWYoBsLxKm/KhAHGvjX2rKkPxJVwn0dEbUU07J9wflOf6awp
	0wV27kKh6RsN9C6+JZk5i5igTcTJMdiGXkjNTEHUO1bh/aRFekofM8CVQEv7QSvrs+qApr2/zfB
	GkSG0qA8hBrukcYBWWue0LrEX7JGf2UqFIUP3CZmr1khBDTmurBYMQJPQHKVwuMT8ZtbwN6tzOQ
	FAVmxFhl3YA8Qke1c8EkxX2K/RKerdywR7V4/nFjFYnnDnTO9JR6h6o2JryP8ycoaC+IrvgLeAM
	VZhN0X2yRCDHwbJl2CiQb6y5TBtq/md3bnrWLiphli2n/R/s93Tt7ZPqpM/6WfRovfJY6ZAtxzv
	um5iPNs34Qa48BG11vs5hQZR+A1V6f0WiI1MgIrb+xdr+wB24SlE5xv9igGkXDIEdmu91DmDvWm
	K0AyGBo+/dO4HIn0HCcJvO8ETCg85QLDIIZxHfmlhbv2Zo3QA8IydTDNO6cIA6oJ2EPoWlNjg3
X-Received: by 2002:a05:620a:458d:b0:949:7893:397d with SMTP id af79cd13be357-951dc6338c0mr270724485a.23.1797680965138;
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:949:7893:397d with SMTP id af79cd13be357-951dc6338c0mr270719485a.23.1797680964608;
        Sat, 19 Dec 2026 03:49:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:55 +0200
Subject: [PATCH v2 08/18] iommu/qcom: support the short-descriptor
 pagetable format
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-8-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6081;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mYnXd8Rp4I4iqu3ZExAX+DzVE5FUSdaV4hp0e2OaYQM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qIbs6P1nNKZlgdAx8CeAwuJkmvO+FVz3lg
 qiAyirg2IWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1ZbNB/9ziqQh/RMaP7w9NjagnU3FoZEkDINq3O9Dripm5oFp5hBq64eUSTa7lBR8sAw3dmRHLIS
 lEQS0Uh7kgSolPx0kdeDRVkW3HP/JjbmDvpgWh0yz2/8mT4lpiMpo+UwRWAFdBXMggkS1HwN3nV
 AUm0wPRnICy8HPhJ2x5aCixFm0WnzUerxhpAj6HFpC0BOSmdjXbc68mH6W5Oj1JEDpoKWB9GPKS
 AaD5auaVr4VAIvxilS7LWSTBVstvOBVJ0+ILERl0NusiEoPc8GolzyPWasXxsABJVpVQYbrmrcl
 49wDQ4nXDFhCoalO4938uOXOZ2N6pgTR6D9xBrzm9qd5fqOu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: nlj2AAFt6YL9lThkRdw8QCy1G_b0E_jf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+jNIGSBZPjPE
 SXl8TrWaQItOkc1tDkfTYnNCp/u8Vvku4lSqYDThFNK3hkHOwsLL1dv6Rnj+CsKDqCeAY7niYGU
 8yGByacPzR+KHpNOfqKHAWECSXtOd2/JrlbuFf34riBpguK3ENOHbJmu55UiJJZ/n19CvuurWU0
 e6eM9ho9GtZUAduVuNFEwxbepe8uyVcSrS0eEWhzSc7t5PhA1O3o/RpNDKdStTaa831TSFUD4ht
 a+r/Eh6sSNzMxPQS3uj69Dfq9YF1MfJqG3cyMp16wnz/gWYWV9nDHv7WzsFRTbId556n5XNSWKq
 KGUGcoAGl04sPbfdCqB/tgs/MLrqCHKojLSJ+0KFp3wFry7maoxyggGxArVk9ezwiTpP546F2rQ
 j0nu2z9Bd2fZTvN4nHZXpcFXYZFEngubJyj3OxHsAwmIgHhjDLy6UZ26oi0QfNsmXXQv7oMONdR
 kRZBaYAxZmZXGFmxd4Q==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f46 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EFuMvbKUvVKM3XI4v2oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: nlj2AAFt6YL9lThkRdw8QCy1G_b0E_jf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8l/4HOWbki2N
 1eZa0gtly2Mri5fgO7Pdyo5H9tbaGkRH3tchpSccTDts7V6XlXxGzdaNOzPOxUVGe1jm0vHSWzJ
 3OmQ/+0PnX2rlAAMlZBNCZkCSDyvuOA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034927_301498_1B98366E 
X-CRM114-Status: GOOD (  23.68  )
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
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through
the of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the
TTBR0 ASID field, reuse the MAIR register offsets for PRRR/NMRR and
restrict the output address size to 32 bits. No instance sets a
configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 49 ++++++++++++++++++++++++++-------
 2 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 9a7bebe16f39..97d230fcabf8 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -141,6 +141,7 @@ config QCOM_IOMMU
 	select QCOM_SCM
 	select IOMMU_API
 	select IOMMU_IO_PGTABLE_LPAE
+	select IOMMU_IO_PGTABLE_ARMV7S
 	select ARM_DMA_USE_IOMMU
 	help
 	  Support for IOMMU on certain Qualcomm SoCs.
diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2baca66ffc20..799a2c712d9d 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -44,10 +44,16 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+/* Per-instance configuration, absent on msm8916-style instances */
+struct qcom_iommu_cfg {
+	enum io_pgtable_fmt		 fmt;
+};
+
 struct qcom_iommu_dev {
 	/* IOMMU core code handle */
 	struct iommu_device	 iommu;
 	struct device		*dev;
+	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
@@ -55,6 +61,11 @@ struct qcom_iommu_dev {
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
+static enum io_pgtable_fmt qcom_iommu_pgtbl_fmt(struct qcom_iommu_dev *qcom_iommu)
+{
+	return qcom_iommu->cfg ? qcom_iommu->cfg->fmt : ARM_32_LPAE_S1;
+}
+
 struct qcom_iommu_ctx {
 	struct device		*dev;
 	void __iomem		*base;
@@ -66,6 +77,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -245,8 +257,11 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
 	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
 
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	/* TCR; the v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S)
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+	else
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
 	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
 
 	/* MAIRs (stage-1 only) */
@@ -265,6 +280,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -272,10 +288,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	if (qcom_domain->iommu)
 		goto out_unlock;
 
+	fmt = qcom_iommu_pgtbl_fmt(qcom_iommu);
+
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
 		.ias		= 32,
-		.oas		= 40,
+		.oas		= fmt == ARM_V7S ? 32 : 40,
 		.tlb		= &qcom_flush_ops,
 		.iommu_dev	= qcom_iommu->dev,
 	};
@@ -283,7 +301,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -311,12 +329,22 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
-		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
-		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
-		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
-		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		if (fmt == ARM_V7S) {
+			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
+			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
+			ctx->tcr[1] = 0;
+			/* PRRR/NMRR share the MAIR0/MAIR1 offsets */
+			ctx->mair[0] = pgtbl_cfg.arm_v7s_cfg.prrr;
+			ctx->mair[1] = pgtbl_cfg.arm_v7s_cfg.nmrr;
+			ctx->contextidr = ctx->asid;
+		} else {
+			ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+				     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+			ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+			ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+			ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+			ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		}
 
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
@@ -851,6 +879,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3


