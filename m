Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767A2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vntdt9p0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm55Ix57;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7bH8NEo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=; b=vntdt9p0CAJLsKWIIeEv8ho/Kg
	5eeyg9J4CtLCmQoo+iddG4RL+wpyTcZusskrlBktMUt3cGfoqFi1kIICljSYY7Y/EIr9ntJaQO31Q
	jtkrTlAH9ShDe5c1ProO/TLCTV3lDJ5Of6PTyJ0d96ixNN3waRvs/woo1Qafau9CRVv6NApXAPlfB
	ONLGJa2bBDeCUn7yAzQUJH3XOE8hJAKzsbUabWs0W9gOkVoJRr4zG26isXZBesz/U3K2kDimOtYBi
	stXktpEv57chbGCqWHlL+rCG6cnnoKH6vCA8nmduxKGGae5ri5Y8j0MF305xGTHE29D0OZ+Axupk6
	ipuiMLBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8sV-0000000GRIu-2fZL;
	Thu, 17 Dec 2026 10:38:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8sT-0000000GRIK-06Ey
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:38:26 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAH1Pp238096
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqM
	zTJXae4Y=; b=Tm55Ix571SEm7/XfB7NsTZR5WTuSCWk7ZDlw1IY6A8+9eZmDyzy
	iU9K5qTaeru9jN3Z9JAy/3V1X5vtgW5OEysCx+OyAuOksAmsbFwU1/440C+T4Vy5
	MhScgx30dt8nRf/5ORfXBwc0USgljLVKz2ZCQvLEYOmUc1fuYmVdG09P1dDYbnyL
	bTTOsJlhmfza9D4StcAPeWjT3IKhGhnn8cPpywYAyjCTLWoPZ4aYuvcLoOPmSh0g
	noJFdd57EqY+rOs5dbxJbCVOMfMJehv2ZYfNf6lHtWjdOxurgt6+QGzYI+ldk8mJ
	vxvWDhnoKdWXE4sKz2HgSE+iItwLmMPrtsw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr2d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:38:23 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so861199eec.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 02:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503903; x=1798108703; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
        b=I7bH8NEoSUExPv2SVk7UJrFkLiV8qcTR24O3MMxZ5ZEZ4cFwePsPk6sIWsNT9TAK2n
         LMs4C81ZJSfrfRAufOrYKhDpsesH6llQW5r9AQWyqIPLEtxy0HRQDph0o1RHbxpMCn4n
         dCzQvydMDnMUq9axLxMuUV3N34g2fjbzJ0KouMUAIm9smV/bfILb7vS+jT3XmM+s6jK3
         M5oyPWkTqUDsJb+M4r5fhUJHlRTHEqmTtIeUMB3r3/k4G7WmShiuw7CYIAKoFIPRXly0
         oIqh/EG2dOg9I0gjW8u5NbxCvWuQMzOpJc3oxBLPzvSg/7htK6rNt9DZUJO1YnpDMO+d
         V5MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503903; x=1798108703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
        b=P6torj1Gr5cr1BVrUjNjrTClZclw5cTym/LvqWx2aXIULtFbTOsqBjjJsFD6nbDnvZ
         l2yNJbDlG3S6gz7x8SkRbNL7inEzbEw7leUrsDwgtdAPLrOwgWUKKTRcO85vNpiHbfz9
         jX089g7GU/pvs+5VH5U6jmAAalH0XbenKPzCXAQc/LTSPF6+zSkAUVTibh2ncsQtNKza
         YYQSa69kGsLPuFn82dIIiBIQBR2wlIgk6vgDke48Qdgv70MuBw8xz1z7WXAWOZlLt8uQ
         4IHg1F7x+gRcXBJ2Q5toDuaHuFttOVLp0WINsC6UpmuOXwNQcBACbsbSdBkYPD64pl2N
         iaxg==
X-Forwarded-Encrypted: i=1; AL+hErF6D/l5mdyXd4Dim+rQYnmNSSXjsXvTncxpvUkPAB88azZQijC1pS79V0F9oVs95j4ue2/HBd8pFML5nBswf+CO@lists.infradead.org
X-Gm-Message-State: AB4q+uGLTxUItVWmnO9Glu411mpJ6tsMcoAjbLDf/eSx5wdmjJGuNLso
	WgCLhWVWqTL/ALiZQAOLxCKN4s6kGSpkgzQdo/S953lQ6q55U5xwnrxm1FVT1muNv74vo9jkizH
	3xAk1cdVouwa2pChMDIeBQxJtgY8XocuUCyW7cgf2o5xv2DG54Kw6F2Paero0taT8+VGIbxIjs/
	Z7vg==
X-Gm-Gg: AZFdTZfix9uDkSVUXHq8KSHqnl/1MaygmDajm6KDaHW81jbDUFY3/OQcbjuVxMJrawK
	hJd8LSYrEbJMfWFbPzZtfymow87rxtzwlgbmLJQ0Og+NXQ6bLjjTQAZp2n7WXGcxpusuzCVa78w
	AS3ni6CMHZ2k6J7RpAGEmXq1Rbn1a1muH3gD4VrwXnH0GXv6d6EVWPiWwlU0O7S+KLSdjDzGuRI
	eJ9+HKCta3vPUwmBx9+cpmWcVC7kDzmUItYb9+2wpLGVAA490VwEH/7ljDKKgCMoHJByW11gTMG
	+XQ8iRFFfP1iRkAhln3i2z+36+113pHH3gGOFBw0mtBKgDkRl0dJExbb7dm35mH/xeJWDP/Sx0q
	9ZUyCyklwcRgib5OoQFm91u1NqWRbwRK/ZnrnlF+h0A2A4BHkrIxxAMnTilFZy6u17GqzcMkZ6z
	bLygGsZzFS2w0KfRK5ZxpdjGTTX17wgNtU6fixQUqMb558ksPr
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr1202303eec.31.1797503902911;
        Thu, 17 Dec 2026 02:38:22 -0800 (PST)
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr1202272eec.31.1797503902202;
        Thu, 17 Dec 2026 02:38:22 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm21493606eec.9.2026.12.17.02.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:38:21 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, rajendra.nayak@oss.qualcomm.com,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/qcom: Undo the programmed contexts when domain init fails
Date: Thu, 17 Dec 2026 02:37:57 -0800
Message-Id: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX+m1hP4k/uVmH
 j5SCQBt15yPWmBdSSAqPicXLC9fKMxoW+5CYcKpW1CKtfQ6kPi3DoiAh3afMkXqi2KdAOwgrLQt
 zIunCSuWsHzfOGBzjAuDTUyKtyc00kM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1/P00BnJ4kw3
 qNQux6V4SYSC0r2mNTkeITl2dQfvoPtF03NLu0YQeCsV7cFgcsgWv6VzJzj9BtQ31UXx6O0lDRn
 zhvPUSAZ+dVmWXSRPHtvWf4IcE3SBk5Gv8Zi7uYctF7qB6OPSX2b8MVspTPSEc0CkLHh0Nhkz/B
 EmedlQeJgW2tPyryWIyAa6pwbQguQw+QcpJhrIJlFRz7FPF1ugaRqwjy0VlmUv5E2zKtUYPLKur
 wYKjvfba1k0SAiX3D9LFOUursBks1RtH8iwESJ3kOpvorS8S/CIeC3KL3KYZ6Bx7ufHBpBXmXZh
 oDKsegI7ectXIckAkvE745PbgEz+ifq/44KEiEp8S05ou5keZ4AGgd5Aqz+poOdlqIEWKLSugfE
 8b2cedL+XR5+pxJ9HwoKgq/YNCIr+gtwgSpBuk/XzlKju8OxY7pseK/OeeA6hIUKC64jBuuOWSY
 rHTZlMCMSxZJxzstPoA==
X-Proofpoint-GUID: LhTVslzIp0cAcGe17NAJDLaxtl3Q3BSc
X-Proofpoint-ORIG-GUID: LhTVslzIp0cAcGe17NAJDLaxtl3Q3BSc
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23bb9f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=UxMjNYCKWrB1EWhFOVcA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_023825_064501_CB0D419C 
X-CRM114-Status: GOOD (  14.55  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_iommu_init_domain() enables the domain's context banks one by one.
If qcom_scm_restore_sec_cfg() fails for a later context, the error path
frees the page tables and clears qcom_domain->iommu, but the earlier
contexts are left enabled with TTBR0 pointing at the freed tables and
with ctx->domain still set. The hardware can then walk freed memory,
and a later attach sees a stale ctx->domain.

Disable the contexts that were already programmed and clear their
domain pointer before freeing the page tables.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index e5af6de4bda4..4652029e75a3 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -257,7 +257,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_unwind_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -313,6 +313,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_unwind_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
+	free_io_pgtable_ops(pgtbl_ops);
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;
-- 
2.34.1


