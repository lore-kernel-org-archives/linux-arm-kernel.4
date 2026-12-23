Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E06A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPa9RiQF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F4d+XDJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=; b=yPa9RiQFKE5ocr
	otawnpfzZELf9VWOhU6VYKqeeBWvNMGnTvMqELQMvsfT++iXHQqq+ypaYrkOao0O41gfzL9zrVidJ
	llm3QSMf2XF+YBKFETfdTusRNvJhgTXveabe3VnN/qYgMYebXTDEIlKDTAEXcD5EcgoAz8GrhdDB9
	+54PFEJlwBidRXRYhcR99gqAQ1R9X53aPU6S3pxxJuY6LCTPoMnCBpbTbcskOis99rDRaxmTVmy7O
	Hy5SkGPTKhzWNRq/lCrVnKdF7X9cx+8THbZFLT9GApnC77G9bLCMzai+gXqzvrs8+uXv9Vjc2UwNo
	u+T/Peo5FPx+crQbgNUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA46-0000000Bpnn-2HvA;
	Wed, 23 Dec 2026 00:18:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3P-0000000BpAt-3YKY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:09 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaJ88608086
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=; b=Rd0dchnn9VftpT+3
	uPlM1saz9VowLI67CR2G3D4Gz8SdPt1eeCmbpNimuLp9KPstn39VewtOpnc4AYgS
	1eoLay7anMWVD7cdxMf8JENZQChKzTKXPXzw3v6FQd+M+dI75yqDlo+jhYrm6VHy
	15Hq0LtUqWeJnGxW+WZ1dvm8rmI9DmNlEDpjX8tQ3zGKdgJDbfCinXU+edBFFTFT
	UkC42AXACEfMiYRaNuHABsUBcwKxjpZdXpihzbPX0xFoVbWmklBeuNjJqUYXnwQZ
	wWBe128g7KR0QwJ/l93MHHk6mYyxvEPjwfR8rboF5CcSjx2i4y+8oqXK1fXbPvAW
	gzgK5Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac98rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531f865af0so254673885a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985082; x=1798589882; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=F4d+XDJKVRRuBUZGwUspgtqOoYWbAbDJfbIRuP9MXtpEqqz+VEh9BB9MHhSxsgbuUa
         VNPbIAjf7Am1CrjtwIB05qwIZJx4swAiqnXNKa04x7DFmcu+P4bexJXWo9rB+X8s5Igj
         AxxhKbhP5n5CEL6e7gpvsagiLFAJg6FgERyuDUSv1+lqIWuQ4umJ+jdARObmLalazizU
         GkTXtugPG3DkFWtTgOGk5721JaDgwIQ1zpB1yn1l2Kv4wFEVs5TguQNxLXpmNRaMs5cD
         aKBnN9b9OZ3nWYsEfKjxGgv8+1Hhq25ulWQ+MoD4ofD78LYuKkjdTt8VhcAjRF0Ecszr
         Vm/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985082; x=1798589882;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=dDxUZJ9NQq6garwa6yvurVzpEgIsty9kVUg3/lUc43XTCwZ0ZDnFo+Sxowh6ycYopq
         yzVf/sICVa+gRwYawHaWYon5ZRTtvthSlwArvDlHJZGqMu+L/nCzc7FjptV3Y+++GCy5
         2CQZxM7KQn9vfWKgrPFctLFIgWd71DRrTgs1IY7eiMTgyeiwNip0Fm1lfjlfi866Q9Io
         c036P0O48WnRWT6Vuek1wAhD5D0hzojp7aRU8TIThV3rlVxhKrtZV/JvxDEZd9HuOO6S
         jutr1HifMiNwqHRoceDR6d4jOECgD1IJBqKkSDgx4EHiPPbCcJaX8qzFh/oBwiTPyvdq
         kSIw==
X-Forwarded-Encrypted: i=1; AL+hErEFHHBRhJamj1Igdvqw7qKxoJEXhi7w8tNWvn3FlxBGKfqM/5iR7W2gqC1br7EEeKxq9kZUrbpzGPBoT8V5/zbh@lists.infradead.org
X-Gm-Message-State: AB4q+uEG1gS+wCWf5aK/CoYNotF4KBO9XW8wvM6KSmsZkwibgiTlHgFy
	ZyHiLPjpO8yF1XsWSBZSvTVcyW0BG8Mj4f/s/iuxTsug6UngmJXvyxjDBKHP0EqvcQNEQb6fzKJ
	d0LTIe/Fkii6gmv8tQZByW3iIqRp64bAqxVuew4hWX2673Ij9IoDwObgi2AXqHRlWVJ1z0aKqEf
	EzcQ==
X-Gm-Gg: AZFdTZfsivRs6w8+HgL1uyqLwyXCgoscLfkaLdj5amsK5tpg/D3cF9WQ18K4iDAD8Tm
	odj7w8enWWxEhPLDiCUZ6XoldDYAebYtUfVOiCJLluDH6CxqsDZne7JtJUHDCOqP4alq4gvK6iL
	AMw+VwIZCVOq2filGJ/g6myD5Rb7NF4GYw6tmNACUmYwdxIEQJSiJE2bKOw/gLDz1Pt6NtMwtpT
	3LFGbQ+RVuh35Rkn2QqtR3HCDoV0qQbRrVyXOxhjHFOiOGokZb6BruVn20/9ijinNnE3E9U2h08
	gGaMsRasWy8B44xCO374uCkkKTmoVYWAbvSp94nn4YIihoLk15iUnTuRdacmiRS+ncqvZZoMGCO
	IEX7EjA3REEv++oTb6UbIToBGCeDkdl68cS/Et0eJAvKYtwqb2xGheyPjRsI9CWuO9ssRHD4Vdj
	yQJqKTK1RZsP/IZ6gjwixYHIlxjdw+8xBu5OU9x1XGZIycphpPvxD4vlTph8vRsMUSqNXeYWl/
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705379585a.45.1797985082162;
        Tue, 22 Dec 2026 16:18:02 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705375285a.45.1797985081684;
        Tue, 22 Dec 2026 16:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:05 +0200
Subject: [PATCH v3 11/19] iommu/qcom: handle the SMMU global register space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-11-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3927;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d3QKE0v46bpjXoRRWqIH7uRVHBdK0TT0Pm8AkUYCq7U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCTsRMSR6LOFn8dB4miweApPCDq9R02S5ci
 3jysxTzdAaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1d/oB/4isCn41gLXuEeJBmTOco8S7wyKqIqRSy+yVjYtbRtVjtb/mYwYFTGkbUAjqZ0xZ4S2wSy
 IyKjlSzLa5LmZCNSmg9E/MZZRNdmsOe2pKczaAsvJ6R1O/htFCNiBB6HLKtlw/iPumTqFzP7x/S
 t1rY78bXchg/mNp4Kfw2COVt0Rx54cpy/7zU6Mv/TRS025yfa49nLEp8guI3LBXfdwh4P4mrXlR
 TUuF9s1mvdbCl9pGVLUQM0oog2aqg3R5P+RL+TJun4WMeCL1OZwjazKpzMSuidDkLhXNhmL6NFs
 rBacv69bdRBGTpII44CNNk9eelPY5tZBR/UpBQeVSod/jE4v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hZCSG-c7OLCjb4U2m69t_6zZVoMS1F2C
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2b133b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=Ci0EviP5yyffGhYJtvMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXy9BO3i3cbAx7
 ikjXx2sqBzDe/+wa3GF7Biyzurv019EFUetL5P1nydeI5fTl6IJUDOEtFLePZwAzltmzMsWvU8d
 qWPr39abXC0VpTVmarhaTuO9xtXfnN6z227tMA11Le/4gP6IF2MFBjlSMyeox+jCztwIyo0JtPl
 eFTe3inJKJwTwifD0D1F9uWQg1fYzDGLrgq50eU3kSbq5ArE2uFPLjEvyyVyShNTTWT0Zz12FAP
 9sQpIwz7gbLEpnZ6A4485gCOwD5CPmz4+zBhQ8bcr8/x4SWAF2azqqkmOJgv28GwfdukwNAkA8c
 cPBySCYAYmz8dUM/c+Srzp3sqOJYd8xqNBcZXtO6O5j+qTy/xp8xL3Z+e/QJjRBx+lLCykMcF7H
 IPD9TOpdnpVrVGiHXj8FBYlExbapJbTYf/+SNxWvfmWLH8Nr2xrwpPBg1LiSFtl7B+hS++5Tz9n
 vz/qUJPs4zT/jnJTYnQ==
X-Proofpoint-ORIG-GUID: hZCSG-c7OLCjb4U2m69t_6zZVoMS1F2C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX9pIJGSl015vF
 ufRMnc856jrhVQCZ9VQIh4txcgRxIq9p/M8ydjx1W+Qg6RM2EWHhZLheLvY0zUyYmX3tiOJ8sNQ
 ri97cqMHKYJixjjvgZEfVhIuVyVocnU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161803_922343_FB0E301B 
X-CRM114-Status: GOOD (  24.89  )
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

On msm8974 the OS has to access the SMMU global register space: even
the TZ-managed instances expose OS-writable implementation-defined
registers in it. The driver only knows about the msm8916-style "SMMU
local" region in resource 0.

For instances with a per-instance configuration, treat resource 0 as
the global register space and require it. Never perform the
SMMU_INTR_SEL_NS write on such instances - offset 0x2000 from the global
base is the implementation-defined MICRO_MMU_CTRL halt request register
on this IP, not the interrupt select of the separate msm8916-style local
region.

Do not clear the FSR of the context banks at probe time on such
instances either: they sit in MMSS power domains which may well be off
at that point, and an access to an unpowered register block stalls the
bus. Skipping the clear is safe and preferable to powering the domain up
for it. Safe, because a context bank only raises its fault interrupt
with translation and fault interrupts enabled in SCTLR, which the
bootloaders leave disabled on these instances, and programming the
context bank at attach time clears the FSR before it enables either.
Preferable, because taking a runtime PM reference just for the clear
would be a power cycle with no lasting effect (the cleared state is lost
again when the domain collapses after the put), and the get/put pair is
actively harmful for the MDP instance: at IOMMU probe time the display
is still scanning out from bootloader-configured state with no kernel
driver holding the MDSS GDSC, so the final put would power the scanout
domain off mid-boot. The same treatment already exists for the
TZ-secured contexts, which skip the clear for banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 89a2c2b26f02..820051d6b6c7 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	/* protects powered against the shared fault IRQ */
 	spinlock_t		 pm_lock;
@@ -803,9 +804,11 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; their FSR is cleared when the context
+	 * bank is programmed.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -899,9 +902,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
-		qcom_iommu->local_base = devm_ioremap_resource(dev, res);
-		if (IS_ERR(qcom_iommu->local_base))
-			return PTR_ERR(qcom_iommu->local_base);
+		if (qcom_iommu->cfg) {
+			qcom_iommu->global_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->global_base))
+				return PTR_ERR(qcom_iommu->global_base);
+		} else {
+			qcom_iommu->local_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->local_base))
+				return PTR_ERR(qcom_iommu->local_base);
+		}
+	} else if (qcom_iommu->cfg) {
+		return dev_err_probe(dev, -EINVAL,
+				     "missing global register space\n");
 	}
 
 	clk = devm_clk_get(dev, "iface");

-- 
2.47.3


