Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F18606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YDQo4mKo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdlJaZhg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kzXVAyWbPKOQ0Nvu6ytm9UohTm6nO9mSl5COSJVLAXs=; b=YDQo4mKoAHT4m5
	fnBNBSIS49KlHn7Ap14j0lWvNE6FVMsNiveLm0w7qPHA86cLShljdEMel99jsLaNTPH+uvyMJABJ9
	UwgfvrYYjoNMnuiJ9enDk0cJBvxfMizJpAZ0VK0pdKNrCTz1pRXqzsU1i3COKtmrk1Ub7KJTlvIQX
	ZJZDsdgCD5GBVE/2knzjyRpxOJSVM+9fqkcEvqQ4Gc5S/UuLbGPQ//3cBfMyNCjnZpihoaIiqKEnk
	ybwJjlSYAaGy5Czcv0sEwa58vbTOJ/Ufne9a6/yH6XZMe4G5TrDQFDVbiKvM8rofMR4+6TsgexOmp
	40hr85UgRqoD8yl/UYDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUIH-00000000aRI-0gsK;
	Fri, 04 Dec 2026 14:29:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUHN-00000000a23-2NXr
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:28:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 474DE41474
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 14:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD131F00936;
	Fri,  4 Dec 2026 14:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394533;
	bh=kzXVAyWbPKOQ0Nvu6ytm9UohTm6nO9mSl5COSJVLAXs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jdlJaZhg1RSnirqI0rfOUPkqgknN78Nvi0MCoEgqVXCnkmeUXp5MF0Frw/1B+QVqG
	 VUZ3L2krC9ferK/nazuBulLEiRrA8ioPl+jDCwZgShOaOqzgwA1/p7Mvo1ILzZv5kP
	 R4pw/tBbhu1ls4cLnA8dwV2eNfime2fiR0+XUBeqDx/3lReGnCerJ5l8QTYOUzDuaX
	 n6ENy4oEbPZvdoKV5NjcP0uzgm6l4DvgyhigPGlkEXVirnl6iRU+L38HPtdl+AGl0E
	 V+VbHGZqwT0kn+gZMdw4F80KHDwpN/3gokYjEH5XDV/2Zu5ZFUCvRbty5vtgIXBIsB
	 AWhAEoCaNpzCA==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 04 Dec 2026 15:28:46 +0100
Subject: [PATCH v2 02/20] ARM: dts: ux500: Put CPU cooling properties in a
 map node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ux500-dts-after-powerdomains-v2-2-989e676de581@kernel.org>
References: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
In-Reply-To: <20261204-ux500-dts-after-powerdomains-v2-0-989e676de581@kernel.org>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The thermal-zones schema requires cooling-maps to contain map nodes.
Place the CPU cooling association inside map0 so the thermal core can
parse the association. Found with CHECK_DTBS=1.

Fixes: b786a05f6ce4 ("ARM: dts: ux500: Update thermal zone")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 967444e4a618..2682e250b23c 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -98,9 +98,11 @@ cpu-crit {
 			};
 
 			cooling-maps {
-				trip = <&cpu_alert>;
-				cooling-device = <&CPU0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-				contribution = <100>;
+				map0 {
+					trip = <&cpu_alert>;
+					cooling-device = <&CPU0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+					contribution = <100>;
+				};
 			};
 		};
 	};

-- 
2.56.1


