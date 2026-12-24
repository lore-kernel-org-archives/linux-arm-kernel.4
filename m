Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6266606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 16:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CjWVd1O/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGPw7ACv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Dh/cKl572Fz+gkaA6DQ1+RD6JW0/0hWidI5+g/AAhg=; b=CjWVd1O/HY3lhNO8HdwcRDlw1b
	fYViCfxwHwA0Y4NPekLBITCi5saeQN6xpjgcg8WqO5/7JyADfXyRQqH0/6N22xxEey4s5xHXbd0rW
	GLTU+xKcC50gvgSEm28VigLkpiM8vC4ZHMIzYp5++2rVrs5pgl8nnxTclTj+db2T+p5lnNCti8SkQ
	CtmLnwN96/KI7QOH++cRwv+5ZLnHN5XLccEOtrIHfCav4dmDQJvhztWfhBiv9VMusH1elTediC7DR
	Bd3vcwo+vngFE3swawH11VzZE02hhMHh0MJBgdhIg36+QVX5Q7ohlIoq8qkVHaXlwLg2ajLg52xLW
	RJA6mmQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXH-0000000FS1e-35k9;
	Thu, 24 Dec 2026 16:19:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglXF-0000000FS08-3ihx;
	Thu, 24 Dec 2026 16:19:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A3CF60F09;
	Thu, 24 Dec 2026 16:19:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798129160;
	b=iK1zNVohLtPgaMJe91iLabOgbB0p0VBXfPmvNpmuTpEwlvZyP/JuIIu1da+6Jeu2cuWC
	 RwE9y54UMktkNABLMNM6q2g3uc0kWS07aVqmSg6OqKvqgy4J8me5SxIeFjvzmxMWDnqpO
	 BqgdQ0R8djhMt8sFJKGBmA+/phAjmnM+o8St7BXeweG5o5jyjBzO/iUQWzs01sdZunWEf
	 5PD7ivnVOt5+81DwoR2QnR36ysgpAGMl2XKcxvaEW+MPBYQw80Wl21tFe1XZA0T2Omoj2
	 BypOBOJNQ5YUrluCxICxFo5XqBm57Rv8I3zlW8PisrhgSGiak395y2i1n79l5vGGKVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798129160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+Dh/cKl572Fz+gkaA6DQ1+RD6JW0/0hWidI5+g/AAhg=;
	b=bcMC8VG6N0qyM5otz6KP+XkK0auxXMMfVRFhj9m7NJGScRwqtshLAIC1BaFyX4VbpIcm
	 DHrwdq5tTa84Ki7N50i0MSa4fjobJjDabYcRCfTV8HUr5629/x6yH1IMLUVNMZ08KsuPb
	 7xeogEYZYKY05GV7blPsiIf1WbA3GJ9AVCOi4qqgLWraEHJ6OG3gWg+F4W4vRyqWvOA9M
	 DQEi4G/dqSwmfThDbfsiZnNa295hQ12cZbsPwJIbzm3LOgRTaIS5Z5jc1q2baBXU++9Kx
	 DPZKjiXgwu5mzsvnycep8mqjMT8Uj8iTbaRBCOiO2hU33HWDHKtRX/sAxUQ1bEx0KzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FD161F000E8;
	Thu, 24 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129160;
	bh=+Dh/cKl572Fz+gkaA6DQ1+RD6JW0/0hWidI5+g/AAhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XGPw7ACvb9sYbX6UxwYnitPymPwtCrtucMSFMCKGL2jQR3+ZG073j+p23HMslfCGA
	 ks5qKT0XayR/wbcqHrxkFifAUl1BULcjxhCftj8WTodHErpK1KqLVGs6qTn1su8Rp/
	 htOyhxyrWp1SJRPY3u9YiQs+AA47Om534hgtZG39TNMmCcJcy6sE9JRP9d/ACGBxT4
	 CTWYTGlyDN7dUyW1IvyeTkA8CcuukwEomUvgjUnuZc2O+heH9XlgxrxSt08ddkjxH8
	 eDc2WTTwsfmKBmlw/88JRodQwrMXi0AJrj2Yh6v3kh7oWVNyiFn0KoK5Ky/nj4YEas
	 DwboapLoFzsAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C1E8E57601;
	Thu, 24 Dec 2026 16:19:19 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Fri, 25 Dec 2026 00:19:19 +0800
Subject: [PATCH v2 3/3] arm64: dts: rockchip: Add PMU0 GRF and reboot-mode
 for RK3588
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-b4-rk3588-reboot-mode-v2-3-0135b767204d@vip.qq.com>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
In-Reply-To: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798129158; l=1777;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=w4cwnf3e3Awnr8Y8YZuZ5WOKa+f1WAEG1A9u36N/mMo=;
 b=7Na/aiFy+3SB6T6B7vidg+Dg1RxN/9aTTVDv3AXl7HnYzF89RjflcVNotSObtiWwAJ7fxWbHq
 NNB0JfEj+w1BTqMYzmwveulpcWpMhLiAOUSop5ypMwgd7eGUPgXgCrN
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with
 auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: Pnut@vip.qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

Add the RK3588 PMU0 GRF syscon (0xfd588000, size 0x2000) and its
syscon-reboot-mode child at offset 0x80 (PMU0_GRF_OS_REG0) in
rk3588-base.dtsi.

The 0xfd588080 scratch register is fixed in RK3588/RK3588S silicon and
shared across RK3588 boards in upstream U-Boot
(CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080).  Placing reboot-mode in the
SoC base dtsi follows existing Rockchip SoCs such as px30 and rk3308.

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd379..4d4b926a1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -11,6 +11,7 @@
 #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/ata/ahci.h>
+#include <dt-bindings/soc/rockchip,boot-mode.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -574,6 +575,22 @@ mmu600_php: iommu@fcb00000 {
 		status = "disabled";
 	};
 
+	pmu0_grf: syscon@fd588000 {
+		compatible = "rockchip,rk3588-pmu0-grf", "syscon", "simple-mfd";
+		reg = <0x0 0xfd588000 0x0 0x2000>;
+
+		reboot_mode: reboot-mode {
+			compatible = "syscon-reboot-mode";
+			offset = <0x80>;
+			mode-bootloader = <BOOT_BL_DOWNLOAD>;
+			mode-fastboot = <BOOT_FASTBOOT>;
+			mode-loader = <BOOT_BL_DOWNLOAD>;
+			mode-normal = <BOOT_NORMAL>;
+			mode-recovery = <BOOT_RECOVERY>;
+			mode-ums = <BOOT_UMS>;
+		};
+	};
+
 	pmu1grf: syscon@fd58a000 {
 		compatible = "rockchip,rk3588-pmugrf", "syscon", "simple-mfd";
 		reg = <0x0 0xfd58a000 0x0 0x10000>;

-- 
Git-157)



