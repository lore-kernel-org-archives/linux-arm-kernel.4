Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC214606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 08:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J2okdH5J;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U6g/On/E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7mub/dQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=; b=J2okdH5Jcsve7u
	NmmUwIHWapqprlJf9+1ZZ4E1XDnp8h4TPsAfddjEwZQGV/VWLYSsFfAufOHJ06M2J/aGRWzlsGi9v
	EZjgqbGcFRlf6hyy41Si18Dwb2QLpW1vu5VdH55DiDNxMbD1MV/HZ8WhRWOzp7VeGtChZUeoLCBb3
	pvW05vA1Wqq+Z/xlC/aP41suKXUhvBACZa+BxQ38ngHGm6yeEkRKYNX/7rHdpTGT6CeIbNvsrWKaT
	/Q/K1fqfAhKH86jhnMxaGMwcc18ksi2gnZUbcKyNBqFqr9NbhyI4bAUoep38BWofpooBC5MXmHG9k
	zC4PFAdK3Zwb70yV6/xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjff-00000000YPW-3Tp9;
	Sun, 27 Dec 2026 08:32:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhjfV-00000000YLO-0XYK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 08:31:56 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vxca3792788
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=; b=U6g/On/Erd96GsPp
	EDA7gZfZafNIRafLIOwUKXUSKfNDR2hwXYqSJ1+1+2AXMpqMLQnMHYDBS9JM1vlo
	+4l59woRoj25SR6cNiDYyqxQvIjgnFdOm6+dI6hG1OeIV7JprwtVwdgfkSxYGBHt
	b5Pcgn2tW6Jp4tSCokmAc4wuRawRoleqSP/2WZoC6tDfEVFAu7OS3QSwC7TEEsOW
	FpjuqJp6aXfoLERpscDhC/sVFV3c+38ZJ17ZwIyRQ3fbHHC8oP+eHEnD70JZAjxe
	vp4jUgRAYPJ9GuyzRdzUxoNiKuRsY9YrbRuqcLSAJ93CKNMSzWYwoO/FKIUAneK2
	b6/L4A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0t3rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 08:31:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9534bc86563so486080785a.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 00:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360312; x=1798965112; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=h7mub/dQxpmH0hTIj0vjZfLpoZnzBqKmTtdBSgbraZpHGz3NGT/AmPSMvVnD3c2hJX
         JRrekSQ1p34sCzONSR9jvwve+yT+gWydxtivZil0RuBGm4pg7ZVSD8K7CK1eYeT36xHH
         BtGY4gVSQ0v0lBHALjFjZNPnZt5DBPPLut77XkOI1gFKLITHqIa6K5QxOdYynKXe/0Dx
         HrLoyUIOLhk8/KzzrzHl9r8NFTXckWUFO5MDu/yOZVXt2UKxjqizRZzPA9pSuenlIFh8
         V8VR89UGYm+/PSb61SGJwMCSxAJTfc+OgK8TO2xEUWSMuiCPTwRb/rf220WFg+Qn9dwT
         /TqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360312; x=1798965112;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NTI3N++h83PCHlpcagvuTzu+ZiVP8JcssoU1OVjyuU=;
        b=fwUhFcOxWLFmp2BQi7o9x0OzqtHX6+dajTPpalZxhKmOIpBVK3azX3nnCx7zoM/49p
         9p1cPQ2TaGZudUNNZ68YEDFAOGqSMNDUlPBPcfmCgzQckFFdWyDaxbteB6QLWv4wdSLA
         6ZhOSewi0RAwCgts9cNzL/CkWTIDCD+j32zI6Oz1eFWcGLeyUykohe8qM7aQRiWMXYek
         xXRCk521YfBpZiU7qyvT6TzJsh3ecTMlwmnmFYrkFWjkqiGHtQkpcxtEnsqL6CJdnF6B
         2535KdjMyiaIM4ZSLCE8bt2Qeg4nqJ7JciEel0tjUvgMdfFq9UEab9bX+T1wwDLHDh7G
         pchA==
X-Forwarded-Encrypted: i=1; AL+hErEdKrBpIpxPCFRkP2kw8GTNhLh90sNq5FPUu7umfvIa1bEu8oC99ma0rfz57rLHzfXSmpLTgEOzYEVXZ56XDW5c@lists.infradead.org
X-Gm-Message-State: AB4q+uG26tpgTv/KLpeAwnecjg4PjMLytvv0WNH7jRDUQgtg9aiPHzcg
	7YM9QnDXlYKm78xDHSra05qPDc+p9k6k+kJamphg2rVXKBxgadVNaf9iP05V1QOhGwmkE8KCClA
	fTrjLQVq6BZp0Yn5pkSY4RZYE4/31Tt/W7yrfiKcZx+HaLNHLwA8pzLsgvBJiv9+S1vSVWusEIQ
	BWDQ==
X-Gm-Gg: AZFdTZfXCNm7xsdT3Rv3tBJXlsPO7QtYA9AVHiO2ISFl7cuN4MoEvrDIb6z1OEwgBsN
	cocNHzfAOSo8BydTKpNopgYdQbosBvQ7N1rcqjRBU7b2KzpH91Of0ADWZV6Tnx64SpNTFJVwDti
	VQNO/SMisgbqOmWw3Aw46KCkiMu85PRMSOhLbgO56N4H59KzpgZwnSBpzTK5Eh6uXGb4zgqzPiw
	pAkmJ/Qk7Sp2Q9SZMUvCsQfMLqSXceYf0rey4R6XS1Qf6zeLMNZ+K40gZC3Im+xk7G13cxMdMZM
	x7DCzOi2a6q2axWJmrc0zKKh3ZR3G1Vyu0FIpHIiWgYvtXxm9AbDbZYu4r4349OTKuN/fjw9CQ+
	M3TfNGkEn7n96rl2wS/n7JLB7PXzK7q7r3l1lJBhleT7jc9tFg20i5ynftenGwtv2B84rHNtBHi
	Hy98KGG29glgKMJ1ZMklWm995j6vAG+OxsGCpS1JVu+2hTOph80iWmF0pmaihg1ZbNSPPmuoBo
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331800985a.81.1798360310903;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a05:620a:8e09:b0:94c:b159:dd2c with SMTP id af79cd13be357-9562d655c8fmr2331798985a.81.1798360310484;
        Sun, 27 Dec 2026 00:31:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:21 +0200
Subject: [PATCH v3 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-sdm845-slpi-v3-3-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2379;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f2+IhgIotBmtUgu1wwhX2iNWpBt5rFrRTRhtT5mNPeE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzfEJnMX0kf/+PPUshwMMOMWCfnYJ+UasI7i
 4emz6t+EUuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3wAKCRCLPIo+Aiko
 1bfVB/4nBeYQ5C24JPEIsOU4j9bB3/SXtYgNvnpZMEoD2+o94CiV6SORCJoZwiICiMeumfRm5UY
 9N11fbRpuH1A/G1JCI110q7z50tOzmXNu14AwSXNHgGi/kuYNipW/OpuVYK9jOoDagst1mgCK2R
 0pWPjUN0CPcEz+9TFCdMmR/jPy9dQa50mfS19KUN3ue/ofMb0dYv0AOEr3c5DdRFIsYTGRbE+p+
 36sVJX/7s3OHEv6k+jZmyuLQdgyn3FZQuR02mL9fC1RMMtMScKWW71+tiMoJ6nx6/hmCBknNKLi
 0Be1dlf/KjOAKzSQ2cpg79tct6KjnwVLZ+mJ+9Fwuo8kIfjp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b30ccf8 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=f63-u-qYtE3WLQOrUl8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXzfZQ6RAHanME
 SxB5418WW/g6dAK0WDSWgRNUIAGVHJgn3wofkA9FZC578FmxLUAwL5vLbdFHkTAlj+Y629T5G/W
 pE3bwfCzHD4ae967FOBl9jhZ8A925843y+DLfXZ4oySi18CaL3IEyn8uDVWrCEfOfqWzbny6PIO
 YRpDbbIGNi9LT+3EuZvCy/1jQdQrCJ9pnu6JkWeur1s+6L4UywfNtzRjgrheRiRfGJyiaonq4Q1
 9eTq1yu1PQbNiDzrhVIL4IswaTAD7w3VRsKHpjUhL19/ByxwJvfiReshs/yYzc45Cj1T0NWNN8v
 12MdcjBAi3A4cszCgIwNZB/4HfJj/CmRq8OGaDD8qeqjPXpMMlVm5NJKhCWTB11D4S2M9E/v7nG
 Ebh+a6SfW/1hXo8JRdGOY/EpM3SRRfj8VyKXMWAJUIVUXxbSIgZk2ci5KC4CzpiQEGCqCV/cePG
 J7ZmCemVmR9ko32M8tQ==
X-Proofpoint-GUID: qg1EqYFwJr9A5UyAy2fgUiu0m2PyNPHQ
X-Proofpoint-ORIG-GUID: qg1EqYFwJr9A5UyAy2fgUiu0m2PyNPHQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX5FJcCgpiijld
 pjvoufNHJC/4ouLZOss6I+EU8uph7OBDV9laMNU72iVReeVjs++KDyaJQB2TiyGohQuFB4fAqZD
 Gkx4n3UmbqrIgrpwK8MDz92TTnygCpY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_003153_397360_57C2CF0D 
X-CRM114-Status: GOOD (  12.79  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

The conditional for the LCX and LMX power domains matched the
compatible as a whole, so wrap it in contains to keep checking the
SC8180X SLPI, and drop the SC8180X SLPI entries the fallback now
covers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml  | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..246795a733ce 100644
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
@@ -103,7 +106,6 @@ allOf:
             enum:
               - qcom,sc8180x-adsp-pas
               - qcom,sc8180x-cdsp-pas
-              - qcom,sc8180x-slpi-pas
               - qcom,sm8150-adsp-pas
               - qcom,sm8150-cdsp-pas
               - qcom,sm8150-slpi-pas
@@ -162,11 +164,11 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sc8180x-slpi-pas
-            - qcom,sm8150-slpi-pas
-            - qcom,sm8250-adsp-pas
-            - qcom,sm8250-slpi-pas
+          contains:
+            enum:
+              - qcom,sm8150-slpi-pas
+              - qcom,sm8250-adsp-pas
+              - qcom,sm8250-slpi-pas
     then:
       properties:
         power-domains:

-- 
2.47.3


