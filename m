Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482D8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 01:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vBGHFVGq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dDeg8sqw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPCutjLS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=; b=vBGHFVGqBmzcv4
	RURKHFcrQA5P2bd7dgV7aE7k4qdsl8nxJPyWZr0bVYtgGDL2tXhEQCSrPdFYIkzWiwz4j8gXFG3Ws
	KX0RaAAok+uMMyJBGKlift2mSZ0zgfF2/xV2vEPgorPpCjstHJa2WGENyJAV8ylgbfriNnlM2/W1O
	DWB+s1nMNa4rc+/f7OmNSvRB0LxKFxYeh+2P8/74W6zg0xTCQ5uN5lP8ea56j+rycQ283Bje4L0YG
	uUM/h7ozz6094b2myAtrVekN3f+5hhoHVNFRAuDMUtzuXr288pvhazqEkP0MKcxEaZ2vorLsShMTB
	Xq9tmopAhbeTrnj3rqbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6kN-0000000Agki-16OB;
	Wed, 09 Dec 2026 01:45:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6kK-0000000Agjx-0iob
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 01:45:29 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90EaJ82291766
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 01:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=; b=dDeg8sqwQMzCzwCp
	EebGKYXnZbbupoGQPv2Pl/Gd0csUY74WzbbNt2vavQXOBwtucQsFVWVupQXi9SNO
	nZCiKdZ3IUWgQUC/7P/qGzgzut9tYL1UETp90caAMQIUu+Br5pYZOQ89yUzt3s5A
	Sx5S005yXgoq25Zntc2O3nmMSUokgCS6iwfClw9LdJ++xQ5wlZu1K6MblU94dQac
	xs6R1zkzUf7dtumlHrNSKwHSExutwj+53hs/u7LsWwWWohbUxVDqt6kLfUZxitaw
	jwr/G4iGcxDWWutqfx+NOMSE1XiirCmZ+zbx+ySaEcFI8aBN14dH7Ir/kxodNGoq
	adPRSw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a88gw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:45:27 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so3278735ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 17:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796780726; x=1797385526; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
        b=TPCutjLSUGLfIpDXcGp4NCVskUFRd51uKSVaVEfvNWEzxn3sg/XyG9E453DGRpPZYS
         i/VAc8SldyTNliCH15pp/L7jOD6VvfkmOIAYZx8lauP8g7KHT2lPL+E2ZRLqHGXwxxQR
         diZ4AliIaqj3IwKom75j85ms4Qhqa8ni5HrNx/itzGb3dUBEwVvldp8bbpYnvQ7fa8HB
         yglVqJUHHMneyOINGjU8jS6Q51rt1+at4TluM5IrOmtUj0im6/Z9mjhoFcRoMruarLpl
         ghcFYSexqpnw7s2pjhN3Kx9WhqUdeWQ5/OJUWXcFHi8D5im44H/Vnvjp8IlsnFnoFEhY
         xpQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780726; x=1797385526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
        b=EEMdtLlaDlDLoUtP+/tdL0ufIKdEI+OIOCZIAlv8v/oXDxhwPfDgl8Sh97HkjflRed
         XbG11d2wO0J93nQ10LtbK3e5jOxFJAUkv2wR5l2gUphAaA9T7hUfSfe3sQqkL09WIQGa
         msNCS0t3ocgCmuk7xMp2h3rSRTDR+LmUBWIoG17GrKhi6vtAK3qmXQobb4EcuGkJf2DD
         kHCrNTpW2jNkZSwSh+5dXyKcnU9SDMoE+hw/79fEPT7NdlScAH5REkE5rPVGPZ5Chfla
         gyi0X2Gw8bdcH+yl8da9fg4b/bNxLVqFEvD0e7KJXKmxKHLva1MIKeFHa9wwd11dx0hs
         Vhjw==
X-Forwarded-Encrypted: i=1; AL+hErH6u6O5yFNso7zSZ+ZZpUrXSynS2RC/cN74Lgpv5xPsHhSbCJruXQOcg3Edxc/2k2HNdTtLKI3dqcyZmt5ILZVN@lists.infradead.org
X-Gm-Message-State: AB4q+uFBhbnsY1bOnuCO7meEQ9q62wAgx4udB1+JeU0xqkiAhwUZ4kyr
	+FisuqItSQQU1trI8JgDskc2j4Sx5vjZj/TFisMRhGTi8qY1SXAzeeTt9bIGSSXAFdKJnuArR7v
	HPXkh44xepOHRGmKenEAnRIrKWCWsCdXGZuijtTNkGmHnbzE4MrXbHfJLcWJNFEUGiLPvkrUW+5
	yI8A==
X-Gm-Gg: AZFdTZfxh3fX+MN+T/o+VQxyo4OOPyqDmWtP+QM21mBTm5WT2s4CSbpYVBSBxAq8AV6
	YqqQCWqtkoORg3cAejj7qd1XFCCorfhYNVzPlGu3eRqI7JCTzzknBlvpRuKXudllL1u9oMwn9aS
	w4T7r8/FIo0CfiobAWqMQQLnSBGtfaZ9jQaZEsRQ5Z9Vw4dXRMddjb2oxvQQv4WVmgrJb/+bL/H
	WTaFuO/PNiEDzvJ2V7T4zGVlWjDrmYUraEM8iIYyzoCQGZ9MXqOkt0Gk/2cBSKeizHf/aeick2T
	P7otj2Xl6QSSieE7O8lOZ6fiZXeLlj0dS3oVXkype+HX4CzyOu/n3zOdftGlAzSowTPAWs9jneG
	qSV2fuw3FAWDKo4hWvwiPS0S3SEzu+8CRrEUHCoH4ZA0IHn9oklCRzIlNgQbM5wNqd+XELNYqyV
	mdRX+2MCaZMLocCrMUXI5cim5RLgV/hmaax7Q=
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr12593205ad.40.1796780726165;
        Tue, 08 Dec 2026 17:45:26 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr12592815ad.40.1796780725691;
        Tue, 08 Dec 2026 17:45:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm4794575ad.16.2026.12.08.17.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:24 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:44:47 +0800
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-add-coresight-nodes-for-eliza-v3-1-27c6c426b49f@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796780714; l=931;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ArTSBd/bxkjIQv1WNpNT2HfPPQSsnkVO47G2pj30KCE=;
 b=iOPG+4rjz/KHUFpDBQIc5w4/Eq5q2vI92uZL78EebfI19HR+3C59MSKz2jC+c3MCnKXYoGGql
 NMCRLvH8DimCzfspOJm6eet+aQ+Y1lX1VHekfj9S+Q4/fjqCTvd0i/V
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18b2b7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iCxfB9uofQ-l6sdUC70A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: MqDBaXGVTi1R6M2Vb64TbUQfeU6gcpco
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX/01umttypzdK
 RpDVf0cfKYpNq0vu54WEYxQSLnmaC0a325CpW3SEZ/CuUa47OyO1qlp+0cThQt55f+IFzC06u+E
 86MY/Lc7WFjmwBJo7xSlGmH4RnJO95ReoHvTmMR6uPfJZWdPQyGtRjtTRjlzX6ZBdFlVEtQHa0W
 cojnSPOkwZ3A9dT6vz2S85QzxmdXMZUFkbEreDplC9RaskFNE7TEEqkpdNOOrC02EV7uDn+uCqW
 IABN32wRrfVRlZy+ekteqyG4DENfu/W0bOQ9gVz70bQetEd9zabkG1ty7HSgcTCfrJhRky7geAT
 8gxrGayur2eOjrGFq6LEpkh7luKZRJhwXKYCS9o8QxnQm55AOk5pWUAVT9YlVZFzpVTy6ju//it
 oUIMmF1RvgpgdRCvMSbLn2qDbqRyF0AAH/bYGwG+EGStNRS/IaKQ14dF5FhRaluSmVHXrIGnzSF
 6e6OIdN0zuxyuS+LT6A==
X-Proofpoint-GUID: MqDBaXGVTi1R6M2Vb64TbUQfeU6gcpco
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX6WRHVOzGs8EP
 a7VjP/7MPDrXGHxRUwH+S8vVaX9u2E43/Mvu5tx5wrMeGxJx3bict+BypfVKUIivHJE0HcTxW8X
 N8xNlRzHfZK3BoWt73Oih0XdFoB4YK8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_174528_341336_E2925221 
X-CRM114-Status: GOOD (  11.83  )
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

The CTCU device for eliza shares the same configurations as SA8775p.
Add a fallback to enable the CTCU for eliza to utilize the compatible
of the SA8775p.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..23b290c097f7 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -29,6 +29,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - qcom,eliza-ctcu
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
               - qcom,qcs8300-ctcu

-- 
2.34.1


