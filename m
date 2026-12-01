Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02F2606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ury3+nL9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dPSLNbQo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J44sb9uB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=ury3+nL9PT7DKU
	Z960giQDGPK/tf57e/NEvSlOVjzCY6pAkU65xqyRW8qE9jt2ceEDH5mEZct8a4ql8T8cE4Knyjq29
	RoMrNroAvX7wf7k2mtctiiY7XW88a6QSK4s0lM884Zp4xlO5eQkVP1BceIDiM/bL/dyBTfMgKO8ls
	SaWlJn6e1J1u3nHZH24hXoJKtJCG9kJbCP5qSXiFK9jjxJK36tI95ZsuSXoGmlzimdgWoVvniUdVY
	SgqQ3HgYt12Qe3Wc9WfXxjSwJnN7fv7RvX4brNj2rQWGu2G/yw4F/dZFZiMWJ0Wuuj6kfyYDXg97R
	QrTKxYP76Enxbuy1CbMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPsb-00000008aqM-1a75;
	Tue, 01 Dec 2026 15:34:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPsK-00000008agN-3m7S
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 15:34:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=dPSLNbQowKUaXMwQ2RzpCJccgV
	CQ6PJpwxroF7w5z1HHWoD+ZkgxoFoFMWQbeh+LI/NxMhGtNiNFV24BOHhRtP5yaloS0j+ZuTCZB1I
	t5fknC0kLSQpmP+/reyeQNXEVZnM39juc+51sL6ZM3oEitxRCj2cqpmuHPT1h6rv4RBcFD7w0oBda
	G/K/2574PQDcmH9MZoD/cygZm/tioa+MdAUtBDkF3qZJTnuPuh++DtGvl4wkQQtPr185jK3mxhsg/
	7R6aYp3ZDj9u8QTMXNepu1q8EXoz2MsVDTHo2Z6IA8Jh1aS51WcWvLBJlFq8pRFOyY0e5nvlboh6c
	Z02mH7/A==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPsF-0000000BC4Z-2sfd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:34:34 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7M2T3650097
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:34:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=hKQxqdGfUpIDEqXR
	lqzVKeP8wrLKlDhMZvDQFRJxO6W/F5G3nAUzTEqiHOUtRVeMW+zeoAiCBmMHhz7A
	tDAQRKJ2eneHlWogmZisxIX7CR9kjuhCcL2zq9mO3zSFJu+I7Pvn6HaR6AhBcJGw
	ctOH52OC91H4+lUpwth0vLa7n3Pl2jovlkLJ1bOMi2q0LFzxu/NdgcwWEgwPXy8V
	LC3/h489m3yqBddCGxKlJZADtqpWkQfaDE1mnTA4Fbf8ZzKbLitWBIbd5xCuVUM/
	MRMAitUrpaoW9c7IfTa22qrevnQEwcL67xFltzxU/d55XHf2+j2FH0iRRretUYeX
	+G9exw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hu12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:34:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so9434856eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139253; x=1796744053; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=J44sb9uBB14FyzTQvW8V7eDqIUYhtcEz7CKjkA0KUH3CvioSkKV8dIaVsQRvX4pR3T
         f6cDiCwu+W34rmezRFah5F/II/JmEBZ2itFMnvrIsGH/h+UMJNjLbrjTWUyHG66Y7fVD
         pkrNZclfSFjbGyeGuCizOHnmA/gsR5OmiDagM3b3N8CEEQ91AOGTp3hXpk9awyz/SPMU
         6mlkfUM45nNQaw0Q13zdKgAymuI9nlVDNKpSx5iophXDVzixFDkJ2HARbQ0BzwU+fRUP
         zzS/MhxnFX1JB7ko48eIpgIBAln1lazV9+CTtTSdmi5TtdOBNRIPPd9gp6TYfPcUbsEt
         htFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139253; x=1796744053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=nOLaHarjeLvNvD1Yh/OjCgEQiDXZFBmMUZN5stN9r8Ux4eoscOguvGYpLqgAVw065l
         iLRJqWhhZV2PQQEphvrcKC2bz1L9ZCK2weIH2wY8lyLelFs/y9i2ya/3W6j0vm+sNkhw
         5A5nbt7M4AX2ZQNAEdQvsPT6U2KR06xlvJdR6zSqumh5pDEZOPvSBVL5ainiM9rjsSKt
         OHaPDkL5yu08bc1h2X+ESxbREkbs/XJWn7NqoZUl6I6UYoF98vYQZDHNBM3db1jSQOvu
         zDwELxujj9/fdk9son2lBUpXfp9dFVyldfoHQiwIrs8MulD6+WbNPDtR+MXpVcXc85sC
         Y85w==
X-Gm-Message-State: APuU4Z/TYxNrCWoHBiabu5aEM9MDhOWmvmgDfq9NDayGXq+FK8iRCwlK
	mKMXTs/e88uFkQ69Qg4V0pfe4/6dmsrgy8Dr5IA9dHFI1FwaJHjzviw0EMPC7J6bdtqk+O1IyAl
	OL+8rZwFaxCZgWi+PYBVfNKJqpa4vAZ5VuomGUxXb/gQqHFzD7JW8Fa1xx1SQLCBOEjOhWSILCm
	oy6K5lGqUvEA==
X-Gm-Gg: AZFdTZeGWtUBG2FNeiRtecbAky7D/rl3rfmZ0VOSmbusyEPsPTqRyR5Ks4YhJHf1DzJ
	URZG3jxPL8+fOF+5qLsoqaMTJcOQ2AnPB2F80rVV/yJ6RbqKlhW0FkzWoz3s6NgKeo4ZkQLO4HT
	zg9cudnMXvPFyppZktVtfajpgT71vjm/GzZ8Nh/idxr0f52vx/uZWrxeROJoLbkZTVWPAF3XKPf
	BYWio8tOzqfVUyklb0zAuNMN48UuwS77XQkQoeJd6XS4IyESYTws7Y61XDMeYyDmEeBXt/ctbqU
	l4ntpLTfYt37YOccZZIEDcck/ScNhcUd/VLm7P3twLsO/sRTD0nvsX20nZDEP8H5I/+DoZinKxy
	MiJ5f5GXmLbvWennWIiBuMoubgIMVqmr4/Os7N+1e+C0lF021cWqwnJcsOApB+0quHn/ZG+Nozy
	bRAstd
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606967eec.18.1796139252730;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606938eec.18.1796139252053;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:11 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:50 +0530
Subject: [PATCH v5 20/21] arm64: dts: qcom: sar2130p: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-20-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1172;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=l9tXhIqTJ4SJRM+WSSD6H6krfnTBmahV9r2gL0Ndhcw=;
 b=KNw3OUNSuQbasHcnf6ryrEaybGnFAJzssZCqLRHCXCu+vFhoQZ+9amJvkDb0CplAvQNw6fcYO
 e7QWNQhE51KAlXGDGUdW3umF1zs7GKQ4u00kfg7BayrS+VzOpMy1Y42
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: OIKa6VvIYFlhbeB3WXbKvXD2NBQr_n8L
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ee904 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BzZyaU2VGnUrTJno3XcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4QDCpmlkaAte
 x9+0GpydZfGzn0K2mNJDkGcTLnPcLewVHrANq8DOW/PNx2fOmTCgCAxSUUAQsT/EemenXvrkcBG
 SA5angfhS01VOubcWIj7z4hjV7oQhM8=
X-Proofpoint-GUID: OIKa6VvIYFlhbeB3WXbKvXD2NBQr_n8L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2YYF49b7nq10
 lTiUX5l5IMa+RRId4IgsOy93+dVDruAoDxmKJYsjRK+xJFw1OSn6yUGqRZsW4Q3fB8J+bqMQUtG
 nqJWn4V9YT6ngIhuBq90oA2K9cB37mFwAnDPDKoCV5a4mAxmwZ+xzyDKyTfoDZ5jbv91LxNQw06
 EReSQa/xN3A5Le8xz7Jkazlj6Wn9VE9QV4yLn6ZBTJ+oT6ZAwrgHrCN+yGfCcL53ubJqugzEKpR
 oOmiL48tFjDZgHLZgvqBwn/BnPEVigYDz/KwF2h1QuoSdF3B+/5PdW9rcxvlf0687Q7zqDn0Qjw
 v2JJ3BxCQoenAlED2Od9XWC8ycuXm+ejUklrD8nlBAt+Cn5m0bDxZGXET0Sz/5NJ1ZGfLpOeguN
 wQln1pll70c83xvhzMBWeKHpmixSutowyq8OAo5KeueP9DiMAiL3ai5/sjWAr3gO94vvON0WNgu
 ynIUfjA7sLzlO92lTug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153431_976107_675E7E4E 
X-CRM114-Status: GOOD (  14.53  )
X-Spam-Score: -0.9 (/)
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

On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..950fb83f26db 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1857,6 +1857,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1


