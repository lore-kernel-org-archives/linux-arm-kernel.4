Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6CB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xpayGmyf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lNHdPdnL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIroQ45h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=; b=xpayGmyfqq33As
	ASA/qSj/stJJheD8B9Z/JkYA5Pd/HA+QWurk2Ha5JOO8hiYAhGwLRK8R0YHS/SoKfuCWh4Q4TVTpe
	9KXv+rU+LtSXU/6w1iN5Mwt75njiX6dYe3stDq0m263r4ypHVE0YoyOndtH+pGHWJsUf6pdQ/QAzi
	+G9XesEhk1MSpJVCsm2hm4ZaOEqvm+tHBX3SRiACYpA9ZuOD12qzURatmDdEXKVd8vIQElGlV9WqM
	7rzNxTWkuYLssCb8gcNhJsSL8BMxQF6Q8mfUDvCVuGX90Z8G+WeQ87XL/3ZHbBU0f6mlnwp67PF84
	3ZAbAxeLBWM3cb7ovX9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA31-0000000Boqy-0DjR;
	Wed, 23 Dec 2026 00:17:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2w-0000000Booz-1V4O
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:35 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaLTx3718932
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=; b=lNHdPdnLBqpmeVy3
	mVIv1Adj70XwJH00pnHdO/ZVx77m3Lkycna0hOkzdmoJelZyCH78BB6bOnrj7Cin
	KVKTaW0Jpz/QKPaCatxMKCj8N1g2jZUT2eiZtzunZUYbKYBLan9u7xiRNM25HxXl
	rRXAuOhMl5oP/BqwmYPinAmcENcXzpVvdZRLyw1qgFweMgdnLUZBKJAnvPRzTZlX
	Llmk7CTIWy5Wh4j/yboiOQyXpDY0iXhiL0B/c6DittUsIOVtC2FiAWj5mBC1lqNS
	7AElzFWDiV4JZZME0XmB199vB/j2KMLYTbFlCoArrhZF9strah5HUkjjwwgSe/Di
	kjlm5A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42thh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:33 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9523d235933so181272285a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985052; x=1798589852; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=NIroQ45hS2JXetA9THphNCVroyaO+v+3/22n0sA8UI0XwdxVoiixaeKk2qWvTDF0A9
         gI5b5dS9RhI4VbvfWIuwefevk4kdRNOtRZWiTKW3lkRRjOuNI4ME51t59vfduxiRb3A5
         uzQx3F7sLqjHeYTinWO/9SNvGVSPB8XmU9EJ97iKeWEW8FydG3WYXw2EWnodNsjVjlnQ
         XKABsMj99fNmg1aNeCF+Zv2uGuzWXcOrBMsSuqsD/5D7OPWxwxjSDt+Pe9xFPFUEfWm1
         uigurBcithZjcPr4HAcljYRPZhSX7nSEypN2BTDh9PXGDBlxWC+2F0o5tCZj09hJT/Bs
         NVBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985052; x=1798589852;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9IH0vGEEuT6yfZgt2XLd62gyuiiO4CXY9nBvIgin6ZU=;
        b=RFIpvZneOmAeqSv25VOFHa1Ov9gUM/61iBjUOqGG5I0ntZiiFsSXO3XMVg5XaLWz1+
         sLP5DxoaoeB1PNV90bdrjE5n2pYYapHbkEyRPTrNB8QrddMjqSCGCXlIh6kFNM3Ol0gQ
         moyi2aCH92N+Liwbjds+Hfz7pln+HV/xagqa57x3IZnEK8ah6bHciafeUmTwEyQglgoX
         9EGXh1l7xg35WhtIZCddGNVbyhd3hdbhtpO38ZyqydYLL6pqFf2ZoXea455nY5PdCeaa
         sCY/sRbOPErGlvE2u78NF+lSeou92jjjGYYKCPdJQUGErhwz7rfnPqh6OhsYWj6iGzvD
         QbKw==
X-Forwarded-Encrypted: i=1; AL+hErG6HJovYth7TqdLnq8XVUNKJovMShDtU9pto1qxTFJyySK093q4AnIf26xKD9uCXDgHy6eariV5aGPdC7zv3ZKO@lists.infradead.org
X-Gm-Message-State: AB4q+uFR8u7vUXBJxHUkUp0thkPhzwur95QO+7U6OsF1ng8OyjSmPjnP
	DQ6H9H1LX0PAClBjLbSAGNqtauIIY3L/Mn868SmOlPZuOqcc8BfHYIlF/a8EWdvCWyQTcYnXuOe
	3CG5I/0IMY36djo45pXueQ3imybe6J+4iiNxPY3GSvIdmD/1jCbo8Xb1knQ9oGumyflM/iQdxbr
	Fv+Q==
X-Gm-Gg: AZFdTZc4saMjILE07LzcTmFPQciMYWqxl8gsHoBVNqmVVnd1lof/ph9Ac1kB0N9Y08T
	m/9NRwAs5aba716VaH+3QunIH0M0451Ei2xyEIoBOcoIBQqhJjODirr82SmkDUkZE9ggSFDIxfL
	n1ia3VQFP/VzKN14Q4nMR/qhgMCYoQYomJ07++TMOZ7mSaYaSRgfhZeOMaXiha0meIfJuGY+y86
	J7jpbuOMmJnUu0Sqe7XodYN4PP6Xh54f7Mp+pbLA9sAwzGfU4+puwNXQXtOeOjYQeDU9SxHpaXz
	OAj+kn1WoxdZAb7lw0KOzjWa64BvewYhLIlq4OyV7K89RL3UleeTTyn1Qk95kPdRe8ylqTqQyR2
	l9A5MSmMernNjPaRSt8PI/uD3wNJyZPjb9SSEw16OU7v14pecibDoAe0thsrB7i+jKS0jFF3CcR
	2R15eEPpdQXBYrCCa+NNF59D1UKCHUdkAGMs5vktnTVTEUvBjUjb0Vxnu9fLc1Zz61VokKTHkw
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677438685a.25.1797985052355;
        Tue, 22 Dec 2026 16:17:32 -0800 (PST)
X-Received: by 2002:a05:620a:450b:b0:94d:5ad3:f737 with SMTP id af79cd13be357-9562d1841bamr677433185a.25.1797985051830;
        Tue, 22 Dec 2026 16:17:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:57 +0200
Subject: [PATCH v3 03/19] iommu/qcom: do the secure init before enabling
 any context bank
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-3-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/mPwe3Re7kjkt4Dgi5gME3Wcm4Fz83GxsMYGc+cbyHY=;
 b=kA0DAAoBizyKPgIpKNUByyZiAGsrEv7I/yL/wRoBor2Bki5+AP39Bt81sn5cc2Z9gaRJVyLH4
 IkBMwQAAQoAHRYhBExwhJVcsmNW8LiVf4s8ij4CKSjVBQJrKxL+AAoJEIs8ij4CKSjV5lwH/j5j
 Jp3JW3vs4AXONGIWJePNJ3S7YS+sQGqQpM1g83A0S9bWouxeflghi1UTmm+bmNvtvZKzwiDwzsZ
 OfkUKM9seAp6V19aoQIw4bmBsCve3Wea8j1IASghz2DpsB+gOfc7fHQETzv1HUZUJmkie/Oghid
 Z1ZhejIKNKyO/CT6RSjmt7VmTfdi9LdIdCHP2O7cLPrkmxI4yE9UcR9IKg58AijgyKDq+2+uxAl
 Oej1fwkvUGIcTqCt0UgL/jYVo1EsA+/NkWjUQsOSl7I20cKFt7LrYlWSLifDhA4qS+HhJ0lyW+c
 XhOxAvXGJU2hn5Vjy//nfRZmiPQGeSu1iAoQnRQ=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: fOCjj4mkTBNPzgxZVLpt_Wtk6iwHZiMx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2KXJzbX8PeP2
 LNjQgnYl61/Ly2yaBgvOcrjiJi448J4IAlBmkL7QZY5atJtNp26nMCBEkJ0Byer4DUeWxZT6CHl
 FNmjDCWNxu0qcMxtTBNE33AWdymhFhdclvFh7WtfLx2/6IG4NcyrF/1KWBMwcLjXJHCY9yIE2vM
 YkwUKt9HrFYt1CtYIBDDwnVCgEGJpo2t8/MqIbMUnU/V9tjAODlFE+bz8gb7xpKO+7YTmtPdLl4
 8B9eu7CjpL9zPALLZCfQf9LF375PmILxuS3exUK0e1GMLtVcKqxSLPDJinItuwX4+it5u2MiBgq
 ++BgZed8TNa3VeKvqIFcOwLZTKAyAzFGt+IHtEbqvM6w4VbxN3KxVksgbXBQCTj/7Cg8kgxUqyF
 lpdfoHn5WqOJxYPsDo+QP7CNlKufGMk1/0THg70d5MRMItZN6oVOLBqODoMiugdIF7GO4KGiw6p
 Gx67HZexpOzEG9sDCDA==
X-Proofpoint-ORIG-GUID: fOCjj4mkTBNPzgxZVLpt_Wtk6iwHZiMx
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b131d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=q-q68KgVEASYoFKMSU8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXw/TeSFXXgLJR
 +4FwbLZrHJpaN1RpSKyPzKCnnlL+KlPpxZepb7wiEGKwnMvatb1VauvOcnVo/MTYmktFHSx8a1i
 zvNQcEEbsYdcGKK+1Fu+gMoSWc410ic=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161734_843533_FE04572B 
X-CRM114-Status: GOOD (  19.25  )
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

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Restore the secure configuration of all the context banks first, before
allocating the page tables and programming any of them, so that a
failure leaves no context bank enabled and no domain pointer published.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e2fb0fd22ff 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -238,6 +238,20 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		.iommu_dev	= qcom_iommu->dev,
 	};
 
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->secure_init)
+			continue;
+
+		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
+		if (ret) {
+			dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
+			goto out_unlock;
+		}
+		ctx->secure_init = true;
+	}
+
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
@@ -254,15 +268,6 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
-		if (!ctx->secure_init) {
-			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
-			if (ret) {
-				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
-			}
-			ctx->secure_init = true;
-		}
-
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
 			ctx->domain = domain;

-- 
2.47.3


