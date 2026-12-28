Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10366606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 16:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rkj5zWBC;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ou6orIKJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Gp8uCT1iG/rlHqvuQfEY7Ir3kSrRn5ORvot3gS8y2BU=; b=Rkj5zWBCDPSvf/PT8C2L9K7XN8
	Ypi76gzRBgKUMtVB1Nej/nyLNikCU4MQwOeczHwpoJHq1U+Ea1jB2x0DGJHyNDF9pMWftgtQs8BZf
	/1Kj05OLOtbLijIKCNiKDncGGAB6SQU4nSpfCeA1lbQhagWXHRpBzeA6aRmva6sTclF9mw1dZadSO
	f1/M858VWAP1YpeZCcEGc6hOMBJ1e1LhJulqbxp3l15KarmBhbj9Gh1bQ2uMhM7zBWhCpxKpQQjKv
	GzoNkfgwi3V1+oRaw/Wc9uHO0VDGSF77IOT48AicKfiBXieITqA4W16ASnAoWOvpWkD63VTMpQwec
	Lb4NAq+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDrq-00000002aj2-0sxT;
	Mon, 28 Dec 2026 16:46:38 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDrk-00000002ah9-04mZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 16:46:33 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so3344943a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476390; x=1799081190; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gp8uCT1iG/rlHqvuQfEY7Ir3kSrRn5ORvot3gS8y2BU=;
        b=Ou6orIKJkYEyXGyP+6d88e8jYlLIqf5w8geGhnB9ANT9nTkJkw9ujs2XXhy2CSux6l
         eCResn0UnBcJqghItm/NMveQGb/Dxjfqj31PVhujv051V0VrwLHGUEQLsscTAiMxBhMr
         7cGedg/KNPBhXhSn0vnsbk8Epr0O8mc6Bjmt2IRz1qwxIuz0u9AmbxgBMsjwOj6IoJjP
         unLxLNIGM875VXabh9vTISabzlHyNr1wFBeJ8XVz+MWylf8rGq71lKsLRKeKGqDPWuht
         XsN39Gors7rEa9uUQscGDdzOX5X8FrU14iVjwF2HrYEO5MzhnljM3NbUmOvvQ8homsdX
         pi0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476390; x=1799081190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gp8uCT1iG/rlHqvuQfEY7Ir3kSrRn5ORvot3gS8y2BU=;
        b=M8qBHQxGKIWYPz/iLny8nNg3O2OOCmDHBtiIEfTTZESobUoICZGUj9yffg2v0d0+rc
         ZhtItcNfgUcuA5TATckAmpxk2N+tZlPdRZKgyyWALNvcShZX6goaqCyodWhK+oGnUK5r
         GZ3Ppzd56IFkURtpwupp3hNklZ22GHCoh6FJzkG3CFnpF+0rQH6mtgQL2CP4wwRxvqEu
         fd/4TwKrgcpNUX3H/tQa3zEjFdTgKXjQXRUgjIKnQoSU13j9WpTtwjoWlmlucgpZRG+J
         0wI4fENGgzAeCViy1j8PaU5A1vTIV3dyiVA4lCPFvuEQah+5FpvAAYbpQ6yqVAEp4Eo6
         txEQ==
X-Forwarded-Encrypted: i=1; AL+hErEpHtysslNpZIjMd4QYVMfNmdn1U20BJt1K9udx9k3n6S7A1ANmM8+CIm74AhuGzSmUhiOCIZp+kZLxmQgTwtwU@lists.infradead.org
X-Gm-Message-State: AB4q+uG6p6Li4uXARBfeSy03rtR7ZmMwCYOw4SjNCDJmosa02LRu7YKd
	CNiz62HncYWkVi555gkXOR8BXK9xQ7DJLb2UOxwvsWuw7absMdXxFHNElaayeqDrAkA=
X-Gm-Gg: AZFdTZd0qxe9f1ATkfkMymHLtosz+x558+i/4TM+SbTl65mBYnxxgnNlC5AUCGBedH6
	wQY3L1ZMqTWYvEd+mmIgpxMoE/OFfIHnMFlKsIbd0TyImptfnmQleHsGiRuh3yUa9kAv6IkqdAs
	qrh0CuOLg8oZAKWRfzEStJgdeqPMqgEupjh8yri1+P6dG7lyiKVJX0/sqMq6rSefTgFQ2wJpeOZ
	v6F1MtFh6YnLewHI1Nr9p1wkFNGxNrtWpEr3uiihJ4EDKRCrws6Z3VJSfYFhhNQhj2vA9X1pYra
	Sso8tjtiiXDshz6dXbVrKOpmsmcrT2JRbT5sobe382/M7yoania1CxkBaVkPisBEU70Fu6MHfGU
	Tc8Ly+20SMtusn52qELsG0bvFlDd8AQ63Z9FQpULflxiwEZvjMbb94O4Pv5+42gnqvIINDj6IHF
	ExaC4BX/r/kzKi1XgP13/laPpWOuiBJ1lRgGTh3qSrFZzbcQxd/KM6DnIcC2E4w7U+KH4/eO5JU
	3CWkohQzchVaxSW4G+kDuc2xP4xL7H6YXlQLfmja0YOFLvnKhE2xhll4lQ0HVa+P/8R/Omfesjs
	zH4FFcDpsaosD/B8Im7GnDy1VISzAwmh0jSnh38vP3E4JuoyOMKIqL3lknjwr5WT6TqR5/cBPii
	L9uj+Qp1SPGYouvKAIOURLevMaCBvB4BQuvg7qy0=
X-Received: by 2002:a05:6402:916:b0:6d2:398c:34e7 with SMTP id 4fb4d7f45d1cf-6d2fef25edfmr11080731a12.15.1798476389999;
        Mon, 28 Dec 2026 08:46:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v10 0/3] dt-bindings: soc: google: add GS101 DTZPC and PMU
 power-domain bindings
Date: Mon, 28 Dec 2026 16:46:25 +0000
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAGGSMmsC/3XSS04DMQwG4KugrAmy8w4r7oFY5DXTIJipJu0IV
 PXuZIpKU0UsHeXzb0s+kZKWnAp5fjiRJa255HmqBcLjAwk7N42J5lgfCAOmkDFOvaBjQUC6/zx
 Sn6eYp7FQy4010iQTwZBq90sa8tel8evbb12O/j2Fw9Zs+7HL5TAv35fkFbd/W4ZEAHUNiHRFC
 nSA4CEAJqf9y0ee3DI/zctItr4ra6VtJKuSD8Kp6JkbuO0kbyS2mbxK7Tloq7lVSXdSXKUCZKa
 Rosrgk/ZROgEKOilvkoFspKwyxSRsiF5qpzqpbpLfSVWlCd5KHtBpxjupW9nuqasEPuigrZLey
 U6aRmK7p6mSCZSMCwUe+z3tn6w3o/65mdVuo3MTdRQWQrwf4Hw+/wDwvtFIngIAAA==
X-Change-ID: 20261223-b4-gs101-pmu-bindings-9389858e8d08
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_084632_118985_67801A67 
X-CRM114-Status: GOOD (  15.42  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
companion series "pmdomain: samsung: add support for Google GS101" [2]
for the pmdomain tree. Both series can be merged independently in any
order without an immutable branch. Applying only this series introduces
no build, dt_binding_check, or dtbs_check warnings and leaves existing
GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
the DTZPC and power-domain nodes depends on both series having landed.

Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]
Link: https://lore.kernel.org/r/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org [2]

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v10:
- patch 3: drop optional samsung,dtzpc from the google,gs101-pmu.yaml
  example to fix standalone dt_binding_check (dt-core.yaml) under newer
  dtschema, as samsung,dtzpc is defined in the companion pd-samsung.yaml
  series (Krzysztof, DT bot)
- Link to v9: https://patch.msgid.link/20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org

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
 .../bindings/soc/google/google,gs101-pmu.yaml      | 135 +++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           |  27 -----
 MAINTAINERS                                        |   2 +
 4 files changed, 179 insertions(+), 27 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-gs101-pmu-bindings-9389858e8d08

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


