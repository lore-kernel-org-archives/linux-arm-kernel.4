Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D2D606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 04:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MD5hDt51;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNY91zAK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Y1IjV02gGOUvY7fcskdtWMdz5EhiUuECFJfataONq34=; b=MD5hDt513paSD8wEUQ7NoYYZt+
	fdISuI0aPU92Sx0hVmLgqe2zLxTOmgzCFUkpevD76gL91DP9T9LjgWdR1vzXvC5bGVFtT9g1Wf8wP
	mSkIBJZVyJhRIBhPk4wcHFNMpx5M79EHnwagSOJG3/LJJy9MsEXBNn4SRKUvFN5BOqNvSrtmqhIWO
	xpcCaduhi5BkzkwTPhB6D/oEc1pMfn9RQLIExl8gQB/kpf8UbhxOPVP9lFBROolBf4gmXyaLWAgFa
	YayJbXWgjO95skvx2iEMPLmyXUspDfSod3aM8xRe3T0KQKHWCceL0F6B1AZ4XlzfqeB+D0BlpM8PF
	l+zCu22A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2Ve-00000001ZSY-1kFm;
	Mon, 28 Dec 2026 04:38:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi2VZ-00000001ZP9-0Mxb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 04:38:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D22C60E58;
	Mon, 28 Dec 2026 04:38:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798432732;
	b=Y4VtbWFobdVAWt1LvHaTeN91hPhPG+VCssqfo9kdO03KK9FrpWZCQsWE3Pa6AAMdCMt7
	 /bvplBxHhKZ4LHIa2ANLD9p3TM+5EmvvNpWfXGYmClHDaqW+oR2qx8sNXE8P014xyKD5a
	 p72gQIshSpnmQe2vBTMcCF3M1rKUBCJvodElumqrYE+j7ZmtgQfystqHkeIrR6eHqRUoX
	 aG4D26gC9Aq2AJhLhHRDftnnVTDupFmR+Py+YM7b4yRRcaa3N46w2xspZS6+z2Ff+86n7
	 XkaBgmTHZWelOf57jkcn48/2LDRHWOZVfp4e3yaLWFjKc1iZocRqRKHBrobc8upBu0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798432732;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Y1IjV02gGOUvY7fcskdtWMdz5EhiUuECFJfataONq34=;
	b=lSTDyGxaqOwuCOoSKEQVPQtsmTzrpsB54T4pZCSSHKvyPLAUMFnuWjzyrK2JOn0w1Dcm
	 Lk29248boDpH386nP9eIPsJchqvm9WC3ZgeoxY84qYvjQ5Q3Oziq0iMoNPq1MRGlRNhJ5
	 ue+wxDXUGxqPFr4EN2cqWV2Kc5apwqtaTiZeOwxENFVuRMpug2tBPDnwUcG4Ij8G8th1D
	 Y+jDKx/y9huvpUThzXTqM0JEBNjenpiw6zX72/H5Nwt5XhlvIknHN+osTIXAwyDcGsBdd
	 jgAiRISQOL8eyVfAX+dlmzUfuF21ri1sbAgFZrXuSnzwQXvUr8K4yf//7DLazJkDOVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC57C1F00ACA;
	Mon, 28 Dec 2026 04:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798432732;
	bh=Y1IjV02gGOUvY7fcskdtWMdz5EhiUuECFJfataONq34=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KNY91zAK1ZMlon7TyUes5UyNA6E/MP3mhmrgY9w7WD4izsZDS575wATfsQXq57aYO
	 I5anFNl504sWQF/JLp9AziEx0lbdi79YhvD5kew/z3SqOCqYkRDAtTk/y45uO9Wm03
	 HeQsBrAzTx0ec9LrNxUSsvdWp7IpDC7STaEJ/BX5EJu0sy140xB7X7TDfSKVpVf5J9
	 a7HyDRKhn954U9z30hrgpapCCAll9quXeg/XlyWIqMLe2nJmDDX88SirbwG2KYNtvs
	 H+5eVt/2NnEjUXrZWVI14Fi2woBqo/Cm+m4HkRxSPUBqzgRJbnAxMHTsm7kdcmP62X
	 6qUsmhqZbMA8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C7405828D;
	Mon, 28 Dec 2026 04:38:51 +0000 (UTC)
From: Xingjian Du via B4 Relay <devnull+xingjian.du97.gmail.com@kernel.org>
Subject: [PATCH 0/2] regulator: isl6271a: add DT support and register fixes
Date: Sun, 27 Dec 2026 23:38:51 -0500
Message-Id: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANvnMWsC/yXMQQ5EQBBA0atIrVWii3SLq4gFrVAiSBeTScTd9
 YzlW/x/gXIQVqiSCwJ/RGVbI0yagJ/adWSUPhooI2uIHHYFvgkSii6WnGnR2TLLPQ9EXEJM98C
 DfP/bunmtZzezP34vuO8HU+y4O3gAAAA=
X-Change-ID: 20261227-b4-series-2-isl6271a-76803cef22e8
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xingjian Du <xingjian.du97@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798432731; l=2058;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=fewqlfX+wPm96yU32YMwsb2FJmXnITi0emhu7DiCfEc=;
 b=XDelfbavxWop3GSRs3SyoXoeBpFXa5SM6TcviXnYOwuTZXRYJrTgh7aFZqu1ORbOIeGAQyYnh
 RjFuUpvcqrtAJEbs4Rl+UcbS85I1hNvKcW1TDNqq5LLk01D+aixD+eh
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

- Patch 1 adds the YAML Device Tree binding schema (isil,isl6271a.yaml)
  describing the I2C PMIC node and its three outputs (core-buck, ldo1,
  and ldo2), along with a MAINTAINERS entry.
- Patch 2 adds OF matching to isl6271a-regulator.c and fixes three
  issues encountered when pairing it with cpufreq-dt on Zaurus hardware:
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
Xingjian Du (2):
      dt-bindings: regulator: add Intersil ISL6271A
      regulator: isl6271a: add DT support, mask readback, keep slew rate

 .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
 MAINTAINERS                                        |  7 ++
 drivers/regulator/isl6271a-regulator.c             | 44 ++++++++++---
 3 files changed, 117 insertions(+), 8 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-b4-series-2-isl6271a-76803cef22e8

Best regards,
--  
Xingjian Du <xingjian.du97@gmail.com>



