Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFA2606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3q+m7q76;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pp7Zbz1J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=; b=3q+m7q764pgKQQ12Fba63zfTms
	g+Nyb4b5nzBESUBxXY4QIh3CUj92Ttv2z6Pa+oN96iZwf1EfKRCsJo0ioy1iBtHHmULYlJAdaYkrC
	fkaLtnoTfieQm92WgrTStNnELPzNvBrSMf++rgN6hA9CagswZZLmxEY0FrS+UjOfvHj6yEuSApAkd
	/8Y2EDhf4+k6pV0MaVwllEue0S4P1GzUdYA+s+4Ed6IAwrz7aGq1YbAJyKQqW4MIqp38KDLpoGC5U
	KgAdl2bZa2+YP0TLk0MIdaOacNsSfv8f3xh30/l3IxKCDucAJOxnQV/9Fc0MOc2yRuLgatPH9OxQN
	95bSp8Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQ7-00000000I6Y-1Zpp;
	Thu, 17 Dec 2026 19:45:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHQ4-00000000I61-0LmY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:45:41 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJavIq225019
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dGu1Pu2GB9hiN0dATRVVf8
	2cIyKbVTHKkxea5pdfBiQ=; b=EOsjavgLJOhdY96ZHUjgz8AhNu7y0mrOHo/mCl
	sGuJ+atBtUGOrvLEvuRJ/MrMtSgnf4U0jc3ofpR1IupfrCvhPfB0Q2dh1L4ocvKO
	T1thBm4va5Te+ZrB69/zpw+tY4fZ1aXuy/59kwPAh6kI8xrZqtjNEyRZ9BeMxM/K
	CnroYiJtTkH/npkiHlbVSerWLn6eipWX8jrczqnR40leepxsrsO/6J9KbJyM/1sz
	K1kJu/ve2JKj8iVBxTfTviUozn1RDP4pOz6KBz+VOtmI1UQDoH7lgcr6zH2HYws4
	M4xRgM84h4icf/eKlpU4X+zqqwnoPj0UMP3zc8tBah0FhLPQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69b0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 19:45:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso169435085a.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536738; x=1798141538; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=Pp7Zbz1JeiX1xDrE7QtWlBPvDbunYawS5ikxtzik0ZKzqb5CLB9lYSZLysMrm1uoTV
         s1/IA6CWB1ehH4Bvru3R/i8RdRJ2JfU2GM3RexdIIESuIwnXX0rq/lmgrufJ3go1Po+e
         V9iaUzXS64ew/hOUevLfVpY5km5kfZjf3YZkPkUMZ7GWGzbn71tL8MGB9rgAIrX3YH8y
         R2TwVGo2i0rXYUnWBaXp7KhlTicy3yAu54/lWWCMLdoVD7/XRTne9kcqEK5kzb3tidRg
         G7T23OUtJ96L1Wt8An1mM4xXHqmOto+ykvTdPIPPpNx2E2e2uTEnb+lfu/fMLDIapAt1
         oYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536738; x=1798141538;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=AVPiGjyiut0Pdqf845oMeLyt4NpZ9I3Hx3bhbtRQoCgzCoXSMvAGaEGeJysIyVDrTG
         EELNUPla28ORgv1cCzETuIZ5uSxmMVJL65Qc3I2bPlXfreEHWpirCaVsErGeiNxALOBv
         mW27Wur6bU54GSYolEHIXOwxX2VozAb8cZTMOjECY33z5K4C+tThMwHtEEMSEpsVYbBL
         puAKbfKqPZKboudJCH+/pxxi0DXirSMusuTjonYQVGXRkj7e07EmlJeNAgcIT93KHGZs
         hbnysl4j0o041JW8AFAdrtnmI7ozpknkOBq8aB72+GVv1jRokuuIRLBaxTttyaGfAFNC
         5FiA==
X-Forwarded-Encrypted: i=1; AL+hErGSba2uaERv+sv6ufWtTYlxOK7PoeMVye5Q8Q/nyIprOOi88z8f8XBDiGftXw8nU32m8JBwWnYWXyLFKGSWoXns@lists.infradead.org
X-Gm-Message-State: AB4q+uGLl9wUDgMcqYdBbqW7JnKOIj5c2d36UyNWqJariVuW9+bhk8UP
	xtV3AtlSJPEK8lzEFo3Jc7xUL5DDOk4E8ILjCR/FRd2O0t6MURYbgh28EQAKvTEosoUDMtbWD1o
	9THIB2coizHqLxqbxtZd6GvaJzKkW2wa2IJPGvP61ItEfF3Sxht8OGV2fYcF2e8SYAmtu6uTrQb
	YGCL+HZBCJ+g==
X-Gm-Gg: AZFdTZfAMync9xEsXRar4WnpdUoh4HmxhZeidL2dzf79bLIb2Gk6lzFfr0i8UxtNSFS
	vR9ZuBYgFVWmPlZSbIzDcVAw5ORKHLRh7SIy5iViv+u24l/F4br0ChkE4T5c9KwRModID0Xu2Wo
	cuNxxnNJorNnqvFAg0Axw4jDB7wDzIDPfodcG8xscut0cMYFa5LU8XcYriYRfPBiNRqmYk74AEy
	ZSv9NnaYS07ssMnoK4el1AER8qQemmhqdNjWjbJVfuSQh3IblvukOAhtn+ZW/Of0ElxT5jCKNC9
	OQ8sFWeDQLKEJl2oQF74nqysMj9sqXqlXZcm/oglsoxkDqMiA0U9aJpA+1LXq8tymyhZftescKh
	uGFICGQA9Lxu3Nv+1AcWXNN8SsnhKTm0kT6O024szh8rSaKpmt9TnFwf8RbWzy68sahWY8QTlHl
	yP4LlTgx80y3BdyzKScz2hu6KeCervmLXN+J0BFZ326GIZV97ugI92N8eqtid+mJP7mtUS2B+S
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387804885a.52.1797536738373;
        Thu, 17 Dec 2026 11:45:38 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387798585a.52.1797536737727;
        Thu, 17 Dec 2026 11:45:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Thu, 17 Dec 2026 21:45:28 +0200
Message-Id: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANg7JGsC/22NwQ6CMBBEf4Xs2ZK2QiWe/A/DoYVF1gDFLhAN4
 d8tePUyyUtm3qzAGAgZrskKARdi8kMEfUqgau3wQEF1ZNBSG6WVFFz3RZYL7kYSymZGN7m7NKg
 hLsaADb0P2738Mc/uidW0K/ZGSzz58DnuFrX3/psXJaRwRhrprDPnwt48c/qabVf5vk9jQLlt2
 xeWNYJDvwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4wRWbNOnOLkHbPsn/C0wQmuh1LmTGs6T+4UHG5VUBzU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvatu7JdpW+89wHI4CMml8fWzd5vM3MLpNOI
 2f130AAkVaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ72gAKCRCLPIo+Aiko
 1aDdB/9JkC2tFCwHoL3LXMR352+auphZqJFDtYAF+TFgJxHtEijj3qNb+h2dW4HaCj0vhP+97GN
 tjiKgvKhG+cC3NL8K5E99yMbodZFHReauzEkI9WSeAabZ0MvdOYPKzumre5DkTd/VOSUi3V0Rbt
 lgR28FEIYW9/wwjYTcvTlJXmhzoehuIBTjcWdhwB3zmROunduQHsZiRe0uo3XENqMF/j+f3OYKH
 lgKL2mWSJKELhFM+nql6VEdiUzeLLEafF01ti1OfSm5J0Lc/OGC77KILqpdGCucK44dY7iaE46w
 l550AFeq5Br22JrAEmN0jJb81m9BtRQb32mbLx0/KciRB2fl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXwOcB+87+9Yre
 e5j5Ib+/ptVn2rodwTf9sb+O1UkfIn0uIylfxbl7grsZvPbR9t88UlDoZ2okhigJ2EhfQN+CxjX
 g4NKmYihBJIwqGyDG3/mk8EdBEcf809oMjfnvafebDiBVZaUJYA85VAkLK0pZwekrlfWaz6rfsG
 3cEGhD2wSahNmqLFdmKEVhbkCCPFt+Lsz34q9SrequumcXU3sYhc6aOzn8NUDIudbHpFn/EUpoe
 dyz0t+6hO+gBdi+TKhQzY1HwNCvS6oVcs9o0ZzcVh5EqIHm5GDcUeQDTUq/7QDEasCT9TLmJixA
 K7E3c9sZRY3s2POXeGxGO7/6vnZ84tRaY4a0X8HG8cZJVeSzXnShBk1qNcfgZ3e074zpLtGJElJ
 WGTYwi4JkJcATb2aKfCgYXuiOFx0FP89ZknfrdkJnvUk0XSocel7GTPUCVySmWoEDsW13aNQqW1
 kS+2O7e3uFjwMyOuVhA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243be3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VTuYLJWuAafs2SjSZdsA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX5W+TFPD8ccju
 IQkbwUA/B6Q0VJjd/3m/CSAmrW6lafOhZGs6U+kTYqrHnub0fovzyv7zUbSqYfMZoS1Pwbzgryg
 rUiETmQwmTREhuJT2CD75kfje5wasfw=
X-Proofpoint-ORIG-GUID: tNQQsEOIXyiY5oS4lOufWrEvCr6E3qf7
X-Proofpoint-GUID: tNQQsEOIXyiY5oS4lOufWrEvCr6E3qf7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_114540_309016_FEDFDCFF 
X-CRM114-Status: GOOD (  17.98  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32-33, like on later SoCs. Unlike the other
DSPs it does not strip those bits, so the SMMU sees them as part of the
IOVA. SM8150 has the same problem. Its compute banks are already in
the upstream DT, so every translated SLPI session faults there. Patch 1
makes the SMMU driver offset the mappings of those streams, patch 2
describes the SDM845 compute banks.

SC8180X is derived from SM8150 and uses the same SLPI streams. Patches
3-5 add the SC8180X SLPI in order to be able to validate whether SC8180X
follows the SM8150 issue or not. It doesn't: on Primus the SLPI works
without the offset and faults with it, so SC8180X is left out of
patch 1.

The DT patch depends on the SMMU patch: with the new DT and an
unpatched SMMU driver, every translated SLPI session faults. Please
don't merge patch 2 before patch 1 has landed.

---
Changes in v2:
- Rebased on next-20261217.
- Replaced the fastrpc IOVA window quirk with an IOVA offset in the
  SMMU driver, which also fixes SM8150 (Sashiko).
- Dropped the fastrpc reserved pool and VMIDs from the SDM845 SLPI
  node (Sashiko).
- Dropped Konrad's R-b from the SDM845 DT patch, it changed.
- Added the SC8180X SLPI to check it for the SM8150 issue.
- Link to v1: https://patch.msgid.link/20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks
      dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI
      arm64: dts: qcom: sc8180x: Add the SLPI
      arm64: dts: qcom: sc8180x-primus: Enable the SLPI

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       |  5 +-
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 64 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 +++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 28 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 21 ++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  1 +
 8 files changed, 139 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry


