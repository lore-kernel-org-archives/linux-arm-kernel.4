Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9663F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 12:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRkqbadi;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jicOvzhK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5ruGq8H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=; b=nRkqbadibWS2vY
	4wTOUag0SDSAko8wCFrNggyS8DNDIkAuZ4ddZoanyuX66HCvl4eO8/r74kqvX6FoSVKqHsqb+YmCK
	BkQPwI8TBidpLKhJyWlkjKY3aVLqtUmZgNV2u+kX0YdCG5fPxIRFcnq7NUSroiA5iwmMjdvGnVbwY
	PdH6bPBBcVXWWOUJJl4UUtons4nedb5MAKU70oocdhgp/wZnyq1dC5S+P2XYgXnhsQAfT9b1AN4bA
	usrTsidBrjHLXqor7JaW7egM9tf5yTXpjW7/Z6hXj6mm8SZR5+avkFS1EAv6bjewGQp8+NdFF+MID
	wqGGVywqgW8MBfPUbfnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesxD-00000004joa-3wrA;
	Sat, 19 Dec 2026 11:50:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeswN-00000004jK8-2ROy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:34 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tmEb3004125
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=; b=jicOvzhK0gpkxFFG
	vv83OGHhQbHQgIHGuKHHuEm6CEwM3+FJ8Y49+/mjjMPD+XrK6cCjDq9zK32++5nW
	3ZtVoenjfqnSVuHF1AOWbW0YbU2+XXsjogGp67WsUQf5P8FKUDbPxyD4Mm5rfBuv
	iS7InFGhcTTIncrRRoyjAYHjWzk9nzck8c67NmRVulYmS1IUoycSaHaeMH+RSiyz
	XK28ialkACGkWLJ8nuBZfP7uidswNkNcwF1NqQJaSsvm3W4u8B1IWTW/2+08R40R
	eF6RWTb2OhCyC/l0UMutl2DtxNDl08b6B+TyFiRV7qwf8MhMSGPlEtoZMnPIkdfC
	7PLbzg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm4k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d3232fso516574585a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680970; x=1798285770; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
        b=Z5ruGq8HArKx3pK+1kF/6Z15f0mvpnNK9BH0Vq3FjP6luM+uyK5JM2rh/elRPr9uc3
         bHeqGXg+MAbYq7MVERSflRw+r+nLRfaIJcBqYanFekGoQ+2TEtX0rcKg5LHJNb66eOPA
         21DjNKUdBlrt/dUUht1gFqqBjtmnVnaUjfDUOog7xACNOtI07gBcmQtuAlMylMTmSpD+
         MjsFFeNrrcKVL7UXFjISHSC+ps7dYbUgbh1A6YhGoOihA+3UDL0ImgovSybrOLD+ltvT
         V7paaT3mUsx58DY/WZyvYd4ThTFXZtbo7dC76qSKh3kdyK3KMqI5m784HMQnnr0/AoIC
         L7Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680970; x=1798285770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=loGDcaIK3hNL0d9I/GLcsYhBN84MOUOMCDAFUy/7jLI=;
        b=esXkxxeNu2vtoS4fWRk3nbukaXAO/nnrxH7QBb7UqJnPhXkHTFhQf8I/+AZu/JmSJ4
         A0u4NDM+9ksC+cZNOaSCmx3l1wND6wxT2z0AmRW7UP9UJKjvUixCsAI5fDP8dC4kLCaa
         W1F1TRupFkW/+lgeV6oAy1dCw7uu1fDo5HwhDbGbFMPmp8JW1yNqLC7yKDb86EkUHLol
         jyt9DXQyfiLUte6x9fHQ2PRWzYTGSYYl+gA+n/Uc9YOIHYHumwe9l9b/OOH9+u5z4bg+
         CrNKt9qQPXr6BOWwf7sP9ew8NXKzvWgxFoUUt8QA+ebHFfn/1NwJfhqpthfLyEFeOzaY
         PGQA==
X-Forwarded-Encrypted: i=1; AL+hErH7ByLB2IEXjdhviV6xob43xohcVNGlXnJfbQLROTUPBycUwDHa5+FOvilhtrCRCdAIWupnlQrYSbZlZr0m8yTu@lists.infradead.org
X-Gm-Message-State: AB4q+uGxCSVS27iH5iGWyU+BdWHhMmlra1okf3iBSpeoSKRm11mE7GBh
	MPmHEhtIdlsSQlO0A7WNJY3L0vHQhMbgOE15dbPuxIs+e7QAzI4bRVuBwm9OYIOjCZ+8ai+6q2j
	trE3ETq0U682GJGSEBLNsAmPkxhglmeuUgpU8MoRE619C/qYZQHsTpCqYlq2AekDTxO2TJG0hKa
	1knA==
X-Gm-Gg: AZFdTZcx49b+ZCv56cna5B0HN9JoIXvk9vi0KyD1sQswrpSsVpkDizyIgQE8sUGHUCv
	FPrMghXyA/DbZPryZypmvmpDkWTGlm+VehJajwKh51GweEJ6uWN9DOJ9DBYcEVatBhtfWagy+0k
	KSSqft9bKGbQAGqTUD1p5S8JK1Af19atwEBKkey25IhAttRn901nSb9aBfKckOOZ7Yge3kY2vo9
	k+OX1HO4S9fJ9dmVFHr6n6i+oTxZbfzSQjEH8PF749C4ZPetxQ/hFDAUKz4Rg35nIyg2zgAW/sk
	bThSKW1jnhSgBXcDqr51pMYyd7KQjBkGt4DK6xTYsXJ3GshT+x/TXpLabMqoBWUs9v6TScpynwI
	YgtFgC0JG2Lz4vt59kFDT3bLH9QH2w6aM+fbygxLt9mgU8qa6ri46KJ1j/CiRkrsujB71wwIYFE
	2GC4IaggAAbUQhQTI2sQrwQfk64yvJ/2GG1NGd+Qz2+kdYFGwpU2/7aLAGXINaZXc//pCbe7Hj
X-Received: by 2002:a05:620a:408e:b0:94a:60b0:c36c with SMTP id af79cd13be357-951ded580c2mr250671085a.77.1797680969879;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
X-Received: by 2002:a05:620a:408e:b0:94a:60b0:c36c with SMTP id af79cd13be357-951ded580c2mr250666285a.77.1797680969356;
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:57 +0200
Subject: [PATCH v2 10/18] iommu/qcom: handle the SMMU global register space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-10-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4044;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=91Se8dVJx4rt8aAMs7OpVDBJHmBY8lh4kHkfijC/hyo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8sHLjkfsSuaKhJVz6wAfrtKZvG4V5YdnW+E
 wqnZpnbEgqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLAAKCRCLPIo+Aiko
 1b9dB/0Yh2jxCXZq9Nu2sPsWJVEtLsysNGwvH8d2U9sOP0iEhgcbo+HoLr0B4I//R89LF+J44B+
 v4maDwOERUs3kl3OphTBkV9yYGUH+VAhgdAt7e0Cgxh9n2loGIS97BLzvoH64xlQQrjDxh73bYw
 /ZPpTzMlVmzD8N5oFLYVzE9ClggOhfk30QgWhp7VzeJukvnvK07sTzH8MLIR7gx5jiUSzoUIgN4
 iMt3+ijqnOgJcx04jRC/aYo4fRsxqnOloD/OQ2jv+tLcLKsrVIMWObLDNNDe5mVgvJLwv84/yMj
 G6hD0KLOXYm/QGhDInqpIXEweOuy1LnbzUqmC3ViZAsKJvr5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX4ofh7a3r/G4g
 YsLAMtlyFqIVS3oxNzbOzpVGQyagjlkASAghzCny9ToAiUX+ENwiUistKMy043Ij6G6vF7M2yTP
 MgT395z/5uU1jWPtaRF/G4y2p2p/cEA=
X-Proofpoint-GUID: b7R3W4UhPDvX5eZUbrXgAZ1UjxX0z14P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX8rHpLPxFA9FR
 j+veyGfTZkadW4JdcH/UkaMn37siFe/oe+V5Rs5xf7Bz12pJ3xQxAWoW+g0cs51IzLDgsUMzsrD
 mtcLVcl6SrpnbKA5Cd2Y2nOXnmaSwDrpZ+ELoluUb/GwxL9AK067xUoaau9D3ZghTRrnmhwrHuz
 y4pIMRWBfgyz+2fxaziqVC7c6x4AKtRTpf6WwVDyJvtS4d6ssXtcKLj3rHHWxaULjcT9VOURIR7
 EipFkrPi/9DhrEmZD0SSF4LQrkdR6QnzuIjw1kPw/wzmV34AI53Q/1WSR80tS92uv4LoQOvRNej
 Q3LSf77i5gNtZU/dMXidlCVEYosUn9aMr6o6oqW7jC1uJoKFLhHVqQANMs91Fz6+ufy7/T62n1j
 DsXENPl7njz2HWABe6BxtPBpCsm9vczTKSypAcNT27W1s/OoBkHerxsL4YYlCJaVJyV91lC/kRf
 2+FIg7gSRi6Y2Ya5LKA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f4b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=sZGz_C5cgmtgAgCna-IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: b7R3W4UhPDvX5eZUbrXgAZ1UjxX0z14P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034931_827571_9D1BE73A 
X-CRM114-Status: GOOD (  24.43  )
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

On msm8974 the OS has to access the SMMU global register space: even
the TZ-managed instances expose OS-writable implementation-defined
registers in it. The driver only knows about the msm8916-style "SMMU
local" region in resource 0.

For instances with a per-instance configuration, treat resource 0 as
the global register space and require it. Never perform the
SMMU_INTR_SEL_NS write on such instances - offset 0x2000 from the global
base is the implementation-defined MICRO_MMU_CTRL halt request register
on this IP, not the interrupt select of the separate msm8916-style local
region.

Do not clear the FSR of the context banks at probe time on such
instances either: they sit in MMSS power domains which may well be off
at that point, and an access to an unpowered register block stalls the
bus. Skipping the clear is safe and preferable to powering the domain
up for it. Safe, because a collapsed context bank has no active logic:
it can neither latch a fault nor assert its interrupt, so the window
the probe-time clear protects against on msm8916 does not exist while
the domain is off, and the first runtime resume fully reprograms the
context bank - including the FSR - before translation is enabled, so
any fault state the bootloader left behind is wiped before it could
matter. Preferable, because taking a runtime PM reference just for the
clear would be a power cycle with no lasting effect (the cleared state
is lost again when the domain collapses after the put), and the
get/put pair is actively harmful for the MDP instance: at IOMMU probe
time the display is still scanning out from bootloader-configured
state with no kernel driver holding the MDSS GDSC, so the final put
would power the scanout domain off mid-boot. The same treatment
already exists for the TZ-secured contexts, which skip the clear for
banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 38a4f493d290..61e2695c96a1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
@@ -793,9 +794,10 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; they are reset at first resume.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -888,9 +890,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
-		qcom_iommu->local_base = devm_ioremap_resource(dev, res);
-		if (IS_ERR(qcom_iommu->local_base))
-			return PTR_ERR(qcom_iommu->local_base);
+		if (qcom_iommu->cfg) {
+			qcom_iommu->global_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->global_base))
+				return PTR_ERR(qcom_iommu->global_base);
+		} else {
+			qcom_iommu->local_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->local_base))
+				return PTR_ERR(qcom_iommu->local_base);
+		}
+	} else if (qcom_iommu->cfg) {
+		return dev_err_probe(dev, -EINVAL,
+				     "missing global register space\n");
 	}
 
 	clk = devm_clk_get(dev, "iface");

-- 
2.47.3


