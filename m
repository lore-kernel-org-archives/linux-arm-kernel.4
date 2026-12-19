Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD29E606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P/m8MtFd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnuz8nht;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eabSUwZw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=; b=P/m8MtFd9ROS4L
	9XgTa57Pi65tWTqpgJ+ySc9KqR8iDnCrcTmfeL6bSgI1cQZaSxFNPAt3uUqgQJxxoxG0cptOS6Wgf
	eB/kLBvupD2TZM5z7Twi74l2+oEdLP2pQs8o0GKJR0TCu1sLnlol/So95TyYzWlngkrD2BXIMen2T
	TGqI1vpaNegTMPFNtxlJzICliRxzj7fqqrUW43v1nXDjIrngM6rSDjkYWPNhOJipO/Qsr+55R6a/m
	Dz/V+qLgGbfIzzBsAhwmoNBjO/9iM7bHqA9VFRK2DvdNn5bpU4AXGyYVTmhWDRg1c+5/WJO6uzF54
	A568NTYXqYK+ekxHa6UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxE-00000004jpH-1Xft;
	Sat, 19 Dec 2026 11:50:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswR-00000004jOR-3FJ7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:39 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tuLI771838
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=; b=Wnuz8nhtYoLApEeB
	tQN7sDFRNX9fSTg2j2kV1Ti+MsXhri5CS0SyxTCF1hY7av6xbngwBLpenNPAt3os
	ZyeDzJjLh/H/zNefTRZXcfUpQb5pmpVh8N7fe6LahKQld2trYFFk6CAHGJ/6fFMw
	PsxC4a4qSZ/dEP/Vw1am8bTyg9v8Yhhx0xnKdqS2pxNGF8ZY7wiPVFrJdiVDrFkw
	xxz5b20GVePKmMUi+XKaI0aR0gVAeazOG7/TZmR9XuU7A3FF1YmS2yZ7JTrfOFZ2
	NF3x7PUzcRkYcSK5Ory8ic6eFa2js4kJE60f34GV8ioT6Xoxa8qswrabLLY0q0fn
	JUGo2Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes6tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso419663985a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680974; x=1798285774; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
        b=eabSUwZwpZ/WOmL0hUtn1JdipBWooEllXsdYHWh3ytB3tE9ZV6QOjH9oR6Afa8uiBU
         i0ZwwJM2yb/UjoPia5dnTKMGsjxHNJ6a4H7bbtYTP3PQNJulNe9JvaLzpNkWPWm+mu23
         F+rRIyzhan9Av3uE70VgT0wspNN1PUbZNZjcNceCXlWw0lgp/bk2d7bEyPQfopfKeXBC
         B823K4aY53Qxzr1Qq6ITIid7tfRENCDOmyuxsTW/MyhJmSAcV144XxB6v4onpBO7We6S
         utEcSH+CQL5kBth/rCE1qgVcMdpgFKOjG0FFp4rVTC14zVhT6Rf3qR7rzDGE7jdVVeQi
         EdjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680974; x=1798285774;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
        b=lUVO3LgDTpsFgvho4UnRf/vgeRgE1I3bHWc+wa3d3XwKGQQ5Hr89WzOrVACLuFkOJ5
         2cVJap7D0un6rLYYAck/3YNxoFZb2SUEjXuSPdQZgVFELX70wNdcyDRrG8n9AP4hSo3B
         kbUPpVMpheYV6ufj6DMp/aT4QPI0G8iGLAI3s5+naxW/7sm58yvHiccInC7V5c9VMNyY
         fRPBen9aqb0eGN2Wk3RyhGZ8a2IV/xVfRkAimLoDQd72uk/2agPDIyuvTgomWZ+LeIns
         gGLr6peyMYCafOKJi8tvHGBvGJzB0y6Prg6WbD4vWpte77mc5OCp+WrSDKzkiDAj01NB
         Xe5w==
X-Forwarded-Encrypted: i=1; AL+hErG6TirxN0JWJFMRE4ZDjV8r76ghEO79ox5BcMZzO3XLffQI5YKg1ssJx9i//DaDbz5R7GDmv+ayPOgXaOl1hR5G@lists.infradead.org
X-Gm-Message-State: AB4q+uGXrmdOZi4fex1UQe8km+XScJTfBf9abQx5k4QCP9708Lp7c2dK
	kQ9CBT3LkaaN2rVkVFro/eworhbtc7GGPjJdVRko/HkVo/yw3ddX+ncX6gaoRtudXzg9v4TH4F0
	pAO/320s5T/0logWsnyAhYoKh+XVh3of0MBSFxSvkFsnqcWthOBfP0gUnZtUHVEfATZCPmYdDXS
	7mMA==
X-Gm-Gg: AZFdTZcwb6xRcixyeEe75oexMbTmPivWpQclHmVXCVcRulxPwd6J5vMnWw2ISjgI3JF
	8WDP/Ppx+XYFEIbpdBR3+fk+VUQv8KTToCyHnMkzSTkMYntzURpChthidW1mEMGdFzDK+Nmx1oN
	HAszzqlY9dVsqdTdvekV+0M7LfidKEik4m/xBxRkvPRgTeSJRWymR8PgvTHjWEQGfK1oDp3Mp0v
	RA2hmEqKRy8pdxog3LWShz618QQxi32XYcefVKi3ULyXRu5nM6lobRDxHYFOLOyZrcBcVvDjWCy
	m21BpF8ajmgUFdbm3V08whcDfcjvkr1bxnxm9l9EUVFCTVlDmNsg34WEoHJdjwdQ9X1k6qiYJuZ
	yCfqTyeNCBM3YXXn8rMijUkM30+LniIIFcnzkSnx+Hjnrn5RKdqULNqvZV6Qt6UoahRheP4yCBR
	fqENaaN6P/CAMLrjaxfDhUrwZZnYSB51UZgvNQNHZYzXKvkiLPToPsASOgteuqPJVnadu3Nqtz
X-Received: by 2002:a05:620a:f0f:b0:949:7da0:af86 with SMTP id af79cd13be357-9515be6f1b1mr508296985a.10.1797680974101;
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:949:7da0:af86 with SMTP id af79cd13be357-9515be6f1b1mr508294485a.10.1797680973621;
        Sat, 19 Dec 2026 03:49:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:59 +0200
Subject: [PATCH v2 12/18] iommu/qcom: halt the micro-MMU while programming
 context banks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-12-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4754;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OBVqUBwoSGWvif9G/N98BY9PDfJgxbg1psqOdocJQH4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tDWyP0diKV9TljwVaRpxs7qy7eTqvBf1E9
 pouTbd/y+2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1Vx2B/wL7f+vluFY72zWG5u5xP6K+fwgatMNglH7VUGrRIFz1NXQ+4i7u5cfAkoYlejuwsPlfI5
 awwrJJMOnGJep5zwC4kWmHtDR7oz2plCa/xfURRqQzmNa++ul2aTlbUdHiJkqOzzRcvsofMjAqn
 efUSYzGeh/8C5kcUVOka7jH7Z9hUrpWhvBH7jTdj4gnL9GbK2ZPpVqtcGeb957odSu8PS0EJoDB
 aUyMtDtZMc+mEW/9fW9PG6lVD3oRKEKvC9aIMi8fiUYNQZAn5oCmnw87UCx+kyZtuM7KqgKEAEU
 H+WVSIMyodp3poBp1bfst75ROvGbHfA/p7h3aSmuRiOwF/QO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: bO5xBW9FGQZA-Pam4nycvsijQQUF8m48
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX7nxpma3huFy2
 J4PLZH3W6Oa2boXwrYaysua9MW7zXuin8LiIoG6FpW02QX8HQ4YGNiWaAwOPsjm8K3krWfCjuaK
 dqte36hbOq7xoLbos4ega3ha38BkzlAs6uQDB/apBOXK6Vp3iubqHrOVNZYdqfYs9GrB1BKxeT3
 I1KJlS274eR8qDY7BWUwTSckmLqThCyteEQZ/HB9+KdId2DmxTKPGmDP+0aT+z8V+cn/KoxuyCg
 dMkZcK1M1Evd3iPC1lqO5L9BG/tmZKDrgEP9nxiAQ29ikoVl4EUj5CKuojRVxbksDwpFbRVIY3R
 mDIBb66ZBGQSKwGOJN7t/4azhkHam62/3TMlEOpz5o4V6sPhnNJKa5muw3Ocr11nYTjHaTd3M39
 8sHLaV5FHsiTD9cXabg0OOnZ/fIW+BGoE1FPjYHsFYzIt7QbaKL4cyJouFLUgooWja2fEiMUl4P
 vK+4a81jjHPQB0o3xyA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266f4f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: bO5xBW9FGQZA-Pam4nycvsijQQUF8m48
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+PDXpT4G221H
 Nai/Ik1vGrJznLujf8nQ42bByFd0xCjO+mSpGlepnPONmdY/AXJQQprxC6dj0E7QKDsqmVtxDn3
 A98frTjRh/VPS/N97wbCyiE/QoFFi70=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034935_833751_8EB16784 
X-CRM114-Status: GOOD (  21.09  )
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

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, and again on every runtime resume
for instances that have to replay their context bank state after power
collapse. Rewriting SCTLR, TTBR0, TCR and the MAIRs while the micro-MMU
keeps accepting client transactions races the in-flight traffic against
the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance, so serialise the context bank programming around it.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2e4c48028c74..2b0c53d73d8b 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -62,6 +72,8 @@ struct qcom_iommu_dev {
 	void __iomem		*local_base;
 	void __iomem		*global_base;
 	u32			 sec_id;
+	/* serialises the micro-MMU halt around context bank programming */
+	struct mutex		 halt_lock;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -248,9 +260,44 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->halt_lock);
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
+	mutex_lock(&qcom_iommu->halt_lock);
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -275,6 +322,9 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 
 	/* SCTLR */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+
+	qcom_iommu_unhalt(qcom_iommu);
+	mutex_unlock(&qcom_iommu->halt_lock);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -890,6 +940,10 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->dev = dev;
 	qcom_iommu->cfg = of_device_get_match_data(dev);
 
+	ret = devm_mutex_init(dev, &qcom_iommu->halt_lock);
+	if (ret)
+		return ret;
+
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
 		if (qcom_iommu->cfg) {

-- 
2.47.3


