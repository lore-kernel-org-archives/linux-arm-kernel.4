Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E40F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=asM9JpcN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6O+KAHr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KOP/OtFM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=; b=asM9JpcNb36NST2V/r023OWd+v
	nECpiAYfCHFg7ugxvII16JEQV39SMRLLMLMsyDP8GOxsd0f3sZQFBVWZO5EJC0RGgb2bKHvNIVLbW
	tKX1DqwB6BXy+gic67ekFL4GD2Na32GpACf3mxXZmwVRMlQ23Ke/z2iYtKG+td3YgC7TyYKr7ujKx
	TA+zMztvhJoLccR9gjLHcrFGOlHQjrXj9OQ3pcXKKYniE9xCQa/Hepc55Qv6BAQaifnP6xyrrAom8
	SfwCsutdRgmvfRL/bUXqXi7rWZMXNq72P82FofeEkMufhsw0hCyBQ34l0bj6VgJrEt3eOLFAhmIPH
	gSXY5CSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsM-00000007UqL-1iIr;
	Mon, 21 Dec 2026 08:36:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYsA-00000007Ugn-0dfS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 08:36:01 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pD4W2742585
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bddCaLmn1vIpsVJFs1FuwL
	Pa4416n9Hh5yCXw6PgxZ0=; b=Q6O+KAHrWibR8FfsEyP+wcnNaFKXFpwvviHjzV
	CsUxzVaN00RKpHleRCVw7hXdT8L/M3XKSaBsRAZMLwbbF9d5Z7IBgCQG3bl+OSHC
	DagryUJ+QgIqo99i9G4Q0SGGRN6oviUXjXTywzaVZAZXERViHAMBBzC4iBaf75IJ
	IGT8Dm55Udi1He3xdeInTsN8J5Vcep659LVg2NAQ6SC0ycd2ZbhNHzIF3+OB3jLC
	y5khzOSV5jBAzqA+WyCkuhJWnUl6lmdd/+GdUxWMeednGZevpDp2DSKRlVdIOXj1
	LasFN88KfIDHBYGMHwQyZQvKWbZCZOVHN8cRkIKCc0O5XfQA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188dk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso294983785a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 00:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842157; x=1798446957; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
        b=KOP/OtFMzeGU2z0T8ppqr0GUBiDiaF9XB5DhJMo+u5Mi6d1uV83pwGpjXHs9US2tr3
         j38+HcEqDOFdMCdWBAskbE8E+xEEOILXT4mjiqQeeX1PP9XY8BfSC1Yvfgt9AAJn2ABn
         Ih0CqZcMLrEvteYOV46HB8C4o8r3O3s/BdzXwzfDkc+R9HOk43TmoF+Iv+ofvOOHlVCg
         1V3A520t9wBrMTVgsfwvPjQFQBCev8V9MQwXd9m502bzvxQm5efoMIADTXLUqbuXFwya
         0I481C7FVgUqv9QBzyXxv/wu6aAhNjmbo+tTKyUYWZRD1C1zTqhAI0prs7OOKRp/oZ7w
         P9Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842157; x=1798446957;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
        b=2H5CENPt/YnTcM2VGLWp27ovrRy2hyOtbXAaWxmHnxAzDoIrocC9QPO1M4+R3QSbQP
         p6jfPbdQU2jHWDSwJ9Fuu9k1QrE3+pGeCm+KP4WIwg3fnf2m276wPl/GiaXAbEixF0ik
         hGh8VRP+EjLjMayG6fTT2DqloLP4TLVo6pgW14vA4FUNtJwdvm2ZHZaub6YR8jB0h6cf
         NJNxWFuRRJJ3L93aLoP/HNwTsPz66+Zz+I4jyP+21WybW48m9hebZ1XN51QapMSGTNbp
         Qn7ypRP/30ylO58Tdh0yNANer3ZL0k469As2VebMR6Cu2hH7+Lhs/jYirvHbWotj5nEk
         7cIQ==
X-Forwarded-Encrypted: i=1; AL+hErF1iD7q0Dd8+B2zcGADELPUj6ib5jxde3oFtDbR6PVGYB/G6eO+B3R73Acga7T2RqbAZ5XV6jL6ytmkL0jVSuGG@lists.infradead.org
X-Gm-Message-State: AB4q+uGT1de1+qMfrjYgew4AmUVeJWTJ0nlOyYhnwWe5nz8m7VVI1FUx
	5aY74gq/uGqqTEdcPY0YVqN6y4RqefUpU5GwIkWbXeHw11RmW3WeMMjg/HplD7tCztXrxkhIJ34
	Sw3BHXHeaqhFYCJvt+AJQWDt6pdNrujOYQtnXR2fCq3nvQuxTAXUqb8f6dF6MJFQ/PyxXJQXxwr
	PRhQ==
X-Gm-Gg: AZFdTZc7v6FXsDTaN2pHGio8k+zGbi34i6avP3xrIAjPEVbwHXKZ4m7jT3TkGmG1CuC
	JyP2x/rhe6IL/XqWedlKfLFfkQrLqUyLkanw8YPrf7pRIQToHF3ULWegYsTpQUztx4V4PsMvG0s
	EdMPmQw53HGYfaFg2+8GPr9qlRYX6I5oP/60oJQbRftwbNgmdcdGh/excLo2CteXUI58TRGcXHZ
	1wuzrzPPBgXYphuZ26CE2nhnIoKU0BSVQFpudB1pFQfmqRDHcQ3mwHVAF+hVPuGy+OglVJ/c+oZ
	58s2ndGnWgimKYHYrTTfAFEdBsFQ1yEsY9FxwvcQTXCp7xQhqA3Axb97cO7UVw4s2eDY1NSv9sB
	ImV7mb3jptbktdHeAeWBUYpoyjcC3l4QCLbV74rtcSixnI0IWckeu2DxJAvzRiy8c1NaeqWrVIT
	oyb/v4
X-Received: by 2002:a05:620a:4594:b0:94e:ec0e:b508 with SMTP id af79cd13be357-951dd4c0e37mr1322958385a.22.1797842156825;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:4594:b0:94e:ec0e:b508 with SMTP id af79cd13be357-951dd4c0e37mr1322955185a.22.1797842156300;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm153644366b.78.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: samsung: Number of clocks cleanup
Date: Mon, 21 Dec 2026 09:35:42 +0100
Message-Id: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz1iqLcHAVVCHkBgwtGkVQ1UJc
 XcCjG/4fwOTpGLQFBsk+anpJ2ZQWYAfXRwENWQDP7gmZkL/mtHc29Y4YEwnDV0nnihU3LsAufw
 m6fV/XdvnbVu7SfxyrmDfD7zKfY93AAAA
X-Change-ID: 20261221-clk-samsung-nr-clks-abec11d52fad
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=10p48pqvpXGrXgEDuzv9lnh105O58Qngctu06MNUqog=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTij77dkqdN0Vgm3tEmaOu3kgzpo+UOpNmFI
 RVoUCLRAI6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk4gAKCRDBN2bmhouD
 18COD/9GoOH3hsn6TujubIzaDcpzQTF6GieQ2wWSQbbhqEi9+mDp4gRP9z4AmJhXZPeyl4JDqvC
 UrKQWS4z6Ww/89XHSnrbEZQ+jHc9i6bz+e1VLqMDlmKjDYySd4z2s0sN+NCI5o0qiGslAyfeISH
 tntS9rV7nEH5mltK7jMYgbygG8v57LOJDAbcXtTsUdvCxIjLKxp5xedC+VxJwZFI5aB4csjZOvt
 Z8Ztp2Qb876nMIGR0lRnyFtMoOmtmVTmfBTymSuNl0LwXVHL1+N792XQVejdaFz75ekVVc81py3
 23kr0eV2GAjcGbDr5erHsFM1CQ6xjqrrmiEr4QXG3+e9G7u+oKgrex3xmAoQV35J8xydv+9dI/a
 KsJU0CswacrvahmoDbIryd8RN4sgXnG5ImbvFT4F+M2xFcqQMJ6Ej8tl0i8A133umytETEVALm0
 u7XH5bZKPT2khpS9MnMNmK2CjDKzU1W3/o2fpnZ3kQVAAN/Hbc4QOzxkDM09u/6SeumAREVUOJY
 jdnvQRVLUhFQblIFwVuplmEHLAx6vzxI0JAqHUOkMJfK2bmbCcY35pq1ifr9/cetA2vqMO7mN82
 EIPHIFeaaHWx8yTCYx8diNqqbdfSFnYjPC3Ke+RH1XoeadBdlZMXPLc6uNhwiMasKx1Eoht4le7
 Bkv3bZZiZI3Bk0A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: mVlXjb69ONbElM7e_JZLgFK5M8x-2i8k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX7mwsu9w/X6Mq
 mPN0O1wRZhpbR1Vkf9F6YB2MbJbqN2i1M+x//43w7ZTIP/a/wfzi5J57OCI4Dyjj0pqpFlAV3hl
 YB2r0p3JIW0lDX8QEmbZPLsOnWZS/ro=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=He-TL0Pc1VuDpZjsiZoA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: mVlXjb69ONbElM7e_JZLgFK5M8x-2i8k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX5o9XlsVS/T3D
 X/Pv6UmsE+TCgJ3CkQ/vSx0Zz2D5RwZQ72bYY2FawWff9DyO7+oifQQlvhyKLomFgiQ+wR2lU3N
 s2yRTuPu6KE5WpT+4lSW6YMhd6r1Zo7bQXR5ZbLrIb37cQtXLxnQbL93wXJnQPgAcWihf7g8UPd
 jwjjUDfVjruRlNHbqf9KB6o7ffy18VO1Jom9UGf07+fV9u9ieJjQc12ofsNwxtgpJ9hdMwM94Ah
 egJQpTeHvc4D8pK2SRnB3qYgsHGdfW4td2VusEPhB6P422816M+DbupLLqBqeU2aCREhwLQJrNi
 WjGljJ5nELP5HAmM0W7MXSxxLFfe8IBXxNPYMpCARA4tXcNoUavkECVV3uKm6in5xiNPhVgXVbx
 KSlhCjbu02qHkb9r9flmrYl++KZnjxN1SWrZC+4Ds5aaZoGg/ui2GoYqIhQN395ZXbfDqoJz72Q
 YW4QvPP+MEwjuFVeY+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003558_210632_75A9A1FF 
X-CRM114-Status: GOOD (  10.87  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I removed from the bindings all defines for number of clocks, but
apparently not everywhere. Few left-overs.

Best regards,
Krzysztof

---
Krzysztof Kozlowski (4):
      clk: samsung: exynos7: Do not define number of clocks in bindings
      clk: samsung: exynos7870: Do not define number of clocks in bindings
      dt-bindings: clock: samsung: Remove define with number of clocks
      dt-bindings: clock: exynos850: Remove unused DPU_NR_CLK

 drivers/clk/samsung/clk-exynos7.c                  | 35 +++++++++++++++-------
 drivers/clk/samsung/clk-exynos7870.c               | 23 +++++++++-----
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-------
 include/dt-bindings/clock/exynos850.h              |  1 -
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -----
 5 files changed, 41 insertions(+), 37 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261221-clk-samsung-nr-clks-abec11d52fad

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>


