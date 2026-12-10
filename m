Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093ED606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s2a4Yh7r;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jhytlotc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=; b=s2a4Yh7rWQpksH
	tbhLpvtF66ydDpnjrpJOz2weApEEqKRJnekPH/vzPgpWoVcL+5LPmYn9P1AzgTp4qY1v0sgvxNhUi
	MRdsXmqHjOfq3WZ2SfuIigVCB1FqTQJDlPlPCA4p6M0D3tVnHDlcdmOafW/hRUWZ+t1jRLtKF+2cE
	0foNEg2HVctlr4MEJyyTOi7qMxw6Cg1HDHU6c3YLZ6ULL+SWGs8u8lqUDAm7nQV3I8tQ/hwP77qG7
	QaktHB2pCY9y92iuTYjCMEQtxURW/Vds/Tr1SUYaMwfbd4NjYMpzJVwcpBLXib1IPV7fu0jKuq3F3
	GNW6c2lExHU/w9jMXobw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg6Q-0000000Fkkc-2ZAf;
	Thu, 10 Dec 2026 15:30:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg6D-0000000FkcG-2eSS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:30:27 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADEvxp097734
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=; b=DJALn29HNx8pHt4j
	V5kTEk11rm0HEaslfYz/64Ok3MR32MTT1nWFtIFy4SOkhJsNNLv/FvSOtvSXM7o2
	fPpy0ox4zq5lCCyTmR93soUIeNjoHmkxIPjL47yPWBnMuUYlKMxJ8hi2EFH3x2+G
	JspsmirPlUcOi6Clblf2vYAu/RY4n+r38h/8ZfCywSmGluVQTKGDfYYDro0efmov
	o5zS/r/9dDUQDf7usxGUynFFionylTdtfWdhkN7Lr8wKGVrpgHvB68mThqDuI26Y
	ugec1za0u3AbD+7JxmUZtMmHGNS2IL7MXoW9yWg1+J+13bhKlCwTqbESGEk9g5Nt
	3v7cjQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghwgn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:30:24 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99063f4065eso361405241.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916624; x=1797521424; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=Jhytlotc5V1aWDGDMZlvTDG/H0Y+DbhtUXuG8y8gtudhz+wHuRZMy3zcZ7vI/YHLNZ
         AnMRIVu6bJGMkmFcWlYNlx5Gy+9NIWtIyVy7Pp2DvsD78mjOkbO0LK1wi+Uo7d5cnnpR
         4wBdXQy/5aZmyLT9qycG0r0yCdqGP6LWSFp0YotTUOPxb6xaEBqijKFghOk+2F6zXrmD
         rXlOjFl7m8pUXQVE7YiQCWO0yvU3n9uKItDhAAwG0vub3Cw+sp5IBqJM6VeBCuTzx3Dg
         zbvSqymyKa6XaGrbenezYrTdYJCZqXPEAxyFtdJZJI6gVAoYjiWpdSe+WXBbbzYds5y+
         fo+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916624; x=1797521424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=A9xYlur/UJ69b5TuXS3l9s5DhMi/Wyd9nYdrxLofF6aCHUq582j1LjO8NPF6NQj7zD
         agVwqcYZVv4P4Y7W6pm/5+IIhn7X5Vp4wHhAMaUkSYWpQbtb1mGHEbd4UqfjON+8X65E
         EC85rO+Jbo32q17YmuALsytJlRhvgFQevz6ZFIYqcozG5cD8bgiQYG6/w/0+1irdaiwM
         GvYfX+ToGjKcIjD8SW2R4QMx2myqYjZDr9K44v3MY73F4e4CJQQEvfx8LrDQ9rm4UatF
         AHWw/5SsAmL69/2hNdaS8eO7N2r+f3n4O6LXzWlChuRPuuej1lOnwmS6iSKpTZpeDvJW
         F7fg==
X-Forwarded-Encrypted: i=1; AL+hErHy/pcWsNDctTM8H3ZmoN4fpCs+blBL7s78nIMNYB7PIw42JvIYnP3gXeMaqrYTs+LnMFQGFww92yQzPtzu05vr@lists.infradead.org
X-Gm-Message-State: AB4q+uFSTDSoHmDOgtG+2iZLS5kzbmOStavABhc1Z2Y2ftd1Qef8Zqft
	Ib8eEDWyLC0nmeOQzR6U/lxdS9Rd9sHMhDgBUcvvMTfW5sm1qFC0jLOch0A6Zabbbz0xeC9DU+V
	SdBOC90oxcbjdC+LKSZSISdTGHldcJUtd800mWfdxDbGpi93o1p+JrYE4xVZ7R/BFb14cmeN7Cs
	YbyA==
X-Gm-Gg: AZFdTZffDU5M1Ebc4YGr7VmMaySdfDoSnDU6HzIDb0HCPJJPFaWDvJ1ucnZlDvptpM2
	0lURboyOs0wporYYkDyn+c4N+d0uVSWuHJaSsuMP8GVcIjNjMH82Ed4oDXwjd+OjbQo4PMfD0FW
	tO6tv5DEvUBgml5rETs1ro3R4H941e+K7nQq+1HKYPAPlrA2kNoeKV5MfNIR35YDS4lnR12Inws
	Sqon9xNgNnB0GJ4xDmjgWJoqt2/Q/YQU3dOS6saDxXd17WosYe/d8gtcCOBWq289ppiepXLnl3O
	Fch40TjJJQWh5rcSaFmZLo5PcVCa63ZxNnrxpXjFff7RlMf1Q6iP+Z8ufcMYbJtWLV7cSUOdo0v
	my/jrEr2kkxXaW+TlIGKGgPDLKhVEhLMO8nSTjEzWljpgoLlItMbBaV1t
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575983137.26.1796916623629;
        Thu, 10 Dec 2026 07:30:23 -0800 (PST)
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575899137.26.1796916622903;
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:30:10 +0200
Subject: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=M2XCSLlhBeD2oBbJANNxj2KBxtXe/+vhC8/MMafVEW0=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWJUMMaSHXMmGz6RY72IDIVvRj2HEKFurfYi
 1NsU6C9VH6JAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiQAKCRAbX0TJAJUV
 VrsfD/4r9eYXmF6HY2/MXLzeCUzXmkqXJwmBa/lUZu/qVocTJJoQL6iqAiWmPt7EZtRlYTU49K1
 RqlSKV4TdOWVxkMhwTRDnJg72d91QGo+7DKYo02yjzbka1abY7yHxMzPtJ+34GpMEC3PBOS6kt8
 HvimN+xHKceyV1s9cyi7FueJvBYfGOLs8Wwd7mxvIDc4Lghc1DMqp/PhbTAPgrJK6b9/AmIv/i4
 kdVU5rsn4cy/slgD9yKFx47yBS8V1dJaTRFpc2f5qPzFvcRVVj76gQBkI1xDVnaPH6lJPMkSSu6
 otyacJC6Mipjr5tMFKdWRer2bd9le4KqNqNO0j+HPOWyAW2yrpA0wR4lQpj3G9MNgpDumXmSj/f
 LAKwDP0o/J9RDm013XbMEz+odOMkTqzEaAHt1X6h6fC1VLrWqow3OEUZsgVObgKOMJujKdhhepF
 39MGP64gg3u8s3tG8hzMfPgn6TWdtTTOJC+5LNlUe1x17tVRqj43wpQ2tj2aOWAKbUb0rIkaOtY
 zAhjdSZn8jsembjW5ZmIa4GEegF4yfQLtr9FGnL24XxkWSKWoUsZxq6YH57RWogxAyFhWoTw1s0
 7MAIX/U3ybjxwcwGphuwJiRG32h9qztbHVlj9nAeNvymHPpQZbhT0j2nHudilu5hlLECHrxMP6j
 F36e8uTtkaDAb8Q==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: VGF5yM0JF3RYurI7JHHX8ruZOe75NdfN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX6pG/2jj36Eei
 QUgkWydK8UAPX0LBdOuGFwq/dSATActj4NiKNzalyWuszvQN208lXlJuOvAKlDzixDwnedHgr9c
 k77IGS6cVipEzy5f76l87dg0Xkh7Y1c4EmqvKHyJaLhhiNxdLpBv53xBRpLqYn/m2E5bZAApP0T
 9xt9y9WZUS3y3Eali2tc7TrQxWt2VV92M33ENh2BBOZZ03wtvFRi+icmIaknsba1iMoTR9CUPgF
 Xy7KZ/ATvVCDQZrBs50cPZJ8oz1s0eH0/nv+EqSjrP5FBYoSKQxWuxwPq1GZgcZOQXU+BXe5url
 dyeBacqhb51O+O7Rbe/meHY6fr7GcxkPXbwQqpLh257AF2lbejlBbNZCCzVe/G2SbXySutunMJv
 ebM6TuL8z5Z44PD8a9od/1+aXFUuPlkpd6vg8gq6Z1H8eQKDPbkKlqROa2vjQ4LzO0vf+Q8pmzg
 IMpvvv6JqcRCUz2H3IA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXzrSRkQxRo8eX
 Ak4zutsBxbWCI4swTSb5u9VaHRRhvWCRmHemZFg78i8zfSYTIsv65NT0sBcEmb/4yUJgLdIrVDJ
 Gqx10PMDITqYDuCnoUMVqHB3P3VAXKg=
X-Proofpoint-GUID: VGF5yM0JF3RYurI7JHHX8ruZOe75NdfN
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac590 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gYX0rVpIFdY8DSuIfjUA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073025_793888_87D72AAB 
X-CRM114-Status: GOOD (  21.82  )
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

The GPU driver sets the PRR (partially resident region) page address and
enables PRR for its context bank once, when it creates its first
pagetable. Both live in SMMU registers, which are lost whenever the SMMU
loses its state, such as when a hibernation image is restored after a
power cycle. arm_smmu_device_reset() then programs the context banks
again, but not the PRR configuration, so the GPU accesses to PRR mapped
pages fault from then on.

Remember the PRR address and context bank, and program them again from
the Adreno SMMU reset hook.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 93 +++++++++++++++++++++---------
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  3 +
 2 files changed, 69 insertions(+), 27 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..10b13767310d 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -177,44 +177,59 @@ static void qcom_adreno_smmu_set_stall(const void *cookie, bool enabled)
 	}
 }
 
-static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+static void qcom_adreno_smmu_write_prr_bit(struct arm_smmu_device *smmu, int cbndx, bool set)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
-	u32 reg = 0;
-	int ret;
+	u32 reg;
 
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
-	reg =  arm_smmu_cb_read(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR);
+	reg =  arm_smmu_cb_read(smmu, cbndx, ARM_SMMU_CB_ACTLR);
 	reg &= ~GFX_ACTLR_PRR;
 	if (set)
 		reg |= FIELD_PREP(GFX_ACTLR_PRR, 1);
-	arm_smmu_cb_write(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR, reg);
-	pm_runtime_put_autosuspend(smmu->dev);
+	arm_smmu_cb_write(smmu, cbndx, ARM_SMMU_CB_ACTLR, reg);
 }
 
-static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+static void qcom_adreno_smmu_write_prr_addr(struct arm_smmu_device *smmu, phys_addr_t page_addr)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	int ret;
-
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
 	writel_relaxed(lower_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_LADDR);
 	writel_relaxed(upper_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_UADDR);
+}
+
+static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
+	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
+	pm_runtime_put_autosuspend(smmu->dev);
+}
+
+static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_addr = page_addr;
+	qcom_adreno_smmu_write_prr_addr(smmu, page_addr);
 	pm_runtime_put_autosuspend(smmu->dev);
 }
 
@@ -608,6 +623,28 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+/*
+ * The PRR configuration is lost whenever the SMMU loses its state, such as
+ * across hibernation, so program it again along with the rest.
+ */
+static int qcom_adreno_smmu500_reset(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = arm_mmu500_reset(smmu);
+	if (ret)
+		return ret;
+
+	if (qsmmu->prr_addr)
+		qcom_adreno_smmu_write_prr_addr(smmu, qsmmu->prr_addr);
+
+	if (qsmmu->prr_cbndx >= 0)
+		qcom_adreno_smmu_write_prr_bit(smmu, qsmmu->prr_cbndx, true);
+
+	return 0;
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -655,7 +692,7 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.init_context = qcom_adreno_smmu_init_context,
 	.def_domain_type = qcom_smmu_def_domain_type,
-	.reset = arm_mmu500_reset,
+	.reset = qcom_adreno_smmu500_reset,
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
@@ -691,6 +728,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 
 	qsmmu->smmu.impl = impl;
 	qsmmu->data = data;
+	qsmmu->prr_addr = 0;
+	qsmmu->prr_cbndx = -1;
 
 	return &qsmmu->smmu;
 }
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 8addd453f5f1..c4b6944eaf0e 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -12,6 +12,9 @@ struct qcom_smmu {
 	bool bypass_quirk;
 	u8 bypass_cbndx;
 	u32 stall_enabled;
+	/* GPU PRR configuration, to program it again after a reset */
+	phys_addr_t prr_addr;
+	int prr_cbndx;
 };
 
 enum qcom_smmu_impl_reg_offset {

-- 
2.54.0


