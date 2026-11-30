Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8DC606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xLg/ujDf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJZQgyYu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BtMpJThl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=; b=xLg/ujDfVUTa1icIW5I1RgTjHx
	yCuRxhmdmhwkj3XlZoNxQspITyLesWPN6WG3yJO0x0wdCOrTPOLcHbBuiZgSVU5wvrBVvurCsnLX6
	TaEIdwCUCim4v4hg9+wdUUSDjvgPaYBD9XFF2KazeiU157ODcreT5823F3Oex7h4H6zOIfZp7XLMM
	KLyJ5XRUhkaPIYf93OIEi+KB3+kCcjm05WTFzNUJ/8NZHPLpHAHkvkUPCQm8HEAyBiAi2YDRRzbcZ
	bWaxHVZWTgckLwqV1H5yy+9jUO8O4jwYxrVRCSBlfp+x/8SxTZVLdxoX6waGHs5Gf6JB1SJpYa8P2
	hHkd/r5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzrr-00000004NR6-0OwS;
	Mon, 30 Nov 2026 11:48:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzro-00000004NQE-1mdP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:48:21 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrBL2375762
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 11:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0Io
	qsYMmnFA=; b=MJZQgyYut7KD//6PoVKzypWuRjuOBDksgx3I/yF1Tc8U1uuaNbd
	3FcURvmltM5XQ9RVZZDBomc72aJmgueX5lpbtiteJLnikOL2D5usdk9LmHlLCr2F
	dTGo9CfdqxA/X0oZivxKaxkgcsCaKdi5R9ubsvXZeJQKzSmPVG+ZktuUKKEBgPEe
	VZ7mW5P/ZDFyqctKS2henf7C8HvM2KB+4y7aXPuAipYVNZbBiMj02wHdL9b8fNho
	jRQ6BMIg9Ei8HWHI3lYK560+WZhZEU/biHr+QHqNOs6Ydj48UqS8RnwtE5XTCNAL
	VfCnS8OwRAdBSOPgX0y4Kes9Xe5KsiGV4Yw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rm0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 11:48:18 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so4046160eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 03:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796039298; x=1796644098; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
        b=BtMpJThlmid3vy32+VbtXKgrQ/va1vH4DaR2F9uNbvFh6vDT/qz+b4OXoQJZ0yUzyk
         UzTFlxqE7zgnBPkM3muva6XsQ1rWoKYatxCrJEA42/N6m2aV2eq4sc2BQrXkKv1e7s6Q
         Psfq29KR7lK/MyBvcsRKurax9B5SVG3lR3k7UcVSBHwDqGBL4ZGD1SZfDtbBCILJRHlc
         wsb6Exe4YxmOwwNviKCTC/Xlt8rn5aIXasxsARgcsHZfUj9cnFl0q7IlHAYfoLM87GCA
         0r3eWkSAfvZaWJOPXy4d3p/VMSf4osEz4Up91PbA4+mOQTPay504TeB7Za+CkDPzUKxi
         9h2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039298; x=1796644098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHpnCDtHD1t3huSENL/jkyQMAHHGD+Yh0IoqsYMmnFA=;
        b=eET6ofx6gh+8E7EpWdtfhLgFY5wH2jLS5umvqcAL+rfzqoR+Y/vbS7keVGMGJk4KAn
         PApscl9R50uFr2NFQwKLXuhF4yRkF5HAyJLmyQQ770v1l151B4qnBlDL+JZ9kvKb4Hch
         GnkXtYstWhvYkzFPRUMlHx+2QArLw85kah8oXWL9Zve/vFNQk/q9FkPVtJFjkbR4PpJP
         MHLGN/gYKLVkH6h8xbTfTdUw/q/WFEu/IcF2KMs0UvA7wuD0X/vmuUr8QRcyJiBPsRWi
         8Ia6H5LmnrrYNxGcj9EB/b+ZWab89BYGyo2SVdZR+j3QcYR9dLT+AAisOsZpruDYunAG
         8raQ==
X-Forwarded-Encrypted: i=1; AL+hErGpyzoVsl/HCxEyy6k8nISwqf0BPa48TfVXc9ekLebZg57Ol2yjx/fldKG7hNadJWgwDxwBdZNh5POHf+9541u0@lists.infradead.org
X-Gm-Message-State: APuU4Z/kdLzZ8yB8ob+JAXNE2s05wG3eunqRyrS6lDxxjMsaJrMTtVI5
	CGWIpaFvvLGxLVBn+hYLkeNbyY929b23WuoSfjBuqdymv3W2PPHDiuVe6UjeFZoQeXKZn6/Njpw
	RkT+zN8NkFxAaNYiOAPS9MJnmpBDaWeY3KD6D5V5IyBJ9Ilgk1z9wNXPL4HN1RI85a2NTahZpBr
	+lsg==
X-Gm-Gg: AZFdTZfPxtn019cvH+pxrCzomi5yONMjloivylWSS0lobGw6iwbUvNmCroItY8sNGHZ
	ifrJ3++qlYYzcaf5DHHITJkgXuSdDTsA87yeVdNcxiYW3ZvhmL71gNpIxuCnb4/lHxjBReVv76z
	LlKoW6r7NsVasNSCre00OaOL6wiDDDIxbEtwXD3ATsrSIZ8/HvzMBOFl8pH6YR1UY5ZUedasZvU
	EmEbLXnrKJWesUbGzBFIowM9eHOk9jykKFR8n62Q1FJQaZQarkKoiUKxU3dDuVZyJiYe8KcWuHy
	Mf0GAJmz8JZL0zT6vKM889j9+ORNdiAopfiwncg5ICcYydjJWIgZwApZ3TDuHu44DCKqmc4SrH3
	2i4gs4qNF5UytZ8hWlsdL3xCYq45Zi04tQFjyl4NnVUfGQuX+1FnlN3PLA4x91VnTC/C1UbJT5r
	RkCc1pkZ79FtDn6pLuBCVPQb4sStekhbFzJAzL
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31648200eec.6.1796039297818;
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31648182eec.6.1796039297333;
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm169244660eec.3.2026.11.30.03.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:48:17 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH 2/5] iommu/qcom: Invalidate the same range on every context bank
Date: Mon, 30 Nov 2026 03:48:10 -0800
Message-Id: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: GYdVweimaENA-lOtcGJpM5t6t0HFLos7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX6cZiz9DV0Ani
 DLXO45LEpyN6v0DOZb6XSWIaNrm2T9IAd6g9RWF+m9/COeSmpRHuCuDo6Hp6hZ7Nk7K7EE9z1sx
 7li5UKavNhNm6ErFZ33mD4lj1xSCTzs=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6283 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=WsxGCc7Tg8e2odjc1tkA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX9hJ+liqjszZe
 8m+m9s3sOa/qibe3Y60WWDJyPQtIsOCyXTM4OmluaNGKXl4gqhkyodAYrjL45jYDWx3G2MWFcrg
 hCHY8Q1oDgs7W6M3p2fqZqvOW5Rv7NEPswTQoIsJ66xY9Yun8WD69MWRTzJ9m5Hhxou/aQpYJl6
 VqUiWayM8NSKWfQVh7mkeSS6LJy1jDaehDJ0bg4QS46Sclj6wKE2l3p0EVje8mL3CFzMLkzPdQZ
 CsQYeK1yz1kK4c7//P6nSe4zVzju8vA6BTERN7Lj/rpPuTPXLIBFjeqNB6aC7xtYeCFygLbpqEo
 A0qJG1EJlRxIsQ/KfaPJgfuJ/RFZqqG8bUCVdRQKfElTkg1FmTlX9koUQdbu8ggdJc7HN9i5qYr
 cS1KJE497uTrtsQFlMkRxRoUC9rTZd6G8oBtuMRH36NqEzXmZqwFT8MC1OlEeAzfOZnZGV5MjDh
 xOfLdxOqK9elEOD4b+Q==
X-Proofpoint-ORIG-GUID: GYdVweimaENA-lOtcGJpM5t6t0HFLos7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_034820_577375_BA2B1444 
X-CRM114-Status: GOOD (  16.36  )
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

qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
domain's fwspec, but updates its iova argument inside the loop: it ORs
the first context's ASID into it and advances it by the invalidated
size. The next context then starts from the end of the range with the
previous ASID masked off and re-ORed, so it invalidates
[iova + size, iova + 2 * size) instead of [iova, iova + size).

A master with more than one context bank therefore keeps stale TLB
entries for the unmapped range on every context but the first, which
allows DMA to reach memory that has already been unmapped.

Use a local address for each context.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..c52e7a9f8233 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -156,12 +156,13 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		size_t s = size;
+		unsigned long addr;
 
-		iova = (iova >> 12) << 12;
-		iova |= ctx->asid;
+		addr = (iova >> 12) << 12;
+		addr |= ctx->asid;
 		do {
-			iommu_writel(ctx, reg, iova);
-			iova += granule;
+			iommu_writel(ctx, reg, addr);
+			addr += granule;
 		} while (s -= granule);
 	}
 }
-- 
2.34.1


