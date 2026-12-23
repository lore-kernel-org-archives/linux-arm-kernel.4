Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6468D606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JNbWenX7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4xEOkso;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMbOfdBv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=; b=JNbWenX7eFcgWNHOD8y/Ri0vSn
	h8BxjqHCjkj0uF81uS0M/zn7JpHcJv3UmqKd18QmQk/e4oSFQ8JspV87wUNHy8V3VXMvi51Uvb6mZ
	NlIzu9Y/AsxIxZVGjRIF5iN98xE81iZ8zNYZm8CHj2ttITnKqsysazaFDjiZqL3Gx+tijjM85XuSP
	oMjfXDq+cXxVZiQencDK01tiWwdtVZqaEX5WlLVJ8oyyoYsrjn7ZRpbcbS81ZqXEe5tawGYmk51nB
	LalCHslV8OJ0vTH+jYwe04C00JTeIFUSiPX9iFjhl9QTppvCvscQ10dk/DFLtYyMM5qVPuXQ4w/FW
	sGXthEzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2j-0000000Bol7-2Fzc;
	Wed, 23 Dec 2026 00:17:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgA2g-0000000Bok0-0Jl5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:17:19 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0DIs82614986
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Ns+yb5wg2Q673t93utKyME
	DSoChx8rn2t/Nd4FuX478=; b=h4xEOksoVQO2SXvaO02B8O7l6MWomYGYK/Pk3R
	1CB9wKoDJfA9bkPHTCiq/B4nEcJwui7NPyMU+yxKEDWo/+Qm1wpUWuCiRZ0QCY9V
	+tBVG1X1xe6qSnL6asUwlLTrgRcJPmC4g4q1fVTWbn68/Qhu0/FW/EzfXh4/fRSw
	M+08fHjE26NBtLT3un3DRDE+tX2ZJvpbRZvkIt/d522sJ1enFrZUsdLpHR8rmVWr
	lG+lOxBo3EH/1znmBXeO98nblUj67/hwEVYwL3IPYUG2Ba4Rilag0MGdoHTfPchw
	CGLYkPmHjCQttIGVjMs75EjgeE02RQ15qUCRkkt6REr+u5Hw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp00by-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:17:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531089004bso239394685a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 16:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985035; x=1798589835; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=BMbOfdBvVhhmpaiecSIkdLwZsyLoV1PKdevoMR/rXEvbeh6kIDyKXO9MDOerOgqma1
         tvSEwQY9PfwnQsKIgHDFN3j6tmfp+ptMgRkAFN45AeFyXOoIjwZgsxgJWRhSG6K3ZyGa
         7JlbG9cMXPgRMdsyZgUmyzCp7bmOwv5VHtGO97jvnf9dDMoOPtXaYxCXzcMrEoxZ1Su/
         Pn94e9R3JpHB2F9qAmbhNd9/O/aKTr9ZtaRo6U0corMOUs1rLBit8jSHXH7X+yYn9I9X
         UI9hBnp2PsR1hD7oHii2uvpMa2fVJ+s7FggW7MTqfVJAxt05vWPVrqCE7GYe/5FyTfEG
         pWxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985035; x=1798589835;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ns+yb5wg2Q673t93utKyMEDSoChx8rn2t/Nd4FuX478=;
        b=I5Vr3v9+QVh73cfjUbNi7D+nw6VqZPfQftJcur4bEhtgcmxpCIT6ARpIswyh36Svrv
         K65+Xsh18O7jCoR1NTRTiDYB7fAXTyloC9nYErej0TAr+u6+0lhP02sChlpe8KFdv8Eb
         Jotls7jvXs6oEocVQ/q5IQ2AdoedLyuveCiy+LsvzwbnSdFWr3VJqqsXb0N3u0PLmxg3
         yMt5rrBDqDoZtKHH1LmRmHSUv2dV9DnnyCIzmZrQAGl6ay4hFUixl6xmaoMifkgaJfQt
         E608gSqF5AEzP8r1Aflwc3La4fJBgFc2ad6zJGGBSsOx2fHvC/hSeeqBIyqL3EDXwLrd
         uOqw==
X-Forwarded-Encrypted: i=1; AL+hErEFrOaRy7V3JbVxIFhlXThqmh0YnxXoykNS86rgdJDCeKsnOvTQqO3gPjdgmj5tGfn+tYfr/ujDKruu87cedrw9@lists.infradead.org
X-Gm-Message-State: AB4q+uGog/EOIn912ymqH1Wr4e7OjGseKREc/PaVcGCraA+QUF/TbPyZ
	JOI9mD85OLPSfzJJEpxJY3HkzY8kihuQxBJINxEAp1ZnE0+Z1SaWHTmw0RRd8kJCu/6pyWckKqL
	6tw8K+ozO3EhscO13BGqSFrvSvm7zQy9wSzrRFfl6BgWMxnqbK2fohT6g1R+RWZb1UqLvQlOApj
	zjdg==
X-Gm-Gg: AZFdTZfx9RfJw7qdBvhDm3Xt1n/EAMH/omKBzPofTTfYMrZoRX+4GVG3/kHE4hccAhr
	mqizVeNxJzL+MvcyOGpORWfSjNNy2ync/N+HV7qhWDNicXiBK5P0mRf62HVi9ljkKlTSW14L0zd
	JywfiUnJcHwjFibrSEIMvYzyI2wQpVb02qPi7H1D48eQiLIg4R+N5KIODLMp81y5NWSAilqdoCN
	5+kk+Ek8Mjo3B84SHT9jax69aWXzGoIGAILrvyEjSPoG6feETajcAyc3Wnhlabg2TLatdu9ufI+
	H/XR9gCRMT/z0w5sIF1/aZhybfM4lLoBuuuHs6IL2Zn9ES/Xp3qsVuEP25sej6Z3TwtlJ+go/ih
	79SDq/eQcbgoMpGQaJg5cc7ZnY5zvDtj40wv2bDbIKiniiX4PxZGB2vuXHyDq4CikmHWJlIGtpi
	nMb6VqiIxjbBDwxeAwFROfnrVt3PVhCXdAyheMwi+Nh9Nx8/Nx4atSFk+7wL6SLQTjLSWIQqOS
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019470285a.14.1797985035047;
        Tue, 22 Dec 2026 16:17:15 -0800 (PST)
X-Received: by 2002:a05:620a:27cc:b0:953:f77a:d6b3 with SMTP id af79cd13be357-955a15b84d8mr1019465485a.14.1797985034545;
        Tue, 22 Dec 2026 16:17:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/19] iommu/qcom: implement support for instances on
 MSM8974
Date: Wed, 23 Dec 2026 02:16:54 +0200
Message-Id: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPYSK2sC/4WQQW7DIBBFr2KxLhEzgMFZ9R5VFxiGhqqOE7CtV
 lHuXoilrlp1M9KXHu/PcGOFcqLCjt2NZdpSSfO5BvnUMX9y5zfiKdTMUGAvrBj4VCY7GMXTPE0
 rXy9lyeQmDkqNQOhAR8Hq40ummD4f4pfXPZd1fCe/NFsjTqksc/56NG/QuH9LNuCCWxO1D2pA3
 YvnuZTDdXUfvoKHOljr2vDHBgh/27DaAK1FITB4YX6x3ffVM13X+jXLfg8bXSHeoLQcO6Nw9Hq
 M4AGD8s72gWRQOnoplTEWpMQQtKqy+zfqLgG4bwEAAA==
X-Change-ID: 20260809-msm8974-iommu-upstream-144b1e2a15f0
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5802;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xteOnBljlK+oLC3dPZBqZOM43gPbRLZvXchGzzdDshk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxL5UhwQ7lzpO1hEe+KQBC2gN8Logg7R+gtSe
 2GX2K0m7uaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysS+QAKCRCLPIo+Aiko
 1Vr8B/9ZBy4y/nx7oemWqwVJGN1jQkYaUVNUXRaeVYaLm6E8ak1S04Ax0zojgWIrKEcAsIc0auB
 4suglzyyaW8Kc+SfcJyWs7t1m84zdS1OITB+ZkbEhDB3FuMW37UaTgUtE+XDTaVAHW5lO0IbOBB
 K5Ev5wORGO2p5xxWgiKgi67bUh5iQuZaXlX9vqX38JoNBj1giAtuiI26rgWovFEUenYBvAJDe9c
 OarMxlI+8jkwXvPhebV7tc2Kcsad2MaE2jLdSuPvmSTqDJGNBvhrK/yByjHe/lqCJRcbxlvGlra
 OP7jTDM049U5qrmRYC3ddZDCaoQEUVQ1ObNCUF8WyVoR1HSG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b130b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=0OC5EoSKZ6TBP7jt4jEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 1zxdSWjv0dogTfr1TeeZtbLPLmrWDgOb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX4gyZ6itMhDqo
 5hMPkdbEr/IMN3qLNvxKN9O0pKRJUhQUfmy0CLxDXIwlEAwFYMinu6D4LFrPG/CBP+CcXKvZWz1
 TkCL4bqgzKePsYgtzUvZ8zey/yZ021c=
X-Proofpoint-ORIG-GUID: 1zxdSWjv0dogTfr1TeeZtbLPLmrWDgOb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7TZEq+Vm3Wqq
 WMM46ZPXM7XjvPCDXtXSHNBA+04nBlCjSIfAMSjojqFoOfnnZ2qXWkH7FH8YUACaEBpqvSMJg66
 Clya6mFmueLaYgewWSaEielXv9UtM5x3UYi6RsSmGD1l88FS6P8mMwAJbc+tKMbTBVzH+JAbjZE
 bihBHeulaDguTXx3bb0oJYAkbVYc9Q52CVDFQVjZYzFjFCrGUnFdmeQFFstu6v4dNKtdt5kNNj6
 ZVoNr1dcM7xG8AwwSXzKwWYtb8nXe6UVrttDhEhuxYaaktUcNbYoFbCjhnCtqT9wva1E9uczbUW
 0pWONqiiK/B7JdCtSyi+SuX5x9R2XiRQrbFBtWCOguYmdyb/e1M+nZp+m9JPPQZEKw02a+rzGiR
 iw4kk5daABQotsUZEkTYskgYOSz0Bvub23AYwB0QQg0H7DJpj2A1KFz2vSEauWuYi558ViLqfyS
 oHJ0c4o3pAdh4yVtSNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_161718_259528_E6D1F38F 
X-CRM114-Status: GOOD (  23.66  )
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

Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
spec, however they differ from other Qualcomm platforms in the
implementation-specific registers and also in interaction with TZ.
Venus, MDP and VFE SMMUs are secured and require programming only of
CBs, while GPU and JPEG require full programming.

This series skips IOMMUs which can't be tested right now (VFE and JPEG).
The secured MDP and Venus (although untested, it is required for display
to work) instances are added to qcom_iommu. The GPU SMMU is not managed
by TZ at all, so it is driven by arm-smmu, with a small implementation
for its quirks.

Five pre-existing issues in the driver, pointed out by Sashiko, are
fixed first.

The GPU also needs the Oxili GX GDSC, left on by the bootloader, to be
power collapsed once before its first use; mmcc does that at probe.

Unbinding a context bank device through sysfs while its IOMMU resumes
can still use the freed context bank. That predates this series and is
left for a follow-up (suppress_bind_attrs for the context bank driver).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased on next-20261221
- New patch: detach the context banks when a device is released, so
  ctx->domain does not dangle (Sashiko)
- Did the secure init before programming any context bank instead of
  unwinding the programmed ones on failure (Sashiko)
- Read ctx->domain once in the fault handler and waited for it on detach
  (Sashiko)
- Replaced pm_runtime_get_if_active() in the fault handler with a powered
  flag under a spinlock, so that the handler cannot race runtime suspend
  (Sashiko)
- Wrote TCR before the TTBRs and used 32-bit TTBR writes for v7s (Sashiko)
- Serialised context bank programming, detach and the resume replay with
  a mutex, also taken around the micro-MMU halt; halted on detach too
  (Sashiko)
- Invalidated the context bank TLB before enabling translation on resume
  and ordered the SCTLR write; dropped Tested-by from that patch (Sashiko)
- Fixed the FSR clearing description in the global space patch (Sashiko)
- arm-smmu: hid the LPAE format from the core and selected ARMv7s page
  tables on ARM (Sashiko)
- mmcc: skipped GX if OXILICX fails to collapse, cleared the HW control
  and SW override bits, fixed the Fixes tag (Sashiko)
- Bindings: scoped the qcom,iommu description, fixed #global-interrupts
  to 2, listed the interrupts and required the clocks for the GPU SMMU
  (Sashiko); dropped Tested-by from the bindings patch (Krzysztof)
- Link to v2: https://patch.msgid.link/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261215
- Added fixes for the domain init error path, faults without a domain,
  the shared IRQ on a suspended IOMMU and unbinding the IOMMU
- Required reg for the MSM8974 instances in the binding and reworded its description
- Split the AFE quirk out of the short-descriptor patch
- Fixed hardware access with clocks off on the resume error path
- Serialised the micro-MMU halt and slept while polling for it
- Wrote CB_RESUME only for stalled transactions
- Fixed the instances commit message
- Added the Oxili GX GDSC power cycle at mmcc probe
- Moved the GPU SMMU to arm-smmu, dropped the non-secure qcom_iommu mode (Konrad)
- Switched to the iommu/qcom and iommu/arm-smmu subject prefixes
- Dropped the note about the MSM8974 MDSS fix, replaced by the MDSS reset
- Link to v1: https://patch.msgid.link/20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com

---
Dmitry Baryshkov (19):
      dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
      dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU
      iommu/qcom: do the secure init before enabling any context bank
      iommu/qcom: don't report faults on context banks without a domain
      iommu/qcom: don't touch suspended context banks from the shared IRQ
      iommu/qcom: keep the driver data until the context banks are removed
      iommu/qcom: detach the context banks when a device is released
      iommu/qcom: extract context bank programming into a helper
      iommu/qcom: support the short-descriptor pagetable format
      iommu/qcom: allow disabling the access flag check
      iommu/qcom: handle the SMMU global register space
      iommu/qcom: restore context bank state after power collapse
      iommu/qcom: halt the micro-MMU while programming context banks
      iommu/qcom: allow faulting transactions to terminate
      iommu/qcom: program BFP (prefetch) settings
      iommu/qcom: add the MSM8974 instances
      iommu/arm-smmu: add support for the MSM8974 GPU SMMU
      clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at probe
      ARM: dts: qcom: msm8974: add the IOMMUs

 .../devicetree/bindings/iommu/arm,smmu.yaml        |  40 ++
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |  29 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  74 +++-
 drivers/clk/qcom/mmcc-msm8974.c                    |  26 ++
 drivers/iommu/arm/Kconfig                          |   2 +
 drivers/iommu/arm/arm-smmu/Makefile                |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c      | 147 +++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            | 424 ++++++++++++++++++---
 10 files changed, 683 insertions(+), 68 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260809-msm8974-iommu-upstream-144b1e2a15f0

Best regards,
--  
With best wishes
Dmitry


