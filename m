Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D139606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NXTlYEJG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V10c08Ul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YbFQ2ltBJAl6OYRm+p6Uk5Wc+gwEecMOx+Vas9lFANE=; b=NXTlYEJGpbFKJJfO8q2fVM/pAM
	2JkDX6+bMPeiOY6cBU5lVg3jR0KQUanxWYwyH8P9LkL8NU36CqHOKzfyGUMi4W+r+Jcoa939f+EKX
	K+KXyESAnJ5MV/j7jmplAeKTDTAamgi8nHoS2M3pHQV+VRHhIprthk8/goViDhwRG/lswe4GhLdYt
	jgF/Ch8GpKC8EejqIgEily/sOkjBSxyi/hrSzUZ0tfH0ZYDR2bSxWDZbIYgPpSRu8FDkuBg+4maKE
	Tat8qJscU3tYL73YvGA4V7utF2oGheSnF1swDPPAby0jo0Kpg1l4ShRgu5DBXDWqyQWE/HloUoPdx
	UhaaB+jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsej-00000001Bim-01U8;
	Sun, 27 Dec 2026 18:07:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhseh-00000001BiH-0Pdv;
	Sun, 27 Dec 2026 18:07:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 416E260DB4;
	Sun, 27 Dec 2026 18:07:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798394857;
	b=u8/iGq0lE7DOzIqk6O1TPVXerOmfvtQ3KMpNh14OiZ/+W+IgQeEncMil7S5pgYIvySAo
	 IA9E9P8z5FEjWyFDUG5LE8djoem94KreHUy5HJ1k6bY9pY75l4SjFAvO0Y9fAIkcvebfO
	 2d1xNQxgn26IqmkFQv4ViTyhG0LkdKmFQ807CwM6COG68GBn6elbjv+iZjRlay3NQB/Nu
	 uk63w5wS5yVVNq8GjryazMQWzwC+VgjXY4nBaI51c3VOsg8kvg7tMRqvCWZBmdY0uhmPV
	 95Ey9ElTycZCSufazXb2z1hNhn7k5TiYRsGsekXKgoYK6pjWPgSI/aOP/mkHI1glpnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798394857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YbFQ2ltBJAl6OYRm+p6Uk5Wc+gwEecMOx+Vas9lFANE=;
	b=YT2ME+MqWLZ1j4lqCJ7o1c9NremjikZLwUpR4ctrlllVloQK8iGX/uKlrU5hKe1YWGw6
	 e6XzH+ZCSwFNmp4ZlFbTeRVgrYQ/qrcrTWWZmC7h3DHf+Fgrm9MK/mPeoG20G3nazt4s+
	 AVI8NjkMZJlJEgGPMKhd4PMQ7LSH4mni3dfnUxnlHEt/2e4/GPBEaxGLJX9lRJ7BPpSob
	 TJXlwq2EUYxFGs9R6FxtUY/OHQqsvSdtl2xPGEPw0okFCYtTvLmx7QP0YmZSJTikmLCBk
	 UlE6+rVN8OusrT58vHWSOC81eJBywJz4EA1zmuonwdvOy779GsKHLQSYltHFzODVEsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6EF641F000DA;
	Sun, 27 Dec 2026 18:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798394856;
	bh=YbFQ2ltBJAl6OYRm+p6Uk5Wc+gwEecMOx+Vas9lFANE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V10c08UlEwN9XM6hvzaL+oemI1UNfsmiM7WTrji1CzaW1RbSHFNGm7vXGXx+9NnoL
	 N8sk7d3hnc9y6hNhkjwttRu9wHR+8WgBsZMMpyPy0X/WO4YSTJLtp2bXvCY9cJcwvF
	 37x0QlNm7uhHyDB/1reQu9nZS/KFNvFTQf4YZAiFjVbbYz+N5fCe31PR9xsXa0PXdm
	 PJhc12/GC1wUvOtWBQdomyCyCNgpzmPH15ONAbFxulr46dZHDQNAlMzPhCNr++Y9vF
	 Vc2gKH6vY7oTJmqPt8jG2Ya7jXO0q9VVt5dB51liHwRxlilyOxwYM2NcsEzQfv3+Bx
	 i3AZTLr+2wapg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C29DF5817B;
	Sun, 27 Dec 2026 18:07:35 +0000 (UTC)
From: YuChia-Kan via B4 Relay <devnull+raspberrykan.stu.hqu.edu.cn@kernel.org>
Date: Mon, 28 Dec 2026 02:07:32 +0800
Subject: [PATCH] arm64: dts: amlogic: fix Wi-Fi host-wake interrupt on
 Xiaomi Mi Box 4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-mibox4-fix-wifi-irq-v1-1-e88f31d6596e@stu.hqu.edu.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMWQqDMBSF4a3IffZCkjrhVqQPDjf1CE5Jq4K49
 6b28eNw/pO8OIinMjrJyQaPeQrQcURtX08vYXTBZJTJtDEFj2jmI2GLg3dYMNzKqerywtZKq+R
 B4bk4CftdrZ5/+08zSPv+pei6vqY5X5V3AAAA
X-Change-ID: 20261228-mibox4-fix-wifi-irq-50d78fa01043
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=raspberrykan@stu.hqu.edu.cn; h=from:subject:message-id;
 bh=5dWnjaRz6blGYJGreZZd9HYQ0RxR+HRQSYG+3CxevAk=;
 b=owEBbQKS/ZANAwAKAZoNcluxItUHAcsmYgBrMVPoxkJH98oq6De1EsTBoBoRBt/q9Tw9sLooy
 h1nfSJruvyJAjMEAAEKAB0WIQTDd02egjFwFlgfDD2aDXJbsSLVBwUCazFT6AAKCRCaDXJbsSLV
 B6QED/9L9TYdFvcS2JvIPxRTMNuv7bwUchPxmUoaR0gUoKqmHIVT7apLMprwgzvSx2tRB0d8SmO
 aiG0B2xQv7+LLyw2wcPEAbf3jR3ZCYz3qkvKMDM6mQmYTX/jR2+mfZI1few8JSvoKwaKPhH1g/h
 77gj39Yym03a5MlqgIpyxl2vBUyF/J2nDNk0Ueltu+ZQlOp0ZuJT6bv4bsARO58vkftKO9DEYPw
 uzLHOKEt1KZ5S4qceOVLODOq8Fd0xRYNAVoFr9f+GP+yqmxX6dxAlILA/bKz3uIRgu0FnPiPshO
 9/7A31APKnsZLd/8Zx+a+h9WkohNGA/bYW4WPbBSQ6zyKYzQ3rMAP3w0N6igQjDIyXupYA3JgIV
 K5FrR7YRZi6Q6Zh9gis/sbGPCLICgPl4iRArdOAfAlTL7hFzbrJc4Gf2NXIOqEMwt825EECWsRn
 tqwuBicBFZyQ1exgkM8pxK85ifV4XQ8HbVCryspvP6hVMSlSctmks3Le6STEfhTYPp/ToUK/QtR
 rgVPTWKwJ6sDIrux2aQehcxvoyOi27yiOC7FlX/l3UY03vScbrDYtt2vzEzniwlNUw90X/Ff+rc
 RZKWF4wwHIK7zvBz1wzhvQt165C8eluuTjhuA8XdL4mR6xVEH17Y4d/mI8XXSNPM+D/p4SvUJbs
 hGHi0I0+mZ7KSRA==
X-Developer-Key: i=raspberrykan@stu.hqu.edu.cn; a=openpgp;
 fpr=C3774D9E82317016581F0C3D9A0D725BB122D507
X-Endpoint-Received: by B4 Relay for raspberrykan@stu.hqu.edu.cn/default
 with auth_id=2020
X-Original-From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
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
Reply-To: raspberrykan@stu.hqu.edu.cn
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>

The stock device tree uses GPIO offset 0x56 (86) for the Wi-Fi
host-wake signal, corresponding to GPIOX_7.

However, the Meson GPIO interrupt controller uses a different
numbering scheme. According to Table III.22.9 (GPIO Interrupt
Sources) of the Amlogic S905X datasheet, GPIOX_0 through GPIOX_18
map to interrupt inputs 89 through 107.

Using GPIOX_7 directly as the interrupt specifier selects
GPIODV_27 instead of GPIOX_7.

Use interrupt input 96 to select GPIOX_7.

Fixes: 36f28822232a ("arm64: dts: amlogic: add Xiaomi Mi Box 4 support")
Link: https://dl.khadas.com/products/vim1/datasheet/s905x-datasheet-v0.3.pdf#page=94
Signed-off-by: YuChia-Kan <raspberrykan@stu.hqu.edu.cn>
---
 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
index 3b293dc31..9a07e1b52 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
@@ -286,7 +286,8 @@ rtl8723ds: wifi@1 {
 		nvmem-cells = <&wifi_mac>;
 		nvmem-cell-names = "mac-address";
 		interrupt-parent = <&gpio_intc>;
-		interrupts = <GPIOX_7 IRQ_TYPE_LEVEL_HIGH>;
+		/* WLAN_HOST_WAKE on GPIOX_7 */
+		interrupts = <96 IRQ_TYPE_LEVEL_HIGH>;
 		interrupt-names = "host-wake";
 	};
 };

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-mibox4-fix-wifi-irq-50d78fa01043

Best regards,
--  
YuChia-Kan <raspberrykan@stu.hqu.edu.cn>



