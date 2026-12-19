Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36B4606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ixeE5UnQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJPodTQk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iULPkoZz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=; b=ixeE5UnQjw0G1W
	4A9YDOrrciQj9woGnPjWV9anvRWk7nUtO6xarU0wFQvgYlC+Qvk/7oyOwJ1/f/HEEYWkm0xUcVx7p
	7T/K2Bz7CC25DFDrd6jMwjjRShMDu6aAHMOPG88Be/Z4l5zxy3EYWr9YATUnpF6RV1elsLoTUhvNl
	EkjddiCihDGV4RSmAglmlkio0h1vAoaclOVmc8oATYlON7I3UA8Gi6DSOiZxtTqdpDwaxcpuvoXS8
	spNjU52IOdNuRZyCbq42ZUCTTPPvzdofBYA+6mdq4dyfod7kY6Uy4EAGY5tefucpMGUgct7KFydV/
	hnVS3Th0D4yUpYH51FgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswG-00000004jC6-2yXQ;
	Sat, 19 Dec 2026 11:49:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesw9-00000004j8S-2E1f
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:18 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u0Sj4061940
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=; b=WJPodTQkmJpuSffr
	tpU5cj5T4/D4UWQpUS/QLOwO+A/irSAr3iuaVJvZiHm5057n5uw5UF4ar+s+xTSV
	QnQZ3tIFRq11EpNE8ZzMoPv2k7/nOQS43yIDutT2IKFO1HhHcvjnwtNuQOdIH3K7
	8agEJrs3vRbJI17SABbar1VfLCnqf9NKy4YF2+OSi7m+OcA63HRzxW6HVbuH6CLn
	bCdZ2Rkcbb/c4ULod7XvHq+iUzE9cHTbPuN7+2LqiqXnE9/1WcqYSIFPXXQrUslj
	yuWGH5alIuz6kmfUu1e9XvhUjliLragjDMgp3WMDTbUq8yw4gefLkMNx86uZDy0D
	PxhGDg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9524f0b3854so64232885a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680956; x=1798285756; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=iULPkoZz5IOLA2MUFF5nONeWaE8YyVDXVhSAO2ets+Un2p+NrQKXqwR8SA8kPxecfI
         omYEPJzPDiew1+UQVfdJhO5aFj99PISPJs+4QLl8pqaZP7aJ8re5M98xgvghMXqpgcE8
         8T1KN9jWpOan98U2wD4fCz2i6NZc37K7qcuzzUQ2XTl+dI/E7wb7DvpQpsiVbxgtAp/0
         vTJyf/Hit79MDik3owuL6x/zPwfekbajMmY0QTwADPyP/cPDsQa7fHxzM0m9w6f/r8vt
         uzrAOoxAPbwvY2ijoUzCDaFZuI0ICmQrIsz0xJZ8vX7h7fkLyQGbEo5pAqDTLIPTDw7/
         G1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680956; x=1798285756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U93Tcsa8zRoHDysa/uHnVHKKu8duPyBTOU08VeXgsZc=;
        b=qhujiVe/LlJeSLX/SQ6a6+qClmoJ93a9gZ2glZhWKvZYEoYRsKcTv6PdIVQ41eAKwH
         c8Tyu7vnZek8GluZz5/1RtDVRmxhhGz9KL3ogtrL5d5WJEOeR9NgnbxQ/aX7JtN3gwF+
         dPAUSjYNfScASRhUO/0vjSmZ2ux0gTd18576ClFF7DHMoh/eRLZHwqskmsn5fwJGXKOE
         o+61iXlYSoQsYR1tCbGiR2jrZxyD4MVZlu272e3EUfIJ5B7gIjHaMyV0ajKYB4eTDw1F
         gLJUlgOl2VW9tV4jw+j/Sj9B+SS9jRMarupSt0m6MxmiPijmzSDibFt8qtpntk9GKh/T
         t2Tw==
X-Forwarded-Encrypted: i=1; AL+hErH3Nsn89qJ/mRR3zcq9fiowPcAF6pcaqAXT+ETXSkIc0IlU4o7K4B6ox8cstKnycc8tCI6ra7c2eSFIR53XW1M2@lists.infradead.org
X-Gm-Message-State: AB4q+uHqse8medXAhZCu3ufHkvBC05hmds6JKtedaMNM1Aus36FY1wKz
	bPM5c9MUrCeh2hXzyUFY3HjJ5i6RxAEXp8WnaCM1xgWHaix+893ByUIvCc1PWksh8rY/WUZM221
	wk2wc+gCHYIMDz/VVZuobHlCARR/kUYoyWhy5deaibAf2cm7Dh183URg7vnXtZ/PwHYadqxro9T
	xOgg==
X-Gm-Gg: AZFdTZf8CLyqUEM/KsifE4FziGJ1ZFqj4nfZ8o2rDmxf/2blBrHSU9DebwnybdArKJL
	pc9SMBOZxKfEuite/6oDy0kqizc50wcLthcTveIsePNvJMCyDZ0ou6pAG88RAR8bKSgDWuxq6HZ
	WZ+x+L77gEpfmFjsv9tWIQlcZ/DV8Wf+wkv2FIcQl7TZVIYLTRD01WwBHUG5ws30ZYexQWqdIP6
	8CQsmmMsdlvZ8JIr+vKphUmV4UL8ySQ5lbOQcR3P6hPYjV+bFlgVwbsJu+Gz79evdibVIWrzuYK
	0Utk1k0YTEM+C+Uk49uJTjd1CJbh7zJqPCDtvQt6pM9L9SJZ7wJYZl+AMknfVvl+68w7iXZ4hvf
	eAXJyW8nAqZe+vkwFCv81giicSx6JbP/b8obCKertaVSP78FMec7ra90tdCogS8rCpHo61OW1UF
	/sGhbx1gW/MXYZWtQepkS6IAlmmAMwhmJ78Yl1OIbPl0OOjUN8sp+KGn1Ev/KAlBXd0fjIcMal
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101772885a.83.1797680956051;
        Sat, 19 Dec 2026 03:49:16 -0800 (PST)
X-Received: by 2002:a05:620a:4d93:b0:94a:d25c:ac3e with SMTP id af79cd13be357-9520c51d4aemr101770485a.83.1797680955608;
        Sat, 19 Dec 2026 03:49:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:51 +0200
Subject: [PATCH v2 04/18] iommu/qcom: don't report faults on context banks
 without a domain
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-4-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1247;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=e1fGyEYXsJXlB48pNkCXV5HUbMtthePuVtnFOs9J6+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8ogPx86geOZLLJFBV7iUoBNqxi5NuOH+hMv
 Q9JIwNWLTmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bYvCACeYBx6McyuW1utmlHD0T15KeYJIiyacjzB12cFON7ghsX9JoGVsF9lSDR0kf+4GTkAMuI
 dFmZ/cdgXzupRzCWILMCAl4mM2rzNCxLwmXJnZ2Rzx7YuhjlXEhhfWrhMqTiPiC8sbyChLt3Vo/
 H7pu9MYRDpdeetvhOn1Gnns1qwBcAG9egdJhWZJfe8S0l4Sx9SDWVualnjEr4lm8PKp6b01epkl
 1NuKFBMXJBGoqsxi3+xdk7eVVqGI5m6BevLyGP0xPnwSJRmAnfDllA8XpZCQjBQ4tAX1gH+YTTz
 mgm9qTmKn3tVYMIAyMxruhO0Q1Gif0Nw1lwU6R4w35pxMaZE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6ic6gwtDMOkz
 njFNpMVfr7H3y1XwFOYlrE7xIkQ9MU7MU6QXu1ZxvQKzhK98vKiM9Kz0hlkDEU+7hM0uceMaCqq
 oRfXWVfbppJNcg+znUsK6ncNH/6QjSxYNiym9QcdBiy2gA+ZiJaxtlAjupl4yb26Hdm2j/26Pkf
 Pr0e0bfcF8a6Y7nWybmDE8u4ToKYFYPbqHEuimm8x/h/zdOmeKDb/aqOmbsL7KypJJ0ju72B3VL
 FS/opc+W75jLL+4VPM1DdZWma3odVv0I1B+rLYVSNAUPmZ0Dh/BKNf7uCIRXyksVYh6P8pQ+fXf
 1RMT7VHUYGG4qOml//pyCa7/kG/z5YlBFflcdTE+qA5c6wwOKGEJxf3LLEbW7YQCRt63aPy8LBu
 /dkD7Xf1ShkigyW+kn68albO/zyj+2pXF5BD6oO2bFInQLzemdaha7L6ZKrRkX/Klv8tZ5A4r25
 Up0EjFZZp7AWGIgAGBQ==
X-Proofpoint-ORIG-GUID: Se-HFYYjsrSu8i8PfmPC2Iv1m1jond_j
X-Proofpoint-GUID: Se-HFYYjsrSu8i8PfmPC2Iv1m1jond_j
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f3d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=xmDQi4VeJV1Yj6r8B4kA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXyVi3r17OZCzc
 sj+ySOgJviIzDxv7tcH+ocfBLXMwAluHGDi33aiXgIZI+lvuwklp9i06SF+Gabu235widvSbQcj
 vYFjN0J3sEE+noxAubrIlPgYi2yMxUg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034917_727675_98DC497A 
X-CRM114-Status: GOOD (  15.38  )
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

A context bank can raise a fault before any domain has been attached to
it, for example if the bootloader left it enabled. The fault handler
passes ctx->domain to report_iommu_fault() unconditionally, which then
dereferences the NULL domain.

Only report the fault if a domain is attached, log it otherwise.

Fixes: 049541e178d5 ("iommu: qcom: wire up fault handler")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8e602732d9f1..a54765620d23 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -202,7 +202,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	fsynr = iommu_readl(ctx, ARM_SMMU_CB_FSYNR0);
 	iova = iommu_readq(ctx, ARM_SMMU_CB_FAR);
 
-	if (report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
+	if (!ctx->domain ||
+	    report_iommu_fault(ctx->domain, ctx->dev, iova, 0)) {
 		dev_err_ratelimited(ctx->dev,
 				    "Unhandled context fault: fsr=0x%x, "
 				    "iova=0x%016llx, fsynr=0x%x, cb=%d\n",

-- 
2.47.3


