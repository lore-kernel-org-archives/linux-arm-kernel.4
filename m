Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BF2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwFEHVro;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=JCB1DneJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=; b=SwFEHVro34LN2jpzbhH6P2A+W8
	cYuxOLqD8N3CCzbMIXFnULTA+T3r1dt1m72Cc8Yu5qmc2VemmzHAEsJ6g3CdKX7JkD4Xf+nqNshlm
	JyeI7+1OZ0Zj+qqwutwXFOuD6odhQIRY8Pm50X9HKmCRVYqs6Zdtb7+tVZ0kFEfSNfi1DU18hkCfU
	qX8HiqizAkUE5Sj4SbJW5i5zHETJfnBM+9F2mTbXeTuqywXvJE1AkQdPQJU89uq7tjyY5HuDmZKNS
	87ljhdpUTnolqsrvrdeA0ZTYMQIgryxWNryRMtIJ3PnaUCFSW9zduLlahfPxHTkUOgi/hnBjJEe1v
	8HdIar/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xee3y-00000003a8z-270O;
	Fri, 18 Dec 2026 19:56:22 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xee3v-00000003a88-3bJM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:56:21 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ee4098b973so284668f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623777; x=1798228577; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=JCB1DneJfrw8Vs3sYYsvvJx+SMsIaFpwIYU063fVSlxbBfseH/Q1yEvgTjngI0hMX3
         tMptihAIGogsq5hwb8CI+kIa2YR1vqMutaZUsrdnUYCUxqDa2vA+Qxsq+PB7GEocY6iF
         909B0IKPJTLCmMyRN0X8huFZXLIuK1PSVj9aM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623777; x=1798228577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=OIVAgmi4JALniNFl7dimn6lU7Jqo+3aTmcDT+AMz2WTPZ+OQPrBlhHy0b+prfBWqG2
         3YltgdYjSweFP2KsXVEDJiEhstDexPfUChrcZ66u009YhNT64PnZfhU7VWfqN1x8PyxV
         KUEtRQN4eccW5qUqW7woI6Vg5R+++A51wiuo88JpbdVNeuwzUJTfEoyW1wPamIwSrU0Q
         cI3kNZ93WasU2XCZGio4a3sI8Wtp+hQtY8m5HqlGBWm0rTd4XaBkkoGAGWuAfRKcQyQ0
         R6ecURWP79BFt2uVG/Yhs2BElnYzBQZOhIsgEvTEP6WZHeWXu7Dhb54/l+qypiY9gIR8
         fqcA==
X-Forwarded-Encrypted: i=1; AL+hErHrxtMHBVFkWb0dYNc8fBIkSGy+kQGMLOJHiperkrgjvj3IgU72FHifyrGXd/nbTgfyv+JRVQ8il0Z9ufuiBwFy@lists.infradead.org
X-Gm-Message-State: AB4q+uE5RvqUDAFOFx/4fD6BF67TYmd4GrZykT//rTd6rG8uNDc709Uv
	7MgR6AMhg8S2V6R+lKcFCygdGmtz1+AQT6jfqn+tUHoRqEQXB/6csc+MWbMF99uTklM=
X-Gm-Gg: AZFdTZc01PCS316QJ+iJOgLor1K9fP0Cjviinn+f5u5GrfnI5EhVAxQLy3BbpTXFNeX
	M1DG31ys81eGAoR4mTlxEH8+a2BwfAsF7TBlwnwwQ1TUe+9UPuQO26f2vWLr05aoTK0vURVZvoy
	/YHpXp9D3+t7jckfw7ZnB+OjxbhUDQ02Wdz/Fh/S4rTMVaPGqn3xK0Xl7IpcGF0qX6sZcCT+ys0
	1FFwnSehqvqOxgNLCVjpWg7n5x+FEnVAdH3tpOaaiYGNbKBlXPlNqyBXrieHQgjdxTWLg/N1nHC
	uepvzfvLDeHnRcou1gnP/g1oGOkVWcgcBJn3I/rcV1gTN87vkUInnWIRo1U5HQ+wML/EU2lyKpW
	PCAKd2t9HeLTJSdPzUFKebeNMdrkVLEOssAsvQ948RYiwqriGQawk6w7vfxWHvY6+n4zaf4Iphi
	956Q42qWaL0XN/g95mpRK/MGKa3NWNLC7opxOjiyDGtwINB+xDHHAkwQjDFr98M3VSOxlEyWah4
	KA/16yBdWcwap4QYobL59uk8iBEdQ/gv7BgQQtvK0a3IEQ0xzcs1R5TxLlCR4B5LJg2dtme8qf5
	F2yqhvv6xJQKEHVB/T5AHpp5jE1M0wj7Hw6VTEnbYeWF4jR4SW1eDJm8w6ppt8o6/BU6ejn7460
	I+ta2zw/bLis5aVD5+gy5qJ2/K/42fzt6b1Zm38VQqx6uVEV3Ugbbxs21Zn6QFgyfd6qGwpeunW
	U4lDWKfa1/uiwQo2TcOqG9YwfARI1gzfB6+sBPeWBq/xZNzPJoMP7dWlQTKoSyRIFjTQ==
X-Received: by 2002:a5d:5f46:0:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4ec1c92bb09mr12901141f8f.19.1797623777413;
        Fri, 18 Dec 2026 11:56:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-30-28-88.retail.telecomitalia.it. [79.30.28.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm20552433f8f.0.2026.12.18.11.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	coresight@lists.linaro.org,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-pm@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	regressions@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Fri, 18 Dec 2026 20:56:08 +0100
Message-ID: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_115619_937614_93B5C682 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

With this change the ETM driver, when enabled, still binds to the
nodes and its probe does not stall.

Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7.
11 stalls in 20 boots without the patch, 0 in 20 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores with CPU0 in cpu-pd-wait still blocks.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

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


