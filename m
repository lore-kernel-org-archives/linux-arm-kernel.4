Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E405606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 09:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BKBCMr7b;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvI0kghK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=; b=BKBCMr7bfG3CoJ
	rQ+4v2VF6NFqgeWELiP9WuiLbGTKkcUR7cnecwXSySFSGHhBKaBZPHXHGgY5+DPl2x9m4KwuJ1tKl
	fcYSrOQlEn/evIXhS0BOI3ix07NKEJkTPWbs09W4pLoAqWOoov/c+CuhfBvcv5XYwj8bg33jRXhr5
	deCJ/KUYE1jodstedhi67FJaDAuJ582nampCyOfU9irMAJCQu4KjxbszdlNolEb1/SITZieslWCm4
	01S9yYfABryuLDfuVt7bgeeFuRKXigde/znCDHaIY6/VVXPyPyLOYaVPK9OmjUdlkIwTNrk7ePUwO
	kH1fCHxV9+wcamfgAryg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJW-00000007Dqu-0iJ7;
	Tue, 01 Dec 2026 09:38:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKJT-00000007DoL-3iIJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 09:38:17 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157hXG3936333
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 09:38:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=; b=KAiKfgUpQSrKe8mX
	KwVQ0qjA82GLIFJMqVnqVVF0oiUScnSz6tOMiJD7TEw7T77OWHJ9F+FXijHb+DfT
	AZR1mSM+I5bIGBakIQA6kAYjteXvzVv2I81fSJfcnCL6S+NpCrx8CeRQ0sfsYdD3
	wZuRUtwMWfQSH7hxaBvWJp+JStYZlH9MhD6knr54TRYwnt2Qyo0dgK9P59BS/csC
	3oTf602nIKqPQ/2Tb7FcntwGaDIm/w8uB/sw8Lcy1rqoAvQ3vxCFpClqW6KLUvmW
	npqQ5CAR8fXYwIXD3D3lsqJYQR9L6oBdmRVuh+iVMTc9+r82XGMnWUymL+3Mkn2e
	6n1IEA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth13b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 09:38:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so3574433a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117895; x=1796722695; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=gvI0kghKZ94vIjOm0OvX2WOD/C18x8HV42hpH/B7MllQhCDNXesBTiTR3lT4hHs0fN
         Blq1v2wGuT223fRqE80Y0dh5cJTYbaH4/htjRbeHIvsZXJJOfcTcDn7ELNfS+GHW1EES
         i+AXvdMLFxANpF3cayxZCSSrGAmgJFcfZfRVBraKHsNMSuJfS+yWHXF7EnxD6otJNkn7
         DPYrisuBiUxn1yrRXt/dYZpo0ZXUvXfUDguoL8MgYyeYwupH8bH45OawUKKar6JPuYFo
         u8rbyaw7LjqW+wKk301FqthKf/MkVlGE+oh2j1IiV0ryfsT/cSZVZaOh3VRJsBgtPvck
         HDkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117895; x=1796722695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=dk92kML630hNFRLJlKkfiaeVNRt8yZfQDy9NITL/jrKdk+1liGAZQs/4viDD76g8qu
         aZNTCS4gSmjV9TO0GzPlsVVgbR5QuADl/dSdfS9maNhcM8R1nsvK8AxC9vcf3JJByQL8
         liiS3d5Phdj4hZ+XzFBcErE+aBmgmYTuh9IGgIR0CDpzEDMjhlBp90ZmNZzxxqIK9rSQ
         TkUDyVSXMTD5XI7Dmr7xJ68WdY84EtPS48lC06+G19X1aA8a3QNyRMmyJjmYRElKXB3+
         WGjt/HU/PkoRiJcTDWwsJ51MgQMHPxAXTFJyHDTdnHj93Z89wFMkQhtIRlg9H2BANK/k
         7jUg==
X-Forwarded-Encrypted: i=1; AL+hErHzTOeXdrdtvWUg8V2NJAgwBdbwaBsnpkyQmBJDNdkZE9kzIs5vR4GDxlBAfA/ubgBjTVP//wW6JqOYY8JOBZfg@lists.infradead.org
X-Gm-Message-State: APuU4Z/Qu1IUX51AE+MW7IAwrQMzUZ1j2fJAZR6gWMv9IvEhpCBACUga
	pcmm7K6++1lSq+XLcoCTeJDEMmb5QwoZ1bveEmCsyopDBUu5UfRBTru5UFYBF+81D0Gekili/s/
	YbcSogQNcO1C90qyOoc2Vl2y3ueTT28io1oTc0ZpxH8Tv7651GscBUQT6UfiZCPTJd8Ji8yjspW
	wwqvCPtzH1tw==
X-Gm-Gg: AZFdTZfkrZgRxDo49nwyFgtK5K6XTQiUVzRHpg6uqWtd7FR8ZfRZJ/khUVE9KmIzhm8
	mh5+Cg3qPuV+NGJsdA6p+Rh1FHAXpFuUJDWypPXztbUMHoSdPBd5kLficeVxn0f0aa1Jvb0WS+Z
	t2FQ3KwCtX2+UMiDp7jdBNEJu5tO4ay6gaQa6bqzi2roHWi2nlDnnnMG9/ZeAWna2Ov/ce9fQKC
	0UiDjzyECbpOnvNPUUh+IanAWg4mGD5lTQLhCwG94eM8guNz7kydB0PDWddG21jehVsLF74xd+J
	nIsBtxkWR8jZBYcP2yZOqqZKaSc/aJYCv79QIFGEetV785pFxg9Bn6ueJIQHpGXrg3T8KSjTHTh
	AhKyXx+bYG8tBV6Y9kGxesimXqGcqq94pyWLwKkhrKNZEt8Z2wnPm5WmXfnvypijle7qZ+tsNLL
	N7gBEaNHQ=
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364597a91.56.1796117894722;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364582a91.56.1796117894238;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:13 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:12 +0530
Subject: [PATCH v6 2/3] iommu/arm-smmu: Enable contiguous hints for LPAE
 page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-iommu_contig_hint-v6-2-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1087;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=0dTCZyn3KmGhOfTb/L9msZ3A7LqbRFYQK2yLu0PHZ+g=;
 b=8cA91RVWHcjPEdEU5BkdSF6+gmGF21UZfJl4aWsn5x3x09us3+zRKFjKSzSzaYQti/+r7C4Et
 Rl0XEHEDmxJCydNum1EDURm6IYsbcekwqNYHwjEKjUtDbnju3A6u9T2
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: sK0VX-KxYZUZPPMFPODdrB0BzaBdY5Dk
X-Proofpoint-GUID: sK0VX-KxYZUZPPMFPODdrB0BzaBdY5Dk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX8n+NDOuKYBYo
 RiUqZVxEEpHZKk0orlkD9PC996JHeK1NZmEcryESpfIWnL1Zv2Zfa9Y1tZOD9ABqUqt6s9qgNh8
 CxEf/S8TPFkUtR7xZjeyWFzzVzvXlM8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX6C7aybebsLuH
 9ueDepbfooCh61TDAS5fvzXzoGf2xS8TydRaJkfuP/d1AQpanDjKkJM6ASASBCMqBKVWHqEiwFC
 C6uMy6wc4gC4dEdU8kM8XtOOFRLahNj5IvfKdrljrcWXHqWS6ROh4T2BYL1eKEOibgGS8XVE9h+
 67kRSUH4eZchdngA2E6Q3hDryUnhZgxwS6sXJA6KGy/RtgGvl9VLjuikdyouWXaz1ioTbizFlqU
 s684jcVPPENHUPhdAXgE9VpMyXCr6R/A8Mv77C1GzVtsnxybxipfa079PV5MQsSwd23jpG1qz4l
 5ivIvR4vzA8ZiGkW/ssJVAH2rxxujnRumGGj1+W8eprQ7E+1MMMApckLdYBTsDF2/DhwbepINgq
 Zc9ZUPHcmSTZd4FHdffue/bkvSZ4aa7MYXyFyH1bk+r19eLHJ6SA0afoZN/OLxOUzW7rgrj9oZt
 a+qDCFs5kKGx2rkrYqQ==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e9587 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=KX8Zrc-ST58giZvJJAAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_013815_931916_E72EF75C 
X-CRM114-Status: GOOD (  14.10  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the ARM LPAE contiguous hint for page tables used by ARM SMMU
v2. The LPAE allocator derives the effective CONT mapping sizes and
publishes them in the domain page-size bitmap.

Restrict the opt-in to v2 LPAE page tables, leaving SMMUv1 and ARMv7s
formats unchanged.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 889a0966d36cd..070804139f8e7 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -822,6 +822,9 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 	if (smmu_domain->pgtbl_quirks)
 		pgtbl_cfg.quirks |= smmu_domain->pgtbl_quirks;
 
+	if (smmu->version == ARM_SMMU_V2 && fmt != ARM_V7S)
+		pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops) {
 		ret = -ENOMEM;

-- 
2.34.1


