Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948B3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ndbXNkZI;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIJeXd0j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=; b=ndbXNkZI8BIS7fhtBiikOxL2fu
	P2Oqqa8OMQSfn5wVoVL8+gGIaeQOgpjCTBvhRtgcV4wP1AeUme6Kuc8XIAqiPyWQkGCL9NQfgwt9m
	E6y/eEx2UDz2qZ+sRh7S897k8jFJYfrMoD3fiCKvfzeoBV5mf8OMnwjgub9yGEsXDYZ+Wyb5+XGmV
	5ww/budYzs11VJ6hbEXCvvC8ZxssK6Gf4RY8/sIca/TqQMWA7OXoTiJNOdjWcjaoyK+cgL84JtzDx
	VupBgBnIDWdTRUuyS2vJHrxQHCg0X0Z7y4UKENJn/AzQKoBFMMGq/ZOhuqdsaXDTbh7KHjVUK5Y0J
	5SBTCHeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFh7-0000000BkzL-2SsN;
	Wed, 09 Dec 2026 11:18:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFgz-0000000BkxF-3rq6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:18:42 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhYp1062889
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 11:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQl
	I9TP1+7Q=; b=ImS0hR7j3NhBDdlDJvWkfHWtX0rirBEx6SSVWjLOt0tt3jRYypQ
	GLCtTLglddHHEBpeTndBJ0khzT4yLTpFg4AV3f6nU1RzIKN+w64S9b0uVlK+PjMz
	vy2CHnhPlYbK/9hxr++nTaPccyBmxgS6mV9650hZDeaCs95C7qMsZPX8N4qcSji+
	fQeTlBuJgEmCfpP4IXeSfYFUZtlYqgxltdxp9EfCBQ5vvokaDvWwY6GpyNH7x6ne
	SG0HQWBARqbwuD7Be/UAPq84Ab2s8KovAEsRfXSmN5WqlW77ejTFygvtxrotYZjy
	XjB6E1hJKI1UrlvV1db+mAbKPuG6DKVmINg==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqr0cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:36 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-47cfa971c9eso2296368fac.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815116; x=1797419916; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=RIJeXd0jqNgIvFb95ThTMauIRv1kgfKtbW0Rk9S8MWTmRo48lhZu8XXBnhHtuJV/Hd
         0zkuhtXMykx2Sk+K45L7Up7CshMyhGvXqRcRXPLIIUllTMPQfNUZwfvXq8ru0wiGUTaZ
         3pz+ceXvFAz4GD2x+qNHAWFIw42Ac9vLXv/aZ7Osok0YUSMAE23cBVaz24XygWjMqHLO
         41DOtdP351W/A75sKryc+acQJhHqW0IZqA4UquQubjIahOzx4CUNCGG3tRa1DFM7fHBu
         ggYrLtVO5t4gccYGMOuAl7vd+bewQzq+4mzYokTudu9iRj5wAAfruJk25+401jFQSBw7
         MnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815116; x=1797419916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=vqVYeXSwc+sNuI77tXtcseY0F0/s9hY5k18gaWvLqKJOpOJ1sag0Aj7SpUmZwsI+aS
         55a+3tAPg3CNwFfFpcc45Nnv+womFv4rShAUHCefkvHWDQMMbRen0A+0TQABt/lQ0jCI
         AubRtX39OzAd+yMjZ5uVVjTu61NLFExeveJQ7GfIQ7lHn3V/G5eqe78+zHSZXX9hw8YC
         XF+AsLMKW0aKqZTdxP0WTs1etnHvBsnUu4iNrvPp+wn8leX/NeO2PNcaGo/mOzFsGRUE
         vp3j6n4UOSwzNpq42Yn48IknhlGA25sHSQvPfkcgXBfeil8TV8YZFjeI0/hua3E0kHFK
         8pGg==
X-Forwarded-Encrypted: i=1; AL+hErENZryQ7jGkpT6oj+H2edZmcBCF75tlAuTo0sBtCLBt6+0U9XuwOGPNHEJw1InJAlsrlYUq4RSzZQ5IBgEQNDT9@lists.infradead.org
X-Gm-Message-State: APuU4Z/H1c8PZk5ojTox89/yBKG2jZgm6eQqxa+1+mqde76uodyO094v
	4DG8GEp3X+2JHc6PcN/xZvlaVH/DN3VNfdy+WddWO/zwbAVlRd149ykcymzXxtH9/+FtoV9PsqK
	IB3f2MYK/pEYTMn+USS5yumkeEW6LuQLLgXOThdArMrH8FJVVwDIOPdTBpiwhvmcnGJpYxkInrU
	LVVw==
X-Gm-Gg: AZFdTZfqQ3XllqJ0iLEu9MNmrubCMJ8EMhvp3OK3MrQyNTI1Jt8VdLFbeaNdAQAGIw7
	y9tmE53m0yKNnGq8gbxszIUapZJwLxJHdZCyium3bP3Lo3AHfW9a163cD82p4vt4tQfen5G1rCj
	/VDgBDo0Q5Qe35hmHR2001yyIv9qw4znECd1dnltrDseHRN9HHhHaC2xkrn/Ke8XYV11RepmS5s
	jS9ItXpgXzBHuyYC3eCuuEwfUzccRvFtFR5COqIwRqsFNa+JEVre1UanlBiF9F4EcWG6yr8A3pm
	RVgW4RYCzNQyH13K8Sd7DKVAWv/95r6dZE4kUR4tS084Joe0Tn+kKAoBIXT6+hTLPkZTyewd6s7
	IywxzEKye9VhhaANxI45PdyrJJRE+NctGCu9S+/qKeLRs6ZwDdKuEgK/9VOXO6g6Jau79i1kDe5
	cqlC1Ax2yBFpsMKZuundqWjNqcC6YIMLE7UkXL4Q==
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309191b6e.14.1796815115829;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309180b6e.14.1796815115462;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm1368324b6e.13.2026.12.09.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: thierry.reding@kernel.org, will@kernel.org, joro@8bytes.org,
        robin.clark@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: vdumpa@nvidia.com, robin.murphy@arm.com, m.szyprowski@samsung.com,
        sibi.sankar@oss.qualcomm.com, linux-tegra@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Wed,  9 Dec 2026 03:18:24 -0800
Message-Id: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19390c cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=MvQxESXISQyttu3FnhAA:9 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX374KAk9uUfh0
 5IYwY/6/rnDG0C0l5rzpGAagpI3ajFPu4XQswMCVbQxOm4zalfaJHXhyzv7iyQIziwyFuqT4DFl
 vFE5gnbRRQ+4tIo7PDwfi4qn8hzaILk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX34G2zzFI0ZjM
 wfRxzPq76cn2Fi/hLf4Qv+qXlL8tmac1xJ4cDbigf1hXqWnNgOsWBxWRaxBjcSXe4roI8XYTXjI
 iANIT1o4ZHJch2UcFsD8K8d5rlS+HS40vb/NY4PkVABDNGK5pzW/MqapEg/Tzd9+MGU6aBe1xP4
 fab3gT5eon9SnMKbD7PFSwDSM+eZ936+ysQntpvttZh+6lu5b4NSX1NlQ4C6DFTCi2KLkRlP2iO
 p9blDQqZFL5jRQrWt5I6fIPSyZj0slbRpUW4OfcgdM4rBqD56bWh5d5zLa7gt7zkn6i23EjwrWB
 87DSFcTj+ex4r5E02jbEBSJs5BEA9+Zv5wLXtWqOhFBPf5TUDB1Q4bW53zE/ijt8npi3y7Q+Ppw
 cxbbO/muDxDtIkGlgltvhlgJNp6EMrhf3Tlfp4v98/Vk2ADgovwxRUteWsuxUiw482UM6ONRUyP
 iNvsFx6wKeBZTABMaMw==
X-Proofpoint-ORIG-GUID: mfCFxX0QJuMImlNdpMQTskVPS07HeC33
X-Proofpoint-GUID: mfCFxX0QJuMImlNdpMQTskVPS07HeC33
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_031838_075218_22F189C5 
X-CRM114-Status: GOOD (  14.57  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm_smmu_impl_init() implementations grow the arm_smmu_device that the
core driver allocated with devm_kzalloc() into a larger private
structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
krealloc() semantics only preserve the old contents, the added bytes
are not cleared unless __GFP_ZERO is passed.

For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
and stall_enabled uninitialised. bypass_quirk is only ever set, never
cleared, so stale slab contents can enable the S2CR bypass quirk on a
SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
Garbage in stall_enabled can set CFCFG on arbitrary context banks.
Whether it triggers depends on the slab contents and size class slack,
and init_on_alloc=1 hides it.

Pass __GFP_ZERO so the new part of the structure starts zeroed. Do the
same for the NVIDIA implementation, which follows the same pattern.

Fixes: af9da91493e5 ("iommu/arm-smmu: Use new devm_krealloc()")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c | 3 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
index 2fce4f6d4e1b..818807e46cf1 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
@@ -310,7 +310,8 @@ struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu)
 	struct platform_device *pdev = to_platform_device(dev);
 	unsigned int i;
 
-	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu), GFP_KERNEL);
+	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu),
+				    GFP_KERNEL | __GFP_ZERO);
 	if (!nvidia_smmu)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..a369d0a1578a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -685,7 +685,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 		return ERR_PTR(dev_err_probe(smmu->dev, -EPROBE_DEFER,
 			"qcom_scm not ready\n"));
 
-	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu), GFP_KERNEL);
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
 	if (!qsmmu)
 		return ERR_PTR(-ENOMEM);
 
-- 
2.34.1


