Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZPYiYD3q;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XPKYH3ol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=; b=ZPYiYD3qCKEoRY
	W8PmYxwihGucFzFqi+8/lwgVjj7q52Qv4W6wc8lTRKjBof8HkQG+1Y0apAezLZLvG5j+aJJyoKubL
	stEs/DAAT9tpMVikGWPxr2YX3FpMholwIK7T16Cw6FF5H86LeuxH3CPHvrOvXOq6H/HWxBSXK+V20
	SZZF59TbqdeapwNE5IFdq8AezogdpiKd/mGDevLSKMZD5Yej4bMhvVzc4JKLiFiZXXMkggnXSRhgF
	GG5QMBizrrSY+5Qgs5vMAmt6nZCNkBOskvsCKKTCjDCkUFfGqIAT4ZF7DxQbeN3Hdz/q04uq63dGB
	GBzPnPFk15qPHrw9A4Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQG-00000000IBT-0RKb;
	Thu, 17 Dec 2026 19:45:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQA-00000000I8W-4ATm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:45:50 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaMEA1574460
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=; b=D+9Y3bsFAG3EPyrh
	T7K49tkGUAc7Ik4fwXPDbHtkmd0dyfPZmrLvqbC3FV0p8XpcFpBtxwoEQdELJBRi
	pmjtIaEa7Cdru/wTHSyc62xCeDqxlV+Zflj5znoTq8CZlzE8CWi+9oaBe7fYYLpd
	w/USPOgDrvxr5ldVlFNniZWXx9pV9+suzsQNZ0cGZ3lWPNsvYEjVTQXaNFtF0N3P
	nCcMiyV/GunxOeR1IJov8GDbChCpd+xDUySuDKI6xsbZypM6fL/lTF02z0Ymto0W
	DeWX1IqtXHEn+AesCqxqF6oSzpk/TfEdef0MBbrzpE/9Mcf5WPNnqxOFg/o6xHIw
	ceG7Dw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310krn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so242852785a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536745; x=1798141545; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=XPKYH3olRH4IK/WnJBaKna8a0ayfhzUaq1ZyQRb+5cGY2I7iZChxAoIXynOL4Otmbm
         MwkNKJQSAcIeifcU4amQN1lSmIVM9CGaDp+KxFIQu/0mM5Qoe3Pb+t1Yyn6TSD8HLI9P
         rrVDzxv/pT0YySmvgRAuJaGhSwVgUMLeAYb7gJMErXcgY6uPRPW7gDIU1tDVwF/Q2psl
         zcvR0UVSqeTtFEf+1LOHyBEDh2nQgjKdDNl2wDz9MCd1iKp7W/W9xGorrMHuS9N/cvv5
         nq/8nrqKoVCklZRUM0YxMx6wTfPlWRxakuhiqBcEI1oEjBRsKS7jC7IMd/Axi2IQMgvm
         fdVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536745; x=1798141545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=ZwiFOMtBxZn46klRi+Jmg2LK1lpUymDxXhdi4dQNaQMjc24hWO1DQc/Xk//aVPatzA
         Yi8332sML3D1NhHFuW1TR9D61tEcWQ4CPXp78YCki1Fdb//VN8h+Z7RJVHJts7i5YTLz
         ROIo5uduZjx+ahbdqRU3WZDstZIqSVVPKsr8veso/sILuLyeecImUzMuMeC/SSBteSi3
         flRsj/9bl1fd5sfDr6d1s0aAMj90JcSeLQMxYH3WWVtijRS01INHhMQHVv6+i4AUyYAc
         SBRO40AQ53KynwE6XNOlwZlwjjvIrhjx3zHQtLHcY3djR9L9bBPNdICg7lf3EPao4/ZK
         t0EA==
X-Forwarded-Encrypted: i=1; AL+hErFUqJgzjoCfY1u+NPmn6t9lr/ziX6VqcSxF4OgfwWGKUHVF13Vozxho+On4XX7HYyE/oKqkcMh1cRXlMt81yJKh@lists.infradead.org
X-Gm-Message-State: AB4q+uGt/UMgA1nkoYZ6LdAItjrznSiY9//89Hh/OFP7f9sdspNyTEIN
	1HDMPV18pNiWI6wlYupSSEmEoklcJIDig426LSFVD1mNk0IS27PdUmGVTmQb6B6zoVUAS5n6+lP
	Y8TIP7LyT6Qvw4N/3+AYLy32E8cA1AAS5KdQfi9d7MCdotLUjUF2AZJp/BpvPAVAX3lRDgEwajX
	JUIg==
X-Gm-Gg: AZFdTZf7eMxrD7XZSqC8+CbYRwjfPDQFpMxSSVGrANLKTIUpkZfYJW6LF2t5GNuabAR
	9GZHPd3sXc6JKStv+ZzrpTOxdxDF0YdTPYy4TpDe0cy/Hk02ymbVPKQUWsLyYXOHPlbG2bWEHDC
	GV8oqmDac66gQcIWdzTPcS2iQwhWDgri3Yn1Xq1L1jxwx2H1SWmaUefM8mCehiaaUS/wHO+8L9X
	wDj9QzRzDqNrDXgXlJrjhiUgWqFuOz/vW+lGGstwHVuCE+uwutVzoIYnPBIaNNJSAD5h6jtG7ce
	Zsg06pyuMiSeoPjZE79rzriv7VfVOwsWkdKDdE10Ruo4+VKVU78nXMqx0Ekzt1jG5ZKnoPBu8ia
	m3geP1CyTDbyMdoPcrfXxm3jp+8uigL0Axis1EayiaHd9jIfTJcLFm9QRqktSoLDSTu8bAGRria
	eOl2TEj1p2ly157gqdQlCJlQngUjybHAOrppRxxfbBmm9Vh3CRq/IuONFCzGsLtBzLQzN1dokK
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540614385a.7.1797536745397;
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540608785a.7.1797536744837;
        Thu, 17 Dec 2026 11:45:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:31 +0200
Subject: [PATCH v2 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nuOxymRWzGBYWZN3eBrKVV3b7zBmPpu/4iwqWOiE03c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDve4pcB5n7hTD0hvfMdevcf3UxQZAqVX3/Ko
 3JdOui3FJWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1QfAB/4/bYmYYCFQQ6PhL+V1kHseuJeOqvB6R2xJz1j+skFC0/lG1XrdgO3l/z8pdCi5p8A/P6t
 oYNihViq5ur57gU2FEfctbgW3DQV+GP177SeE6N9TiR//CQW7c3veO3u1dAmfTF4TIIIZhclD8Q
 q0/6kdiNBd0XueOZQnkdyJH8cJbr/1UhhKTUpokfvZcyg8xSvdFN3LB+Ijw0T6MEdq6Fty4Hov2
 LzXFTtFqT8qxTP68P2H5XEKSErxGSNt7QXDZX3on8rdG2+gp4Fmry773igRLjcGWXk+oMX4q6Ix
 y83Y/nFzWWld1xgsFP8PDJiHc3U5+pB+j/CQs2KUGQ5V0JCu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX3iIFq+IstNz+
 jUrRYWiRgPzTHA7WvNng3qk24Zm8/YUlf4AVTc8AmyRiMAk1OXA0hiZmWj/AoGfCZ9eFeZwflbx
 dy9LfpZ+Ls3J881HyY2rRjywY/1mCTg=
X-Proofpoint-GUID: fp-8Lse13XwGAFDd0TKL7LYNZ6nUUj2l
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b243bea cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=9dXi-s5FyU_AJc8qIs8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX0ORSHA4ENb6N
 BuJU1AC0TmkUfKyI41mYi19Otfte4qA3tEGaDEwith/HiUBFl0DbqJ4iHT8jwj8Ys4EMy3Da3An
 f1W/Z8tTbje0k9op/RwzIepdVx/Y0yF26J7vYUXtXweXZbWoU/boqlEcW1UEJ5530SIbCpEN0AN
 ci5w9STrm6AKLxzJs194nKLiffMwUJPYVvjywaOZ4wt54vOOiYwLfogFOimPOgoHxY8GjYG1W5w
 bqMFIuxalvl6+AyHfRtnPbOr34hP6nJ+xfyZ0mUbHubceJ3jkW0U0cO74h23rtTi1oeikvB3S3S
 STJn1A6Dbelyq6KIMDnEVR5iy9bv0TTMhLa065bdxwAndbpWE962I6O+FIEg3HQL7wdCo6UmBN2
 u5m0yI62FigfKV1Ld0espF8BYHRfDofKpgS1uXNhgJvUQFeX6iX2jvo+DeeQyf9Z22kNTB0IFnr
 j+netPl5vOoB7xc1hpg==
X-Proofpoint-ORIG-GUID: fp-8Lse13XwGAFDd0TKL7LYNZ6nUUj2l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114548_980122_827A499C 
X-CRM114-Status: GOOD (  13.66  )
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

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..e97059f52585 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas

-- 
2.47.3


