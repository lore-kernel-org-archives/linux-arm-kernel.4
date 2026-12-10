Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70171606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IbTP80oA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejfKeSyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDO4tsZ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=; b=IbTP80oAW1SaH4NlUYkq0kc71b
	g/afRm8TRkYSGs8t3eYlVp661sIY+jpAPbPsuMMrzHINfyZRgsxBiw36+skO/JVvKIHYQY26wi6GJ
	wNHSRMXZHPWIW5VuVG/HH/c17VOpL/PgmFyIsglWtQRdqALeFIj7OWOPRfKCmrwlHg7TMbc5y3FZI
	itw6KxMaNF3aFkAi6HDNIs6CJrbydFdgvMg7VrfDM45N2tPIhUaGUpEUYdeoMlGWLubq4q2oFVVb/
	KXL3Lx2ZvNXKwlxYXi5vPOu2xPwMflPS6BeNgd3wqy9DTvarhrCLpKnNvPf/o3rYq4UxK3SpD5UCW
	AeQ7tdfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg6E-0000000Fkcr-0tci;
	Thu, 10 Dec 2026 15:30:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg6B-0000000Fkap-1ZPK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:30:24 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUB0S1282595
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:30:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8VoAyRmtkekdUB9LJ6n+73
	jQB/GMbC+oACTu2hgGm/w=; b=ejfKeSyqBznu3v38y9EHAogWuXGWISq9kAoIQB
	E3cVm5EQfDWEPV3I5BHzgrVn2x6BG8xrzAT7dCGW7vwiu9qZMufUkirwR+Y5fyTT
	H8DqsTULAvbfDOGPudFTfp0X+SV+VgW7kAlrnVOKdZOsHqdC61vfGwVcGqFKlHbu
	Zq2z0ExqV/b0vBkHAu1UOHgcPpiIa0ngJKUN138JX4VjwOsG+fhrE9GDSstlHVyY
	9IniVteZ4fCEOcQg6p/+rZYD5+ka+jF3DdEzyumN7Gv0zLQ5VbFJjKpyzC7cEK5N
	oMSjbQRuFI0GGHfjZeQRbiLP6HXlx5S+XqaI62nrIDfeyBpA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw168gjh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:30:22 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso317451137.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916622; x=1797521422; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
        b=bDO4tsZ0e0dGFCQZzAduX4s9x7WVwSfWk3sgZ3GDahpPYlX/I7FmFdoPxBM/vUYpAk
         m46j2uWEtDWgBkPm7UYksBsGl1IuTz8eaYaPKqk0CA9HDk667hy4F8at+Sa02geyTayT
         NccVZ6L/U62C36+fWe+0JliN3y0jz+fPFIXvawWAijvpWacYY3uPIIO+C1spsUIJcpfB
         5stNQULXVpGPa0Q0hybpd/XFx/ttRFM5zws/+uUgZJVyz1KnHt7KyzgaSP8hwV+vOX4V
         ALQ7UJZ4eLX/3xqvss+2Z4k9O0jNuEZgtdxDAZ2nZHcKOA3PBWeVNANH1fz+9Ss0mBFp
         3VPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916622; x=1797521422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
        b=PRK7BKPgA7L2XQ+ukRX+0hbRmZrCtrXz5SkJFv6z9tQwErAqkQbwEJn8CO7m98N7Ve
         OaGY3vpus05gWgtDLGFFhxEsRtJqzWoGI0RWJ4DFHvulTLGeH1s03qaiWcvRTQ0rKquA
         ipwDRDp2GNrXpKDY3KHiETpUKljywlC6UHkSk0TjquxoCroC5WnAuz0SgoMe95rEBgmA
         qGjvSoS7kwimzgU26aRO6K2ZqwNySMp5PH0jLL/bwOGExyQCrfAj0vt3RdWPBWLibsyd
         hloQf4aqGCB830a4Bd6C7X0ICBz1yu2rk3AdyU5SX0DPu7/kERNMbG2Y+OChoGWIILU1
         +DTg==
X-Forwarded-Encrypted: i=1; AL+hErH0WHpFXG6e0PZcAwQSQW0s0nFEm9WA/IWVKgKwed6+fv7y/TlM/ZNIyf9Ytl5Fz3H7Tzc7oaRfVPQ5d30fBrMP@lists.infradead.org
X-Gm-Message-State: AB4q+uE88wNlNPIwj1NxNP/D+BeBG5+p/yihODCrFCzfeYEfKeorwNJs
	/EwBFUvOcOCS3hY06ZJYqc+DdI+iX8+dNOXQRKxYiKv2wF1RgGe+iGRTPo/kH2XyagPvVNXjC8j
	KYmEib70hndntiIE7Sbsf9iDgzr2wbuuOIcR10iZgxhrE7ohv1iK03lGfVwKXzwFG3IqjJ1W3Vm
	pC5w==
X-Gm-Gg: AZFdTZdTODdGIB95eV0LebeYX4x5TLTvKKRjKasXqjCABjqk4majc0hyXvWIur2rKsi
	fgYxh4pwK2bKu0QRQXS/EhOOvjqPgih2yEHvUD2I3YidZBOm3aCmivgPVe5Rv+Cq5Wk+ndYPZDA
	H81MSDj0q3jpeWxZvEPRgpHZc76liS22m2f12CQUBSSWlKjUfGJqfyh0AfgSDzMMb+/i25HNvz/
	zbDrDsV7h44/+1ODLAXl74Hh3OeslIOa3X5nmdLx3pwX9bQGwkSatE0zlfTaNUWF+/oknM2CZbE
	RoLH+aVXOrr4bJiB0x3un3ka6NXTaM9R11mXxUXXE1dFvSze3UvK1hLtjzD7RnDxLPZnzQZ7PFh
	0sREBDSqARn6ajjv4mXK9LTw73CGypj/FDUE8OBlsFnjWl/XCmjdWPm3C
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7db488787f6mr3790434137.0.1796916621664;
        Thu, 10 Dec 2026 07:30:21 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7db488787f6mr3790385137.0.1796916620990;
        Thu, 10 Dec 2026 07:30:20 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:20 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v2 0/2] drm/msm/a6xx: Set the GPU up again after
 hibernation
Date: Thu, 10 Dec 2026 17:30:09 +0200
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OWwrCMBBFtyL5dkqSan18uQ/pRx5TGzGNZtpSK
 d27SbsBYbhw4XLOzIwwOiR23c0s4ujIhS4Vud8x06rugeBs6kxyWQkuS9AHsNGDJw+qmiaIZCA
 i9SEitE5j7FSfGHAR8lRylDYdS7R3xMZNq+leb50G/UTTZ3xetC5Tvusro8i7zSr4/9ZRgIBSH
 nljz4iNrm6BqPgM6mWC90UKVi/L8gNAe7he9wAAAA==
X-Change-ID: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Yalkq15dXK+7n9xL6j1NXquJj9jFkNJ4x5Pnnk8aJ7o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWIleYmAdZD8KRLcBgiplg/9nM72cDu5PceA
 glutCicFguJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiAAKCRAbX0TJAJUV
 VjGKD/0X+On3TuXq+976NYC7iQYQcyrhVSLfk0VDAWPEHtI0wwHECSYeSDsh47NIKj5ASGe+4Eh
 FAcLseeGYP04Ask1uk6Lk7o08qO6alWakrkJbgdrnZB2WENYP0549ez3oSCYaGPT3UyUjpstBaH
 ELYWIrmkD929RZ4nOB9AegQqmNMTyqiqVGQr9iuB5mW9HBMAMyHYh++Su8/xxOzY3utwyO0+ZkA
 PvgDsXPgekM8Fij4W7QzLkeHBqN/cv51gkql7HAP/uBcviRzrXL7j3eyBxdm6TQgNuhJC70m2uy
 p3xUOxRi3j0c0gKAIKD1cTkraF8o0fp00oUkdNOWV3hwX5/1XjrpOptpEL5TQkMUKj2z/zzlgt1
 X9vq9+bgUPMzf9pwlldJRb5Z97d5C0Ih3mb75b6Uzy60H+M20TFlo0DngvpADJzcXA2GUfiUtoo
 mjJKhmwB4JqZJXy08sHL0Coe+Ndx3ca/HzTSkupQFmlK627puzmqPcjUa/z9+cKS7auoDL341Rp
 Ym5OLcVlFcvb2c6OgknxL1I2oazk6njbkqkocGjpurnlWO34CM3GHvtr4Lk8MpIxgiS2l+WMkEE
 cR80w527Pu6BlMuZYo//DoPT8qDuP1QHGhGO9hvW1isnVoGi7B2S8+J1Qs6yo3AiAwLKR+BYSu2
 WBUbKK/2pjHzeBg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXxBdncFWv7rlh
 T4kAoEZ7l5tPmzQ8VtQvlmCCgQXL3eAMSZnMD78NDVL65i+cIPfT6bfx7hSBnw89WF6cXAC1xHm
 F/SeuCgqKBNuPlGCUquX4ONi2DIcOUo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXySi1Fe/88ssO
 +uiyvstA0li3X/qCAkqH7bu8LKOpA5yYvoKnuZ8JL/FQd/QGA0xpcpTJPfYESbP8sSs2FkUKQBO
 AJWReHGRrm3uDdRk2wQkrkn/3fB/yGvAHB0/zN1dRJRW+o0qTjkjmMp0FRp0uOO5RBadfwGPG92
 1piCI/VS57p9xOI9V2j9PUsCOnfVC6oAhtLbKygJLKI8RT06ClRts5aQgYszn/tmltzI5He7mX4
 LvFPDP61X3A89CDF/87u8T3yEIPWFh1m/WneiD6Yx7deYdt31L19rCuCyHcSjqy6V9D4fM2Cykc
 cq19Cebh12ODnJBRmsmDjmad4ao7Hyl7VMLkp276xJpoBAeFrALB3S6mBqNLP6N4cnCvCgUkKn3
 pU5siftrCsAQ3FmqQFsNB3tb79jGDW6f66YDDczePETC7k4KOwmGeWfzTcECY7ZsXHhVA2tzya3
 tWaY2Z3IXE4BNq3QUAA==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ac58e cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=EZk6o64K8Jy0OVsj7LkA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: oRiR5BsDoqcVg0ky4V3a8DEy6JeRRZwi
X-Proofpoint-ORIG-GUID: oRiR5BsDoqcVg0ky4V3a8DEy6JeRRZwi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073023_420489_076B8795 
X-CRM114-Status: GOOD (  18.18  )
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

A hibernation image is restored after a power cycle, by a kernel that
may or may not have used the GPU. The restored kernel then resumes the
GMU as if nothing happened: it requests a wakeup from an RSC that was
never put to sleep, and relies on the secure init, the RSCC/PDC
sequences, the ACD state in the AOSS, the zap shader and the SMMU PRR
configuration still being there. The first GPU job then hangs.

The first patch programs the GPU PRR configuration again whenever the
SMMU is reset. The second one sets the GMU up again on restore. Since
the restore callbacks also run when hibernation is aborted, without a
power cycle, it decides on the RSC from its state in the hardware, and
only redoes what is harmless to redo otherwise.

Tested on the Glymur CRD (A8xx): hibernation with a power cycle,
chained hibernation, and hibernation aborted with pm_test=devices. The
GPU renders with vkcube after each of them, with no RSC, OOB or
hangcheck errors. The RSCC/PDC programming and the zap shader paths
are not exercised there, as the AOP sets the RSC up on A8xx and the
Glymur CRD does not use a zap shader.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Changes in v2:
- Add a patch programming the GPU PRR configuration again after an SMMU
  reset (Akhil).
- Skip GPUs with a GMU wrapper and drop the a6xx_gpu_power_cycled()
  wrapper (Akhil).
- Decide whether the RSC needs a wakeup from its state in the hardware,
  as the restore callbacks also run for an aborted hibernation, without a
  power cycle (sashiko).
- Program the RSCC/PDC sequences again on A6xx/A7xx and send the ACD state
  to the AOSS again (sashiko).
- Keep the zap shader state per GPU and load the zap shader again after
  a restore (Akhil, sashiko).
- Drop the RFC prefix.
- Link to v1: https://patch.msgid.link/20261103-b4-drm-msm-a6xx-rsc-restore-hibernation-v1-1-3250fd8eefb6@oss.qualcomm.com

---
Abel Vesa (2):
      iommu/arm-smmu-qcom: Program the GPU PRR again after a reset
      drm/msm/a6xx: Set the GMU up again when restoring from hibernation

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      | 167 ++++++++++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h      |   5 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      |  23 +++-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h      |   5 +
 drivers/gpu/drm/msm/adreno/adreno_device.c |  22 +++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h    |   2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c |  93 +++++++++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |   3 +
 8 files changed, 249 insertions(+), 71 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d

Best regards,
-- 

Abel


