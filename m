Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4964A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 04:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RwGO3fQA;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=rCtC6cPU;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CNV5BPNd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nrYtePPedn3Fje/vinZZtipl3XI8y00quieNTWrLAPE=; b=RwGO3fQAINxalpAgRwRP8S6kKC
	Br2SmspXdi4h6isIpwK17tprZa2obL152rq9sEkgtTXnKM3ltBdrBKa08pqQJVeb4Csvv7cNUpLLX
	Ovw2pIIZKfc8ld4tY2l+kkFEP+qFOOU9m4jFVHjtBgs6HkdqZhlmfzSUc2yjkJeULiiRB3u08QORv
	5jxu299bkN1NcE7a2rhlMNhnIWb8IKbf4wZfJfbbsnimx4/4bNgv5QYgTNHy7VUIJ2JiamyGO240/
	mMVILD0FgKj8JGjIisQvp/AHdb839BeR12KwV2x5Q1YoGNLHbrXHWZlKkXwyMclX2043wWewD+6iI
	AS9wTNIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRE-0000000ERvR-3TW9;
	Thu, 24 Dec 2026 04:28:24 +0000
Received: from a48-61.smtp-out.amazonses.com ([54.240.48.61])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgaRA-0000000ERta-2pxc;
	Thu, 24 Dec 2026 04:28:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1798086497;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=C6ERAfyfJaFXskPPipQzjAZpmIy5Qs1A3iFc0jZtEVY=;
	b=rCtC6cPUZda3atO5NVIQglRNTChjtzM6OdTyfI9Yi/Wddn8Jovs//lGrTegM8RLu
	dV8DdQD24iHSmuTxnsBTp7hcj9cCvqtEEGm1awSu+/x8DJ/ia2RR7wF8eD44tUKUeNY
	EcjpYXVsrqjP1iHXNP+5MbIoNYy3ICCzD/Sjp+OQ=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798086497;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=C6ERAfyfJaFXskPPipQzjAZpmIy5Qs1A3iFc0jZtEVY=;
	b=CNV5BPNdhZBJGsNwzvM1bkbtTWOcXUQJSZvg4v+3rts/nddlFEyzj1NcXAiFDxDJ
	MwNnHZbVpNNq2prwrV+s86vp05BabkvOHDk3vmROkoUk/QRA40eYiW29XPXC8EtDgFv
	7hO/aKS5J7d76XS06QD4pmgc3vMoaB4syQctsrm4=
From: Arthur Saylor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	shawn.lin@rock-chips.com, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Thu, 24 Dec 2026 04:28:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.48.61
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_202820_802752_C4B59027 
X-CRM114-Status: UNSURE (   9.31  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the NLnet XiGuaPi V3, a community-developed
RK3568 board with eMMC, microSD, two RTL8211F Gigabit Ethernet PHYs,
HDMI, USB, a PWM fan and PCIe expansion slots. It registers the vendor
prefix and board compatible and adapts KCrO's board support for mainline.

Thanks to Conor and Heiko for discussing the vendor name, and to Andrew
for reviewing the Ethernet nodes.

Changes in v4:
- Keep nlnet,xiguapi-v3 =
and describe NLnet as the XiGuaPi hardware
  project in the vendor registry=
. Patch 1 explains where the name
  was found and why the existing prefix =
was retained.
- Drop the 800 ms microSD power delay in patch 3 following =
Sashiko's
  review. Keep the SDR50 limit. Andrew's review covers only the
  unchanged GMAC and MDIO nodes.
- Patch 2 is unchanged.

Changes in v3:
- Use my real name and preserve the original DTS author's attribution.
- Model the shared PCIe 3.0 reference clock, let SDHCI discover HS200
  support and use GPIO card detection with a pull-up.

Changes in v2:
- Keep the three supplies sharing GPIO0_D4 enabled, enable I2S0 for
  HDMI audio and allow power cycling of the microSD card.

The bindings and DTB passed schema validation. The only change to the
compiled DTB since v3 is the removal of the microSD delay override.

The board booted from the same microSD card on three consecutive cold
starts. With the same kernel, Linux detected the card 1.87-1.88 s
after kernel start, compared with 3.48 s on v3. The card was also
detected after removal and reinsertion while running from an initramfs.
The DTB read back from the card matched the build on all four occasions.
The card ran in 4-bit SD High Speed mode at 50 MHz and 3.3 V. This
test did not exercise UHS-I SDR50.

The eMMC negotiated 8-bit HS200 at 200 =
MHz and 1.8 V on each boot.
A 4 KiB read succeeded with the block device =
set read-only.

I used Codex to help adapt the DTS, prepare the bindings =
and patch
text, and collect and compare the test logs.

  dt-bindings: vendor-prefixes: Add NLnet
  dt-bindings: arm: rockchip: Add=
 NLnet XiGuaPi V3
  arm64: dts: rockchip: Add NLnet XiGuaPi V3

Vendor discussion: https://lore.kernel.org/r/20261220-impose-yam-f3a8ffb9b3=
d7@spud
Ethernet review: https://lore.kernel.org/r/f8cd393d-9b80-466d-a212-=
f0661751381f@lunn.ch
v3: https://lore.kernel.org/r/010001a27e0e3481-db7b50b=
1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com
v2: https://lore.kernel.org/r/010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef=
3c4232f1-000000@email.amazonses.com
v1: https://lore.kernel.=
org/r/010001a2635f1257-8c41961d-106e-416b-ad92-44090471db29-000000@email.=
amazonses.com
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f

