Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481BB606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 07:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQAX2McI;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RYnNALX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=; b=GQAX2McIGvDg1miakqlUGhjtke
	cW045jcBoAR8seryFxaoSLgXHgLF0Ka7rQt/TeiCmITgYMrRlIKHN5o55NWnaHI1VLXCBOig1c4lq
	Eyq+86PPGn/X648tC+ehrtEw+MkKVJahttw05+5kcfn58I0vFBPCGSjqtHSpozertXsDn6qsw3H/M
	TQfZaI9GnmvwNNh/yW3ybt2hvXpbTejbcSVM2zHFp3s9L7O8IKDtNPjw0O75mxwphKX8YLu5Q9NJr
	gtIFwOrdxMhMW0ux3FTNrh4AyL1BD0jLRhsGLgUyyRalG59UgV4vclldoYT0rv/BeXyqL7IYtmu9k
	9mwKb7lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepDp-00000004KVW-0Yku;
	Sat, 19 Dec 2026 07:51:17 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xepDl-00000004KUr-2hlL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 07:51:15 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so903523f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666671; x=1798271471; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=RYnNALX6jZMf7yEWwUpUUG+IeVbgxudYPVNRyMrTCsjuScV17dA4G2iX/ODVX2Y6Er
         wVpk4LOklNi1uY2J3BUWNgS8gsCM3f/u+YNqZY3lkiWtOgliXRtAfWFMtYZ7wiwGH8Ve
         HffE9zQMW3ZKN99zoYNsOQpMjgXtlmfW03blY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666671; x=1798271471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=eUbnCf7r371EV+Um9iGkgBQbjqH5VJCjMopUtYxinUIP+lyCRhuuCBLdfg9H3tv97S
         qjgcsYc3sxImIBg4jOj0D1qqEaJGyS6ieTK2/OYMV5nekU3FA7Y6/DS6YDtOGE/xq4ZU
         Zn6aYhc9Si9puZVQ8+jdR/5gTLIAOR9azR0fHmvwTrQqCPz9huD+u87dlfDKrosM3LE3
         7BL6Tniev79zAACUT0DM+tZ5mcL/pX7gAF8Qt2HMa0XWGLcqOZE95IV1V//C9QZ9d3ux
         2WxBckKPfLdGmxEaJ32ZoH/9YCkk//Jmjzv5cBUD/hB1ieYy5TMjEJc3uByYBmovCsFx
         bigg==
X-Forwarded-Encrypted: i=1; AL+hErFhRQBIZWCeMoHwteNBmg+XT4OkquVdbt9Cc4YbwCIWgEdT5iwQ1q/0aUkfqyh+eaQ6Ucz1JFfzfoJBt8F3kfch@lists.infradead.org
X-Gm-Message-State: AB4q+uHZIYKN1qHNa+KkImzl+W7HqE//usbnDoSUq9piSiIjbf9Hxk6P
	A5OjSF0ylkSLGyzz17kc2va+PMj72O7xaK1vWqY2q0e6I39+Z05qLM04w6Y0/L5fvCwh64JCJgv
	OWe+Adu8=
X-Gm-Gg: AZFdTZcGUbNYtuUqFIacGD85klZ1UJhaTPDrAYVhR6N/dq3ZOB1uGyCQRFY3uHTsm9p
	TYJuGa2JDkuai7SS7lXT7MsPVFVg28dr0TlIY5yQj9qrzF2Dc2Y7JzTc7vICK3Po1ePcWCwsIC4
	S3aG/NWj3CZzt3mr5CpLirH8WHRiJmLy4fVxmwHijbKAM96yeBLQyR20E9x8WeSCouzQBGJz5Zv
	6bZjiKYuyBbljHXZ/PxBgiOPIQU+YvnxeTCvh3SrzmYcwR9SyJW7zg4tOHtv2jVwWG3XdX3tmJL
	dzgwrWxZtneY5Q3WMEc0JCeuXcu8kODG1mP1FdbJmWwQhTPHVqMW+9UDARVkDhBUJ+ahwVK7cCi
	5+gxL2UTjyTyI9D6quycr7tYT/1TyZg+NfERt0EaCjAoo5qIM+SICfWaIKeCSXUmw8x4D1nX2OG
	dlACbGL9XIkarkc2OhAxHxmNIbLc40tg78vtO4PNWFyXw4QU+4JjaAvyAZBpbyXRlrLV/QBfSgq
	nunQ8qrxfF/FiQyLLXriL95SK3uIajKilZU9916zG/hcQ9gjgxzzK+o1h5zvzQgq6+AdO1sd/ss
	iqznG7FeYUweFJYVnOkymMvryFZheSmVwyHvgtLCfZyTQNntZCPB1Hp57Jg0PB+OWn5Pf1i7WPG
	nEVaahGUyZC9mpL8uPQaHWx4/G7hY6gEuJS2xblQ+2sSTSzMiIya7Dod0nM0hpexWOh067fq063
	qpoM3IjLqBAo9k4WGegP2hdlhudjcbBto2t8inrEf/wrdVwXHK4Pr7gwgnF20yM4XCB2b/8Fk=
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr1088134f8f.46.1797666671161;
        Fri, 18 Dec 2026 23:51:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm2245301f8f.42.2026.12.18.23.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:51:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org,
	Mike Leach <mike.leach@arm.com>,
	Leo Yan <leo.yan@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Sat, 19 Dec 2026 08:50:48 +0100
Message-ID: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_235113_794963_840AADB5 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CPU0 powered down, a read of the peripheral ID registers of the
ETMs blocks until CPU0 is powered up again.

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
the AMBA bus reads them. The boot then stalls or hangs until the
watchdog resets the board.

Provide the peripheral ID in the device tree, as it was before commit
ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
nodes"), so that the registers are no longer read at boot.

The ETM driver, when enabled, still binds to the nodes.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7
and the ETM driver built in. 29 stalls in 50 boots without the patch,
0 in 200 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores from CPU1 with CPU0 in cpu-pd-wait still
blocks. The probe of the ETM driver does such reads for etm1. It did
not stall in the boots above, where it runs right after the probe of
etm0.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

Changes in v2:
- Add the Fixes tag.
- Drop the statement that the probe of the ETM driver does not stall
  and report the tests done on it.

 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
branch: imx8mp-etm-periphid

-- 
2.43.0


