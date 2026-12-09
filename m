Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8C2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8pXKFDW;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Tj+mZt/6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lL8AdZQ8vxa1OP4VYR1twg8UWKACI3LPDuJqz9DDMF4=; b=G8pXKFDWvfRA2WgDTZsvc+lcPJ
	ND6iTT8+uT/lc78iQ85WGc8rMgK+GG+CulfWhr4LATQ1d6KBL/+3/11F2xYbvgEp7mWsvvO+PLMbL
	ytZm/mTxuQCceAS+m9WgYa48NiV8JR9Eeui3I+sEaDJ3gnXOBREoj3vCdtFXeWYVf4lCyMT4JR4p+
	i+0phsH1Ovi8loNQ3R3bCMNs6pZ14gPKY058UufRjuk0OgXPY9fXG29hZUYG2OsLIUVs3JjM6dEAE
	LDMDb7jaILQB1dp703BY8PnBdXfh7wlo0wJRMn3wYlZdraUZvGsYfAQ4u+/G7Z+u5XUUupo/2tfH5
	K4TDcZ/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhy-0000000DIZV-2SRC;
	Wed, 09 Dec 2026 20:56:14 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhr-0000000DIWH-0IwL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:56:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=lL8AdZQ8vxa1OP4VYR1twg8UWKACI3LPDuJqz9DDMF4=; t=1796849766; x=1798059366; 
	b=Tj+mZt/6Rvl7Ci5gnDdVH4se5LhaOGpmLR16dNEpJbBJVr8spSoPm2alfJoJLnFVBxJDGVuvzIB
	J9obEEj7buStUquxJg2/LG5mVbgaMDpCAOlssP05vuomjF+JEZLumAgMYZU0EgH6uKCX97h0Swi4f
	oQjqvXNBU1mojSHCs5bDRBGVxRnfS7i/etvb6ImnNA1osOUkTbYVjW6rSpznQdxhUm/lu0YqrhrYs
	zUDEO31qrFaIoVwc3Y4tHLs93OWqLPYeXa3nGy3NaK6VL7vM0zhCr6maoevVsV9eaKkBVfT8DIXV9
	24RB4inyD5JFGG+rTdpUe5XJIPHeSluHmA2Q==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH v3 0/5] ARM: imx: Add a more agressive idle mode on
 i.MX6SLL
Date: Wed, 09 Dec 2026 21:53:46 +0100
Message-Id: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN6/GWsC/3XNTQ6CMBAF4KuQrq2hPxZx5T2MiwJTGZVCWmwwh
 Lvb4saQuHyT976ZiQeH4Mkpm4mDgB57G4PYZaRutb0BxSZmwnOuGOOCYjepeHuCH/uBVkzKg9Q
 lA1WQuBkcGJxW73L9Zv+q7lCPCUmNFuPQvdeHgaXePzswmlMQ3DAjJUhlzg/orG5gj9b0JPGB/
 wJqC/AI1Ko8FlBoUfItsCzLB1v6aY0AAQAA
X-Change-ID: 20261123-imx6-idlestop-b14454a91e67
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=4123; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=b9qY/DD0J/GMPZ0W7oCnAvSaZBERYsFVVd4i1kFQWvM=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGb/uEtOsw27JO4UABd/LzUg4Kc1ARVVD8oizP
 uxOZNK4FJSJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxm/7gAKCRCEYUX6QCjc
 8SSWD/sGFVD+LAyd3Ddy7HXnMQcw5VGbfrQkygiWPby8ljAj/x+H+iXSNychCmZcbOTfltyxlEE
 8ESZ8PFGLmdAclC2HcP7eqi2b2xQQsUvZYb5olO8eFK6xJlrXt7od4jmWLqyVKCqRZ2VP6g1bJ1
 VFqLaiyaF51zVakVMDqutrzOPp+toNBArLUdrh6GedDAbAVPXvuinpB+MeFnwP7V7iKhoqo86DH
 PyMmdzL4JVJVGfWwMtfNKMsc1LScjqxb6yDyPsA1t+SWmRhY8OAspZwpHLs+6yniCXPjnACI1jX
 5Gr1us4Xu8pcjyvaJQzXgXY5Rt6aUCfYnN5PtVYxDMmRE/X4r3vCdGk3e93F3jZIjXb35q9mBi2
 2nXMv/wINwDwF8aUviVb/JZJH7sCfMiz+YvK+8Su+fBZr3Q/kju+UuKFpohauSIzfF7PwWrV1TQ
 uyTRj+dRS0bzKNt930ZGA4Iqv1NgFfnwndy1ZSMO8GJkODhDh6rAETW28e5YXvu5+E3wm2Jl5j9
 YdGbrS8BVUK8OAOBt3YqrYt3O6W8fz/z97uGIH0ZaLd9dcm/zA8py7Cnz8BT+5mtxiQ/PJ/bZPz
 iNz4kKaYDfEkUOcx/wpgJFNftF7owcxSzE9RVg3jRw7LVsZAGWiICDGAPPUY4aSp68zE2cH5mQn
 EY8LIUllImw5o7g==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_125607_210377_2FEB7151 
X-CRM114-Status: GOOD (  21.71  )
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Ebook readers there are often situations in which the system waits
only for some GPIO IRQs and no module is active, all the clock system
is using most of the power, not every clock gets disabled via RPM,
esp. those are marked as CLK_IS_CRITICAL.
A usual he situation might be mainly wating for touchscreen input.
Since nothing needs to be sent to the display continously, clocks
are not in use. Maybe some frontlight is consuming power, but if it
is not used in maximum brightness mode, the clock system is still
using a significant portion of power.

In contrast to suspend state, that is not forcefully turning things of
and wake up only on selected important things when the device is not used.
E.g. you might still want to have frontlight enabled.
Vendor kernel work around this by adding an extended suspend mode in
which more things are disabled, e.g. the touchscreen.

So rather add another idle state, which is only conditionally used
depending on clock usage.

System timekeeping is currently using a high speed clock, which is a
major blocker for this idle state.
Use 32K clock for the timer and the clock source to avoid that
dependency and allow the timer to be used in stop mode if that low
power clock source is used.

Other things preventing entering that idle state:
- imx-thermal driver: probaly needs some notifier block called by 
  cpu_cluster_pm_enter to avoid false alarms like ti-bandgap does
- PXP and DCP drivers are missing RPM, so they keep clocks enabled.
- serial console: needs to be unbound

With these patches are applied (and the not-yet-upstreamed EPDC driver)
I can run a loop displaying the current consumption in every 20 seconds
for about one week. Power saving is around 70% in such
situations.

Patch 1 is a fix which is included in this series because it touches
the same code.
Patch 5 should be delayed until 2-4 are in.
since it will break things if the timer driver is not prepared.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v3:
- add separate timer fix for a critical issue found by Sashiko
- add ct_cpuidle_enter/exit() for fallback states without 
  CPUIDLE_FLAG_RCU_IDLE
- fix fallback state 0 handling by calling the state callback (Sashiko)
- fix comments about clocks (Sashiko)
- disable new state intially to have it opt in to avoid regressions
- identify 32K clocksource not by frequency but by clock name (Frank)
  including binding change
- Link to v2: https://patch.msgid.link/20261126-imx6-idlestop-v2-0-c6987e7a392f@kemnade.info

Changes in v2:
- honor disabled idle states when rejecting the new state
- remove redundant imx6_set_int_mem_clk_lpm
- more comments
- do not show new idle state on other cpus and when thermal driver is
  enabled. The latter to avoid misreadings until things are fixed
- block new idle state on dcp activity
- adapt min_delta for clocksource if 32K clock is used
- Link to v1: https://patch.msgid.link/20261123-imx6-idlestop-v1-0-e32f1f44e46f@kemnade.info

---
Andreas Kemnade (5):
      timer-imx-gpt: avoid UAF if requesting IRQ fails
      ARM: imx: enable STOP-ON mode in idle if wakeup requirements permit
      dt-bindings: timer: fsl,imxgpt: allow to use 32K clock input
      timer-imx-gpt: Allow 32K clock to be used as a clock source
      ARM: dts: imx: kobo-clarahd: Use 32K clock for the timer

 .../devicetree/bindings/timer/fsl,imxgpt.yaml      |  6 ++-
 arch/arm/boot/dts/nxp/imx/imx6sll-kobo-clarahd.dts |  6 +++
 arch/arm/mach-imx/common.h                         |  1 +
 arch/arm/mach-imx/cpuidle-imx6sx.c                 | 48 +++++++++++++++++++++-
 arch/arm/mach-imx/pm-imx6.c                        | 31 ++++++++++++++
 drivers/clocksource/timer-imx-gpt.c                | 41 ++++++++++++++----
 6 files changed, 122 insertions(+), 11 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261123-imx6-idlestop-b14454a91e67

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>


