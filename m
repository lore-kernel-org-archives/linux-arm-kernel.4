Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42872606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XD2cPHSE;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w2kJS9If
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=; b=XD2cPHSElGaJcTmfJv/4MnSN9Z
	MbpztKGwHuEGSW2+XYHyHZTzGZOvqjaX3qWO5dLxuXHHafm/svzOvucy9fYqZG2tIFUYEqU7VVuRt
	cWWqzjmhxoZLaoUxsCtVt2QZASdgukmLPJ2zpwBiUggVD/hZputnnAnO27D802wiIyIVOZ3+Lkh+h
	RGkrnLI3DbSEBZGj1F+yCWv4uvtvxmqV//zzUgw3x87K7cWg4E93qcW0rQ75Etq0KUFj+7LJRUtwJ
	9yp10ueg44TZPAqbF3JFy/sAavjjJNdPxsKsnHUhhbZfiBOu3+dwz1WZ0ZkVZ2Dyvu3t/k114szVh
	F8yQazDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5g-0000000HAtD-40NM;
	Sat, 26 Dec 2026 08:25:24 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5d-0000000HAs7-3kkJ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:23 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c526cd606f0so516649466b.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273520; x=1798878320; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
        b=w2kJS9IfZ/p5QU4wNe1c6H+TTO4MH4GnxynOT/9HSUN+aAr98Is8ymsR/gmOS1r58b
         cgBChJ/kyaj+KS8IOqUDm1Ak0zwgo8LTwXJsLL7asY2+dsXjCLU+mPryXus8P9yy1Ml4
         WjYhxf7HDpOA1SevwcfWBFUfP84A4Lm8ynCB0lDkWsEyOu8W7oIJrh/kRk8pfd/MxgfW
         2Vj7Ev1RGuV4SCg+ybXKrWNDfFxN9Hwx4nJvFd13E3YidNruiXEie5TJfypuEu2duLE5
         TxM/wx22Fx0mlIPzvqhMsrkeIycN4XPae/3XS2EUWcwhKZTLlI9qo+JkVGpJel/motpA
         D4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273520; x=1798878320;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
        b=TX4JFbEzvBSGn7kkRFo9AfOYD2nZfgkfVey2oHnMKYo0hXHyxLZ6qN2GNQzP7vFOnp
         tws8oKXSicvVeSv630iZHf4ao0AWGAGuXHiBqzYVm4J4tFTzF/guzh0pVgP0fenA2/UG
         MzjapDt+mfFdokf9FqKXVS8E8uJaqmRjf2kW/Gn+vLDkJmvyAtXnPNKTVOhpzaT0/8dQ
         mcveBboaKxUnLDZ67ST6dozasD2LjQCC1YK/gLAU4HKIWUf+RBDfZFdoerS07KH0MZwi
         aK+vA9g1GfRZbZFERmL32rjrxHsbgfkTk8eDBqAQvgI7rA2p2lE6hzI0BQgwkwf+WVyR
         F1cQ==
X-Forwarded-Encrypted: i=1; AL+hErGnT+UXqkvHIbikKoiooR+KkvOmqpCAPbUETG8u/YfKEnRwI7NkPeHW4L7H769Ret60mQuYfKkEYym2ib+Jq4dH@lists.infradead.org
X-Gm-Message-State: AB4q+uGejHNeuK17RZrrgGX5xf2+wLG4M+Clo2jyXbYMZ9ytkOPV8+1h
	eKH/bvFKY99G9F7zwxlmwBw5Fjg68qGeh3tv17nHI659cL9PHCvpcaml0pVS+fSIZ1o=
X-Gm-Gg: AZFdTZeoVF8P1SHtLNDc44m17kcXfQvW2hCshMEuUeSVg6+2hhrjzxC/kQMjICxvPko
	X0onL7e/IA/ybg3Mds6ak+wzN3LIyaPFZcNcn5Y7QNMaZLYCCFOjLQbc2ndYQ7soOd4m9CW9GKY
	ztOLcjAWFA8Fhk+03oLa5K+j6cPDd16BSjN1a3RjYV6qci5q467Q9Pl+LdauyYVH7sCyzXAceHJ
	1anxdFpNqpGzzTQ0KN+hBxeRoQvbkj71AwdIrHd+2hJrdovJhAH7Wf5ddZ+2l5gnbSy7CB6wK9f
	DVkPmpk0IhR+h5/YL72O4bvJAVobBNnwccYVbVm2NViIwxXu0LcPIXAC0T6xcIqzsTX4ICh2PC8
	KeHloL+ItaV8SwQI7SnukIIGLPBykB1qa+rc3RDDsNH1+vD81jFQpshUiGJTosJ9H8YUGgVcI6b
	r3+kpul/D/C4pWCFI1SQfbR7cnnZbThzzEGpPE2IxxBCfOlrwIBDIqiZ+LRd669+QeD5/+8bThw
	nXccuIqmELOFUY88fA8EcMyU2oJouk4TjoAL83muiXqrsZYeoDxYKsCa0Yv17yBuV5cqIYw/xue
	UCiMqteXcJaTUSMmVdrQHdTcvAIna36ZAih0KWYzljWIaTTAKPa2nvZP2F/xHN5+iRE1pHf/sgn
	GCxDlhSSeVuaked8DB8n0k9cI+FNSedkZDXZFXi8=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr895327466b.1.1798273520040;
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v9 0/3] dt-bindings: soc: google: add GS101 DTZPC and PMU
 power-domain bindings
Date: Sat, 26 Dec 2026 08:25:09 +0000
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOV5L2sC/2XPy2rDMBAF0F8JWldlRm9l1f8oXehlR6W1g5SYl
 pB/r5wSouDlhTn3MhdSU8mpkv3uQkpacs3z1IJ92ZFwcNOYaI4tEwZMIWOcekHHioD0+H2mPk8
 xT2OllhtrpEkmgiHNHksa8s+t9/3jP9ez/0zhtJatF4dcT3P5vQ0vuN6tGxIB1H0g0gUp0AGCh
 wCYnPZvX3lyZX6dy0jW3oX10naSNckH4VT0zA3cbiTvJPabvEntOWiruVVJb6S4SwXITCdFk8E
 n7aN0AhRspHxIBrKTsskUk7Aheqmd2kj1kPxJqiZN8FbygE4zvpG6l/2fuknggw7aKumd3EjTS
 ez/NE0ygZJxocDj85/X6/UP1YyqOlYCAAA=
X-Change-ID: 20261223-b4-gs101-pmu-bindings-9389858e8d08
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002522_024983_F6B40E2B 
X-CRM114-Status: GOOD (  14.96  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series prepares the Google GS101 SoC DT bindings for power domain
support:
* add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
  binding,
* split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
  binding file, and
* allow power-domain@ child nodes under google,gs101-pmu.

Dual-licensing request (patch 2):
Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
provide your Acked-by for dual-licensing the copied and moved lines
(reboot-mode, syscon-poweroff, syscon-reboot,
google,pmu-intr-gen-syscon, the reboot-mode pattern, and
unevaluatedProperties).

Merge plan:
These patches were previously part of the v8 pmdomain series [1] and
have been split out here for the Samsung SoC tree alongside the
companion series "pmdomain: samsung: add support for Google GS101" for
the pmdomain tree. Both series can be merged independently in any order
without an immutable branch. Applying only this series introduces no
build, dt_binding_check, or dtbs_check warnings and leaves existing
GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
the DTZPC and power-domain nodes depends on both series having landed.

Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v9:
- split out from the pmdomain series (Krzysztof)
- patch 1: fix TruztZone typo and trailing period in title (Sashiko),
  update SPDX identifier, order reg before clocks, use 4-space example
  indent without unused label, and collect Peter's v7 Reviewed-by
- patch 2: carry over upstream exynos-pmu.yaml updates, drop redundant
  "binding" from subject, list omitted properties in commit message and
  add syscon-poweroff/syscon-reboot to example (Krzysztof), add trailing
  '#' to syscon-reboot-mode $ref, and collect Peter's v7 Reviewed-by
- patch 3: require #address-cells, #size-cells, and ranges only when
  power-domain@ children exist (Krzysztof, Sashiko), require compatible
  on power-domain@ children, order ranges before #address-cells and
  #size-cells, fix self-referential samsung,dtzpc phandle (Sashiko), and
  drop Rob's v8 Reviewed-by and Peter's v7 Reviewed-by due to schema
  rework
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges in google,gs101-pmu (Rob)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting in google,gs101-pmu (Krzysztof)
- drop invalid tested-by tag on google,gs101-pmu patches (Krzysztof)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- google,gs101-pmu: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- no changes to these bindings
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
- rebase
- DTZPC related changes
- Link to v3: https://lore.kernel.org/r/20251016-gs101-pd-v3-0-7b30797396e7@linaro.org

Changes in v3:
- use additionalProperties, not unevaluatedProperties in patch 2
- fix path in $id in patch 2 (Rob)
- drop comment around 'select' in patch 2 (Rob)
- collect tags
- Link to v2: https://lore.kernel.org/r/20251009-gs101-pd-v2-0-3f4a6db2af39@linaro.org

Changes in v2:
- move google,gs101-pmu binding into separate file (Krzysztof)
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (3):
      dt-bindings: soc: google: add google,gs101-dtzpc
      dt-bindings: soc: samsung: exynos-pmu: split out google,gs101-pmu
      dt-bindings: soc: google: gs101-pmu: allow power domains as children

 .../bindings/soc/google/google,gs101-dtzpc.yaml    |  42 +++++++
 .../bindings/soc/google/google,gs101-pmu.yaml      | 136 +++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           |  27 ----
 MAINTAINERS                                        |   2 +
 4 files changed, 180 insertions(+), 27 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-gs101-pmu-bindings-9389858e8d08

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


