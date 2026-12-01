Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2AF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlcKf330;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnCDIuK6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aVe4cIde
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=; b=SlcKf330jyDNoa
	oCAZXf66Px5eLJV7aSOBMnGM/m9Sn/k+JOu+dy+M2g/3YXMXTMnT/t1URjCjald/WAiXXVNrOY4wx
	C9lEdmSpUkMtimsNIu5VAN8SdTT7diwwEePeRdZ+zPEv682EXRfiFYauS3eZnZcQ9R0cg2OSGkzAg
	tETMD0bbAAJ2+qrH9kM1YWmNiw6FMTnzqrBJcvKu7UW+KlciA5Z74284Qce8/mAJYpWvyn7NzeOZc
	MV/EWdpdgDQejupaiRYk2a4IGYgNhYeWmHnFKW1WR6tVLwju7gsPWJ6mEhQPG1OfPcBNlCuW4hWwd
	BscyPSAPexZ4CRnarm9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPs6-00000008aX0-21AO;
	Tue, 01 Dec 2026 15:34:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPrm-00000008aL9-1wSb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:34:10 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78L92749451
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:34:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=; b=hnCDIuK6/Z87sFvi
	5h0JXZMK56ctpUcKqcUtMwbwMdyL5cask+gzN2bh6lf5UkFgNuZlF8olIPGNwQGW
	2+UA7OjSX0W4LfiUcIvUwRFfiDRcYaveqP4k6FmX8ybUcnLTjRZ7+FtwGdcXun91
	Nm1mLDrzeE38qvKVXytgsh7AnW71QYQIHigSlwZmnXQSYE6eIIsnJHA1pjC5ebbn
	qt0kv9JfqUF1uuY4EmoJQ1pwbIo9s8rh49Y/Fqe6iUajqZHW1PPVl4pjyhfMrmTb
	oFo8qKOq1X484aA/ZJT6Y2LwyZVmpu07lqXA/gkC9mv8uvomEth+8z9KsW3NR3V/
	UPFe5Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33ewm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:34:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so17344728eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139240; x=1796744040; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
        b=aVe4cIdeqbk/gK+vnqCYg1O896Iw+Xo7s2sNlCnOd2/7dcUtonC7+hyHqtCI3w3qwv
         xV5EFd6WKixpSL6xuz2Lkx1CpiyuLz0BFazDn4Q+QJaNTQvFZrW8pfypU4XJSoDLKn7I
         v9zNpFM4oldGpbSWeUTwYtnps+uL5LuFcXMXyvLl5YU9nS0OxdtEbKdebJvpDI4AScWh
         TTBCgvt0KcBXqQHWrDdEKRqJ+igj+N6IN+kC9ReMRzrRCBc97lcDccNaCRXXyxZY250s
         afgnLAMEsgQS4P8xXYTlCcyRb3b98tI51zcyE+SdRSTIW6vM0wQW/n4XSDh09v8mnCdR
         wYTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139240; x=1796744040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8JbMvfJFgeo1PyN5mTaDAJEYiI8f7wxRYrbvz9h2OE=;
        b=Qd+sCrCigbFd40iQmrhlN5YOXcK7wuZfjNcTQ+KssZ7yttGd31hjv7fhbdAcrDzW8J
         /EaLIwJkVf89IUEgdKc5xfY/cQStlvNBHvWce/FP5P9aEFSB0fyoXOTaYd1rP7/CcGkj
         4D+lT/DayM60wdqxBXGBoMxjr0ZWXj5n6bJFd29OLLk8x41cQ12fwvus9yjS4TAciooV
         rm0ylthggKy0SGjcjLk3jEfEMpC/soyD4Vxkk2v4WP4Sc8YO5xC24cVcIMWEfmIPl0c0
         9MXnmshFBdlJMyRZsLoY7uxRwA1C20YENXPZal86HZ0fIVDI9N4XagYzGOfSHdgcVDgW
         53DA==
X-Gm-Message-State: APuU4Z8w7Hk08TcKiTOx41x4FU2veX92fuoegpTZBfGaQZHbrRcQ0fAB
	DIwNwGjRHPR1V94EMBfPzRXP021tSBNuEvDI29kqnvicPpNp42BX9uBnFPbVgVAG+b3zSsfQI3t
	GDKeZ/wtOAivIu4oKmrrbsABoOmBLpYhCZxow662gxnmvRaS/Zk1gFaYDRlDx/vhShG6Q6GiytK
	mlRA==
X-Gm-Gg: AZFdTZcYXR/JZJ/GE0ncNP01hYXUlSimABnB48gwdIlUiCtxOFKRSA/JvsxIp7o+cHu
	uTVWeLmm9EIwAJupC8MKpTH24Dcg8SgfKOtVWxqPl55v/ZBXBLf8lv1sco7rZjS43nPQsYoWWzb
	P0cgCYAlhK8lshFYr7q1NxbtIq0UncALNRCZZIN4KGjIcaBjZce+gKauvGTEJ36OsSqN1D9i8uf
	nuci869wXQFvWP77+OWS8JtYSJJO/Ua+MyIG5LTWzHvl6y7MlzCXDsx54wNy1xQsCWQvZMbDGk6
	t2p3xFzEdZTYSXLQHlB8cmNSplV2IkEQFkltgEN4/rp6zFIuOYo9KUKZU5UJajt4CTZNCksLhh0
	5cqbT/Ol7Gp3NofCP/WflDm6yKq8gl9CNxScjC/HEXc3fhxq2ZvBgl4BiptH3IFAh1lkUraeZmq
	eYZdKO
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr32833019eec.37.1796139240157;
        Tue, 01 Dec 2026 07:34:00 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr32832960eec.37.1796139239048;
        Tue, 01 Dec 2026 07:33:59 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:58 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:48 +0530
Subject: [PATCH v5 18/21] arm64: dts: qcom: milos: Add GEM_NOC interconnect
 for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-18-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=cf1CPEmQqM5FYBqHfXhwmtWZwC7LAXicX/FhEgWg0oM=;
 b=/t8tnnFAk9Kkc6L9ualDfYAtVJRvBTM0hBvlXuKETLSCuFvU3tQ739Zpe5Dz9ju5l4K64IsVB
 MNC2+ZEaDzsCa94flsHwySIvZkMtGQ2GgUOFiziVDrHyeIxsljSo5AJ
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: CjQTHqYzcdLdFxtgoUDV1MH3Asy0iKVd
X-Proofpoint-GUID: CjQTHqYzcdLdFxtgoUDV1MH3Asy0iKVd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX90sVJbtbPuL9
 DvFe8S+H/g2FHb7r4nTKVjxagYYMFNPJq/BWktAWlBPNvWfW+H+BdsuPIohnDmAHfqK7yukPT+K
 nTaYJ9/wuILLu5aahAiNvWcKExJMIHKRVrytSn5pcQzZ5LQkZlbAHD4PPBKHr/Jk9VC4OhVF2a2
 7DmlsdCRXXkeIk3Hw04lkti+f73zyObIwb14Q+c0joa/FUzPC9F5XTtJ6CFn6D027xVN/XQUGUt
 Nh1iGbLWS0C4rjUiZOUdUvLBtcZ+swEJdazQbCSirJD6BwNT/8PRLXmVepUrmXIMq79mCIRkFtw
 FNAtgXTZWjvij4KJmnVWyTOQg8p3HNINBfuK5cIQ04C4gXwjJFE8bNjC/gCZ8rK/kLYvpnCpZkY
 DBWeB1JkHo+NySrc1Fm3eap3Rtc9Jyj5dVi5yk6cBIMstez8JhdGYDCFJA+MyMJsw5amnb51fUq
 fSpUQt4h3jlUBzbkv0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXw/4WhEUenlKE
 2lGV3biNkvxC2Bftn6FKep/ZsZeX4loZ5BRxQaP/g8TK+/tYYUQcK548Q6AdzS4m5OuppGQTDW4
 iYtU6wTnpnOBuz47CNiCCWgkKd3iy08=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee8e9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iSr-qRAn3DWi8jR0IaQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073404_874469_94D004A2 
X-CRM114-Status: GOOD (  13.07  )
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

On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/milos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/milos.dtsi b/arch/arm64/boot/dts/qcom/milos.dtsi
index 9cae93b6a610..49ea0a8759f3 100644
--- a/arch/arm64/boot/dts/qcom/milos.dtsi
+++ b/arch/arm64/boot/dts/qcom/milos.dtsi
@@ -1988,6 +1988,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1


