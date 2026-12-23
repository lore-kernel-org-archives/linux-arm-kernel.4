Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A408606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lpsW4BBT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SELKVjjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fVy3XXHV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=; b=lpsW4BBTouucqp
	XbjODw1zfzO4ApXwvVXKy1fyM6a5yrkUV62ot81NM44zWB2brWrYuxTUr4pWWtXlYSy5l8R/onRQo
	/jgpPhUON7Y8ccHNSkBrJPtcTUdzh9qlwkprxEe6WklOeKra7L04/KsI8B0vvcTQZCqVSGf6bJqUg
	Qmos8QzN32QGOfEAkqPQumz81u16qFczQH0YZxsAfnRLbdcZ03M7+4oOs5kFLat1RQm7TcHYt4kf0
	Ts2RfXIsFmORuTez1k/8wMk70MCFAvOzRVadw0zIcRGXXD7r5sOaWhkg64Nm/cE8UFY95BApep+6H
	9XdrSmQ63lfLhq89imwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA3P-0000000BpAr-2eUx;
	Wed, 23 Dec 2026 00:18:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA37-0000000BowK-38aH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:47 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKawmg134675
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=; b=SELKVjjyGt8Q/wbL
	Z8dtIeFQm9/u4ne8hrPmAJWVZfpZyIdRn9atILUaRGKDpK/voP7dhsDhqFTU4yKq
	jjf682pg5TYer602jm7b7wW01ZTUV8Ah1cXteEwiXZy4HIz+X3Soun+u+v1KCIck
	x70QmC2x8R4arLMe9Pis1/Sam3wBO+9cBrNczdinCJkkRqKaLEmYVxRdPfpB2QGr
	ej/3Xv7KivsJ8WuhTFSvx4HBVBrjG8Ntm32uKnlJbv4fV+CASlBRt6QwuNX7jJ52
	mLZrXlgXWuqvgz92JUFT4LzkjODku6mYBMeFNAdBcY6Z7p9ys8AI2PsmNSkRPahD
	4CtNIQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb1qva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953314b4437so262711985a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985064; x=1798589864; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=fVy3XXHVbDFVTbO9i2xYq9LzKu5/JcO8p6r6S0zGDzLn7Qi6tqvOMC9EXV6sd5AqJY
         wVDxtLHzNztJb5MykrKCAlMPZKIRCzdOBM0cpJDcdBHzat511QE9jSDrOZDQpxkHwTLF
         Im6mTCKlqG99iwNqYirYxmvQQJ1t2ob+Otl9oglUpEUfpJZXJ14gBGkHKYit7aVfp5aE
         3una278tDfd9nKSJg4TUih3DO0SVWfgIOzW8np+cAIoZL5NtLq3aOXkBU2QHFyFPIZg8
         19MM0AaKSyPRJTCMOuCPW105du0HMHZX3hBQUP7JK4+pbVjerOtbpEWLD5ykxSLrZqGm
         J9eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985064; x=1798589864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/88ucOxvRqtrO8lVVhyXojBYM5BWO3tqoK26ja1UxT0=;
        b=cQfhPReA7uH2hN5tsPCqRObVKW3guGkibuLrpxlGHd1Vo4gHZOc+PhLX73QahPzpp6
         lySPCvB1RZj+B0aHaKCH0qb/X24as079lGnMvWoc+//h0ChSw7gLU/AG4Ebvq5xWkQ5c
         RX8VXYCvJo1RNtuxJE8fewhEHgH92EcT4hO1+iyH2OxToLr8B4FCn1UZc2D+M9Ic5eNj
         VDkQDqjQGsOuR3j16bIsgzSDVyCLBRFK+Tky868jEWQA848bAnRMqnAoTfWduXmUtkwm
         3U7x8rO+TUCE1uCTOzTZE/Mrt1ym/CpL4fNI3hl62wGnWSnPB7ikwcXdmJXMpcumQ8o7
         pLuQ==
X-Forwarded-Encrypted: i=1; AL+hErFMO0f6ESr2Ks6W80ESj8BMn+MsGI6K2D6+ZwiRuQJ5z8KtzNe+u6rturQPBxcQEilzXP95RrtPOgWLHQBTmQJ2@lists.infradead.org
X-Gm-Message-State: AB4q+uFl2iGWFak8fNdbngo2xxhRbdamahku2/atbY5BiaZx26BZOkxt
	JBhCCYti4OKa9jif5EDNCPDEVAxzCGo3ivWV8YZEvBzg6DAypGjpZdwIp7hq46YPLwE/YP3W4nG
	SXC3Ta7CKZk8R5JoRxOEZ8gDpcWMf45qfRkVgCv1CyIO4oDnRHKAHZpe3JU9sr4S19oaXRBGchA
	wFJQ==
X-Gm-Gg: AZFdTZdUFZH6/s2W8zsCPsEmoyzCq/xfmGEnpFfonFwG7JXVaJE4ThI78Sf66cnjcvM
	5EbwftU7A8EaMogiiHdAs1oyf9kfjmJnZekhr7uTh3cPe/V3f39nZmrE2Odxvr+el4ehYrqcRFb
	p6DzX/u6Dj9UzBUf1DsCyvxOpGRuDNLFR8/Cd8wYc6IQVl4G8nb5IVD5tBflbq1XyZWinaHj9U6
	3J1r3oizsqKoR1W0Ls94aKyTbDRN12gXKSwd/iS1dEdcpFUJlCyfbiL85FScC9XywJQfpWpsgoP
	5dkkn2lMaZI+9LG/d5GsXfa1r9EGnAuVOskDqKdJ0iQVJesdGd3WROLyI1NE8nsHUJ3groLZwQz
	qNfl8Ghvl5VVUT30gf5H+KdGO/jkH4H+TMZ9KbGd2F7NELyHoUMbi3YrSOv3d0NDQM/euzMLi6m
	4imypZY5sfw85Pq3d3RGxvBcbduQRjbxMSjEIpmeYeEjCDhqFUxpR4VIP6q6CnrdLucUGea+HE
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692437385a.56.1797985063965;
        Tue, 22 Dec 2026 16:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:198b:b0:94c:4b89:2e5b with SMTP id af79cd13be357-9562c002d8bmr692433785a.56.1797985063564;
        Tue, 22 Dec 2026 16:17:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:00 +0200
Subject: [PATCH v3 06/19] iommu/qcom: keep the driver data until the
 context banks are removed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-6-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CQqwn9Cyn/QEJQkDiJICVrXeiyXgT5VKyZE4oNUJoNU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL/9uyZ3LJP0yP1hCYhjpZ9zkIlDP5sRAmBj
 Tqx1N3Q8oqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS/wAKCRCLPIo+Aiko
 1SEzB/9Pranr9bZuFaph3AcM0gLqmAjTV/h09AhSBbuLg+2NSHJ10vB5v2/W6BtR2yXWROHuKza
 O49lM5rkDRr5JYJVsgi3kStQM6kC4Ems0/FXwJ9dEQYkB5QroU/FTKKjiHcJETNjfKjUUi8nzRA
 1c/chhshjh1v7w9vwc5yCC1+PwtL6XYwEpf41q6yqqY9FugyOMBqZmXujxHHS4trNysHdgYNMl9
 ROn2odeK0a0r5xxr89OJ3MrhMCuzOq3T0OyvGvOFjnvvloLyNE/PG0jbI8kE5gIg77/p+ppDKHt
 ojr4KUZPn3r8xcCI6sC8D5wBozRFCBxNTcdY79lM7QuYmP2L
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: CjNL065U4Jq4rIryX-jzIrsd2PspNgQH
X-Proofpoint-ORIG-GUID: CjNL065U4Jq4rIryX-jzIrsd2PspNgQH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2YATY64jeOSc
 iKvrIMEe0KyCk6Q2HP+9JsIjqNWuWun6amXftDwiXfwKaf9qVFp3/31LjEb2Nyv+kCSbLEvOdZk
 O1lrfs0W0wP6/0B+tljxBw3mskp8JUI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX5FMKdcFP7eoe
 JZl6XslkTqM1j4DDdSepBJ5f+wU1U4S+pp0twAbMsJOGF6U4fRTMSwIDTgY+sc5sF/nvlov+YQz
 EDB/SoI2A5e2xlEJhjG61/M3LYTuc6Il1szNJ1GnEL1jdo5g9K4Mmc1u1Mply8FDBhQHl+YcvEX
 w19WJJv/qHjG889B3JSW5Rko0fkdL5cqv0FG7cWbRgR8efFqMqIGa/MBdyvm9BQSjd8odaiQ2St
 6z8IEanUuhyroN8Y8hkFQaCb+MvIorc/bEOUVdXDlT6Hi5508oYpMkhLh1dYNJeVaBBDDfAQoV3
 dik1Iz/yKtNFhgij570M6+BbHyQxMoJHDZ+wSbwiCNHVbc2aYE4leHFnhkzv9QrmRDlBy8QkZc3
 4XIMkEOC/MrFm/bxLJyMnTwuNtFxkRdQQoIdTPlw3q2u1VAFQXO1usD8eXdbHZhRRMcXahdTJXU
 OdPZgjlcddbqrSkX6ow==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b1328 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161745_907920_2F0D4C49 
X-CRM114-Status: GOOD (  15.76  )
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

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2277ab8263fa..26a8a94c64b0 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -936,7 +936,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3


