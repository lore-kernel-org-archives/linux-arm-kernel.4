Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68364606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X+7hiwML;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ga81/rBq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=; b=X+7hiwMLRmpYdy/yoZIE4VA/Yp
	E4ppUmtI2b+OwPIMooqPnbq99HD+8pr8VTNLyF3/AN3BpBaAVPabBbdD+f+NdN0y+XBSgREauaMj4
	kqgHFznujYahpG16gjAR2gehJtvHOprLuQJ2t+CHJpBwno4G7qlOf0motWNuspWnRDaLS4NINUvtH
	9RmKNu71qdFIxKktBackoTuWK+6WsfC/JDJjvNlJ0WJpOf5fDWZQjHx95CMucRSOE/Ipl0uxYypkd
	dRM7PLw+eeFi19x4qthL9T8XlsMvJ0yXtUC1+APMlngCgVaSWo3CtIaF8GG6+x4MiFzxQ9N3hj3ZF
	CH8Dafcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnW-00000002IX7-3Rnx;
	Sat, 02 Jan 2027 09:53:14 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnU-00000002IWF-0C98
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:13 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso40587005e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883590; x=1799488390; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
        b=ga81/rBqOJc5DHKi5a9ZG05eZo3iwotIE69xCbVAVqgiNSeGtOeV2JyTU5rwikAIpZ
         S75hBT8sb714PzNg/yLX1XY+VR6Xs9b68UK1HV0sao+LNs1yU0uK9DJOaGeX9dd5f4LT
         U+VMsMhIGSFX5XnOfIfZvkPgOzpuKtt4O6oZdnpHMyrjiLAqSEpu8IzkqEZUuMHkMHLy
         ZOO29SfhGg5ULeNsOGyuWifAEh7pocOOWtY8tH7lLji5MRGDEkiUaA72JNX3Au0kBR4+
         PUVjtdQPLeEnp9g0EpfSJMl+4S1oPl3uXCeq+YjcSAA8wBLzRafQvJlUaMCjGop5ABY2
         wSxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883590; x=1799488390;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5mQ4p/cSlp4SEUM0Qw+tEk0Eya1tlUqUkmeOw2AKk7Q=;
        b=GJnBYmeuSzywqUBGxnayj+Uhj3ZzbiU8M8LiIX8IJ/sEcOWgsbT478DSfzpjmmTh2R
         6roituk1jRJuuYvUGhdV/MtduiR/fOpeI5CH++jLyazcMuokgJMyqkNCd19MYAKXF4qE
         xr5Y7BdSuKtpoKHQowZN2XZFRN8wRY7G6ZVklQtBSJ2APNx2zKC2g8UzBuHRt1y/mFea
         aD/UqlA72kpuvkboPHczw+fzQMmGealTsvKDsm0JpKNyPA/cApqB22rmBaHknfiIteww
         jtT0ihn4mCHr/s1YZieYGF2WC6C9Pxhf+/HngF+csN1h0io5qXn9SDO071YYn5TOauYy
         c3Bg==
X-Gm-Message-State: AB4q+uEH1wC9iMWWfiqzJALD1iMSTeuM2HwJ6sy9/o9vck5GXCwInu1h
	6N8koo4vRI3Vj6FdytMUNrBG1AJ2P90MKsLcaZwMhZLUALcrsiXe3brf
X-Gm-Gg: AZFdTZdt2++B8IOVl5ZsSDzWbOf7R8qpXYT8RH2USldi155htgP3+fV3NJCyAR7Iqtf
	sREoyvbQu5VzFFBXHqzpcr3Rvvj6qfEtkbI2FRpHlDE0FIhCJkS1+Zo/QKjAeqVAZo9gS5bEGDZ
	76RHdM4c38xY8UH/iRgLc8+be6TrSpd5YVvRwSkY2U/b5rXO+vOABBeq83ZP6HXKoJ3b+YbdvNm
	rlHFSnEyuM0cRoJ5LXRUpU5+p3LEZCO0GvMmlvb+EgloWxsiTHD1qlm8L8VM3qPrZB2BNC+jxIq
	s7dQlfnn/hMW6fnGrx4PFW1kyBEKlOLfOWhKZG8o5Gbo0goinOuc01wlA9CRKN7m3D4fDmnnRQU
	73+Wmd6pPOfQv5hm5jn4J2elXflh06bjWJwPyw3665O4G6X6gFLagoL9ydkp1DVp76yz29l/J5F
	xQ9UMOfi25g5Y8mR6gb/dN2APK9jqB17StHk+mDRFqWMl4KTngGDp2wlnWvOJirveUN1aHfMqap
	Ep/GOTJyIsGhLOA4dbucNq1ElNxOH44PkFW7QjIeygAG4DHvPafmVmTlWdG0yRyp/ChFh80Gxui
	SUg7xyaSL5iHo8NESjIy4YU7690Ynf37uTDh4ZuEtYfxljytEmKyZvl1jMhl
X-Received: by 2002:a05:600c:3111:b0:4bf:4458:fe7f with SMTP id 5b1f17b1804b1-4bf4459027dmr147348145e9.3.1798883589554;
        Sat, 02 Jan 2027 01:53:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Subject: [PATCH v3 0/6] ZTE zx297520v3 USB support
Date: Sat, 02 Jan 2027 12:51:26 +0300
Message-Id: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw7CIBREf6VhLQYuxT5W/odxAXi1GNsq0KZq+
 u8iNepykjln5kk8Ooue1NmTOBytt30Xg1hlxDSqOyG1h5gJMNhwzgv6mKAavKZGqIopLSshcxL
 bV4dHOyXTbr9kP+gzmvDGPw2HtyFOhKVGtPJITd+2NtRZh1OgaQY4J29FY33o3T19G3kilhvAv
 jdGThnVLBcCZImS6+2pVfayjtbkGOHHAcCPg8hBrgsoi9wIlP/cPM8vNCJ6iRkBAAA=
X-Change-ID: 20261117-zx29usb-c3a90ab59354
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5510;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=wR/FVaVxlxDH786yo8CJXTvR9zWjpozuFX7dATiNliQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMiwFgnnoJg4IRN9ahumCqJH+xy4EMiYgAvMj
 U201szxrMeJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjIsBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJICBAAozGkMEcJP6hQqNFcuP3XDC26njE7NGs
 HUHZGStpaDZmycz7FSqfaEf2naOSPZT2njT2fkk/EsznA1fJvankHK79WNx/zsYr+fhR9DFJHzM
 CCBgafdlO2NXop82nkHBGqm7++/SjTJGb9teJpb9+fDFJUhTHZVlG+wVmFSSBEm4oO6ECmuGSYy
 rYQtXIJWVBoChBt9jO8rEIIN0fOhYstuQjtPBR0ZR0UPKEew/oqwSATmh59qR8DYRNWSpG3klv0
 Ydp3S3XdZcYOFiYs7Nf38rchZOts1I8+WNcEf85jvwwhIeKReSg82iuCMMCd/Ng7HAce7J4GAfV
 6K9SpHiZULpXzQ8IaasV87ezTbVoUlc4vcveChbpn994WsbufIBo2LycZB+i7sgU5eeNMJh/DYx
 xEpA6jflYkd0Vp7Ir1EHavw730oLxJxdw9ztWbATkBPEj+TWIKSy7/RviR9TKsilXEJUjEm3gth
 2wazKg6l602QXyxlHpuaD8QSCYIQXXbArQIPFkPcO2mlUMygV7aI3VjwV+Nt4SNPQQLtUnnNbd4
 bVx7skMHh5pOT15d8aEMT170/sm3DmmGDg8hEDoLLoVISKrGTVUrH7GDfWh66f8ifsFJpVvP3PV
 jUyJ2ayo+1jvB65Ur6Ub226uiwTy7MYl2P3NDvH3LxhA2mz4UL1w=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015312_174828_9D1A2255 
X-CRM114-Status: GOOD (  29.20  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series expands the device tree and drivers for the zx297520v3 board
enough to enable the DWC2 USB controller found on this board.

The individual patches contain a description of what they do and the 
rationale for design decisions. Here is a quick overview:

Patch 1: DT bindings for the node containing the necessary power controls
Patch 2: The power domain driver
Patch 3: A minimal USB PHY driver
Patch 4: Add a specific .compatible for the board's dwc2 controller
Patch 5, 6: Link it together in the DTS

Dependencies: The DTS patches (5, 6) depend on the DT binding patches
(1, 4). The drivers (2, 3) are build time independent, but won't do much
without the declarations in the DT.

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
Changes in v3 (All Sashiko):
- Drop the MFD device for now. It will be needed later when the reset
driver for the Ethernet PHY is added.
- Give the dwc2 node a specific .compatible in addition to the fallback
one. No quirks are known at this point, so the driver will just use the
fallback.
- Unused dev member in the pmdomain driver removed
- device_node_to_regmap instead of syscon_node_to_regmap in the phy
driver
- Enable the USB controller in board specific DTS files instead of
globally. Sashiko suggested that, and after running into some more clues
about what ZTE intended to do with the HSIC controller, I think that's a
reasonable thing to do.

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
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: mfd@lists.linux.dev
Cc: linux-pm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: linux-usb@vger.kernel.org

---
Stefan Dösinger (6):
      dt-bindings: soc: zte: Document zx297520v3 socsys controller
      pmdomain: zte: Add a zx297520v3 power domain driver
      phy: zte: Add a zx29 USB PHY driver.
      dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
      ARM: dts: zte: Declare nodes to enable the board's dwc2 controller
      ARM: dts: zte: Declare the HSIC controller node

 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 ++++++++
 Documentation/devicetree/bindings/usb/dwc2.yaml    |   3 +
 MAINTAINERS                                        |   4 +
 arch/arm/boot/dts/zte/zx297520v3-dlink-dwr932m.dts |   4 +
 arch/arm/boot/dts/zte/zx297520v3.dtsi              |  48 ++++
 drivers/phy/Kconfig                                |  12 +
 drivers/phy/Makefile                               |   1 +
 drivers/phy/phy-zx29-usb.c                         | 183 ++++++++++++++
 drivers/pmdomain/Kconfig                           |   1 +
 drivers/pmdomain/Makefile                          |   1 +
 drivers/pmdomain/zte/Kconfig                       |  17 ++
 drivers/pmdomain/zte/Makefile                      |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c        | 269 +++++++++++++++++++++
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 15 files changed, 658 insertions(+)
---
base-commit: aa03f4a2a38462d1f5efdf1b47f7b68b70388459
change-id: 20261117-zx29usb-c3a90ab59354

Best regards,
--  
Stefan Dösinger <stefandoesinger@gmail.com>


