Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C225606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QIOKpFXH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYb42SWG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b9cq7thU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jrP+XI3Ld98QjmaHWg2yYBKwHmo6S+/sYSXX5XZBeYk=; b=QIOKpFXHrNrI7hMvF46Fkkw4A/
	K9TJ5L5b5y59rmZ/qySiBzA+9OZljjmP10ow1egTGPM5J0Tb1QuEGkPTuVm7IQy9/z1pCCMgLWA8v
	aVD9upKSEXWb7kdsvWGaznU/lWx0ZMluzrF688hyoOodnuS6XBcbhaKiqp0btawhc3Gxg6rvGYums
	oUnkGRzda/bQwmGRTRqgCCas5FGESkH79ksKfB+VIsTVSr/sQJVv4c2mua/jouB35XVV7/k9apSMU
	fpbCRLLP3jlWBp+ckXgle+BOP6+Owy44QkT9+Q+tTvIat0bi+0inFGBByzf7ccJPiOKneNQcCXg/t
	q92ifKvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesw4-00000004j6w-2y6T;
	Sat, 19 Dec 2026 11:49:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesw0-00000004j62-4BwS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:49:10 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uLnR2074229
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jrP+XI3Ld98QjmaHWg2yYB
	KwHmo6S+/sYSXX5XZBeYk=; b=jYb42SWGecLyoWZmnGRj1gXNTd/UkVKy1CAWRs
	Xe4A2cQ4TxFaDL4gFUtqlJkb3qVAFUr4/bI5e3W9IPTeIB+wCR8Q7oQhW4erFyDc
	E57Ux8p5A9hykwRSuLY10erpG/hI234Sd4/jeeZR/GWCE4imSeDfoSOUOZTjmT9h
	lMEr+kD/c7Emh04F5oouDfIjby8y2R2COiEHX/okA9aQATipe91tlR2PUyT2QOe2
	0PtXmHMzQtPdisP/AmizE5ufkBCtgLjn7JZUrZpOoBAkqP8xtYH5FB/SOYvEAV23
	PX6gsHBozC3lkRmiBv90h2cZ/+Hu8hlOTvrtwx4LvF9e0yTA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0p5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 11:49:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso516392785a.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 03:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680947; x=1798285747; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jrP+XI3Ld98QjmaHWg2yYBKwHmo6S+/sYSXX5XZBeYk=;
        b=b9cq7thU1Ho0Qba1WiZUGn8N/lC+ZPF8rDDvKKEPydBiFB94BEHdrWIDK+wmxDa4fP
         4DQ/B05Mw9fWSY3migtoqegksyMWp4fqczxjbpoCuBaH07x2NGSZj7R1kxhtlRByc8qy
         Vmi4e+RBJuED+dpB6EkTd2RD3ekKkwaaoJbkFgU5kyPOxDmBHFhE4N29cxai6hYOfAyc
         2sKchEd0sJNsjYedXrp+sOXAy/AaWj8+00Uz098KlReorE6ukdyje6n2w4yVx2MrjOpd
         Qfl/AuqXSZ6kmgCdUYO3R3dCVkH3/JciSKUQDu9XAoHIDDUOIa66GAsh9ujh+xOtK3G9
         e3vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680947; x=1798285747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jrP+XI3Ld98QjmaHWg2yYBKwHmo6S+/sYSXX5XZBeYk=;
        b=GnFCG/lHR+NmJdHDSkb9m9szx5A1ZPLMvg7eh0VTPIuqDvU42zNVbHWiBhRbJTHU/T
         +1dKQ7jpQ/JRyI2zZxXsYD5IS1MYrHziwSmK3n/gyDdxjKrZtN/wQy7rZeksfu+0cVvA
         1YY7qH/GHCKJ8QnL16D7x1tN60UgTHwDXwEXCR5r2AyK+AUWPpoATD3xr7LiuI1eLlSs
         cv3sEtOnH8W3U0m+STS5rFNv3n2nN4qUUAzwVc44F0PDnr3jOZbaDLKvrLbEjA+3l8Au
         5SHr1/zSFIaPfOFNyZ9i2usEP0czP2PPy9BF0lkYxGWcUztu11XB5wZuDZvbWlmDxjs/
         wldQ==
X-Forwarded-Encrypted: i=1; AL+hErHzAqj4pHTj/6FEPu0Oo0T71pPHQkvPa8O4vgT4jMaGokK7h3ikpOyhcp5DRr9oT0u+gx6zDP/5V9ZCq4VBnv+R@lists.infradead.org
X-Gm-Message-State: AB4q+uEaXy7p78iDwLDNJpxeEeTQadWpzVCE337YzdQ5qLpEQTcS6mR0
	eeNHYUPnHW+/EoT/HTmLAamKR0S4Y0YquTxDahA5zEJ6zaPk0pSHu9hfBXoX7R+oO4pgTJxTAaW
	HyjIQ6AOo/8+G5+RYHPfIs6nDKIJUNYXOx9oaKkX6v77KIYA47SE/FbGMsVo+Zjb8JKftagFbwQ
	eL0w==
X-Gm-Gg: AZFdTZcbP9k06salGYLOWP6K0SZY2ZLCArlH0IFKIk65fdELlVyFSkyZssvLWNoDEXW
	Lr52REseC6rDXHX/aj09Jh7us5epof2KZjQyurgYkZPb9P5Io3tIlWRM7Ywbnf2qcZ/zU0t67Nv
	vHnqzVgrb1KggWDdH/CnNzoaOzOzUkcMLL/H9SWWDNRLa0R7uuLgq7jPBB0XaUk4Fq4XHxIK+du
	zCB4jMm0SHr8038x8L/e0Kb/Tw1h3V9TN2p1P2/0CO4nPB8z3JZAgjizXXP2xTXnnucRutR82LX
	8ACm6vs0L3ECA+4ujsJXIiMgWcH92zt78T7kiaoKD35F04LQaxGGhqkuaa2v2FN4nqthnNHsT4z
	Q3g4btPdTNpDch/p/b7cayqq4xJeB+rZOvGYYZ8YHX1iYKlgK5YAuDXWPoQy2eQ9107zvvTqM1R
	aKctIeLWjw2ti8wFVd6/H+Zj0XngFrYHP9pBy2cVcAV22tjL3DYkGRzvS2oNYd2uJdc5lPu7BJ
X-Received: by 2002:a05:620a:410a:b0:947:1d0a:c89c with SMTP id af79cd13be357-951de582ed3mr249403185a.56.1797680946919;
        Sat, 19 Dec 2026 03:49:06 -0800 (PST)
X-Received: by 2002:a05:620a:410a:b0:947:1d0a:c89c with SMTP id af79cd13be357-951de582ed3mr249398685a.56.1797680946420;
        Sat, 19 Dec 2026 03:49:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Date: Sat, 19 Dec 2026 13:48:47 +0200
Message-Id: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAB9vJmsC/4WNTQ6CMBSEr0K69pG2KX+uvIdhUcpDaqzFPko0h
 Ltb8ABuJvmSb2ZWRhgsEjtnKwu4WLL+mUCeMmZG/bwh2D4xk1yWvOYNOHJ1Uymw3rkIcaI5oHY
 glOoESi2KgbNUngIO9n0MX9sfU+zuaOZ9bTdGS7MPn+N5Ebv392QRwKGuhsL0qpFFyS+eKH9F/
 TBJzFOwdtu2LyAP9IzVAAAA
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
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3990;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=FnV4J+kwzoc1jfUeZxi4s7oCyC2F0NdCeeaWGo//jpc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8kPowD9jtGZqYl9vQ/1BYEgdTGN7fuk4DZ1
 HHLDZOxDs+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvJAAKCRCLPIo+Aiko
 1TJTB/4m+IPzF2FugWbDU0vfVs5kLO6FU7gbMGOZ/GmJVN9g7COkxqSe0Ct5vcZhQZqp+D12K1j
 EVu7L2hd4knI/yoVsLPp07Y5tBw8R533hJFU7grjw6Uh+teFPuDtcNQfyKSvgyCfRmMIXRWroE8
 BDK0+jyCnPF/hItiVc8LFhrxFAljU35+8+WERaGXMZK5ay7ZRXECbF0mX+PCTlnJv1T9+Wlq+FH
 F6b15D+HK1Ft8tCXQq/sg4TabECBck3hYH3FavBetnQkJP/K1W8SD5f/sg6SpN1M0eubZBIaqre
 uchZVJcrjtRPGEL/r4Ph2N59h5EBjrg+SnOIzdRg2OGLPOVB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX04ylRAkVINNC
 iyoCeZym5jgXY8E+mmE9GNj9ChKOes6ro/zg85ZYV6WBpzh6jnwtvcgeLn3LQ0Lv8q8y4Jysh46
 Coi0rIpXPjNGJoO5bD1x67+iJCAvkMg=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266f34 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Ka6wsvzGNP8pmWH0AtsA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: bUR0409XE6xgQLPij_-HFZrLquXXScpr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX9HRCwo1PFCAO
 9WJmTC3bzJcfUqCCbrYe0LxFY5ABNjK1WYQUhXPaBs8WJhOoBJ0cnXgqeqx+eiizseC62s9H0Xh
 DNg9FEu4ck+jf8XWTQipmiDx/b4AvlYIW1uuD7Jz3LJ2UBvAcFaQJv53rplRlZRybvADdwTtiWm
 bY4LHd2zVq4z7npcx62lKOep54UvQ2IuXmdAbjvNhqMwNTvKfpR4xduP4SyY9021jDQ2AA5joG5
 Oy6kQ+nrIp0gOCmhzF6/tbmiz6HIbr14UI5tUtJxzdMZc/dPZsx6jvAvFFv8kF+Wv5vhVBug2G0
 UomDn/iKNncxjTgxXWLUrTzA9WTWB9emgSIXHBjxqe3Bze2RrWX2tU/OJ90kbdb4b7dW/gp18er
 62MSN5q5jrBymzQaTvOkUWdK+Hd1YpMNX9udmRb063TSTXaYGJHWFYGhlZjLUlDwpIxMBulrgnc
 YsO2uOwjcQmUPc08M6g==
X-Proofpoint-GUID: bUR0409XE6xgQLPij_-HFZrLquXXScpr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_034909_308205_F7C77145 
X-CRM114-Status: GOOD (  20.77  )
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

Four pre-existing issues in the driver, pointed out by Sashiko, are
fixed first.

The GPU also needs the Oxili GX GDSC, left on by the bootloader, to be
power collapsed once before its first use; mmcc does that at probe.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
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
Dmitry Baryshkov (18):
      dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
      dt-bindings: iommu: arm,smmu: document the MSM8974 GPU SMMU
      iommu/qcom: disable the programmed context banks if domain init fails
      iommu/qcom: don't report faults on context banks without a domain
      iommu/qcom: don't touch suspended context banks from the shared IRQ
      iommu/qcom: keep the driver data until the context banks are removed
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

 .../devicetree/bindings/iommu/arm,smmu.yaml        |  35 +++
 .../devicetree/bindings/iommu/qcom,iommu.yaml      |  21 ++
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  74 ++++-
 drivers/clk/qcom/mmcc-msm8974.c                    |  20 ++
 drivers/iommu/arm/Kconfig                          |   1 +
 drivers/iommu/arm/arm-smmu/Makefile                |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c         |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c      | 138 +++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |   3 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c            | 332 ++++++++++++++++++---
 10 files changed, 587 insertions(+), 43 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260809-msm8974-iommu-upstream-144b1e2a15f0

Best regards,
--  
With best wishes
Dmitry


