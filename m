Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47B6606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 20:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5IVDiq3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhSayu+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=; b=i5IVDiq3uHXBhzjNh/9ORmtPAs
	r6NQ2pVWuNfYcz6eCNi48U1z3rcGQDCCZmQREGVt7Bcd4DGsYgwYgHiPxSlPPHsa5/synGUcK1Rn7
	YXrXEiCPTTEPUiJ/qadh9VJSiiXL8085MZaSa1ohwLfjXTFHIW6Atw/6yOocdb4KUE/Vcki0AckZS
	aLEpMbslmh1MHOt/3gENyY7C9roe7k5+YZVppqyfyalULByj/MBQu9fulOMhR8YSpbqbYpK0+xVXw
	OOffIzTBv6nojgjo9m32O5TcR9RYaMCkN1BrPaAnaAjLpPWuTNizdGB2jQiTuHOhd+Ha3XYhhr/SH
	boFPdhyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTf-0000000FhCx-2mjk;
	Thu, 24 Dec 2026 20:31:55 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTd-0000000FhC8-0ibf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 20:31:54 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f71743cfafso19888815ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 12:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144312; x=1798749112; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=bhSayu+9Dv4ngxkBw9kNPKgGp/wBWmn5KkXME3wAAog9LPisaHTIRo2dY2RdFwyvDU
         wAz4gqcwZST6/8dTSQO8hjXDeSGwUPKx4ewe2MsqvvASlSWqhwgZJqF/NPIkTX34yoxB
         DNUQ0e/yWPz06jo1nj6IYHBlYLpW6XcFJ7orR1L4f4W9+YDWMRAeiJSVlgsiHOhryVNA
         0w1lwDvQpTpR7VZJTZdEpp1sBWqMgGIlgTy1dBbBmo/W2CxhnkhTeEsDXV9ivFWi/R9n
         J7ivuoYVGRzIY0eX7Iq+uvVO2RuzFVeVhyMmJ8Z+/DNOaBss6JMh2m2K31ghfsLsEFyQ
         I+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144312; x=1798749112;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=UJdNH4UpZuWy3Q3PoJ9qvbUe9iFofk1jxlrzwseMxSrSipKcRv2U69hAMp5PKFIfjE
         N4TYEuhg5lxsvdanV8P81wY5RXV9JMvV6kggMlZYemKSZwJwX/UF8M8J4PKx15rvmWQh
         zxk2XO36N0QiVldEcbtcwsxbc2OVpbXR89XArpeOo24d4S9hio7kPT8Y43h8Gd8ziNex
         u831UWCIlaAJIfS5RaLCKpwXFxbuPa5vI5XRHKSTjjri3qjSzPfVVI33Rolbu8U8X9T6
         ZuERQFkgg2KXqBjSJEPJam6P4E3CwylQt5rq445GDY610cx27iLctX96ceIqDWN8zirh
         ClFg==
X-Forwarded-Encrypted: i=1; AL+hErGBgf3pnz8ED28HIEI8zoCmRAUGy2oXmGIWnhVqmkGnMTzlhYFe6a5LaZgfcHAYuGBsvg8nY2MqTvRXj1hbIKUt@lists.infradead.org
X-Gm-Message-State: AB4q+uGhjkhSVPFziQpjZ86vJ/zMdWxYKhNsrcP4jOFEQQkvfjvayoFV
	4Ab3XzwKvCzlV47m4yDr7t9JlL4FFrGmwUQxfThJiNRxRXjG1QjWWZHx
X-Gm-Gg: AZFdTZfifaq6HBZtaHR8q/+B1t5a+m2UfEWoSLu+IlfdDi4NSvETtw/XAC1PCC724BW
	1JCQ3q+vDDBuBxcemb1kK+8YO/qnTxLhCKjaAdpynJxeuZYj4gJ8rIRAWjmkbuofG8sKW5c5CBa
	XqPnfEZ7uaZ0S5H0u3al1OZjJglTziPxzi9XgGPA3A6YFiXeHS8/LyO6N4qF/0GyQBvKb5nebru
	vtEK6ypR43zWI49viveo5nzktYXMk5xruUw1J+OrT9smEM7usotV2d/tCEvR2gyTEc+8UyPYGlU
	nAY+TJtGOB4EUw2ItXD161t4wfIZYN7BwTtlRNG0n/U9Hupf6h30QFlHnJ6hoe4v2BaghlDvxGO
	c+1ToRIEOYuibCUvEUkNd3TSlQgqapouBoLaLCZyW/Wt2fXjiIoX01cXDp2K5Iz6fdosxABdblI
	pbXwUAMa8A4W2GosjeZVzpFcNOxQICz2z4VxSoPxIIibhd6E095+RVw25HMlLwVtKRjYdrhcYEO
	8kQ9x4IaWvYwmG/fAEcUXthuV4ZBHrlfZOgyzv1/UQzyu5/LAs4zrCwWisOkFAeJQpzo8fJldGQ
	orxBfhDQ7ehQnCpPlJMMfbuN2maa6iy599s8VPyK90Hq+IvwLl+bmcsv4i+5jRxSKmulUtGJ0t0
	MayjZk6wZOYLztxEqOK4DWhypsaBBOdAZP3LY8vID
X-Received: by 2002:a17:902:c952:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f7722cbc25mr88630635ad.29.1798144312006;
        Thu, 24 Dec 2026 12:31:52 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm119788605ad.30.2026.12.24.12.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:51 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH 0/3] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Thu, 24 Dec 2026 12:31:40 -0800
Message-Id: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACyBLWsC/yXM3wpAMBSA8VfRubaaWbO8ilzMHBzlTztIybsbL
 n/19V3AGAgZyuSCgAcxLXNElibgBzf3KKiNBiWVyZTUYiLvhGt5FbnVVhurTJFLiP0asKPze1X
 1b96bEf32DuC+H5X30MNtAAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1094; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=XuytmCntHX5Za/ciQuhREz2/MiQWMM3KG8ygZRq5Yic=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSbX/le1KVrtu76JS/zQBJOZIftOlbJNnSfS75B01
 eWb24GsjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZiI93qGv+KNd196pVtWH9wx
 /XbTmlemG22yk8W/nDi1Kd1s1XLzmA6G/96zf209IdJ6arFof84RqWBR+WfcjBG970862/qeCO7
 xYAYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_123153_241220_27613F73 
X-CRM114-Status: UNSURE (   8.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
Chia-I Wu (3):
      firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem

 drivers/firmware/qcom/qcom_scm.c           | 13 +++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/remoteproc/qcom_q6v5_pas.c         | 17 +++++++++++++++--
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 4 files changed, 42 insertions(+), 5 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>


