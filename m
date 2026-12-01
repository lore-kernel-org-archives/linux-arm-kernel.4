Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301E7606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JavcLZn4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AfkByuSB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HA2gkM3I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pKRenmFQahj857zvyM/VeZi9iPaILpDUbXRl7SrdneM=; b=JavcLZn4f/Nr++iDPXSQopUVAi
	9uyHwdlhPG4FapbgprRtjkaROP5pH38OTWmTUk2Cij1VehnAcV5sXSbbOkgQpjPtykgKPnu0+NV2Z
	cJoxzlH0H8K2orpat11zWgfxlkGLLUe2f3laHbPwRy9cm8Z/W09uS2cCyaWLs/LxUJnAGqxaBDDxn
	33mbopa3RVHE0ud2KqTJLeKfpJ0SYyRwGIVA6rWgRwOFYdGV9wflPlUKI5K2ynZnFBa6ghrtjdyRo
	ssnKeHhVhmMjsrMYIeQ9JS3GnbhhvavM8WMd4W1JfFzUEENe13jIH6AJCM3KWv/QfHKCZV1FiSo82
	9HIY/G/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCfF-00000006B6w-02HD;
	Tue, 01 Dec 2026 01:28:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCf9-00000006B6A-0s8d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:28:08 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10W1Y0810299
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 01:28:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pKRenmFQahj857zvyM/VeZ
	i9iPaILpDUbXRl7SrdneM=; b=AfkByuSB/iKr9N9xxVTeXtmPCfdmojhvvtuiUk
	BVwQV5h1VtbGCCEx0JfJKNrPq3vEGMrjEsUfdLyrExenvh8asVJy14I+Enys1ANB
	j7JMa/LrevTsqeLGCHqDgCGTYxnX7AJnWe11o88v52LKiNyIZ9qtUr7MsPzcFCDE
	HwDK3Puf+s1G7sN37WlYyWZty2lBI7Hiv7+fozk7XvX+eYWGJS5B9CZQzbkot+wJ
	MHG/5xmjxEUKV6KhR6ZMJK4orEZqC8DJ8UtD3w03w1SPYYjeW62+7CWmRqiQI5NL
	EWapOCmjzEvFv+gGVjRoVmDBYzj5is1/1q69JW9Fr/9Sd2IQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke30786-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:28:06 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so9596176a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088485; x=1796693285; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pKRenmFQahj857zvyM/VeZi9iPaILpDUbXRl7SrdneM=;
        b=HA2gkM3IGe0MODTzkKzbDRAN8YWDpLFjQuIm3RWEeOSGcMsDk8NSn7wka7yuKnwUe9
         gcTPUbS6SRgNNI8mqN07jQBJWIYHSvV2atZzdZCpCOn1eCXQhpYWOvprbiT5B2VMP2tc
         MeBMk0yUG+Yk1PySMI2JXS1B3LKIcp97GZdFltysfmZGls5I38WznQM2NMf8BZOmoDpf
         /3PVKUzClTCEW/14KaE6zkFpIWaEPwlQN+gdTZIdfOPYII4BsZPtkPIBto+TalKuVEwJ
         RYYbgQeJnc4bBqtH45txiyB1NbOZ6vC7cPSzZ93xvt4TV4do6I7IcAmxO4cXPV9KoF7U
         sgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088485; x=1796693285;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pKRenmFQahj857zvyM/VeZi9iPaILpDUbXRl7SrdneM=;
        b=OMWvYIDF26/r0JpZXayw5fYc+5Sfwc7+051jHZWmYSJrT3PQDzvhdEjcq/Aa1mc53h
         bZSBKtLsoXrFKJf1guTbxtnUhic3gGIc153OLdM8RrgiR0NVXjEyIWBvNsSQxgm0KYHI
         gjWb7No/Q1OhKQ+bV8w7GYSzWq2KhbnqGQT917+Zr5G31WdHMXUC1CV6IE5aOJi5QWUU
         ejhL7jLoL+yEcFo+xjOm0ZLlB46rwJgjj3wAruvedtgAsmMjegzGbWH4Bi9723q+nXXs
         0GlVE5xkQNow5dASNnbGcbkcsxNKi67aGl5FV+Q4Nxj8I1DluNOT+CXI0zDAuGrw/7nv
         I+Kg==
X-Forwarded-Encrypted: i=1; AL+hErHQDNxNjNZVoDZPVD4l7M2wuladdqNkNcjXEi2HrWCIdMGtECvF3zmsAl4CuRuYYE6fTzkAxsf4BSj438hTtFPS@lists.infradead.org
X-Gm-Message-State: APuU4Z/cr9naTW1aKlU2g87qYeYvuniQKnuHuNkiaMrY/2cqKw8gW79j
	i8tY4cm5fvCJSF4vUgSsXGCV9jckqbBxu9dLRSYgRh151AgBVj7EGqD1NLkrgK8e9GApSN1nlWN
	RIJ77pXKhwiTvm5RpwbvjNNVujT2F5QqddWnyNsNvd5zWTY3G2xJdYkFvoFOSv86XKqk5JOpTjP
	G1Vg==
X-Gm-Gg: AZFdTZetEgdSux624JE/eRsbMlyWLXUxT9jsPk7algUZt4vNqRmqWAWOwLKDBWT7veY
	URKf6pW+nEu3qp4nsDOKk70mdh1QMUwo4fI6RaqXeEPq3zCY5zxFHir92+zktEtQWfLRiJmBp6I
	okTXr+eKrlx42pK/JXPF6ShhN7kd8p9wZBs1OeknJTjoDkmb/vnPeKaI7qAPEFrV9tgZlHl2HQu
	GGgc8k7Hds5iUTwVk9ika3Ou5Lh1aqa8GjobpsNlEHruWejtvj1m38/yAuvqVrMGP6oApiF4YQq
	cnP+9eAVWrjEhtf8O4r4leg05zKC9R5VvK/M0EsEI76Tvf/KG60WLfKBWRRTNsF2pSlI40SuSX+
	/y0y3UVFUExbHEHpgSOT3m6Xia3IhDgqpv3NFT8tIkf24JfFrWDMwoECT1ya3od0Tx/snGfmoWQ
	0C4PnIpVNWGLMJH1/4rG1ufsN1qT+xUmi9ZzI=
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b41c8d9bfamr35097136a91.14.1796088485061;
        Mon, 30 Nov 2026 17:28:05 -0800 (PST)
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id 98e67ed59e1d1-3b41c8d9bfamr35097113a91.14.1796088484622;
        Mon, 30 Nov 2026 17:28:04 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm61331800a91.8.2026.11.30.17.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:28:04 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Fix TMC resource leak issues
Date: Tue, 01 Dec 2026 09:27:21 +0800
Message-Id: <20261201-fix-tmc-issues-v2-0-e3fdf7ab0ed5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHoiDmsC/3WMwQ6CMBBEf4Xs2ZIujUQ9+R+GQ8FFNhEqXWg0p
 P/uyt3LJG8y8zYQikwCl2KDSImFw6RQHQroBj89yPBdGSpb1YjOmp7fZhk7wyIribHoqHcekbw
 FPb0i6WIX3hrlgWUJ8bP7E/7av6qERrvWns7O18eW/DWIlPPqn10Yx1IDmpzzF25eTeazAAAA
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Tanmay Jagdale <tanmay@marvell.com>,
        Anil Kumar Reddy <areddy3@marvell.com>,
        Linu Cherian <lcherian@marvell.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796088480; l=828;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=q3yol5Z4YGIfGMOQTiQMlEBglCG7/AeqvpSWpAu/7Xo=;
 b=0EyrZ6tIzHDk8FCTwnEx+c7BWTfNxF2dpaJgWOt5G9B3tCYVu/j2U/Y2tmLbCFFf/OeGE6SoU
 EhIktAjd6YND/H98Q/ZKgl9EKSTuDe0f4EyDPibRnsF9V9DLAhdGmRM
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: eTpVdjFCdkeVc9hHAA5DTy3_XgTynQal
X-Proofpoint-GUID: eTpVdjFCdkeVc9hHAA5DTy3_XgTynQal
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX/Rwl9jhi7urt
 qYwh+Qp9bnNnUC2YnOxleSlqG4zGhhxG6l6wvqgwQg6ZHUWdXAM4kF8emHRowv1hq21kEzM4lRm
 cuXR9x+KEJ3VHzGnGNU59S4/fT+zMzOFa+jEbhEo4yXlWU8eMM8MjeeOMmKx66fgG+RUqy/Jfvu
 Dnkzr20+YWTjawpiiRdRLPa0rtharai2BXBH/VznPmLOccsU3B8lXR03P0ZdYtzE/NzZw8SaTdi
 dXDCqDafu91WgOT/67AaigAtJXky3eh6ldfK5gcKQwieiDdm87M9ealh0QDr3urfpanluLrBdIs
 lPeJxKg7F5VnpoGCn2Gno43B3fnTJV0hXm+HjRNVeVn3Ab5WH/XO/B+hacct6tq8Cx56bYuXA9A
 BRitTCowCu2Cnxmrf7cEdsusNS2QyIYV/aNZiFMZJHFD5dVOthEEtdcj2ixi9o8ZjmixnbgkA+S
 jPTAESuGoRYoaKRRnPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfXxadldrxi4IOY
 nKtkDiy2BXTVzKLErtLdcgfmJTnwJ3Jx843pasUraEHicYQJdrFzYniqdH8u+Yk+WaEpuaUEv6Y
 nPYQK7e7IMCpfo9KgGi5DU/8uPjaMxY=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e22a6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oahtzUxlqCdMrYanXSEA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_172807_558887_3B2034FB 
X-CRM114-Status: GOOD (  10.81  )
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

Fix the TMC resource leak issues reported by Sashiko:
https://sashiko.dev/#/bug/linux-f23df7b7-bae5-4fa0-96ef-4e83632058e8

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
Changes in v2:
- remove the out label and fix all goto out with return (Suzuki).
- Link to v1: https://lore.kernel.org/r/20261130-fix-tmc-issues-v1-0-fb0893a65bea@oss.qualcomm.com

---
Jie Gan (2):
      coresight: tmc: register the crash data interface only on probe success
      coresight: tmc: fix the reserved memory mapping leak

 drivers/hwtracing/coresight/coresight-tmc-core.c | 54 ++++++++++--------------
 1 file changed, 22 insertions(+), 32 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-fix-tmc-issues-013ef3a11ea0

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>


