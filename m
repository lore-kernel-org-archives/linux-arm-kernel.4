Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A10606A329
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UDh9Yhts;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnRopBL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K9GE5EqxXG5dSPh7D6jFDueWLhRzAd8DelVKAgzkI0Y=; b=UDh9Yhts4lNJLB
	3ubg2ff9pxTBQz0De1nZzQW87a1QOwo32vFgzjhkgsoGUYDd9wMzEkQrPNOulK0vtySMoUlEcBjnF
	6saApsVPSK+dZcbVQ1rhj/y4+FPB/jBrA9xG4USowj3WNR/AwpLCGXStxprEEc1X+ookLCTBxjZLp
	lkF5oOMaYMU20iZGqX6P3vEfq3CyVmsGv4vMuct7+j6cvoeek9L06rzhoU/cHIncjjdL8G1yDQpCM
	friHFgEW0Bzj5pLYSM0nybkx2uwZsRrAN+tRogdPhtecoZiDZf9Hp6NunRZu4uUIHVGaBGAFCYE6w
	tpSviBL7GlAp2cfbCu3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfEe-0000000Aaj3-0GnD;
	Wed, 02 Dec 2026 07:58:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfEb-0000000AaiY-1fTp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:58:38 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJJs672436;
	Wed, 2 Dec 2026 07:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=K9GE5EqxXG5
	dSPh7D6jFDueWLhRzAd8DelVKAgzkI0Y=; b=RnRopBL+/c5gTGqNIpacXAHDVWi
	n6J2pQS9VBpdvBTWpmiHSm5r6raNGq3l2mxKIatJfpeC04AQ0mWSJQ/fJZoJiK9H
	ZA7EnJgjxR/IWAD8wmv1u90L7VHmpZQy3TlAxDMZMZSPlLAVLkpJORJp811GIuRy
	T5Q9WDNCs1aPIiwRUgHR5BJs8vHTYz6r/yhqEOQd0bavzu4uSff5/MiQSBobm4Oe
	qls2rdombMqa+3flhOj4HRKEgrEK4gAuM4moeOUsvxZ7asy9YBHcMKtAdzAKYif5
	dli1I+Wl4v0pSpphT/y6obwKMjS7H34j86YiWX8Ojf0muepARWH79s1tfiw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ef5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:58:28 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27tD2X1879014;
	Wed, 2 Dec 2026 07:55:13 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-mohis-hyd.qualcomm.com [10.147.253.64])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B27tDxU1878996
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:55:13 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4840500)
	id 871466AE; Wed,  2 Dec 2026 13:25:12 +0530 (+0530)
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Subject: [PATCH v2 3/4] arm64: dts: qcom: shikra: Add q6apm DAI compatible
Date: Wed,  2 Dec 2026 13:25:11 +0530
Message-Id: <20261202075512.3112173-4-mohit.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX9tmqxYlgmDfn
 aCnmwH+rrfR/S9rrQsW5e2w87kzY5jmnwX1hEoR/ddXGKcjEj2Mdn8s7g65/kkxBV9YbiBal0Sq
 7Q+0tcdaZTMiy+TCG4tiMG+IA9qxWqo=
X-Proofpoint-ORIG-GUID: TE-00znYajBLtkCcAX14xrDo-XLe0Ui3
X-Proofpoint-GUID: TE-00znYajBLtkCcAX14xrDo-XLe0Ui3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXwCw6xOp1dR+R
 xTB+qQgzZiqocAa8pariGyLP7212bWyPb7B99xuZGemt3V26rfekbnUQzdgM5tgH1L+F1Cp3pBD
 ufJNg5S45jPr9fCMVDxzKU2SLjtnEJxEmASJuooebne4exIXISR/q5yMvotCllUZNAK+YJ69233
 xJsVmCadn0LWzEJnXaJ8MBPbRV4W23Iu/ZZCf0AhhhT0LQ9TApsZQgAbK/pxJirBodgFcmbbR3m
 0aKbdfybSQ+qpFN3ScXEENViRUj3S7sd3rYJ+FcIs7hqC5JXqLVdOkC/CSA7OvEcLPHzwUS9MBD
 UrHnW7Vu3DyPZ6vIstOO66dsmdxtN6k/D/yjRZktP1ZAtKGiAduzX81d+UNX59/Yhn4Z8qN9imc
 3+4OahlzDdIRfT2wS4ZwjRHNGTxNx3DTLyLViJf3XIevs73O1OY2t8ptv1bi97C4C392izQXS2x
 Baq1SYp1BdWfdEImeZg==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fcfa4 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=5Lo-wh1e_jXiNIEOTl4A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235837_547947_29A2526E 
X-CRM114-Status: GOOD (  13.87  )
X-Spam-Score: -2.7 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Shikra-specific compatible to the q6apm DAI node while retaining
the generic fallback used by the ASoC driver.  The specific compatible
lets arm-smmu-qcom select the identity domain required by the firmware
ABI when the EL2 overlay describes this stream to the SMMU.

The EL2 stream description is part of the prerequisite Shikra EL2
overlay series.

Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 0a95ad5a5582..796d5225d161 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2358,7 +2358,8 @@ q6apmbedai: bedais {
 						};
 
 						q6apmdai: dais {
-							compatible = "qcom,q6apm-dais";
+							compatible = "qcom,shikra-q6apm-dais",
+								     "qcom,q6apm-dais";
 							memory-region = <&audio_heap_mem
 									 &audio_mdsp_carveout_mem>;
 						};
-- 
2.34.1


