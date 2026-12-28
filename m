Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E22606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 17:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CPofSmZs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqrWYwe3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=erOO9L8vrrZ829ZJtQGIXQ3krkB7Wxg8n0c3CzNDEbk=; b=CPofSmZs6IMHSuRB9z0v4Ug38K
	Cg8YBkn6tVZZGrVGOjsVXkR8LDNuNTXoySLC940l9gOvjEo+ZLIrFWb+7/N25/sqBbfjh71lAl3nn
	kzdw/2nuBRYTHdJBPh70M4HGuw/6iifjVK2wmkjIP/B3oePI15Tqzc2rB/pzOMxjlBdm7kGMMsFPd
	iO7DNjuSYwl7XvbK1UlzbjVksw5FBtXtT77v7/wLr4NEIFk38soIeQWwzIiZNGv4XXBmnt+qHjssv
	VK3JL/n5KpgAC0Aul0DSRvFBovjQ6uhWC6QfgtQx5XsdK1IX+nq+2q1JcLf2TdWEii6FF8m0ieTqj
	ibrUxOLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE91-00000002blx-399f;
	Mon, 28 Dec 2026 17:04:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE90-00000002bkv-25x2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 17:04:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB40F40858;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477461;
	b=Krrcx/T2t4wrCzOPdQfZ70yvUsTbWmfyw/HzJgJuolWh6GoDHvwgosHRx0zNagZhvhy9
	 e1PIV048Waids03XNa/npJM/zTHBOfNy8ntK8CnSEYN31azSCDrEj4j2OwKp78EoRlhld
	 1/KIcJHob1Hu0iuEye5Q6BdH7p4ZeqzDes6nOtEEQfFGfYjyaKtZToDqFyALutiqxd6kp
	 LC60XeGP4lwWZLT7gnzrcUts+fRhvM1nu0gb7YsZqE3foOZ5EyRpN0089PKvhNDqmL1v/
	 x6ePoXicwkDKFJdta+dTEhbVpRvaGD1iMzFSZ/XRxWtMiwEplLNkKM7ia/n+lRq+QAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477461;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=erOO9L8vrrZ829ZJtQGIXQ3krkB7Wxg8n0c3CzNDEbk=;
	b=lt/LrR2031PgaZ0h6ImVz7kYWpDuBvAaylDB2S1vOfM677uZNHo64R3UrUEJLD+5gydw
	 pacOdLlgHnjRntiIeiXA0zA8VBDei0/9h6LbotLNmvTyuVrBTufcCpK8lBqpHpUO5AN5O
	 /qqyRuO6nrga/hZP9I/XGMe/Qta/xMuR6HkhLh+Nt27M9fvSaHE+ATQcJOAa4Yirvx78Q
	 4p5nzoJcjdSX8UPon8iw7CW4Z4+n6je4pv21j+Hgh0+qbynrBpwVhlkVbPhRx51GWRPDW
	 2OScDihArP3abkIdluJH+W/D0DkHUHKXqWvetrbQBrD7UZbwB4tEpOt5U1cQeKwZSeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3787C1F000DA;
	Mon, 28 Dec 2026 17:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477461;
	bh=erOO9L8vrrZ829ZJtQGIXQ3krkB7Wxg8n0c3CzNDEbk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MqrWYwe3pgvZShKwB/WZtZHZvYz9PeTQiRMyHUnqHZraTXCPz/18ijFH3ETIiZyTf
	 zkPqOij6DKU8nE6W01XU1OiOBSBomKE5HrhUGYk2fN5awJyLKH6EucUlwATu4Y2wet
	 Foco/YnZHheyaDtE+YXFD7+9C6sioWFkBNGT7Jws1tzTwyynayDulycQx6GrbSK5sX
	 b70v6mY+sh2Gc3CyyhfjwMVugCRGagRjaEnxbLB7tdVmfcHPdngjqvtih6tK8YMxfZ
	 ycf+b7hZOzekPf/WOHWSoBh20FGzkEvA49hRFNuGMjQfGfZ5Vnp3EgcuUOsUHN/Pbg
	 2q3PmS+Ka2lGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8C8E58401;
	Mon, 28 Dec 2026 17:04:20 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] regulator: isl6271a: add DT support and register
 fixes
Date: Mon, 28 Dec 2026 12:04:20 -0500
Message-Id: <20261228-b4-series-2-isl6271a-v2-0-f2a5cc874aec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJSWMmsC/4WNTQ6CMBBGr0Jm7Rg6lEJceQ/Doq0DjAExLRIN4
 e7ycwCXL/ne92aIHIQjXJIZAk8SZXiuQKcEfGufDaPcVwZKySiiAp3GQ0FCiZ2hQlksTJlmnms
 iLmFVX4Fr+ey3t+rg+HYP9uP2tS1aieMQvnt3UtvuT2JSmGJe5lpnxmnr8mvTW+nOfuihWpblB
 9EDEpjKAAAA
X-Change-ID: 20261227-b4-series-2-isl6271a-76803cef22e8
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Xingjian Du <xingjian.du97@gmail.com>
Cc: Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477460; l=3073;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=5UMc2gHkFBTns121WqWMOb+nreNr+abRbRae81pCODI=;
 b=cK4v21HP2nfY/lXpUdNfSYDqbL05eBxn3ZxnyCh3MUSa3juY25jzV3qz/71ZG4YJ9M9xhZF8X
 vBqY8WM/0mSAqtJlD3mVIgqVqb/a95l7cq2nO3oiHfm/0Fa4PZSkGWs
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-Endpoint-Received: by B4 Relay for xingjian.du97@gmail.com/20261228 with
 auth_id=2024
X-Original-From: Xingjian Du <xingjian.du97@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xingjian.du97@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series enables Device Tree support for the Intersil
ISL6271A I2C voltage regulator and fixes its register read/write
handling so it can safely drive CPU core voltage scaling (DVFS) on
PXA27x devices such as the Sharp Zaurus SL-C3200.

- Patch 1 adds the binding (isil,isl6271a.yaml) describing the I2C PMIC
  node and its three outputs (core-buck, ldo1, and ldo2), along with a
  MAINTAINERS entry for the binding.
- Patch 2 adds OF matching to the existing isl6271a-regulator.c driver,
  adds the driver path to MAINTAINERS, and fixes three issues
  encountered when pairing it with cpufreq-dt on Zaurus hardware:
  1. Masking out the slew-rate bits (D5:D4) when reading back the
     voltage code (the chip returns the full command byte such as 0x1a,
     which previously exceeded n_voltages = 16 and failed).
  2. Preserving the default 1 mV/us slew rate (D5:D4 = 01) on writes
     and declaring a conservative 500 uV/us ramp_delay so voltage
     transitions finish settling before the CPU clock speeds up.
  3. Verifying that the chip responds over I2C during probe and avoiding
     a NULL i2c_device_id dereference on Device Tree probes.

Testing:
Both patches pass make ARCH=arm dt_binding_check,
scripts/checkpatch.pl --strict, and ARMv5 W=1 compilation with zero
warnings. Runtime probing and cpufreq-dt voltage scaling were verified
in QEMU's terrier machine (with an emulated ISL6271A returning 0x1a at
reset); physical SL-C3200 hardware testing is pending.

---
Changes in v2:
- Patch 1: Change subject prefix to "regulator: dt-bindings:" per Mark
  Brown.
- Patch 1: Simplify commit message, drop unnecessary '|' on YAML
  description, remove redundant linux-kernel@vger.kernel.org from
  MAINTAINERS, and move the existing driver's F: entry to patch 2 per
  Krzysztof Kozlowski.
- Patch 2: Drop redundant <linux/mod_devicetable.h> include per Uwe
  Kleine-Koenig.
- Patch 2: Add Fixes tag for the get_voltage_sel() mask regression and
  add drivers/regulator/isl6271a-regulator.c to MAINTAINERS.
- Link to v1: https://patch.msgid.link/20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com

To: Xingjian Du <xingjian.du97@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Xingjian Du (2):
      regulator: dt-bindings: add Intersil ISL6271A
      regulator: isl6271a: add DT support, mask readback, keep slew rate

 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 drivers/regulator/isl6271a-regulator.c             | 43 ++++++++++---
 3 files changed, 115 insertions(+), 8 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-b4-series-2-isl6271a-76803cef22e8

Best regards,
--  
Xingjian Du <xingjian.du97@gmail.com>



