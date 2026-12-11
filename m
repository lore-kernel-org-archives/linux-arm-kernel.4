Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A004F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hWrDhtod;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FroR8rjx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jrIOPJjNDf3ge6ic6mIrZxbPRFKWyh/FV51/Y+AAH4s=; b=hWrDhtodfpGLThYQmml3k2kGtj
	vxF+gJSN5ymtN43u1xnzoNNN0IDZYsLMG8+DzmQO9Miiac6LFKQi7dAo6g1wr4SSOTyFzD3BCBxiJ
	LlmSIFTilPQiz8h8p7UVPqbBje5PFfuMg6XXd3LcY//ELI2EiF2TW0vGZfBx6MN0PQZhZIn3m8w/J
	FX/4esuD+HNK7dK2b1xbtRWVMF3RCZTqKb/9tuiD/M/v+vUSUYsAqvXWcwEHTlmwWwArZjxjQ6t8Q
	cNd67rW0kmCqWOd0cFEGNPTCwlN+5EPIeWqd0O3wqj6MkEQWRRDROoBK1bUvsAn6NoArNFcp+12OV
	pUPRUWKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsYK-0000000HI9f-2K15;
	Fri, 11 Dec 2026 04:48:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsYI-0000000HI9L-3DGi
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:48:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3F9D940256;
	Fri, 11 Dec 2026 04:48:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796964494;
	b=PywRbcUmiGcpmJNUYFt2p+QFb5TRA2J1iCarrUr8su3xRDHaNK1Yw3VvV4dSN9amyXE3
	 xYoXvrlxjOzsfYAtFf1A0fC6FDwvG6LIsSE8dHvxTBQ6x8hjgGHX/XaqDKbLJznu8aTnY
	 rtHFFHg5IDp0Z8Ycb+cvOP5QcyYd+8XrKR3QwiF5waK256kHFCXxUfnmhum+TcMvkvxTt
	 LDXPZ1FgCIDsQnev19vLXbvF6BhziweE+2uwVZ+gm+6s2VWAzVbq4ECi7NSEGgzBUxWcc
	 pF4XxJiolNXLxD6uNoI/JV+MFhVLYjVPe/PCr/6wV8paTKyYrjuf3wjCs2NKzZFMp/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796964494;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jrIOPJjNDf3ge6ic6mIrZxbPRFKWyh/FV51/Y+AAH4s=;
	b=IaPkLaSEaoTWGbw7Rlh2jhzcIJu3aL0S7uxeOX4eUV5ncwiknWS5GwSvOjB205SuyE8W
	 y2xXvHMCaQlu0b0AFVr9lQIF6+FdvsRWpIcj2BUeRkiIzEdRfQdfFmbWF0EcJolQ24sYJ
	 1HOcJPRmaGYXIziudL+T+6orzbAjoPV18uNN95RfAc5+mIC+cZmaKrp+IGr5aVpsrfP8b
	 BwCbIhq8LbHdMJfKHX3/YQ2T2Ap7dcq2fwkndUcgrGlOCKxWE/BVIusvOna3oF8R1ymt9
	 baH4EmTXvY0JaQ4jhh4GiFjXgw3HKRDHXoB9S0CMmD8vDw4Lf92s8EwaB147s+aE9FQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 859F81F0093B;
	Fri, 11 Dec 2026 04:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964494;
	bh=jrIOPJjNDf3ge6ic6mIrZxbPRFKWyh/FV51/Y+AAH4s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FroR8rjx12DKqDIRQOu29/a507j+xozv1HViCzOjYhbjaGqhjyIaSQaKG5MtU3Hse
	 pTHy6+jkFDzjgTpcVqsWQ78NAWAXBQp68P5Xg+MxOh60Dt0Eg39sL+n7gn70nrYW16
	 ITja1WI5BwjB25+cTtaxyph+CR/VJ+BQ1spNJnNBn+H72KNHJiQug6H2Lg0yiCBd/D
	 bLobcmuK3/DgFunS8tENzjmrHZWLMYsr2ZarisG63nipmHKxCMB2ICZXjGGGLt/JUg
	 RJAjysvI6U560gRnT1yC3O2UDtZaISYPuUiuNDpriU+070mO0HjB0kCAxbd+XXmjgq
	 /lFotUiq8kaww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6596524E0;
	Fri, 11 Dec 2026 04:48:12 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] arm64: dts: allwinner: h616: Orange Pi Zero2 GPU
 DVFS
Date: Fri, 11 Dec 2026 04:48:11 +0000
Message-Id: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNTQ6CMBCG4auYrq2ZGaCgK+9hXNRpkRqhpkXiT
 7i7RTeExOWXzPPOW0QbnI1it3qLYAcXne/SyNcrwY3uzlY6k7YgIIWIIBuFSr5s8CRNLzWfcmb
 LWkMtkrkFW7vHt3c4/na8ny6W+ykyXTQu9j48vw8HnO7+tQeUIKEoQJlSQU24P7faXTfsWzG1B
 5prXGpKuqpMBRnUvC2Lpc7mmpY6SxrZkFI5ZcDVXI/j+AGAIBFyOAEAAA==
X-Change-ID: 20261110-h616-zero2-dt-acb4ccecaa0f
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796964492; l=2858;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=pp6a/PG0CxdCncwWxLEZPX+rdfEEcPgoZ/JFFnAw+RU=;
 b=k0d7uhBJg60xBDxyKOHyrr1z1/2VufDDIoExsdJOLd8mXi3NyMgaR6HALALczA9zsTnT6tL88
 O21IlODVQhgDmEeI4CkWVfJTSZQXKadi936o/QoKmHLCNAhA/JAiIL4
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: aiyengar1990@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patches 1-4 and 7 of v3 were applied to sunxi/dt-for-7.5 [1]. This
v4 contains the two that were not:

- orangepi-zero2: Keep VDD-SYS at or above 900 mV
- orangepi-zero2: Enable GPU DVFS

GPU_CLK1 note on v3 3/7: with 1/2 the GPU rail of this board stays at
or above 900 mV, and the OPP table allows 420 MHz from 850 mV, so the
400 MHz temporary clock is inside the table here. The divider change
is not part of this series.

Tested on an Orange Pi Zero2 with both patches (900 mV floor): with
the VE at the vendor rate of 624 MHz, 36 Main10 and 72 other 4K decodes
at 82 C and above were bit-exact. One earlier run at 900 mV had 3 of 8
Main10 decodes bad, for a cause that was not found. Control runs with a
lower floor: at 810 mV and the VE at 600 MHz, 6 of 13 4K H.265 decodes
were bit-exact; at 890 mV and 624 MHz one hot (82 C) 4K Main10 decode
was corrupt. The floor is 900 mV, the DCDCC power-on default, rather
than 890 mV. "make CHECK_DTBS=y W=1" gives no new warnings for this
board.

[1] 7d86907c33fb, 05006ae70803, e39ccc7f7493, ce0fd2bf5732,
    e51eaff703b1

These patches were written with Claude (Anthropic); I reviewed and
tested them.

---
Changes in v4:
- Only the two patches not applied from v3, renumbered 1/2 and 2/2,
  rebased on sunxi/dt-for-7.5 2a36207d0e7b.
- 1/2: shorter message, drop the regulator-core sentence (Chen-Yu
  Tsai) and the incorrect vendor BSP sentence; why 900 mV and not
  890 mV, and the test numbers, are in this cover.
- 2/2: drop the driver detail from the message (Chen-Yu Tsai).
- Link to v3: https://patch.msgid.link/20261112-h616-zero2-dt-v3-0-1cd2664230c8@gmail.com

Changes in v3:
- Dropped "orangepi-zero2: Add i2c aliases": the extension connector
  is not covered by the board DT, an overlay that enables a header bus
  can add its alias (Jernej Skrabec).
- Link to v2: https://patch.msgid.link/20261111-h616-zero2-dt-v2-0-88d8030fc975@gmail.com

Changes in v2:
- h616: Add GPU OPP table: use <target target max> voltage triplets
  like the H6 GPU OPP table, so that boards whose GPU supply cannot
  reach an OPP's target voltage lose that OPP instead of running it
  undervolted (found by the Sashiko AI review). No change on the
  Orange Pi Zero2 (AXP305 DCDCC at 900 to 990 mV keeps all ten OPPs).
- Link to v1: https://patch.msgid.link/20261110-h616-zero2-dt-v1-0-05506d760f21@gmail.com

---
Arun Iyengar (2):
      arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS at or above 900 mV
      arm64: dts: allwinner: orangepi-zero2: Enable GPU DVFS

 arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
---
base-commit: 2a36207d0e7b2d347b502f606eb092298d296c33
change-id: 20261110-h616-zero2-dt-acb4ccecaa0f

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>



