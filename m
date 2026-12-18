Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08808606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hiBE4qa3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfOnCpxv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4fdDGGn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=; b=hiBE4qa3VnFTxf
	iyDyiNE8FwNsllDC8NtWduDvCWgisUicIltvcSxiC6WeNkOG1XBQvEaQOUkaiUYUQPLBVmAQj1H/A
	bbyM1aMxy3+b6sJkTleBh1tWig2aYb3zKg8AUGhjKxigA10i5tayDM7HJ+tKZp8aOTVFAKJRvSN0p
	MVfgmXR5+GukBrmtADXQJBp+DbBd16Y22lczuFr4c6h6gWtu9xfjMHYkrlbPpzaRE/Gs35zYGSxMT
	m6385GIBPLncwUgvB0FsyfdSn6bQOtG1SLIqZuUJKO/i8zONrqBigPir4oQAbvPh+M3P4J1mTzC1S
	u3lLBEth+rEARtCEoxQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYaf-00000002ioQ-3zq0;
	Fri, 18 Dec 2026 14:05:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYaK-00000002iXj-3kCR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:05:33 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfrfK2454440
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:05:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=; b=lfOnCpxveATakqeJ
	h+zJkWSnbz8BB8jwHeZsZxDReHLPJ1gRer/Z/kAvp9Pw2OYBHX8KHISwCI19vPOg
	E17BMv63ez/oeEf/bllaYEBs2+g6qsI7W6ulphjD7D+0ZS0TVOSyTH3+KDOMwlV5
	RSc7iOihWm/axpmiPjJKqPB5aSNGztVYrmqjIjDoi6WAk+bc6FWqbV1qYy2nruKl
	g1OyjXhGOi9YrxUKh68XsGvT0QiSGBoO4BvAnjiZr+0/Hvv408S7fgqshhRtadz5
	bLmxiU961k6AtrtsDM/axGrPAbJ5JUg+JNJXRVe71jeE9BEgYeUgrtW1g+hDSrz9
	ky4pdA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1v0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 14:05:23 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd8852f043so97200137.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797602723; x=1798207523; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
        b=j4fdDGGnqdeNLGpWvU3BtvCYa//vfF5MdoKHrAfSMTaACrcxNdSNDk1/7zM1FJLMM/
         9QyCCYCt+/BVNiEZtXszpFivVjrc07aiyAL7L9EoIELlIAlTz1ntLP18s1YNPGfQW+8M
         j75UG8YtlFAwz27NPB+vu8o7DKodRM7sJfBdnHDy8iOOS9t+mOtqtUnvHSqE+JQlcnyt
         8jqwWYQVusK/Ig54p0ByrE32/k3QzJODixtoA7Onk3/iLq/nU8DOWNArMtkJag94a+qB
         Kfmu/8wukRTnsSELW3FuOK/VeckwJOkwDX0CJrr9MNrd9v8h+fLjeuAQ02eXqytwTQK1
         1vLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602723; x=1798207523;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7v35F5DvQYNatjNIbCeBl6Gg6DbplLt1mOpTXohq750=;
        b=kYeUeyooItGUb+Fn3WZcxeoEwrIe6Qh94nZdHIkDgQOeyXaXYsXmhyTtMaKx0mm0WS
         5PvcleV1GewuwNU8ecoq0pyN2Si2VzeAt5Ac1E6l2e8H4PjTHLHhTc2x+3TdS5rEJj/D
         FuyW80rAzygMX/EP2SBeoc4rOUXeo1ID4sSMSY8AKAaoxqtdHnxUK5+7lyl3woONCDd6
         MrYJ2lJtnkasc2pXIdEoux1AyhcDi3lQCgcDouEC5uUSTDUpKRQMfUoDHuQCDb3K9DCU
         3ow9hb32BXs7UF8nvuy9l2rLEL4517/zxapaviIo4I2Xnhlwgog3+nl2oNkcj/vjElsC
         nojw==
X-Forwarded-Encrypted: i=1; AL+hErEru5Wo81YlIDqGLZpXQ0WzsG9UM+Ww/B/ZyJ0hvexnuhr8SI2SbujxdQy+RZJWNN4uN+oZINmChCX/tuv1mCDd@lists.infradead.org
X-Gm-Message-State: AB4q+uF0TnvuUVopFV/K9z476OxOTxf7B032XsFBqiv02AIfqjU+zRUW
	jGj8VdKOPSluSrbJ83lQAs0PAp1KWUWKD0AuVfYLscedxsRjtk0uwz6qjRKUhoxSIUoqLuK2PaC
	mY84wVObhh/7di0VP+gtO6bJFm5J/wZs3vWiJEhDjmpKU6mderyEMbPxVmnJ24FwkpQ0fNXWYnS
	7Tkw==
X-Gm-Gg: AZFdTZc/bXx/mVmx1idxJqUdAvdx0kfJK83ilzLd5MWgo7kw7QrlQM1hQnLbV109Jhs
	LcATTMxqzPtrzJ5sK0RHOz4a7hbjwEZRd/ZULUP39Cfn3L0gEVExZiEm5h9KaQxCu20dvagSaV9
	DxltaWJ7oS6S43bUF5xBM2SG34BdzmnlMEa6sG9+e3Ty6qerafEaompulzgXHRoEYxRWlrN1u4D
	3F8kWLL/sLzYrPwP7sq2bC/hOXxLgX1J+Kydfv/qU0oFVmSsO+D+f6nJNlxN5/N8BHOgb0Fp5n2
	LHC9jhviOC09DKxmEte1McNqKzrhpvy9oooOLyIGzX3muRAJLPvmdJRRvsjXtE2UkzoQRJmKz2P
	CUrA2h3/bhwGgNTXvkBChGrNpddsbVhWwoJtOpZSPoJWKYk7YCnq2MZ5V9s2rs4eK2+sMBBzvEQ
	Kmc6QlFEUr+tVUBBszeWM+P2grMx6i84LhMZjKwdyMe1hC0Q8WWa3xQU21RqIWb1MvnLCE8AEj
X-Received: by 2002:a05:6102:f9a:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dd7d21b522mr745845137.30.1797602722970;
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
X-Received: by 2002:a05:6102:f9a:b0:7db:bdd9:4ad2 with SMTP id ada2fe7eead31-7dd7d21b522mr745769137.30.1797602722395;
        Fri, 18 Dec 2026 06:05:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de4a2dffsm20403041fa.20.2026.12.18.06.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:05:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:04:49 +0200
Subject: [PATCH 2/8] Documentation: media: document the V4L2 decoder CI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-media-ci-base-v1-2-61d2f4bc3964@oss.qualcomm.com>
References: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
In-Reply-To: <20261218-media-ci-base-v1-0-61d2f4bc3964@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Valentine Burley <valentine.burley@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Heiko Stuebner <heiko@sntech.de>
Cc: Daniel Stone <daniels@collabora.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6687;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ixhk/6Bj/YCJ4c2iI0jGpn7tnA85Q2CiTVB1T3tk4VM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJT2VngK7/xPU2yLp2w1Fhqm+C8WieVQ1VXHrW
 r6WccUCV4iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayU9lQAKCRCLPIo+Aiko
 1YPDB/4zaBRRgpZ3CKip2xAhjWDGwotG0gaP1pB0hSuVkqXLI1tt0EVF1uv5txT440ITXpRJxcS
 PFlh461z2LPekgQD8gHoNFIEgnn46pzbcVhohB9dAVPvqP8kmio9G03O+XJwI5ZkqSfRPsdFHFv
 s8jjgFLZixaMWN7sN5dnDIsm/R5KKCYoY5wTTyB1gFSuA2TkpSzLa0wLN1hbXF4xn/Cx858q0gQ
 jkWI/+vck9dZb9ZlZGzDP08+fcDf8v7Q6KQI2eR2axHC/CggOusDEtUR9ksgll7/dqgwouoBtYN
 9Gc1YtG5gPpCQUnkXbgOSJEYXmPtRi/Ko7HqktoloLDS5lQo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: UgoXnZwzq5DOluD4GlNtQoKtbaK-q7eX
X-Proofpoint-ORIG-GUID: UgoXnZwzq5DOluD4GlNtQoKtbaK-q7eX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX9akkCOOpdm0L
 1dpwIppJRfcej09V/zAvddrTDhS+gki6Z6MGkK6/zIpjRdZnJByvIH8iHrt4GFwWnMps1VgXbj9
 xQ2NajNM29j8Dz/mlXZWMKSL2B/wbCUK6j4N1E07iEzF8KfqVpaNat8n1v9Uoa6RLZidQ4zP9ij
 ugs/K3XXGz+3PPTUvO0FpSqqsxjLT7Qc7Je/h159APiuSbx7DkmD1yCE2zXio4jeOWaRPZuJJFk
 8Uda/huqAJ0Bq6Xa4R2i+nNQpBO9Kcl0+24Apr6l2LTpgmaJBM241WF+1Cy5ja5SfOI8rDNROPK
 SKjYzJ+gRq4Z8HX9rv8EAziacsg4V0FVmVglSclEsc9TNEmZX4fnrccXj3/kBUk0lOsjfiKTa6r
 9ZJSCiqHap79xVzMpLbOwbnRi97ArQB6EKDFQZrWBHWIFjvc8UoG4bIfoJVL8V9BnLvq95Uf/Th
 gQC5NnSUzgv4NvRsxQw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NSBTYWx0ZWRfX8mlKFZGgmOIZ
 hcgUi8nU/B9gLlsGS/0rPmCA2G8rHvwRsKtLXtXDdd0/INBcT0bgwUj237JlzF+vOr/g/PxuQsq
 FX9STiffmf0W+eHRTciPrAq6aX92yYs=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b253da3 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=NEAV23lmAAAA:8
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=xq3W2uTSAAAA:8
 a=TcuGbvVUjcgKqz927sIA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=P5L7wpMTXyg1GfFA3Gwx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060525_319555_D52D4952 
X-CRM114-Status: GOOD (  32.17  )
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
X-Spam-Status: No, score=-25.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe how drivers/media/ci is laid out, what the expectation files
mean and when a vector may be skipped, why FFmpeg is the MPEG-2 and
MPEG-4 reference decoder, and how to enable the CI on a tree, update the
expectations and add a board.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../driver-api/media/automated-testing.rst         | 122 +++++++++++++++++++++
 Documentation/driver-api/media/index.rst           |   1 +
 MAINTAINERS                                        |   1 +
 3 files changed, 124 insertions(+)

diff --git a/Documentation/driver-api/media/automated-testing.rst b/Documentation/driver-api/media/automated-testing.rst
new file mode 100644
index 000000000000..ce777f8e538a
--- /dev/null
+++ b/Documentation/driver-api/media/automated-testing.rst
@@ -0,0 +1,122 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+==========================================
+Automated testing of V4L2 M2M video codecs
+==========================================
+
+Introduction
+============
+
+``drivers/media/ci/`` tests the kernel's V4L2 memory-to-memory video decoders
+on real boards, using the shared CI infrastructure of gitlab.freedesktop.org
+that Mesa and DRM CI also use (see Documentation/gpu/automated_testing.rst).
+
+Each pipeline builds the kernel under test, boots it on the boards and decodes
+conformance bitstreams with fluster_ through GStreamer and FFmpeg. deqp-runner_
+compares the results with the expectations kept in the tree.
+
+Relevant files
+==============
+
+``gitlab-ci.yml``, ``image-tags.yml``
+    The pipeline, the Mesa CI version it uses and the container, firmware and
+    fluster versions.
+
+``arm64.config``, ``arm.config``, ``build.sh``
+    The kernel configurations and device trees. One kernel per architecture
+    serves all of its boards.
+
+``suites/fluster-<soc>.toml``
+    The decoders run on a SoC.
+
+``hooks/<driver>.sh``
+    Optional driver specifics: firmware preparation and the driver's crash
+    messages.
+
+``test.yml``
+    The board jobs. Stateful decoders are tested through GStreamer and
+    FFmpeg in separate jobs. An FFmpeg job whose results change too much
+    from run to run sets ``allow_failure``, so it does not fail the pipeline.
+    Stateless decoders are tested through GStreamer only.
+
+``xfails/<driver>-<core>-<soc>-{fails,flakes,skips}.txt``
+    The expectations for a board, see below.
+
+Expectations
+============
+
+Tests are named ``<decoder>@<vector>``, e.g.
+``GStreamer-H.264-V4L2@BA1_Sony_D``, so each backend has its own results.
+
+``*-fails.txt``
+    Known failures, kept sorted.
+
+``*-flakes.txt``
+    Tests with unreliable results. Each entry should say what goes wrong and
+    link to the bug report.
+
+``*-skips.txt``
+    Tests that are not run. Only for vectors that break the tests after them,
+    by crashing the firmware, causing an IOMMU fault or leaving the driver
+    unusable; a vector that just fails belongs in the fails file. The vector
+    that times out after a crash is often not the one that caused it, so
+    confirm a culprit by running it alone followed by a known-good vector.
+
+A job also fails if the kernel log shows a firmware crash or an IOMMU fault,
+and ends with a warning after a lockdep splat. Each vector is marked in the
+kernel log, so on the console a crash appears next to the vector that caused
+it.
+
+Reference decoders
+==================
+
+The MPEG-2 and MPEG-4 Part 2 suites carry no checksums. Fluster decodes each
+vector a second time with the codec's reference decoder and compares the
+frames, allowing a difference of 2 per sample.
+
+We use FFmpeg's software decoders as that reference, not the ISO reference
+decoders fluster defaults to. The ISO reference software is published under
+ISO's licence agreement and cannot be shipped with the CI. FFmpeg is a weaker
+reference: on 10 of the 43 MPEG-2 main profile vectors it differs from the
+ISO decoder by more than the tolerance. A conformant decoder can therefore
+fail vectors that it decodes correctly. Such results are a regression
+baseline rather than proof of conformance, which is still better than not
+testing these codecs at all.
+
+How to enable automated testing on your tree
+============================================
+
+1. Fork the kernel on gitlab.freedesktop.org.
+
+2. In the CI/CD settings, set the configuration file to
+   ``drivers/media/ci/gitlab-ci.yml``.
+
+3. Push a branch and start the board jobs from the pipeline page. Scheduled
+   pipelines run them automatically.
+
+How to update test expectations
+===============================
+
+If a change fixes tests, remove them from the fails file of each affected
+board, and from the flakes or skips file if they are now reliable.
+
+How to add a board
+==================
+
+Add what the board needs to the kernel configuration and its device tree to
+``build.sh``, a suite file, a hook file if the driver needs one, and the
+jobs. Then run the jobs without expectations, skip the vectors that break
+later ones, and commit the failures of several runs as the fails file, moving
+tests that both failed and passed to the flakes file.
+
+Jobs are named ``<driver>:<core>-<soc>``, e.g. ``iris:vpu20-p4-sm8350``.
+``<core>`` names the codec core and its firmware. For venus it is the
+firmware version, e.g. ``v4.2`` for ``qcom/venus-4.2``, not the version
+of the core.
+
+The suite lists the decoders by hand. A job fails if the driver offers a
+codec which fluster can test with the job's backend but the suite does not
+list, so add the codec to the suite when a driver gains support for it.
+
+.. _fluster: https://github.com/fluendo/fluster
+.. _deqp-runner: https://gitlab.freedesktop.org/mesa/deqp-runner
diff --git a/Documentation/driver-api/media/index.rst b/Documentation/driver-api/media/index.rst
index 08fc2cfc07a3..aa4067ff528c 100644
--- a/Documentation/driver-api/media/index.rst
+++ b/Documentation/driver-api/media/index.rst
@@ -27,6 +27,7 @@ Documentation/userspace-api/media/index.rst
 
     maintainer-entry-profile
     media-committers
+    automated-testing
 
     v4l2-core
     dtv-core
diff --git a/MAINTAINERS b/MAINTAINERS
index edeaf76858f4..206cd22743e9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16720,6 +16720,7 @@ M:	Dmitry Baryshkov <lumag@kernel.org>
 L:	linux-media@vger.kernel.org
 S:	Maintained
 T:	git git://linuxtv.org/media.git
+F:	Documentation/driver-api/media/automated-testing.rst
 F:	drivers/media/ci/
 
 MEDIA CONTROLLER FRAMEWORK

-- 
2.47.3


