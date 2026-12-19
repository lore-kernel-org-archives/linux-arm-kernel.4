Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6274606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iKiZeomp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M35s/aCv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1me+I9hSx8R0LFzzpWQ0bQ7wIaZRWHyEtMPUUylAmm0=; b=iKiZeompNmHOnY/wv+U3lU9N8r
	2r9XQySsgLd3+Tq9x6CmNnBQD72ZGAa/VPtAhA50O0UeXdWAUwffmYp+VeSvvOART6l+SV/7z2rIb
	7NfvLA6EupF+oqr9wfhqgVzNf1Wjisj0xPWkUMBtEHoFniyCECs8bDIaQSG8Hoj2IetSnE0V6DuiM
	mCzmitgGgkbG/1vu38XgyKjpHhCG/ZRE8cISeVpYA/ztmktIzPg5cdarKjzEw069SmUVDloTPsiow
	qol0+kmszr/++7yrAnGRi/OOVoD0V0lw9s+nmAsYklCWWJTNqbOkqINXnU392s2jxImDBD6hXZ71u
	9supZESQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesFv-00000004e57-1Ogu;
	Sat, 19 Dec 2026 11:05:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesFs-00000004e4Q-3sV5;
	Sat, 19 Dec 2026 11:05:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E501B60D71;
	Sat, 19 Dec 2026 11:05:35 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678335;
	b=NSAy7oXq8XA6GRwd5FfdKACJBn23Uru/Jq4YwOZB4IwCM6J6vTTt1F0EAQ34DML0VmgD
	 2lVEiRwDK85J2HkG0cdB5xsJqM7+wjM8wGfbeFm2yQCcfaxF2J34HUobePOUm7cJRhgua
	 OXvcMaREBI1RbttwAf6sLbfjgHwX6Xb+4LoJJ+f6sM9rIDhiKTf64afXy6iVe16PYYATH
	 Xd+Uc8fdEsdXyWFuMhWvg4stuk3fC+z3mst0Cm/Vsb05lmWqzdCE41Qc1LkBrcmbeFkr4
	 /xsIrSInk3rTl8F8mqZCHR4BGY9gmhZd+LZxe8RKi58S96fMoKD7Z90Ih5m6vU1N4Ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678335;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1me+I9hSx8R0LFzzpWQ0bQ7wIaZRWHyEtMPUUylAmm0=;
	b=FMx/kzIEJ7RFvC0pQeZl9SaDOGr2VTriykAjNgHRQWl/tEOT1ilIhk7gZk/QDJt8tt2I
	 YDWKJRtcyrwgOGraVxzS+NrGjGk/Pa428d2O22bKqFU9PfJ2x3RCmJDyAN6tnQx1/0Z6r
	 hVkSruJPa4uQ/X3kIlsUeYq8Z4YHJ2pRTzJ+W7O2X6Qof8ykqIzVCWv1wAhYDFCpO6ypS
	 2FPfjxf8KG+qwyL5tOAjCABY1MKPygozG8mQ8XOYsILKVDdHoOXKri19n5RbSKET0fGSW
	 XeyivIb7nOVtpEg+rA7gkBPvp4EJ6towp9tS3RX+Q1AoMWps/0R2SBA1xuN5dnLZu1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14BC51F000D9;
	Sat, 19 Dec 2026 11:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678335;
	bh=1me+I9hSx8R0LFzzpWQ0bQ7wIaZRWHyEtMPUUylAmm0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=M35s/aCvle5S5TV5U40hSxVul4+0Wn/6JuLWN7bgMJiFpjVsySYVPD4xv+CxBjaN9
	 yRW8rSSOaLlgJJbqIHBz9MnOsS5uPlTB4TZ+ii1OS2MlqQPWGKiH3anaQEcg6Esy9v
	 UYV37AvfzOJdoIeD+kC+1qybyrR7ac4WjYokrUWxRBGOKhB9R8KqfyKiIiwxTUeekT
	 vN65ZBTZsSnrh01PybxzoJQQjAOqCVRpcY5/DNb+SY6CaT0nwNTPZynALAmr4P+rCD
	 oFs2OsbfIonCJ73h3/7OqSjHwJRG8Dlzxr41O4PYeF2j4fdtMBx/Mo023NxbJCqF/7
	 o5/n2+EtziwSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6773455832;
	Sat, 19 Dec 2026 11:05:34 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] pmdomain: amlogic: Add SC2 secure power controller
 support
Date: Sat, 19 Dec 2026 11:05:33 +0000
Message-Id: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP1kJmsC/y2NwQrCMBBEf6Xs2QWTiq3+inhINhu7QtOSrVIo/
 XcT9fiGmTcbKGdhhWuzQea3qEypgDk0QINLD0YJhcEe7dlYc0Eli/MYptFJwr73FFqKXXQtlMm
 cOcr61d3uP9aXfzIt1VEb3imjzy7RUKNq8ydMvC74v+hg3z8oWHRUlwAAAA==
X-Change-ID: 20261219-sc2-pmdomain-88bcd3cf7fa3
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678335; l=1772;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=TY8HjwmjvUrfSQF6lymzo+mvF5p8aYzOW14JCAT+tEc=;
 b=X/9OUeQesMPm/v5i2Du6wIRrMtolyayT1q+x0huvW0J9VwFF9zYEWwrBr3/nJ65EHsszCWhHg
 yvM8n7nKLPVAfWPSEeMxKbCNF4XIOFUULd7Okj23s0MC2wPwoyYX1Rk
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

The Amlogic SC2 (S905X4) firmware controls 11 power domains. Add their
IDs and the SC2 compatible, then register the domains with the existing
Meson secure power controller driver. Keep the Ethernet domain on for
wake-up, as in the Amlogic vendor kernel.

The binding header uses the firmware IDs from Amlogic's sc2-pd.h [1]
and retains its copyright and (GPL-2.0+ OR MIT) license. This differs
from the GPL-2.0-only alternative preferred by checkpatch.

The forthcoming SC2 device tree includes the header from patch 1.
Could you make that patch available on an immutable branch for the
Amlogic DTS maintainers if the trees need to merge it separately?

Testing: Booted next-20261217 with the combined SC2 and thermal patches
on a Jio JMSC200A (S905X4) into Debian 13. The secure power controller
probed, USB gadget networking worked and Ethernet negotiated 100 Mb/s
full duplex. I did not test suspend or Ethernet wake-up.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/include/dt-bindings/power/sc2-pd.h

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
      pmdomain: amlogic: meson-secure-pwrc: Add SC2

 .../bindings/power/amlogic,meson-sec-pwrc.yaml     |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c       | 25 ++++++++++++++++++++++
 include/dt-bindings/power/amlogic,sc2-pwrc.h       | 21 ++++++++++++++++++
 3 files changed, 47 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-pmdomain-88bcd3cf7fa3

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>



