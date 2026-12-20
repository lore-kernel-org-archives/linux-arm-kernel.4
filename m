Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0867F606A682
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OyzQjqx5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqqmUg82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w0baUxnFZcFNLzSFINKljkeT3H3Yg1QyR1bWQuKBbps=; b=OyzQjqx5JTsNdWiNKsfPZ+PEzr
	nD8vFfgk0cyzcSyQKBmZDqpLUoPqNRMhZfvrUw3enJMReBKwT54DUcKoiUj6l3gWlzEnv5BX2zcld
	JXVwWwWbhYrVXKMpwp+9y8kWCmX/0RF8qfUmn7lyiW5SqblI2K0RYp0lOTmw219sd7iL64UMt0R3q
	+u1+/ruXnkqAcNgwGb69nuPSXjNXofZpWLHEKMzerH8lS/kZDbVdalIrI96XHcaqw6wH0vBzpb9FG
	0ZTL0H+dOBwzseMc4juHOXH//VodvmHXw9Y9WZtrUhwHuI7j4/L/Ux1IfgBvCkXyRgPZtK41Y79e6
	CN7HQ5LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIJ9-00000006OAG-3o6L;
	Sun, 20 Dec 2026 14:54:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIJ8-00000006O82-0n5M;
	Sun, 20 Dec 2026 14:54:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A020A6175B;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778481;
	b=CkjVvN4UTVoGCarMEwlTA+4kpamjFZ36ERsU43D9w07MvgHh+xcgHGniAf5WONm6HiD+
	 4BXeY4pdS9wwUMPLiCMQzcbrFo6A8oYh3n6OQ17BQxH21toGG9BuuCbBbINLMpQtZz8PA
	 8eBjt8odfnkdQC7UcYeOXaedOxnaax5mK5A5XyP+PHh0LrVEWubGn847REwHSmDnkZslR
	 6pXOuC1/t3HfBhDwM14ZZvuyZH+xpbVp7zKKl7XhoWdh9p9N8Ex7S2OckS1IJTPBF8Xy4
	 TibiCQsCzkxEEul3LGIhAvjcozTZx7dO8tbUtLo64TglmW7f5Ld8jUfiTDHyLHBgWLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778481;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=w0baUxnFZcFNLzSFINKljkeT3H3Yg1QyR1bWQuKBbps=;
	b=VAdKz9s9GmAwc4BjcpGqBj6aFTjzHUVGuOrWDT7KamJ0rBNkhS35cnxyr6VscIjeLS2Q
	 /QwZOaecnBUxHsLoMSypuVcgoUy4nvstvGxNVocVhBFo6zhFpVjLgbRIi2IFXNwPerm3I
	 f7xCDWGfKZhdHWVMyaLNAQd+XmMJ9LLq5znHpEwsWSD1AZ18jiJbshuldEPms1r6Hx+Y2
	 bUrL3tP8j19KhccpAUMm9RulXLAaXMhFFR6nppcrr9cwGgzbc2o31qTAJIXjb88/Lfm6C
	 e2vVO68knV1AuCyfy7tD9Yk3KoxEjZzCoW16yLfRxFC3wlksTfGUknzfqBViw0jBBhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CCF0D1F008B5;
	Sun, 20 Dec 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778481;
	bh=w0baUxnFZcFNLzSFINKljkeT3H3Yg1QyR1bWQuKBbps=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YqqmUg82nk4aJgk3x+ZJm/SoqWZTpiS36RXgBAj+CmlLMUqexZsKtqEu5UQApNMy8
	 2/mGz8ltwXTEqCebrDizEK+rQ9MoeJ00EcIPsWIPaU29VJ1bTA9J3sSbnOgvClliZ0
	 ENdIc0hFP8OOkn0WHQYttoenXbeHQxGWzwjvIC46Gzl6wn8toSNDFwjP+E9xvvwkCm
	 YOKOWEr1fhUNsxu2QRO2XhsCg8nCJ8/jwSvKQm47Z/BXtmqx2DuU/m+/i0jy4qsNmu
	 AoOnsKqzaypr/UrFbMAVrn9QQeGc2U99YYrzb09QdWWeEqyRLIhoxCjiVnR3cACmIu
	 IjDhJ6ziw2O8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B9FF55CF4;
	Sun, 20 Dec 2026 14:54:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] phy: samsung-usb2: Add Exynos7420 HSIC PHY and
 FSYS0 clocks
Date: Sun, 20 Dec 2026 14:54:38 +0000
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42PTW6DMBCFr4JmXUf2YHCUVe9RZeGfMbgqkHoAB
 UXcvQ7JAbr8NE/fe/MAppyI4VI9INOaOE1jAfyowPd27EikUBhQYqsQpbj1m2A78DJ2YmGHgu7
 bOLHR5dZz8sJh62VdR2rQQtHcMsV0Pyq+ri/mxX2Tn5/edyLT71K651cMnGUSfhqGNF8q6dF5Q
 8bEs9VlRBPaYGtjpT4XimRC0I5Qw9PeJ56nvB3/rOqQ/X/6qoQUGqlplKEopfrsBpt+TmUJXPd
 9/wMv0xddLgEAAA==
X-Change-ID: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a
To: jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org, 
 bmasney+clk@redhat.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 vkoul@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, 
 cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org, m.szyprowski@samsung.com, 
 devicetree@vger.kernel.org, alim.akhtar@samsung.com, mani@kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778479; l=2306;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=487gg4kpflg/Og6HnQMMtFW3O+yC9C9OyW6lg1wa9/w=;
 b=C09OT+uqm67t7aZ/sODJOtTMSn1zryJuMiYm7OGHi03/nzokrIW5OowtevWXfA1LHQ3/mYbTH
 hCizfXIqudRAND9RnKhvqz2M7w553+wGg0nxZHjuAzdrkPhNS8KQfyi
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The internal modem connects to the USB host via HSIC. The first pair
of patches supplies the FSYS0 clocks. The second pair describes the
nine PHY inputs and adds the Exynos7420 power sequence.

Samsung universal7420 lists the bus and bridge clocks on both the
host and PHY nodes in arch/arm64/boot/dts/exynos7420.dtsi. The PHY
also programs the EHCI interface during power-up. Keep the clocks
available throughout this sequence. The Exynos7420 CAL path releases
host reset before setting up HSIC without a separate reset pulse.
The legacy Exynos5250 path uses a different sequence.

Changes in v2
- Preserve FSYS0_NR_CLK and size the provider from the last ID.
- Rename the two 60 MHz inputs to free and hsic_phy.
- Select a separate Exynos7420 object and explain the reset sequence
  and shared clock requirements. No reset timing or gate changes.
- Link to v1: https://lore.kernel.org/r/20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (4):
      dt-bindings: clock: exynos7: Add FSYS0 USB host and HSIC IDs
      clk: samsung: exynos7: Add the FSYS0 HSIC and USB host clocks
      dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC
      phy: samsung-usb2: Add Exynos7420 HSIC support

 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  |  52 ++++++-
 drivers/clk/samsung/clk-exynos7.c                  |  79 ++++++++++-
 drivers/clk/samsung/clk-pll.c                      |   4 +
 drivers/phy/samsung/Kconfig                        |   5 +
 drivers/phy/samsung/Makefile                       |   1 +
 drivers/phy/samsung/phy-exynos7420-usb2.c          | 156 +++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.c             |  71 +++++++++-
 drivers/phy/samsung/phy-samsung-usb2.h             |  14 +-
 include/dt-bindings/clock/exynos7-clk.h            |  12 ++
 9 files changed, 382 insertions(+), 12 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-phy-samsung-usb2-exynos7420-hsic-b26c033fe52a

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



