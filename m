Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94259606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T97w+xyf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eucGEXv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qmq3J9Enhvn3/aDvaudR+XRbolkLg+dnIw2iDRPiKC8=; b=T97w+xyfSe/HNfHixOtxlaz99a
	oYUKrnga1TGp4SJMDCtjaChBJIZAT9mRWYatSuvoG/yfgMCSVuJ52+8SkkNyifTdFqgU2K6TpF4Zn
	68M6i4V5twTdfRrjBTapUbQh4buNzl2zF/sJC+cjKwNoLWr00l87CQapugfQ/V85wWtsINix4b70q
	wyjsHtqAspSEoWPs1efy5arQZwdm1NsqnU73eM/WTAapKnXAzMaY4PiBbtdDaqQoos6SOSOiuPypz
	QCMD3YZrgZPJpWe0Qnq7eRjAlmzihbodg1O/BeE0hF/Yd55UoC1awqv4y7OuSAB7c4mROYIWX1YyI
	O6ngHiTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXw4-00000005dkb-2e9J;
	Mon, 07 Dec 2026 12:35:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXvu-00000005dd9-3F3T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6BF4C452CB;
	Mon,  7 Dec 2026 12:35:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646906;
	b=mG7/AZIErEgy6CEjdK941T4WQw4O6wcXgISRWZub/B9CCa6LqEGR4U9PmWWw4POV4z1g
	 VVnQHGqqs78PU/sOKsld1lutT6t9LvQLiUcjeKrW8DRyD4i/2Mc9IxnglLcj0+mazuMn+
	 oofFPQZUl3e+qdpst8F5dKcXiwfD43Uw+KEbxnoXyCfVO6Pf62DXYXqs08Bxo9T7WfK3d
	 X19HYFwBDAY8s+bmIP+lk/zEton08TFJ7QsN7xcrOIoigasCKeqs9LMznJuK/i+TJGJri
	 fDBY8w2Y85BKfZMOnoL55ubkTOGyBxGvLM3MiEv5gvK0M9C7fYCrubDpxc22qInUApQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646906;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qmq3J9Enhvn3/aDvaudR+XRbolkLg+dnIw2iDRPiKC8=;
	b=hB/22On068WxWwyt+GbryG9nqZUj7PK21Uoowaxtq2dTkbtaPaneG0WzwJXMbq466Vsr
	 X+avvWdSRTRQUiv1PUvu5q5jzJjKggr8KX8CqajKq7taiGLF/xlFzh2/UTnpzvBvc0N+D
	 nP1SpLiXMmsmCFZ9kXkixbN82MTPYdQhUppXXpbC1hRA2hqiCoWVIBGqWuHx/4sSCMtpQ
	 04qb8A3rm9wYNWfmkACLOkuyFmUAkwHFdzb7py8phKlUoRiejXI8GbV0XGMCyc165uXPb
	 Px9GwkiOFoYot4wzbsZolWaoGjPqXaax1r09Hr5SgVy9pifosO1SDPnGmTEPmsXjelw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AC761F00A1E;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646906;
	bh=qmq3J9Enhvn3/aDvaudR+XRbolkLg+dnIw2iDRPiKC8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=eucGEXv0cLIYQL5qi7UTKL9fiugCnuVhDhgGoTegrv/QtAmifVFHcWgP257HgyA8s
	 p2ehazDw4HfJ8bsH/LgQNA0Sn330Tp3h2b5DIkol9Af3KEEhTUxv8vMWaZzNUSyqd7
	 co0AJNFEQJOVgJLulHrBad3vAJmte/hcXhgB0bUng1iwuiB7rB8w8QEaa3mPUlDfp9
	 KQxoe8s4iY0FkRCGTCYQbAtFwrybxMszTpWgzXJ8AYLnOSFTPU5U5HA/P7U3ivm3lz
	 wqH9D/m+KJ41oDugTRAF3kKJZIM9wm02OGfY0CsefpYuykJMdZjV3LbuMKhgcTm5cD
	 yvoDSyQE5RJtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE3DE50BE4;
	Mon,  7 Dec 2026 12:34:59 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Subject: [PATCH v6 0/8] Add support for Apple Silicon DockChannel internal
 keyboards
Date: Mon, 07 Dec 2026 12:34:56 +0000
Message-Id: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7Zi2gQquvIdh0ZYpVIU2LRIJ4
 e4CHsDlS95/f4FE0VGCa7ZApMkl54cN5CkD06mhJXTNxiCYkJyzEnWOKoQXYT8GfNKsvYoNVrn
 lxrKSLOewbUMk6z5H917/OL31g8y4x3ajc2n0cT6Op2L3/n1MBTIkYaqLLoWUlbq1vXKvs/E91
 Ou6fgEH+t/IzAAAAA==
X-Change-ID: 20261108-b4-apple-mtp-keyboard-94f1cf08ef11
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>, 
 Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org, Hector Martin <marcan@marcan.st>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646898; l=7287;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=5/ZXj3HShpu55+qM3ae0QT3CwBFtMSAAlDSxSwseqcY=;
 b=dowZQGzyxllDt8o2wMUcxDQhKAxtvNKCJlIelc7S55oL314OgBGPQbyYXQ5RLkgXLCZXlaol/
 BUIiyM466HFC9TlCeVqEWhBDMuK1TNja0q+0z4BOshQs5+pBh/8yYYy
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: michael.reeves077@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces support for the internal keyboards on Apple
Silicon M2 and M3 MacBook models.

On these platforms, built-in input devices are managed by a dedicated
coprocessor running an RTKit-based operating system. Communication
between this coprocessor and the main processor is carried out over a
low-latency hardware byte FIFO interface called DockChannel.

To support this input path, the series introduces a few new components:
- An apple-dockchannel mailbox driver to handle the low-level
  byte-stream FIFO.
- A DockChannel HID transport driver (apple-hid) that boots the
  coprocessor using the RTKit framework and encapsulates the HID
  protocol over the mailbox.
- Minor additions to the apple-rtkit and hid-apple drivers to support
  the TraceKit endpoint and integrate the keyboards into the existing
  input-quirks framework.
- Devicetree bindings and DTS updates to describe the nodes on M2 and
  M3 laptops.

The transport driver is based on an original out-of-tree implementation
by Hector Martin, but it has been significantly rewritten for upstream
inclusion to use the standard Linux mailbox framework and align better
with upstream HID design patterns and reduce reliance on hacks.

While the coprocessor manages both the keyboard and the trackpad, this
series only enables keyboard support. The keyboard can be initialised
without loading external firmware, whereas the trackpad requires
firmware. Trackpad support will be submitted in a subsequent series
once these base transport layers are established.

Tested on: MacBook Air M3 (J613).

Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>

Changes in v6:
- Link to v5: https://patch.msgid.link/20261108-b4-apple-mtp-keyboard-v5-0-e2c97b82669a@gmail.com
- Drop 'soc: apple: rtkit: Add tracekit endpoint' (picked up in apple-soc/drivers-7.5).
- Add common Documentation/devicetree/bindings/input/hid.yaml schema (suggested by Krzysztof Kozlowski).
- Minor fixes for input binding as suggested Krzysztof on v5.
- Collect Reviewed-by from Neal Gompa.
- Drop redundant apple_match() in hid-apple.
- Minor updates to mailbox & HID driver to address Sashiko suggestions.
- Sort MTP DT nodes by unit address.
- Rebase on v7.4-rc6.

Changes in v5:
- Link to v4: https://lore.kernel.org/all/20260925-apple-mtp-keyboard-final-v4-0-304c267518f4@gmail.com/
- Drop ASC mailbox and DART binding patches which were picked up and are in apple-soc/dt-7.5
- Simplify HID transport reg-names from coproc-asc/sram to asc/sram (suggested by Rob Herring).
- Replace the empty STM child node with the 'apple,has-stm' boolean property (suggested by Rob Herring).
- Drop the keyboard child node and move 'hid-country-code' to the parent node (suggested by Rob Herring).
- Simplify the transport driver to filter supported interfaces in C and drop fwnode handling.
- Collect Reviewed-by from Rob Herring on the DockChannel mailbox binding.
- Rebase on v7.4-rc1

Changes in v4:
- Link to v3: https://lore.kernel.org/all/20260918-apple-mtp-keyboard-final-v3-0-e356464e454b@gmail.com/
- Describe the DockChannel interrupt pair in DT (suggested by Yureka Lilian).
- Serialize command transactions and finish STM setup before signalling ready.
- Keep IRQ flag reads and acknowledgements under the controller lock.
- Clarify teardown synchronization and use the explicit-bounds HID API.
- Preserve interface-start errors and allow waiting again for delayed readiness.
- Simplify FIFO writes, IRQ startup and compatible matching.
- The command and IRQ changes address Sashiko feedback.

Changes in v3:
- Link to v2: https://lore.kernel.org/all/20260918-apple-mtp-keyboard-final-v2-0-a5c685e50b60@gmail.com/
- Fix failed-probe cleanup and interface publication ordering.
- Fix report lengths/types and reject replacement descriptors.
- Terminate serial replies and encode checksums as little endian.
- Honor HID_QUIRK_IGNORE_SPECIAL_DRIVER.
- Clarify the DockChannel TX byte register layout.
- All changes above address Sashiko feedback.

Changes in v2:
- Link to v1: https://lore.kernel.org/asahi/20260630-apple-mtp-keyboard-final-v1-0-506d936a1707@gmail.com/
- Rebase onto latest upstream and add M3 Pro/Max device-tree support.
- Use an optional STM node to decide whether to wait for device IDs
  (suggested by Yureka Lilian).
- Rename bindings to match the t8112 fallback (suggested by Conor Dooley).
- Fix FIFO MMIO write width (suggested by Yureka Lilian) and run mailbox
  interrupt handling in the IRQ thread.
- Remove the duplicate report fixup (suggested by Sasha Finkelstein)
  and redundant HID dependency (suggested by Julian Braha).
- Fix teardown and the missing HID stop callback; simplify interface lookup.

---
Michael Reeves (8):
      dt-bindings: mailbox: apple: Add DockChannel mailbox
      dt-bindings: input: Add common HID properties schema
      dt-bindings: input: apple: Add DockChannel HID transport
      mailbox: apple: Add DockChannel FIFO controller
      HID: apple: Add support for DockChannel HID keyboards
      HID: apple: Add DockChannel HID transport driver
      arm64: dts: apple: Add MTP DockChannel HID nodes
      arm64: dts: apple: Enable DockChannel HID on M2 and M3 laptops

 .../input/apple,t8112-dockchannel-hid.yaml         |   90 ++
 Documentation/devicetree/bindings/input/hid.yaml   |   21 +
 .../bindings/mailbox/apple,t8112-dockchannel.yaml  |   88 ++
 MAINTAINERS                                        |    5 +
 arch/arm64/boot/dts/apple/t602x-die0.dtsi          |   47 +
 arch/arm64/boot/dts/apple/t602x-j414-j416.dtsi     |   23 +
 arch/arm64/boot/dts/apple/t6030.dtsi               |   47 +
 arch/arm64/boot/dts/apple/t6031-die0.dtsi          |   47 +
 arch/arm64/boot/dts/apple/t603x-j514-j516.dtsi     |   18 +
 arch/arm64/boot/dts/apple/t8112-j413.dts           |   18 +
 arch/arm64/boot/dts/apple/t8112-j415.dts           |   18 +
 arch/arm64/boot/dts/apple/t8112-j493.dts           |   20 +-
 arch/arm64/boot/dts/apple/t8112.dtsi               |   47 +
 arch/arm64/boot/dts/apple/t8122-j504.dts           |   21 +
 arch/arm64/boot/dts/apple/t8122-j613.dts           |   21 +
 arch/arm64/boot/dts/apple/t8122-j615.dts           |   21 +
 arch/arm64/boot/dts/apple/t8122.dtsi               |   48 +
 drivers/hid/Kconfig                                |    2 +
 drivers/hid/Makefile                               |    2 +
 drivers/hid/dockchannel/Kconfig                    |   14 +
 drivers/hid/dockchannel/Makefile                   |    3 +
 drivers/hid/dockchannel/apple-hid.c                | 1200 ++++++++++++++++++++
 drivers/hid/hid-apple.c                            |  105 +-
 drivers/mailbox/Kconfig                            |   12 +
 drivers/mailbox/Makefile                           |    2 +
 drivers/mailbox/apple-dockchannel.c                |  367 ++++++
 include/linux/hid.h                                |    1 +
 include/linux/mailbox/apple-dockchannel.h          |   31 +
 28 files changed, 2292 insertions(+), 47 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261108-b4-apple-mtp-keyboard-94f1cf08ef11

Best regards,
--  
Michael Reeves <michael.reeves077@gmail.com>



