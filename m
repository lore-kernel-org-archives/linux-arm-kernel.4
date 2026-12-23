Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D759E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GIImAwUM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMGq9cQ9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLy5eUCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=; b=GIImAwUMiofH/W
	zrWDVLvSFSAJq1/A9FkPnH9BkMJUaJVYSicaYRtGhHkr6CYzp/zpHLC4+vfuuuJTN9IKCEfZgganG
	7csbllupKrPZwkgRT17+hbocizw9pxplne5SOIvrH6WpEzM7f9X1MBGPJeV69Zcj43RrWzH010avb
	TjZldv3ErV2o2/SvP76oBXTaoz4vQxSnAWfZhb+26C6D69WurDRNRl8IKOrifjMVOQtluv/nlg3kG
	6JrSg0jcjCT8hf8/bWwuSntifp64zHis1EHbO4Rr882btSP9r1A6+1dEsFhywSckLQiIr7LcdzzJc
	Adge/j4HogexHuah9jRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA46-0000000Bpni-1eFf;
	Wed, 23 Dec 2026 00:18:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3M-0000000Bp86-3570
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:18:08 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaCjh367538
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:18:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=; b=BMGq9cQ9ZehKb9Jm
	ttlA0dHre3jnFH/sl1OPZ1ITFLvw946p6RvlsJrOjDQh0dowHd03OslaDMG7TdcI
	ce6XsT6IvCt/0Lx+a/yOIIIK2I7918jypi7oG+8PUG7s9HfzHTZZFQYTNYK8YXT6
	TWkVnsEE5CC/unzA7sU+7FupK4KjXbUViN3j1piCNd80x+h00SXS3amCy7uU032j
	AlN/8tgqMR6LmKM8sERznGERmf7bEjJHnLS2uRWfIte5BZJK7H0CoPqGBAtK+pKq
	rgBsen3dSKKsNT5sPfTC5IfcJd3EguYUAzX/Ayad1yyIxhwkdpc5eZziFhVQPG1c
	VEE0Mw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8k05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75f10so249293185a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985079; x=1798589879; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
        b=OLy5eUCFDqm1fou13cA6wbixxlnDF/v7XOc7vF8lR+IuOh/MZgTY21bjYcewZDLIJ5
         KyG16zpVI5RrOyAOQfOayTFhKLUV2tiAJUmKH1WilSYtj+pcsGMfPsyYL5eP8cnsHbBo
         zxXeYb0cafhZ/FJEEQhKJ2P6sDol6z9Qz1AFo/knOZJdUMkkeSjP3KuuKCn7wIbAdjZI
         d6nFYKcMpMKekeZJ+vqSpS/ObpVJKBoa7gDZkomVm573lEEmpPED3KeBMU3zRemF2/EZ
         qSD3g7Rl7P5UxzaN0sq46qbAUXBYk1m8DwDDM8s5g/nEewr2JsuGgFolIWTVuAfQzrEX
         WL7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985079; x=1798589879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
        b=asI90a47c3abPbw7wVriGilDl40bcpO20ezXncv+ect+SaFG1Mp4rzEsfcObarGN30
         OJEuvXnlsk36KmL+aka/JmGFd5nKhRJLf5tdx5C9nrw9lhVxOhE1Ekg1EnapsX1EC55D
         ThETnt5oMZIWMfW527pph9JHyoEIu/xpbmEtgNqkTXkr93JLf26bizQUGu1H+V7D5V9D
         l6fgkB/DkgBknbaTQrucvYlOlIzq+HOkrqf+HsR1jIzxmO+8gRSdZbO3x1I9i95iCtxe
         mgSbGNza+SWR1w7qsGikFPTOFhWMevm3CHPWYOLU3ddTU+52i7m0Ox8SyEuZXfMFGtSr
         76Gg==
X-Forwarded-Encrypted: i=1; AL+hErHzSatW4HcofnRYPoE4Ny2JjPaI+ZpLdKZSvGgb86hKV/oLKzQYaKxrn/anR1ZJaeHGw6O4eTpLEEEUwCZvtnfF@lists.infradead.org
X-Gm-Message-State: AB4q+uGo74uwkv3MogHtugX5nmJJR6ciTFB20xZKyGXrZ5dleB30wXOD
	2BA7B7znw8Al4i8HvrfaxN6xbTl+7inbveVJtqTOItL/5oOKY1bYYPpclrURkM4cu/uLmKFR8WW
	UVYBMCYpsJMwi5zihywMu/c9Ssn225CqQXnOwWgL33ptD96X108NUl3Mi/5231sRvAGZZ2jqShx
	Gc1w==
X-Gm-Gg: AZFdTZfljry9ojQW+HC2uXcHSsccAIBcOG80hq6ck5UDuMYSXICt/1/jdkgn1fd7YFZ
	EQICl0GSg3Zyot1umE9kCudr3AxrRF804K1xC4ipGqcpLsXb3Is15T8yXw1JU6vbEYmdnIq3W4T
	akE1AI9f/zgVOyicsjhWRukFRDFpcIEXVhyU/JNE5uiwT5UlTdPXCBHrU3T2jFvS3x/hwX6Tre8
	L0WZMMoNkKU6erZRYYrAqcNKYr2rOL3Rzh7wElWEVITbccPViz0PTZ7y7WjMiX/3VCutFWeGNab
	98x6yu73JljRYPJpCYqyCT0v49Iu0mUxDnu+vV+9PNQvQ/ND95ne04BU73h0SD0m+QjiG5r7tL7
	ujuhn+d/7/ZrV/TBlmU7y/ojnBMfEannA8lE+oueR6w104YB0fnE8vnRR9PAe77X2R4oK5TRfBF
	Onm6AzYOAsx8OGK1TS+oiCND/2kMXT+G2IL8m5Zs8il2Fn/i9hto2W9FGuC845jKK3iXT3H9ps
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr752178385a.40.1797985079068;
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr752174085a.40.1797985078578;
        Tue, 22 Dec 2026 16:17:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:04 +0200
Subject: [PATCH v3 10/19] iommu/qcom: allow disabling the access flag check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-10-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8s9ObB8navRKQ3ITAkQpro/5ARLLT29mhgxcWP1fe30=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCLvDDrGJ/TR8Tvj3zteq1qIeXvidI1Au2S
 ooUhwLoPAOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1by9B/4hhICSN3/DwjYUXJrvQ1Oc7ImVbwJPmPYi6oD4ZWyRA6UnWQyQ9wW76VW4T9Gz+EGXa2c
 Pc6fRBEHy5G1jUpx2gSpwl4QaObQl7UXFWw6c+3boHB7lUdDxfr7f3GkjEESZc7fsoBacDJbh7V
 lA1rxNnGV6y8cO4fYkXEGxYggqmuY5gS6OYs+le+3PKKy1anuzVvY7vt+HwhlR6Wgzcr25OU3aw
 MstWjCOK7yVHNGnypd3utnDhsz6ekOQ4PKiMv3Zo5u7ywyMJNNfE/WL+zVAsTYNgyz/lH/gHegA
 wbdGiDPr6HRr5dAc0pRjyUaRHVB/U5N/LXp0ZY/Wm5Xp1mJh
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: pB0zsMfVFbGrc-RarhYuM4AuRkZGV4Y7
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1337 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: pB0zsMfVFbGrc-RarhYuM4AuRkZGV4Y7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2Uf13dZ+kdcF
 LPEqVXHYoMI0i+yag8VKjdhnENWjGyfqX3VCbf3kM62tn4i0YOvBIYgYswojsNt6OzN9ffa5iCy
 ES+PaXxx4cMRI4PnQ7dLgfemQ2x8CMs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6S19LOufPPcD
 A2Q1bPJHKkT9qdhGbziUtb7Z6UbB+OUHAIrk4ovC/NRV8V3xMQESiq+JoEkD+X4mpHLKIn7J86+
 oKiQzUYHd5WWdRltbi9BgFBL2h1kx66SBAMQKefmvYjecHpZoBci472gdvPgZCAY0vwkO/lwkwW
 jjxkEnpvAh+PJFJFGRPyMV/XOyYZ349hbZBQvcDmM1Nxd+kOzq7LOfyveOatG3OlTqL312mlFgA
 s/Z4CIR12/pGtOB9owkHXgEL4gsewptPFS61luKujEr5vDU06q5cprsqkCEnO2eipYWUNndBnK5
 ltPxvKQY1GeB0DVeA3eEeLvzlTzzZrB34tCIzFegZ+O1a/gTBxipnLrniFigMsHPBDM4NAC0wJy
 uERkK4JadMAOu4TWMU3Z0/A4Jl+p3LEuwXhFyRsmGO5GUIeadGMvYPz2tw2HVwu6lOwNkiP96+8
 r7HE6PKgJZ1jn3ZsrFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161800_950560_35F7D598 
X-CRM114-Status: GOOD (  17.10  )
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
index 0e71b8693919..89a2c2b26f02 100644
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
@@ -369,6 +371,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3


