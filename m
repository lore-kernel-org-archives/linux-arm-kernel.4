Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE31606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qxazl/4M;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNs6bp53
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=; b=qxazl/4MLuS7OO
	V58CT0G4fsgbtBS492XgzsBr5xfnbj+2Tng0h/axEP1bIM7P+28uo6br0XLLpwjlwiV76putt4kAj
	q9Lvzo8PbTCWvaSj2bG+kpiuTrghOnbFWslBIGlYqWMn7KcO+SbOV3mXk1fVzyERPeg9uk3oRjIa4
	+A9ZBA7wX7cK3QhnF2uOU+DgNKkv/fU+FYk209+4ZRt3JAcBoK3qrhij/KvAKaWRn19Ot8h+6S+Wp
	1UKO3qXXSuAqfeWzDei/jBaPMql8wU7DODl4KY2bBp9OJ+yd//Ci3STDh8Z7rCx/avZ1oAXYoAX0a
	74aHqnH86ExAcak50z1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswH-00000004jDj-2MKf;
	Sat, 19 Dec 2026 11:49:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswD-00000004j9s-10qu
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:22 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uPaJ4065195
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=; b=BfThjf7FKAwGp8lH
	M9NRx90QGu+Gg8veOKjYYvYkI+J+ED2cdFLd//dVKevMGfXtC9scjxp7+5YvyiSX
	62scc4IbcqaCDANDY33PO9PNaV/Wm4lSqh7mLRd/71V6OaVTebMvvhX7PaLFfyid
	MmIftrSCyWVrh3IsaB5XWc+nA2iYSvndrwJJlvAoNBjO/nGp6iXanYUJyvQbwxbD
	BZVn4vF+u2VhMUqHiQv2tuJyBrVaqmO997PheiYVdOPP1nDjKnFR47y2hXPcN16j
	47Xb9NIK0nwGZTUs7T13UPcGLUx5wK7+pgneZoph3KPbX/em7ChBsFBCELNd2P3J
	0/q9lQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t1m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so537181285a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680960; x=1798285760; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=WNs6bp53LsfzG10hdAc/8eoSnutlnSpdo2JvoNINpwKq7MTYDRf7YF5HsKoicMP42M
         r936Xrwh1YmnZiEYQCzXOD/B2HK2vmue3+ylPY81VDEr6WVRDFwly5yi5iok7WMX9IE7
         LU1TiRj1k7vAyWKDpix9YsnhMuKq84C5a5qoOlatxlURU/+dSAFPR0LlfVXjls1HeKI2
         kfTBixStjPfUfNav5xN1QAa7wlygC0c0K260xZaunVbk9vnd+jGQq1jnsGqCP5VoixGg
         w9PmzbskG1Yl+N/SL4HDly7O+PhOQHchA6Zsls4BGp5HtIv+uhG2BzA1VMXGvo27gzmr
         /lfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680960; x=1798285760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=uWKYL0JTO9jtF9htKQFu23gc4frh7G2Sp9Fev5NIeNcut5N8HwrUxlGUp92OvAoHo2
         DY/sKKQEEFOy5VWcED15+6LCyLe5E/ohmsDBWFO/uUBaHIUI/xXgZbzAThwFcb3ZlnQX
         Q+wAKF+2pXvOIVUKm4IgZ7YbZydVgQuZDOFzb+CVvCuL9Keb+Nd+ak4xsR9xtfZ5k4Wc
         EZM/glwPxMzHrYec/72rqqNWVtKOf5lK0QAATT0U8/EBLF030h+e15xA1lzJkKwfvWrd
         QqXTrv+XDxVdv4ruxrTc/pyw+Yp1Au25JDaX/lGEdXk5CftklYeMSW30ToNfaVtpZQbL
         5JQA==
X-Forwarded-Encrypted: i=1; AL+hErH95+PN1hLdQfDobhIKW+FetSoaE+6rLVktZvDZWl6YYss9NLUxxe+Y5Ur3tn0UGQPgBBzowh0V+OFAKS3wFwbh@lists.infradead.org
X-Gm-Message-State: AB4q+uGnZQovkemAi1p9Yy59ppL5pyh+EsLjiuHPKjQ/pH5rsUJLLP24
	iJs6CrE5Id2Q9lZCtfahl/Uo4md4gJl4W/xVpd0Lj6HJ0mDAbvWb9vhDbNeYI/Fhsci9IweV3a/
	uzCHa+yx0kI3yQIs1MgpNAqzwmri/BUH9iVZond+3NKekYszc3i12yYX64JiH3C0me7DA7G71qq
	1xVg==
X-Gm-Gg: AZFdTZdAsMhZRk7ypEG24XA7kSCjotvmDcGNsZDJOEEXVDppnNo+1ySfqUsd0jgIqwF
	392NA6ozdI+o5wHYvqLA1xp5cpJ4or9aSYzG8soGU+rCtbQGkUH+AHswHI0WC2YFPuqM507dP6T
	QqoqCiKem65ZjfBmbwgZZcyBpNNyyuj7mtx8Y9NF9+gF27kvu/PL9XkHMmKl+6AdVhYQ6kWMq8n
	dkSh4AlfCSTgr/rknFWm0SWqEm0pUPdlYAtXPrkf5UEQmXhjnDxEuaoR7q4dQbNYlNQHtCTm0aJ
	KKYxr33jkyE2I/1H5noosReRzM9fKqQrlg2eF8uL9jNuMCzZd3JY3Ssi6v7cMTABfdQ6d3rvDpM
	aHaHQG5q/VnV/i7qm6KlMlp+c9Ogu3Tu1rbAhmpJK+ocbaebz2ECeKDLcDw+mxIn3nDMbOHOcoT
	nJe9Z2R9Or8n9Q15sV623YsE+LjTDdcT1gBpDCBC+EcaWWhzk24keiMAaOMeEhfQWwPDMiciju
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162817085a.45.1797680959597;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162814085a.45.1797680959128;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:53 +0200
Subject: [PATCH v2 06/18] iommu/qcom: keep the driver data until the
 context banks are removed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-6-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClZkZVe2/h12nUxMrKykHnBSd+hrXEctTd/VBeku4jc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZavmZbscHhiYtCrjgKZTf35NytzX3a8W4d4/bqJwJb/
 H4Gv1rayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJhM9k/8OttVWoQrh183F5
 bwnOyQ4KQec2zw69KaGmWtjUe8s9bJPNtrmyL78/MmXg+m2+Zt5GX7GXm9JE31vYxH3bqNweZsf
 Rx+dftfPWTPM/2xVXJ2aahqVrTTHzfrphapqb7rPFhz2YdP+pvC/pWBPVNEPfimXq/qNWJ6Kmf5
 UuZeZ7WhW2oyq34khthfKTOFsh5aNFU3W99MWnl0tzL+5sEWTeYRtYE9T4yCw58Pw5242brGp2x
 3+1cjY+GPMip7u6q+RI9SUxmazV/ZXmn8svLXZ/1/XZ2mBKpxmv665adsW7B9eIpfid38ygJbNr
 6d1zh78IKvVfsn6ZyWJ5dtOTij3nTNaLXHz1KWjGY9V0AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX6CTQB18UGQ5+
 IimYKWr+CDm7ta7zyDBxaDbrIqEZmL5k11/ThFxYxtv3ch+jS2/aOoorGq6Tyl+ROmIoCaldXe8
 GPCh7IL8oBdF40BnK60hgo4fnfK26NyzSTOQI5W8RIsCThoI/+UIE0ti+papJPuOWylXotR5X0r
 +Fgw/z8hGPBepbmDrEFRZZeK0aEACF4G0NI8ZX+UB9n2EXMRTBvpyIGFZ2kZZ8z0Fqe68GcJaLF
 K57BGxfrVwrAdvi5E8BxWNeU0GizIZp2EcRz66J885Oj3CaujZMxdomKMR5buXo938tQcUkK6zV
 gqZ88wYEZCrEOis67QC3hIbdcdo4xZF7X9dkOaeRnacgwSEFVXcIDPs7wDo+7q5PLbb56YwkCai
 3QzsvnwXV0hwi2bPn1uaWuHaVAp4izzSmcmUe72qWIbNBslyE+hmTRTqIypWhAcgeYJqIeNWcgD
 2RiFo954iF7tjnPgE/w==
X-Proofpoint-ORIG-GUID: eEW-MO2lEaAT1pFXJaozTn-ttNZ5-cFx
X-Proofpoint-GUID: eEW-MO2lEaAT1pFXJaozTn-ttNZ5-cFx
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f40 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9fGKluBjpzgv
 nvRrYr67G3cnQNTefGsGEzarrF2aI0hLUTJbSOqim0KaLC2FumwhCrGL4JtPem7IDZby8GA9xJn
 BYsxyyw1dJDtp2eDJBznVA+zPmX9wjo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034921_294831_AD469056 
X-CRM114-Status: GOOD (  15.05  )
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
index 8a2f803dc075..745750856ae8 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -928,7 +928,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3


