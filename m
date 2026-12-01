Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBAF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kIPJlWTm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaOQXKZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IU1qUm4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=; b=kIPJlWTm1Sw3hw2XxnzHvHEyVN
	T2a0Mby0HOMlaT4LNdyaz/q/kIu3lj4paKJVA8awJxeX5olCDj/mYPgl/Woy4K8XgrkPIx06uzVs/
	tWdYpQzrZ5eaa3U4ZS5Tq7oRNsElUeQfbrRQSKx50shrHBGUGHZc0R9UwON2hSxGUvNTcP18vjDh2
	ZEmWnYmb6eTMwlpFKDa28a5aYVT5rxJXWLpxicdNQ3BIwgUlRrOgAhgauNcRpsHCnk+jJaWMJhDp6
	cNPG2E2mTQpaO6Uz5SSLe4KB0S05/jj3AcxFUH9y1LzOfbyYPz9YH1OVkWuJdp+0HJ6hThVA4GxT0
	Bo3xyc1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPpv-00000008YwL-3UjX;
	Tue, 01 Dec 2026 15:32:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPpm-00000008Yto-0bCn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:07 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oBc1079481
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mn8ZR1jij3ezicmi0CQJJy
	KVSd0MQXH0x18COIksDMM=; b=OaOQXKZvqn2hH3FBgV4RWteosLi8/V7n7RrdOB
	JfKdMGUVRRec/4JZMuIAFLniwNw7R/Y0mt8c3k9qoTxXCRYj/A3reGgqKh5cbVSp
	8eQeE5Yoh4yCeZSVcKBqOKOX9pcACvetsJ9edvLxFqBTvhAmDq4HdXjLHarkw2Gf
	7aS7OY7P95FUmIHV8RR7RAKr70u+ob4yet5ITAh7Bvi+BCUBZBGoh6vTqX26q1T+
	dirYA/zNMFDihOSlxiwbR9qlWUUy5qKaruKWAkM9LiuDGqw5CP8PoOrZ/O6WtGgL
	adqAhkCS1BiqgWotJ/caQr5piycqrAxFUuBgAKRfY5oRZabA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2ghh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:31:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so13174374eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139117; x=1796743917; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
        b=IU1qUm4u71gBXiV+LDUPcBBDWVXznZNDi9zMLQugt8T/R2ZpnHYVsz7raY8STCM2gi
         WDIt7GIEJwyKh2PgtfdiHjz9Vz97Rf8o31YXXvUS2qYcaXDJMcVHXxbUnfkpN5SMUYXH
         YNkiPX16dRgfp6BLSxqtKVCQ8X+BaO/JqLIy6fjBAeOh5AHf2ahl170qSnYTINA643Dl
         z/I7dPepqkIF33hHJEv0Fo/stbmW6KL/rrpY2cze6mC5UOUjBEqGXIMMd19XaG6n9zOP
         23Lxfk+gcYT6wYB9qH88Muz/xJGtTlykP7EsUoa/Z6LnjjTIESvvZoc9m554wmlwtHau
         TxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139117; x=1796743917;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
        b=u3WR+H69GAcmeBm29yCTkzTyyCqLhNsLJdu/mITAHBto/zF/4ZQMHrNwn2RgcvDS4c
         p87hch/Ekj9iH1Rs8hV7wEHHz0xFFUMZr9vW1NGPyXK4CdHp/tasD/I/lpJ1HAHzI1dl
         C/3v5OVa7zAAXgFkJN25m+FF+eNGIqAtZs9ltW69S+kHmRtAkkP+ZgT9ryMs0gOi895f
         Yj2/tTndtxxg0xLAin+Wa+Dbj3kwEZkQWJno87kNbS/N59MAjuSuG1oeEa4MtXsLeU+V
         IS/FJvrcz5Zq7rqRsnQ3eXm3vY8l9lqg1llmbdZfEVM3UP16cZrVUbVqknEW1iAiivHe
         iwSA==
X-Gm-Message-State: APuU4Z/5MDm3uV3LCLbqgckPJT3x8fNPi8lelcBKXt9tWlsi83zzNVK4
	5Eq8CEZtxos3Vx+wJ1vAi6sbGswTheHmbBbpZswmyDXxAIv5KlIffY23PnqWPDx38G7Gy0lg3Td
	9hfLKqxFqAESXapQ5TGKo3vD26IZzp/kAFMSB0Cfjel5iEacqlyRcnMGuCddhLiR8XUEz1iWvHX
	5p4A==
X-Gm-Gg: AZFdTZdi7dhvjnCFalaPM/03idnwKq1N410yiJ5GbG9I0ErnPLiaZ8b+nvE7yyq5g+M
	kQkCTQinydlbUcdCiG/peDBo3wGlLEe5UI7GeeP/7gynMDQJKsjlKCCpBbl4c2SiIqTk1MGBKlY
	jOtIhuYAmpqr4eZVziiJW+/Sr67tT9oAYn50XhYIp89LNuls//Z+RUHgrIbGmdCdOmgbpCxotKP
	KXng1XC+P/AP/pEln/jU1+C08qy0J0pqBPp8nTFxsBykWyUbsYhbvJlxovOUwtNXZBjTKZEZbc2
	p6FymL8AKCHfXn2p8vsMFLIf4xCBM4WuVcciM5pygsASMwWTeTR2XMkMHVdmdZw4EJ0F1HPQ1PO
	JBFZy+iJjDL2dKbeZdO5Syvn79f/8T4M5wntplTBIdLVJhRtw10M3nax3uOBpuq9lbGu1rRVDZP
	AluY/3
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr21138659eec.7.1796139116397;
        Tue, 01 Dec 2026 07:31:56 -0800 (PST)
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr21138623eec.7.1796139115633;
        Tue, 01 Dec 2026 07:31:55 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:31:55 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: [PATCH v5 00/21] iommu/arm-smmu: Add interconnect bandwidth voting
 support
Date: Tue, 01 Dec 2026 21:01:30 +0530
Message-Id: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFLoDmsC/42NywrCMBREf0WyNiVtmj5c+R9SSh5XG7GJJmlRS
 v/dpC4FcTNwYObMgjw4DR4ddgtyMGuvrYnA9jskB24ugLWKjApSVITlFfbjOPXaBHDSGgMy9Fw
 pHeIMq5ZVNaMMWlWjKLg7OOvnJj91H/aTuMZNMqbGoH2w7rW9z2XqbUd5XpBfR3OJCZZcNACNA
 CLo0XqfPSZ+k3YcsxhJ/rdJACWsqGibq/bb1K3r+gYh2pJWJwEAAA==
X-Change-ID: 20260516-smmu_interconnect_addition-d9567535e9d7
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Val Packett <val@packett.cool>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=8902;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=quCcDRTivDOghCf10qm/UK5+sKNeL8aqlD2KNFuHtqc=;
 b=lXroko2ZfDXT99kZ7cii44qk8ikwX3I3qxIN2GcP9bx6+VVFfv5P0X63BDEmNGh3/VQ3l4205
 k005+wH5cKcBSlCnjzH9YoeG8VYSzQpMHTC/7Ed+DAzqP/dXnphrhdc
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: c9bQ6kJpmb9q7aopEEVCL03DVcTAsBCE
X-Proofpoint-GUID: c9bQ6kJpmb9q7aopEEVCL03DVcTAsBCE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzHj85YqUi36t
 jLQiYvkb2cbC6oTcYAp6zOXNwRGgi9xnbmdXCRfjK4AfHz6JVrmJYbv//Qj0vuTO7Yfj3yv1ZAe
 u7BLHu/q8lYWbwLgVGDwfdyAZevavZU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+hTIpL/OBGkT
 n+gDWlcpfzSeBDPI0CTv9d4D9V627FYDjG5u0WO65DnjJNM4Aww2VsBIy/uQLVe8o5/WtwHkNSi
 plpB47P26fZXerEeS2rx5e6fO0k+GyG0djmU2JVYm4v6gz6jPFvRncW0x4Sm4v/E8YXEwDhFnTw
 UH3y9SXa64Ab4N9TkCnGghkotsLasTerpauynJLSTs6tvAWgluPkrd6XVHfZ2jqsr9t67YxGhIS
 qpfj0ka09/WjfaH9iwyVBB9Vlz6abNK3hg/ISQXMzrolw76rR6v4tGN7tbM6C2Q1+l5cHa3b/am
 Lkklf0vyLbNxlefaTvVuq2OxHewc9/FBuIpP0hChtlo0nkwyxS3H7VtI7MWOavORRIO+LaKyTvS
 kecL8PpQ3hXXQ0BZ4FQ1D7+G/N4PttmTWglVHh+J0YVK9KJ86p7b7I2FHu3cho/7ULoSIv0x2rf
 CGtLruT+6IBNOsVyF6A==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee86d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XLp-2bVmR4r6Ik0PVnMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_073200_202591_59C53FDA 
X-CRM114-Status: GOOD (  18.62  )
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

On Qualcomm platforms using the ARM MMU-500 as the adreno SMMU,
the GPU TCU is a separate hardware block with its own AXI master
port (alm_gpu_tcu) on GEM_NOC, independent of the GPU rendering
data ports. Without an explicit interconnect bandwidth vote, the
GEM_NOC path to DDR can be left unvoted during sleep/wakeup
transitions while the TCU is still active, causing intermittent
SMMU register access failures and SError aborts.

On earlier platforms using QSMMU (SMMU-v2), the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

This series adds interconnect bandwidth voting support to the
arm-smmu driver for all Qualcomm platforms using qcom,smmu-500
as the adreno SMMU, starting from SM8150 (Snapdragon 855) where
this topology was introduced.

Changes in v5:
- arm-smmu: Fix runtime_suspend() clock ordering: call impl->runtime_suspend()
  before clk_bulk_disable() so that if icc_set_bw() fails the clocks remain
  enabled and the device stays in a consistent active state.  Mirror fix
  applied to the shutdown path. (sashiko-bot)
- arm-smmu: Fix probe error paths after impl->runtime_resume() succeeds:
  convert bare 'return err' exits to 'goto err_impl_suspend' so that probe
  failures cleanly release the ICC vote and disable+unprepare clocks. (sashiko-bot)
- arm64: dts: qcom: lemans: Move interconnects to lemans-embedded.dtsi
  where gem_noc and mc_virt are defined; fixes build failures for targets
  using lemans-gearvm.dtsi (SCMI-managed, RPMh interconnect absent). (sashiko-bot)
- arm64: dts: qcom: eliza: Add GEM_NOC interconnect for adreno SMMU (Abel).
- Link to v4 RESEND: https://lore.kernel.org/all/20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com/

Changes in v4 RESEND:
- Fixed accidental gfx-mem interconnect-names field removal on some
  platforms during rebase.
- Link to v4: https://lore.kernel.org/all/20261120-smmu_interconnect_addition-v4-0-cab8ee8be0b3@oss.qualcomm.com/

Changes in v4:
- dt-bindings: Changed interconnect constraint from items:-based
  compatible matching to allOf/contains: approach as requested by
  Dmitry Baryshkov. The new form matches any compatible string
  combination that contains both qcom,smmu-500 and qcom,adreno-smmu,
  rather than enumerating specific compatible strings, making the
  constraint future-proof.
- iommu/arm-smmu: Moved qcom_adreno_smmu_icc_init() into a function
  pointer hook icc_init in qcom_smmu_match_data as requested by
  Dmitry Baryshkov. The init is dispatched via data->icc_init() in
  qcom_smmu_create(), keeping the hook architecture consistent with
  other Qualcomm impl callbacks.
- iommu/arm-smmu: Replaced #include <linux/interconnect.h> in
  arm-smmu-qcom.h with a forward declaration struct icc_path; as
  requested by Dmitry Baryshkov, to avoid propagating the full
  interconnect header to all includers.
- DTS: Extended platform coverage from 4 (kodiak, lemans, monaco,
  talos) to 18 platforms, adding sm8150, sm8250, sm8350, sc8180x,
  sc8280xp, sm8450, sm8550, sm8650, hamoa, kaanapali, glymur, milos,
  hawi, and sar2130p. Note: glymur uses hsc_noc/MASTER_GPU_TCU
  instead of gem_noc; sm8550 and sm8650 use MASTER_GFX3D instead of
  MASTER_GPU_TCU.
- DTS: Kept QCOM_ICC_TAG_ALWAYS (not changed to QCOM_ICC_TAG_ACTIVE_ONLY
  as initially discussed). The GPU TCU is a separate AXI master on
  GEM_NOC that may fetch page tables from DDR during CPU sleep while
  the GPU remains powered. Using TAG_ALWAYS ensures the interconnect
  vote is held across both active and sleep states, preventing the
  vote from being dropped before the SMMU is fully powered down.
- Link to v3: https://lore.kernel.org/r/20260706-smmu_interconnect_addition-v3-0-afdca0125a65@oss.qualcomm.com

Changes in v3:
- iommu/arm-smmu: Moved ICC voting from generic arm-smmu.c to
  Qualcomm-specific arm-smmu-qcom.c via new runtime_resume and
  runtime_suspend hooks in struct arm_smmu_impl, as suggested by
  Konrad Dybcio.
- iommu/arm-smmu: Moved icc_path from arm_smmu_device to
  qcom_smmu to keep Qualcomm-specific fields out of the generic
  driver.
- iommu/arm-smmu: Restructured arm_smmu_icc_get() error path to
  exit early on success as suggested by Dmitry Baryshkov.
- iommu/arm-smmu: Dropped if (smmu->icc_path) guards from
  icc_enable/disable since icc_set_bw() handles NULL path safely.
- iommu/arm-smmu: Changed WARN_ON() to WARN_ON_ONCE() and
  propagate error code to callers.
- iommu/arm-smmu: Changed ARM_SMMU_ICC_PEAK_BW_HIGH from 1000
  to 1 kBps as a minimal keep-alive vote.
- Link to v2: https://lore.kernel.org/r/20260526-smmu_interconnect_addition-v2-0-2a6d8ca30d63@oss.qualcomm.com

Changes in v2:
- dt-bindings: Cleaned up 'interconnects' property description --
  removed "Optional" prefix and driver implementation details as
  flagged by Krzysztof Kozlowski.
- dt-bindings: Added allOf conditional using 'items' to restrict the
  'interconnects' property to Adreno SMMU nodes only (qcom,adreno-smmu
  with qcom,qcs615-smmu-500, qcom,qcs8300-smmu-500,
  qcom,sa8775p-smmu-500 or qcom,sc7280-smmu-500 compatible), so
  non-Adreno SMMU nodes on the same SoC cannot use this property.
- Added DTS patches for kodiak, lemans, monaco and talos to add
  the GEM_NOC interconnect path for the adreno_smmu node on each
  platform.
- Link to v1: https://lore.kernel.org/all/20260516-smmu_interconnect_addition-v1-0-f889d933f5c1@oss.qualcomm.com/

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
Bibek Kumar Patro (21):
      dt-bindings: iommu: arm,smmu: Document interconnects property
      iommu/arm-smmu: Add interconnect bandwidth voting support
      arm64: dts: qcom: kodiak: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: lemans: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: monaco: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: talos: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8150: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8250: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8350: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sc8180x: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sc8280xp: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8450: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8550: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8650: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: hamoa: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: kaanapali: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: glymur: Add HSC_NOC interconnect for adreno SMMU
      arm64: dts: qcom: milos: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: hawi: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sar2130p: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: eliza: Add GEM_NOC interconnect for adreno SMMU

 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 +++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  2 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  2 +
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  2 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              |  2 +
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi             |  2 +
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8450.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/talos.dtsi                |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 50 ++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  4 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 61 ++++++++++++++++++----
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  2 +
 24 files changed, 169 insertions(+), 11 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260516-smmu_interconnect_addition-d9567535e9d7

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>


