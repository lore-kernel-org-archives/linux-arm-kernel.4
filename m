Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C92C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 05:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rXRSU30O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y8RKVcptxdSQhv2k+Hv0hqT+hKeuxx/NcvSGgmaoljw=; b=rXRSU30Oq0rIkr8TaKuAcYRpBR
	HQ+vHkrxSU3sk8wqHEDLKOi9nJyY49VtYFj01zgboJ8f/iqfErLNBXncWogvzD4aQ5LS3xRjPTijL
	Fh3spit4p8dGRuq9CqDvUP24Vg70SJkZ2OeBW6HLmOQYOPdGa/NNmIRApE2Shy6fDgl8qySj9EvLD
	FzSC7w4ztE3ODyZ8KhBKhXvP6TG7HOtDMe2wFKyOo3FZ+1InCKEghcswWGlzIYHoPoEmOcx/amT04
	hBhJRNeOkL1jOD1Omwdy7o5MgSskqj5eXavMriZcLQhwjeI7UsQy+rYAbxER1g0yFs9DxecFaq+8V
	lmtEc4KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAZF-0000000AuOX-2sza;
	Wed, 09 Dec 2026 05:50:19 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbAZC-0000000AuO1-0QxM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 05:50:16 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 13:50:07 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 13:50:07 +0800
From: Cooper Huang <cooper_huang@aspeedtech.com>
Date: Wed, 9 Dec 2026 13:50:07 +0800
Subject: [PATCH v2] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAA7sGGsC/4WNQQ6CMBQFr0L+2m/aIkVceQ/DopSHNCqQtmk0h
 LtbuYDLmeTNWynAOwS6FCt5JBfcPGVQh4LsaKY72PWZSQmlpVANmxBVLQQjdfyAn/DkxfjIuux
 K2zRnGA3K68VjcO+9fGszjy7E2X/2oyR/9n8zSZYMPVSqPilb1dXVhAXoI+x4tPOL2m3bvtQOe
 fjDAAAA
X-Change-ID: 20261029-ast2700-evb-kernel-part-63b3c998ea6e
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: Tan Siewert <tan.siewert@9elements.com>, Vince Chang
	<vince_chang@aspeedtech.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-kernel@vger.kernel.org>, Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
	Cooper Huang <cooper_huang@aspeedtech.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_215014_176382_01FDA0D9 
X-CRM114-Status: GOOD (  15.66  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>

The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the
kernel FIT image, which is no longer enough. With the LZMA-compressed
kernel and ast2700-evb.dtb built from mainline at
v7.4-rc1-132-g05441d697f7f using aspeed_g7_defconfig from ASPEED's
SDK [1], and the phosphor initramfs from ASPEED's OpenBMC SDK, the
FIT ranges from 10.8 KiB under 9 MiB to 69.1 KiB over it across
GCC 13.2, 14.2, 15.3 and 16.2.

The compressed kernel is about 84% of the FIT and the initramfs about
15%. The FIT grew by 65-72 KiB from v7.2 to v7.3 and by another
85-98 KiB up to the build above. Removing glibc libraries that the
initramfs binaries do not directly link against could save about
160 KiB, although this has not been validated. Even with that saving,
only about 90 KiB would remain free in the worst case. The mainline
builds also lack some drivers enabled by the SDK configuration, so
further upstream driver support may increase the kernel size.

Grow the kernel partition to 12 MiB, which leaves about 2.9 MiB of
headroom in the worst case above. Take the 3 MiB from rofs, which now
starts at 0x1020000 and shrinks from 82.875 MiB to 79.875 MiB; the
EVB rofs image from ASPEED's SDK is about 38.4 MiB. The end of rofs
remains at 0x6000000, leaving the u-boot, u-boot-env and rwfs
partitions unchanged and preserving the location of persistent
data in rwfs.

The 9 MiB layout matched ASPEED's SDK when it was added in
commit e77bb5dc5759 ("arm64: dts: aspeed: Add initial AST27xx SoC
device tree"). The SDK moved to this 12 MiB layout in August 2026
[2][3], so the device tree again matches the images ASPEED provides
for the EVB.

Link: https://github.com/AspeedTech-BMC/linux/blob/76457d3afe2bd4022ca82dd9eb8fc48b84f0e9ab/arch/arm64/configs/aspeed_g7_defconfig [1]
Link: https://github.com/AspeedTech-BMC/openbmc/commit/f6671e0eb6a2c542bf3162df7c69906df7b301b7 [2]
Link: https://github.com/AspeedTech-BMC/openbmc/blob/438e761ed38644b77ba704c984cb607649bf2724/meta-aspeed-sdk/meta-ast2700-sdk/conf/machine/ast2700-default.conf [3]
Signed-off-by: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
Signed-off-by: Cooper Huang <cooper_huang@aspeedtech.com>
---
Sizes were measured with aspeed_g7_defconfig plus olddefconfig,
"make Image.lzma aspeed/ast2700-evb.dtb", and mkimage with the same
initramfs for every build. Full results:
https://lore.kernel.org/r/20261116051541.3503805-1-cooper_huang@aspeedtech.com
---
Changes in v2:
- Explain why 12 MiB and why the space comes from rofs.
- Add measured FIT sizes, the kernel/initramfs split and growth to the
  commit message.
- Describe the SDK layout history correctly.
- Rebase onto the current aspeed/arm64/dt branch.
- Link to v1: https://lore.kernel.org/r/20261029-ast2700-evb-kernel-part-v1-1-e6f52742c575@aspeedtech.com
---
 arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi b/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
index b54915f06efd..f54d53077538 100644
--- a/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
+++ b/arch/arm64/boot/dts/aspeed/aspeed-evb-flash-layout-128.dtsi
@@ -16,12 +16,12 @@ u-boot-env@400000 {
 	};
 
 	kernel@420000 {
-		reg = <0x420000 0x900000>; // 9MB
+		reg = <0x420000 0xc00000>; // 12MB
 		label = "kernel";
 	};
 
-	rofs@d20000 {
-		reg = <0xd20000 0x52E0000>; // 82.875MB
+	rofs@1020000 {
+		reg = <0x1020000 0x4fe0000>; // 79.875MB
 		label = "rofs";
 	};
 

---
base-commit: c127302e0cd4e2c063146ecb827472a0f16b8732
change-id: 20261029-ast2700-evb-kernel-part-63b3c998ea6e

Best regards,
-- 
Cooper Huang <cooper_huang@aspeedtech.com>


