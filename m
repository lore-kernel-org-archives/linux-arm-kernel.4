Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9E0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 20:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NZx2rMHD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOkEymR2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/R6yEAvC07+YW1CX7YHQfnGl/2+qnuJkvOt80NICijs=; b=NZx2rMHD2xg6blmzXOZdAZWcmZ
	chs4kgYKhEdkHRfgBRO/Np9SanoBMtxYYHCK2eDN4SH1Syz7SnJ39PzdbADlaiv4kay2OCmlGgKdc
	bK6XK2eYXbuLGMd+Lbm7weI7bgo3UHORbmbVNoRHKOroUecobnQblz/5nk+dXfFmL8c3zrVk5sYfb
	JT/ZCV8RBgaNd/SGK1aUBGEEJWEYe+1bX363TeE4ei1V4fAys9DoJFAHKH6jHFbR3IWjUGEKtXano
	96CtkMD8THNu5TSx0i3dvcmygfzwFFimYmXaX1/bzPYsz98+OtULvBcyuztDtJEN+WRhipubUO9MJ
	zJ3UGwQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7Sy-00000001x26-3HTP;
	Fri, 11 Dec 2026 20:43:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7Sw-00000001x1z-3fXv
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 20:43:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F18D448D5
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 20:43:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B881F01562;
	Fri, 11 Dec 2026 20:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021822;
	bh=/R6yEAvC07+YW1CX7YHQfnGl/2+qnuJkvOt80NICijs=;
	h=From:Date:Subject:To:Cc;
	b=AOkEymR2omIoq5/hyMbNXQ7DhkRmPGconEb29NNZOP0VL6zhvk32g/Ng/fMdrVm5H
	 MiJkSZSLOAeL8KU/ZY+ZSZFM9KodbVyWL6wtLh78Eh7sagbHkuYvLNSEnH+VMpBSZJ
	 8/D51DrrM33AE9VJBI6PY5Kb3+LJ3zcgfvuznkM7U2SinQmP4pIXVy2BdROHhvVyu7
	 DR3rHOf8cpIQMAvVM0yK1O05Glx54HSHpSC9w++Tx0DWAkqAF8JNhP1SSYgObmjQek
	 X4A6p3zSxz4Wpbvc74uPsw4nvd8slXRdp2ZQ+boRIW0INjr3NjTRnboLRSSssI7YuZ
	 win2IBXKjUh9w==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 21:43:40 +0100
Subject: [PATCH] ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-ux500-hash-fixes-v1-1-1a63b837b51d@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JPQqAMAwG0KuEbzbQVurQq4iDP6nNotKgCOLdB
 d/6HphUFUOiB1UuNd03JPINYS7jtgrrgkQILnQ+eM/nHZ3jMlrhrLcYy9JGN0XJccpoCEeVP5C
 oH973A0U4o19iAAAA
X-Change-ID: 20261211-ux500-hash-fixes-ed350b5ef5bf
To: Linus Walleij <linusw@kernel.org>, soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 stable@vger.kernel.org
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hash accelerator at 0xa03c2000 is HASH1. The ST-Ericsson clock
lookup assigns PRCC6 gate 4 to this instance. Gate 2 supplies HASH0.

With the HASH0 clock selected, DB8500 can return incorrect SHA-1 and
SHA-256 digests, including HMAC, after unused clocks are disabled.
Point the node at gate 4.

Cc: stable@vger.kernel.org
Fixes: 024cfe880b4e ("ARM: ux500: Provide a clock lookup for the Hash driver")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
SoC folks: please apply this patch directly for DTS fixes.

The patch was aided by an LLM.
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 912d2505318e..bdbfbf5a5ffd 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -1230,7 +1230,7 @@ cryp@a03cb000 {
 		hash@a03c2000 {
 			compatible = "stericsson,ux500-hash";
 			reg = <0xa03c2000 0x1000>;
-			clocks = <&prcc_pclk 6 2>;
+			clocks = <&prcc_pclk 6 4>;
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 		};
 	};

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261211-ux500-hash-fixes-ed350b5ef5bf

Best regards,
--  
Linus Walleij <linusw@kernel.org>


