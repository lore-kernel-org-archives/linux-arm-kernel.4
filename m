Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50833606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 10:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rSAJDh3Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SP1RqqBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+KB6Qrz7/1ZemDqXFjQBKC+W+PCpVvnFKh820qAZTgM=; b=rSAJDh3YtwEHrb8tj7BQnU1VA2
	DkLE59RlAvcWeA2+zsMAZ4CJrbPLM8L+qUQpWtQCwmxNuuVUt6JPlhnpL2QCohA+jlhhx8SBDO2Gt
	a2hHnVJFyl0qKZpCvrLSVSuT5ivyrDxPU/o+v/zO60Iq8M6yEGK6ftCPHfgmouMPtx/5qHUFYj5r4
	xbaxebPAJ1oA68/YXsz4JXCoop1bwB5UKMef5gfxIZIkQXFWeJGOI7jHnJtOrBjixD/pt9dqvYJVI
	JgcAOfG2WwHMrFYYWAgeM/L1nWaDF3KKe2BoNgyxSDnBR4wAp+di71w4MY1pwpkhiGiFi0RwcdfaZ
	bXSaUDFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes1G-00000004cPz-3Iqr;
	Sat, 19 Dec 2026 10:50:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes1E-00000004cPG-0oX2;
	Sat, 19 Dec 2026 10:50:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 16D9560119;
	Sat, 19 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677426;
	b=tidvB1Vm0x5E9S/2ZAb+u7T55bNPjGEbouLVUuOyftwtZKszS1G+1j3vKojXC0FttUip
	 EKkIvOX2EEo1Es7vzYbYAZMZYJLO6n574IgNuFp3F4yE22UcyNGQG84Y4CkS3h/++lhCh
	 wNUtKvM4hNQAOrByd7j7oYOQMc/fJY+hM3r3LhRPmaohAb4HaO+RnW2RJViBa8RiGpXYP
	 wcGqv7LrLQy9Yo69loRnLVBogEUOlf1IgG/7LbtGdGD+hdrgCPqZFZ6YiX/6DO2L5YzyP
	 j0bBy4I9d3w+C4EZzgKqnHstwxJc6bkPDfgEkhNMYPrwok9OXwlfHJcDmvB/0w5OWWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677426;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+KB6Qrz7/1ZemDqXFjQBKC+W+PCpVvnFKh820qAZTgM=;
	b=sPO6xgHfDAdOBqYrSvGfv/CoHsmyHHPSurPyOzB0wxy+MJ1boro4fjHtZcIe92ENfYqd
	 azyfiW127mEqb/pE/RtK1o2cZPExwfvEC8u5O4QJRpv6dfuvwl1HwsxRvfWtiy206OLBt
	 6sHrUxY9T9SWeVmHfCvVoIxXBli9GnUea0QitRvcfr53CcTgf/1GRe1f1OtMQawO3iebW
	 6q2O9JhAbNbrwxgu8hcK0vUK6SqHVbjq7eFz5yKMDV8pOrNs/Pq3aR5qolpFKvn5+yF4W
	 yZTIj54Mt/iDmBqniP+94pzCbAu1W8aoEgaRbzMO75HUJJyav3Dw4mT4YKr0pXBfCEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C0CB1F000D9;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677426;
	bh=+KB6Qrz7/1ZemDqXFjQBKC+W+PCpVvnFKh820qAZTgM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SP1RqqBs5s/BMpKCIKBNx3ZfQgSNxA2+W/s3vVJCdo3DmfJI6cXg+ORK+AUyckxs6
	 VGDQKSM3ncVz7KVIG7fTSa6dx2h4WZWowS0fi2XjJ3dGZQwzkBjj7QvYDns0CoLMW9
	 EIMHzUN7WQtI9QsXljSNTS2VZ3t6AaVw/pRL9MLZR95Xrv4JHi3QY7PCIrwwYhNpkc
	 yNWxAXAYAk70u8hzHwn4xVzEsOWnipgkqviGVCt7eFiurDI2/FDt4lI3j5jaAIy3ky
	 sbzVKahIc8z97qDQPjgk469VCY6oWPs9JPfHWCegLK6oulT+FQoQT4Kff37AGuTeSU
	 EyZ7TubxA0h4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EFD955810;
	Sat, 19 Dec 2026 10:50:25 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] irqchip/meson-gpio: Add Amlogic SC2 support
Date: Sat, 19 Dec 2026 10:50:06 +0000
Message-Id: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF5hJmsC/y2NSw7CMAxEr1J5jSUSPgWuglgkjiFmEYpdUKWqd
 ycBlm8082YGYxU2OHUzKL/F5FEquFUHlEO5MUqqDH7t9867Ixp5FH1SlgGT47TrOVHYHKAuBuW
 rTF/b+fJje8U709gUrRGDMUYNhXKLmixusfA04v+hh2X5AKXv3jqWAAAA
X-Change-ID: 20261219-sc2-irqchip-d1ed57edca38
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677426; l=1156;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=z0G1jeyQsYMX4uDFwFV1NquO5PZ3sEoUTsLuLt/T0Jw=;
 b=RkdOqLIg8WXpWarMCZM91QYrpiSsQeLFoAHJowDjlBYN9ogLzTfV2tHs4Y6MA4def+OmL1/Yr
 QD5tGUdVhCqCoDHFe7qktSEMv/TbeVT2bXNwWvrI2FpC0yPTzo7qXvC
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: msingh2127@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPIO interrupt controller on Amlogic SC2 (S905X4) uses the S4
register layout but has 87 GPIO lines instead of 82. Add the SC2
compatible and reuse the S4 configuration with the SC2 line count.

This is part of the initial SC2 platform support. These two patches
apply independently of the other SC2 series.

Testing: Booted next-20261217 with the combined SC2 and thermal patches
on a Jio JMSC200A (S905X4) into Debian 13. The GPIO interrupt controller
probed. I did not test an external GPIO interrupt.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: interrupt-controller: amlogic,meson-gpio-intc: Add SC2
      irqchip/meson-gpio: Add support for Amlogic SC2

 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml       | 1 +
 drivers/irqchip/irq-meson-gpio.c                                     | 5 +++++
 2 files changed, 6 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-irqchip-d1ed57edca38

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



