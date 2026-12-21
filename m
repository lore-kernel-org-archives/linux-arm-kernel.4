Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC8B606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XryOymCk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcTObXXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=; b=XryOymCkl7k2+UQq3uMbroxhw5
	OSR+tp/DDLn5zD+CILaxWMGoEjK5tetoXhk0yLkmEU9dQBhRrVFH4YSmwhttRpKwKndWFYFE1bLQ0
	BFCG8huRw3n/hptW6710vI0F2sCNaRvu700bdIacRLopyWU8UQD6L2+KJPAEnozlpyOOLbX+E3al/
	9rAvAIiKoTmWYidp5LArAunAjuoOQmU72J5veiMeGFG8gX+dFInbhVCxzXH8G8+JWyapQITGqGh9P
	N/ddI1xrUsS/ZIz1JXHIZwmqomMbO5baJWnKS2GL+Y+QklZs/xU6RqcD1LAXe2j95pyYzHtL37bvl
	T0XvNF7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflHu-00000009FvW-0LM7;
	Mon, 21 Dec 2026 21:51:22 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflHr-00000009Ful-0TNs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:51:21 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38a2a394335so216917eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889878; x=1798494678; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=KcTObXXsW5LybFWgzZ2/WJAfWb2WeUhoZck9331SpacGrffj+KpbGa5FMHmy3Kb2v/
         X9wtwnkH6Dxtx/Oxvj2DPmefSPdT5y6Ea4iNuWfeoKHisdnOAGkvYOOLwXPlLJnWcQnQ
         SenfhARHgW/nXAaYuTbIgMs663hgvXt+Dk79KudfJ7GMYsPE7A4HCi53TqxnEUmWV744
         V0He9WCOd6kGdHMFbmLfDiLr5+G1Mx+y4lAWUNFx6bGt9bOEWZRM7AHrglM/k9CmDU+K
         NXyGQEemC11LV2m1KIsb/lxGYU0/u1v0KbDahrd+9kcGerlIIJiBCLVNk+Nmwhw4JFJC
         lwHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889878; x=1798494678;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3VTrh83UmCZYwVyf4K+V9JFlej6i1jSA22ZZXKnTu3w=;
        b=AdhzDxqY7cE7GLusC9ty1ODXu4sIZqOEd2oJPEbF3HSe+312nDrMJo3wAf4h9/57we
         0yJacKLDZKPbFVUzMcvvNa8p6Yq/6Wnsj6y0GV961/PJ2BldW0cmVoySrP9o2QLJlv6o
         KERn3oVY6mbyGRZa1IxC44AdqMyDOoLcGR9mR+p/niey/mfoEbvwC8BlHWln/7JC+oto
         wQ3DFlinxfGLaL5uwLi0Mdj9NIG8jKoFP+819W3fVdwSQqDewU+/bKGuhCe4vbX0/C2E
         A+jwbG8sCVDXAlMCsAUkjKeNvhkFhHN7kyWUO/WmYEk14RcUnW8L9l62VYs1zGTbcrJj
         sQEw==
X-Gm-Message-State: AB4q+uFqC28lH3KKuyr5+Ub7U9w0YrDRa4e8O75gF91n8vNAd3ouS31r
	ED2Vun9EVi3dEg48urHIADeo7SxZgicEgx1UBuKy47QcMhPLhLL5GV7y
X-Gm-Gg: AZFdTZcdmPaElVe856U+i0LPHBC/VL/E8hp0J58B1HAw90x7X+w+ul4bkPHD6sZ8KVx
	LMEjqrY+0oV+3VEWeM8lgGx9Pgg81dUAyrpXT+se/y3XhQL7wfbNEVRIZ9UF3ZQwjjZiGTBWRMu
	efZ7nbuQ13INMpNbyuCj34TecheviRjG5rRBZAvGyMsWmIt5V7kG8p2cUfsAGgUkkzsafFdsOI9
	u9HA8YHfYFnhTI75X+BoZUWMvGPARNDwMjv9VEKLuR5foTlGmjwM9KNo3e99Vnd4dTZm80ROKGe
	5JPBpej5r/5R8DRmjRdlcrkJqKl8L9Fz7TMa4Skat6K00nbjJUWBg24rmcpgaFjSEjpW8wiuX69
	Z53RJnhpwJv2o4S9WBm9h30C1qqOzAOC5JK+N267ZB/37YoChLvbM1M2NFy5tMQCtFQM4jC7MS7
	/upnBatz42bcr1m1/wtVTb3eUzwDTZIKN5JDFld2ZRjqhLlAbIziOo39elqjF3QjPN896A0qh0s
	nOa4pIKbPW1TnQDusdz71tDqJrPvvomWuew9dFgL6x2QrIPaOyVZ6FEZkuBuwAoOp/yV+WP7fov
	ntEzArMB4l0r1uYylAtx7a5CUKvfbGHDz3oWrM57hx5F2SsXfvej0jAFIYc+
X-Received: by 2002:a05:7300:8c14:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38a9a32f316mr12040616eec.11.1797889877681;
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:17 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v2 0/6] ZTE zx297520v3 USB support
Date: Tue, 22 Dec 2026 00:50:00 +0300
Message-Id: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2OSw6CMBRFt0Le2Jp+qAoj92EYtPUJNQLaFoIS9
 m4pxuFJzv3M4NFZ9FBmMzgcrbd9F4HvMjCN6mok9hoZOOUHxtiRfCZeDF4TI1RBlZaFkDlE++n
 wZqfUdKk29oO+owlr/Gc4fA1xImwaaOWRmL5tbSizDqdA0gxnDNaKxvrQu3f6NrKU2G5w+r8xM
 kKJprkQXJ5QMn2uW2Uf+9gK1bIsX6bTdTzhAAAA
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4794;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=5yEiep95rXa5Lf572xtHF5BYSuf9gvmMHO6F4Pium4c=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c8IS5190iKFKpg57f1T2T0xl0W+Ux5vNdz
 a9Wi7pnmE+JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLNaxAAm11yP9Z02DS8BjxgitVqP243vX0VtYo
 Ca8QZA+XwAzAVB17n767v0TAVsUxrZU0FP6OmDZHQHIDENHrpW/W+dzKxjULCgsnYuq1IdfMLYI
 7oXVWoriZ1eIDAddeOvnA931Q0FLnOIHSnNQLvMtiK421VX98x8rS8MdPFBK+flJBXLAzIZgM+u
 T6fl/AyzhWLMc2gk4Xzem6dJSQrBcib3DXY8O2HUXhtP1gnCMFPmM2HvnALCPq3Cl/fPIYR17tP
 6ZwqNG+5nA1lNH/JezslM0wc2WaZrV4w8cf7/9AYNshE69zAb1pyszJAFuB2YQL6rR59MVBbzQn
 NIBtfb8yP9z3JbTVHo+q+SKZ76AeN2XZPHMxcF91q6kRCg32P97SmyHV70xBhJk3DAeQhIy5PfJ
 X6L31cT3dUpGUpfJ2d3kS+dCfMvcFCohcDVrkAKkAohTh8GnPz49smmDNMd4K9kG6+M4NkVCrHQ
 oDmXb/TrKyZJagg3Fg30hlnLdznxwRO0I2ABsGwnUTandULdCmmj7iR4dmfBsCcRwz3LrMgWkuV
 qDEqxq2yKtN0H0GMjJNM/1i57pai+SiW3JBv8ar6o3linLUxyeFRlPACIOdJIgh4s76j1xy8vvk
 c0Ld2fM+XzvfCDDGLTN3vW5EfZ1shXlyf4+ejMwNxk6R/A2txczc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135119_161367_C7757132 
X-CRM114-Status: GOOD (  25.21  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series expands the device tree and drivers for the zx297520v3 board
enough to enable the DWC2 USB controller found on this board. This
series depends on the zx29clk MFD driver that has been accepted into the 
MFD tree, but not yet merged into linux-next.

The individual patches contain a description of what they do and the 
rationale for design decisions. Here is a quick overview:

Patch 1: DT bindings for the node containing the necessary power controls
Patch 2: Add the socsys node to the MFD driver
Patch 3: The power domain driver
Patch 4: A minimal USB PHY driver
Patch 5, 6: Link it together in the DTS

Dependencies: 1-4-5 depend on each other at build / DTS validation time.
2, 3, 4 are build time independent but need their previous patches to be 
enabled at runtime.

The MAINTAINERS additions are going to cause issues though. Once the 
patches have been reviewed I can either take them out or create an 
immutable branch.

The open questions:

1) How much documentation is appropriate in the binding .yaml?

I want to document the identified registers *somewhere*, and since the 
yaml lives in Documentation/ I put it there. I do understand though if 
the Linux kernel doesn't want to be a backup SoC datasheet.

2) Power domain vs reset:

The pm domain controller has a reset, isolation and power register for 
each of the 5 (maybe more) devices it controls. My binding links them 
together into #power-domain-cells.

To start up the GSM controller, its driver will have to assert and 
deassert the reset. The GSM controller (Derived from an Infineon 
PMB8877) has a self-arming watchdog and after 2.5 ms it stops 
responding. With the power domain it is somewhat awkward:

devm_pm_runtime_set_active_enabled()
pm_runtime_get_noresume()
pm_runtime_put_sync_suspend()
pm_runtime_resume_and_get()

And hope nothing else is holding the device and that runtime PM is 
actually compiled into the kernel.

Life would be easier if I expose the GSM reset bits as #reset-cells. 
Otoh, I'd prefer not to do that for USB, as USB already has 3 different 
reset controls already and adding another is awkward. I could of course 
also hide the USB reset and expose the GSM resets.

For now I postponed the issue and don't add GSM related controls to the 
bindings at all.

---
Changes in v2:
- Fixed issues pointed out by Sashiko
- Removed the reset mfd child from the socsys MFD_CELLS list for now, 
I'll add it when submitting the relevant consumers
- Removed manual devlink to pmdomain consumers

To: Stefan Dösinger <stefandoesinger@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: linux-pm@vger.kernel.org
Cc: linux-phy@lists.infradead.org

---
Stefan Dösinger (6):
      dt-bindings: soc: zte: Document zx297520v3 socsys controller
      mfd: zx297520v3: Add socsys to the mfd host driver
      pmdomain: zte: Add a zx297520v3 power domain driver
      phy: zte: Add a zx29 USB PHY driver.
      ARM: dts: zte: Declare nodes to enable the board's dwc2 controller
      ARM: dts: zte: Declare the HSIC controller node

 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 ++++++++
 MAINTAINERS                                        |   4 +
 arch/arm/boot/dts/zte/zx297520v3.dtsi              |  42 ++++
 drivers/mfd/zte-zx297520v3-crm.c                   |  11 +
 drivers/phy/Kconfig                                |  11 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/phy-zx29-usb.c                         | 183 ++++++++++++++
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/zte/Kconfig                       |  15 ++
 drivers/pmdomain/zte/Makefile                      |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c        | 273 +++++++++++++++++++++
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 14 files changed, 657 insertions(+)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261117-zx29usb-c3a90ab59354

Best regards,
--  
Stefan Dösinger <stefandoesinger@gmail.com>


