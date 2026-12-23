Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F25606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XnbDFYIf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZx8QhAe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Frqgtb24
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=; b=XnbDFYIfyKKUya
	vjKjJqldvazBtufWdi81kyaN8uDa4lF+d9sy1JTLRz3mFTcV7KJA8jfJGda/BnzobBsh0Y5rqvhG4
	QNv5137h1on7VY8vJXpGkqGx/3s8R8Blfb0PmpS+yZ2mVIFNMGoEgN8NwkPiuHOkMo0BKnInKf1lP
	GQWRViHR20Xq+2I2PgpqEiP97W3MohZGn2i6+A2lJutY1+0d9fnLebG4WWIppjblQhfPSYhl7E7hv
	f1lOq9V02hNfbXu3vbtyB63ZMfehw50UERRvlw2f/y0LvrKOYoCur2LLY7UvYNg9bS2iRum70MWXC
	3UJq1drbCf7jlKnRzXnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA49-0000000BprJ-3GSi;
	Wed, 23 Dec 2026 00:18:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3j-0000000BpWa-19Tl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:31 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa8KX3513184
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=; b=TZx8QhAeZW6AOK6D
	U0V/f2ffOvDq0kWRovxk6lRpnynBQHuMneW8RdlEygrGfdbdFLjTQOrhn2PkZeie
	FeGxkVT2DN0XzNSaU9o4LyrazDFVm5VgZZmv7uJq7W3PzZ31QKO3JvYS1P8ZV3cf
	EsptDMhuPcdekdTRmGqqiGMLV5qJFnrco8cpiHhIWgvHx6c7epSojHYcrph4udS/
	t2WZfofvPKvSFK621phycqdiP9X8zvQ1U6K4COzVx0obq1ejxLUI+CLHNwr4MLrP
	5sizjuw4RdCYvYMny++VLeQ5fibDXeVg7Gwnu19x1EWhmGJtqFyEfIIN1Xp/5Nyj
	VjXIFw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30af2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so79078685a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985102; x=1798589902; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=;
        b=Frqgtb249W9hLiN+l1gm+lAiWcRwc1Y5zwUmLQXH8kEKtPDykKaswnzU0WDjh6MHly
         DVUG8EGJHRHoeD7n5oq9rAby0AWc9R4UpO04aHyxjiHQ46IbciIl9X7kH2MSKJX7piak
         rBhk7y4aPVugLkKszfQiHHVhJzIE6D5VkrTJYplKxlB5LpAbGGM6FPKgvY2B+phjV1iG
         32ZjwYPWVSkup6G3+ZNCV3xDoJxkECRK0YcA+dxchhv+x1zuc9IZMdC5hYEYx7ubR1gX
         kG+y3XIAX1NLtj7qEXVw3K0ghhFfjj7W2z6dbdrmfpxp7TiKJjBz0iwLV9iFQU7xVRYf
         4/Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985102; x=1798589902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=;
        b=LC9ttJ/U1Q8bmEpBzx9qXbuVEp7jMlH11OGDPvN4Z1fhFLazVhOWOFV72u++21lS/g
         FfPwgSzrS6bOzBt7CSe1CDOuBEB4HOSH0YiV8XZE8FGaOzbMeq6jtKgFaSMxYLIIby9g
         UgVRjFOGC5q5DSx/7i21SdCUgJphcBNmjTtF4gOM7lytg+vi6R3FJV0q9TeW2AUZiPVm
         WC23U/zB4xb62c5MmojRQYO9hhZVhLJnH2aLoL9JIZCn5cqUfObyivo79Xm9Xjj5yvL1
         ACBFH+/eLRXONNxAy9J0D1ckVzC6t/f9XYqcBoVZHnnF/jMLLM9C9oYfNziTm1O7AjER
         c7zQ==
X-Forwarded-Encrypted: i=1; AL+hErE31SFNYE3kvDh7EL3qEjM2S42jbfYktLUtmpz0WZeJhfNyYkx45h7otO1+sANXMgHW+5zbEcQeb4JdyK/TA2Ud@lists.infradead.org
X-Gm-Message-State: AB4q+uGWvz7EkJCdcnz6v5aaKFBQbK0094/90HvdTjI3Jteb8R+CF+n4
	WnTa8U/2E4P+L+rXAcbEPlGI2Nv0V2DLGM5JgMbCJBLaM7lYAVj0JRDn4Vy9aCTdrCs+E0iaan2
	YIy6SRvAp0vGR6dr7d1Rd4xdC593m1pmWr0PSOMCdNEbyTbIIPbTgYcEFbQOhmEgqoGgDVJdSBA
	ntxA==
X-Gm-Gg: AZFdTZfTrb6vfsUutXgN55fsxcZGplKmdp1tTUVLu9rT+Q0qluMKfZHyQrZNQgGc2os
	4Vz+cDhFPdxRZ58GC0Swj/jdJUGjTN19DaPVazVCshOYqUQww0GQTPMdkn6QXeZ2EDsmEoVK2UD
	lapMKD+wJ7yh+l32tLufSM8F8OZXXLr8NPqm8qrnPWBkBX8ZQJC29Cm88lgZE2tSMUp1oA2/Zfx
	IXQBd3kFi7IXjPwvzFlhe6j6tXwCQAW6+A/xGEoWynaDydZRES0IAvhZx8SW2gxmi5/6KgE5oix
	42HnNfHrUlLO3720A5HUaPtCqn3U7qqzk+7mabXI043dB0Kq7e3nK2j+k9WELdPij9Tnu6qBSkf
	EsmpO8Ie51lFDCr877dmHmpARvffqwV0T0UFQVpumvKt+RUlS3XoDMJm+2mwnh2+gJT7RQMbEr9
	4XTYkT0m4IKxtKO+huoNCoqiyr/I1j1F8mnncEw8netGHwyI0clkdnjp8xRmBZ49BZ7mV+qu25
X-Received: by 2002:a05:620a:3189:b0:94c:a8dc:78b9 with SMTP id af79cd13be357-9562c8c45c9mr740561785a.74.1797985101574;
        Tue, 22 Dec 2026 16:18:21 -0800 (PST)
X-Received: by 2002:a05:620a:3189:b0:94c:a8dc:78b9 with SMTP id af79cd13be357-9562c8c45c9mr740555885a.74.1797985100959;
        Tue, 22 Dec 2026 16:18:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:11 +0200
Subject: [PATCH v3 17/19] iommu/arm-smmu: add support for the MSM8974 GPU
 SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-17-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8669;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2AloHSYA5Vuz/HgeSTAjW+aDuriFVITZI5eh/d8KP+U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMGYD0rIFzLGpfqve2Nc4blv+jjxXiSjWhlR
 llUXg0aYEqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBgAKCRCLPIo+Aiko
 1ajYB/4yjxtlFaXOveU5tG53iVAoIjykedv7ckQKUXIWWrxGNX3XQCeBUv49X81h2vnv9+1Z6I6
 eXpRvnSzJ83jFC2X0LcYMY6s0RxZYZWRR+lUsAXPsbMj7Cxzo/j6kpt43BSxZ/53T9Cf3fy5/Qn
 QI9MBuHn+83Mk8F72OwIClzkAPE8zqpbNgZQutnRjUo2jIHR0xiEy508HaX+txS/+1FO42XkRCG
 tBSOAd3g6QOsaPmq75rT9QocnYBHYT3z76Y/W+Si2E9L/0I4R0m4jELvgH0duvc6NWk32kH4pA/
 xMo2O7P969n0mVsrw5SFKJ/NMyG8oDu/OHj7E7SsJB9zKmMq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: c9iyB7EP73-vZScCIrIzP_eEmHpQAtoU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/nozteI8KL8Y
 IERodjjGqT7pk0Ti9pst+GQ4l9TzplRI43B3nGR5IgKcmvtn6mAHg1WxOCEr4KfWI7p7V5ZnJMU
 O/0v9IqqTE6sJKER90igI75m4h3ZckA=
X-Proofpoint-GUID: c9iyB7EP73-vZScCIrIzP_eEmHpQAtoU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3rpUB7h7lNWT
 din3RNGc7502qUcTFqzycvNUGGOxeJ14PE3day5q9Qh8kpO9T5F4Ha3C6mq/rVNIMuIVacpBk7d
 e6v/GjfJCQ4e288aFi09ITzL+eZE9oS7t4AXc859FcIebR5pRsogsnT0rA/eF/aRulNY1KYlXzS
 z2pTCydgw43bc/7OlhjYzJLvUpALG0aaCg+by0XHmLcD8B+NLWhKlrkKP3Z/346hVhVzsYx2l5X
 FX8m2ujrnRbmAVOhaiiQDBYaHYC1+s7y2TT6nMzJ8eKV0OO3FTUiaZQAQwSxuJEdBfGVtxEUugp
 z1DAr2wZW8FuEKcQzT6V2IlRQm4ipEw3NJgx2RsK1yUD8/KqwEjVSciBSHWm7aH/pZyrArhEsRQ
 LGEAJW2Tc7JGPDLCaZCbHuBIc7ZPzqDugVVdQsnUKhkU46+Z+08qCyzH5sQ0UTs9X8R0WxJhGff
 xna4IudC05LUCnYdAWg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b134e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Z6Qu8fas-1I9twiYDD0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161823_391364_E3C3E1FA 
X-CRM114-Status: GOOD (  32.68  )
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
which only used LPAE on the newer APQ8084 IP. Hide the LPAE format from
the core, so that a kernel without short-descriptor page tables fails
to attach rather than silently faulting on every access, and select
them for 32-bit ARM builds.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig                     |   1 +
 drivers/iommu/arm/arm-smmu/Makefile           |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c    |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c | 147 ++++++++++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h         |   3 +
 5 files changed, 156 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 97d230fcabf8..a6d91fc33ccc 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -54,6 +54,7 @@ config ARM_SMMU_QCOM
 	def_tristate y
 	depends on ARCH_QCOM
 	select QCOM_SCM
+	select IOMMU_IO_PGTABLE_ARMV7S if ARM
 	help
 	  When running on a Qualcomm platform that has the custom variant
 	  of the ARM SMMU, this needs to be built into the SMMU driver.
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
index 000000000000..02c2babf0dec
--- /dev/null
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
@@ -0,0 +1,147 @@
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
+static int qsmmu_v1_cfg_probe(struct arm_smmu_device *smmu)
+{
+	/* The walker cannot use LPAE tables, see qsmmu_v1_write_sctlr() */
+	smmu->features &= ~ARM_SMMU_FEAT_FMT_AARCH32_L;
+
+	return 0;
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
+	.cfg_probe = qsmmu_v1_cfg_probe,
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


