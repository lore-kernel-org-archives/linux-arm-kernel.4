Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A78C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 09:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lbepNKYN;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZPEUIC7Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=t70d/sMMpTy+PU+1wuwu9Ojjk6yRCQECQP7+2cbTg0Y=; b=lbepNKYNc7D9dyxKzuZ2MvOlbg
	1Ay2mevdXYBUlrj+8Kro9XF7yu7Ma38a7lDnNLkYgELQY/CwKpZqBE7dLRBAjOKfB8zNAYDFHrtAb
	YkgqBT1Agw+uqHL7YfMUJCgymAtGhqVjpMCwgAu15at+4c1PiP2wlMxVlxf/HDdWfj3giKp3FY0op
	iqBX2/Ua2aUZaES8ARd3/0q/EJTYy/wtpxY8SeEFNPEaSh+C6b4hLH1btXuxkVVJJEsRACKXMG10v
	0SSX2+ClnSV5qm3y0JNCpIZPmu66vrXaU7QI7nzQNDgABtWT1fuJoXuYLPJIAsyQmv68GVjOgKYTm
	NB79ZnYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXazj-00000001j6o-10x4;
	Sun, 29 Nov 2026 09:14:51 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXaze-00000001j6L-1zQ3;
	Sun, 29 Nov 2026 09:14:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795943682; bh=t70d/sMMpTy+PU+1wuwu9Ojjk6yRCQECQP7+2cbTg0Y=;
	h=From:To:Cc:Subject:Date;
	b=ZPEUIC7ZDFCBEVf+4IKfS1aaXStSPZezA15P2ebWwrnYh9Q0TrS9+qWR57g+Jl3p8
	 UpNYb81ahbQAB6pyIr5XYm2Vuz4l6gpgowyWNQxnB3EEQLPsFqwx0kTZYOLP8RJK5q
	 rPLCy7Gs95HlrMDIUvOx5qt87QBkHkONL5fEjpcM=
Received: from localhost.localdomain ([39.144.200.205])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 3A698087; Sun, 29 Nov 2026 17:14:38 +0800
X-QQ-mid: xmsmtpt1795943678tfcbufs2j
Message-ID: <tencent_8CBF26AEE0A30976D669C6FF243C03645907@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgXIv+l/4jrtZr4LmRAxrdfSZVlqJgQNcudRzJTEY0IGvNevUnpT
	 TUugiUZN+xZ2p0VaTVPkC0MHbXNJrXbGj1VmuQIolPqqE6a3uE+btwY98sF5wPgR7Mc4YnA1rp/j
	 TKCs6nQHaWRSW8Xp1Mysq9n2QRU6hSgQCANgxa9Lcjw7OM/OBL7tMfFXJqpDcCjxJNtB9V2F/YA+
	 YDX9BiqKNnOVViJ0X1aoyUm4XuHwwnGa2GdRRCIPApj5tzMRNZ7OIHbHmcmmwelU4VbKAizq7hMn
	 v44OaumF40kBqqDDJ6AOcJX4popBPBZDzrTavFi4brzQ4n+HDAUyAOnf9aa1Q7AN1sMKTAzNxH4t
	 uXNDjHGW845Plj9BxfTsxUX4mmrq1oOiOyC1h+bmntblCmEdGMnsXP8A5Bd6S7ZY0dwNxKVvQJTj
	 f35mHZHdui1DcKXDlLaoQET4MnrXdbVQDMGTiHE+YFnbuugEl5R/NIboli3YzGRjTNWuqr1TVV0+
	 rUT/3pZdDQ98IR7SKmBjw+ocBYVdx0MqADSsIGP5hbXhTgojD8VPniO45CMXmGfKg5n/RjjR5uEu
	 eevvXfAEVB0AGGdJBHqdUBp/1YVWSu/Prgw/0Wm/x+kPoCveyvCfllNhK4kQ6t8WX6+OKZtgO8Tx
	 r1s4MBSvSduRBjy+02SHYwG56zglWrCI+znL5DEu44xkjbADhavN7YhaPfGN6H67je9gdCzCcYzR
	 UlXQaiUhzyZY5P1TKd0leahAi5f1gnMIdUnQmFY/5GM2tTLPt7c2valAOqgJl3b5JjGJ0c05/lsn
	 xOx5Yq/D7OmCqFltCKSFWByfFlQcbKz696K4ewjLEXnpK7cYOYJ+CTBCTeVy+YoVgeykqg13CTsu
	 KbkSclQ39VEFKpBs43Xf0NoxObmlzY0xCpFJs8wYZ3JcgedHgSDz1tDy6ZO/NloBBgQftv8cT+ZZ
	 CVCYZozXs4vgSCLBTP3zjurcvZDP6XJ4O0jlk3VgSfZPzjcpRhlTAEpb+GlTIZ5eedfIHq9+2Cnh
	 FSLLyvT0d+dZswpqNZ8eMo9084QS7jqFbQsbZIAA==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Abduwaris Nurmemet <daabu@qq.com>
To: linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Subject: [PATCH v2] arm64: dts: rockchip: fix SDIO Wi-Fi on the Sakura Pi RK3308B
Date: Sun, 29 Nov 2026 17:14:38 +0800
X-OQ-MSGID: <20261129091438.4421-1-daabu@qq.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_011446_856942_C79C5768 
X-CRM114-Status: GOOD (  11.06  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AP6255 (BCM43455) SDIO Wi-Fi module is wired to VCCIO4, which this
board supplies with 1.8 V.  VCCIO3 (eMMC and SPI flash I/O) is also
1.8 V, while VCCIO0, VCCIO1, VCCIO2 and VCCIO5 run at 3.3 V.

Describe those rails on the io-domains node so that the rockchip-iodomain
driver programs GRF_SOC_CON0 for the voltages the board actually uses,
and add the matching vqmmc-supply to the SDIO controller.  Without this
the SoC configures its SDIO pads for a 3.3 V I/O domain although the
module runs at 1.8 V; the resulting drive and slew mismatch makes the bus
unreliable, and the card either fails to enumerate (mmc2: error -84) or
only links up at a very low clock rate.

The BCM43455 SDIO interface is limited to 50 MHz, so cap the bus at that
rate instead of the 150 MHz default inherited from the SoC dtsi.

Fixes: 79f2a1702441 ("arm64: dts: rockchip: add DTs for Sakura Pi RK3308B")
Signed-off-by: Abduwaris Nurmemet <daabu@qq.com>
---
Changes in v2:
- Drop the custom io-1v8-domains property, DT binding and pinctrl driver
  from v1.  Describe the I/O rails on the standard io-domains node and add
  vqmmc-supply to the SDIO controller instead.
- Cap the SDIO bus at 50 MHz, the maximum supported by the BCM43455.
- Tested on a Sakura Pi RK3308B: rockchip-iodomain probes, mmc2
  enumerates at 50 MHz and Wi-Fi associates, with no dmesg errors.

 .../boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts    | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
index 3473db0..9344f9b 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3308-sakurapi-rk3308b.dts
@@ -183,16 +183,28 @@
 	status = "okay";
 };
 
+&io_domains {
+	vccio0-supply = <&vcc_io>;
+	vccio1-supply = <&vcc_io>;
+	vccio2-supply = <&vcc_io>;
+	vccio3-supply = <&vcc_1v8>;
+	vccio4-supply = <&vcc_1v8>;
+	vccio5-supply = <&vcc_io>;
+	status = "okay";
+};
+
 &sdio {
 	#address-cells = <1>;
 	#size-cells = <0>;
 	cap-sd-highspeed;
 	cap-sdio-irq;
 	keep-power-in-suspend;
+	max-frequency = <50000000>;
 	mmc-pwrseq = <&sdio_pwrseq>;
 	non-removable;
 	no-mmc;
 	no-sd;
+	vqmmc-supply = <&vcc_1v8>;
 	status = "okay";
 
 	brcmf: wifi@1 {
-- 
2.47.3


