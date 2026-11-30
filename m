Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDA6606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dYUOLvZX;
	dkim=pass (2048-bit key, unprotected) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=sxd6qu4rkiso4oclbuiwl7g3o642yive header.b=4cFSAgSm;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=yw2gMbsw;
	dkim=neutral header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=TGMbPyse
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0QbUq0tBCq7UcyocA51D7sWhlC709WwF5cLICjiXAG0=; b=dYUOLvZXEbYc6n
	EdQ7NqK+q6TvafaIRpEoiQVMdUxb05c6433UZbtMlAo0BEQkWyWUpRtBi6ivVjX9zM4bsi1dyE9I0
	3d+0E9wjymd4XA96+yMs94BFUxoSVnHLIp+77FKEDA5gQ5MFnLyXrw49DX6aJGvxReRBJ+/wGWfaO
	p+pfMHqvyGVoEZK1vf+Xi7ALkhBmw1ZDvz/aWz/P9omtopH1QSIaw+6dQ1QzyR4xowhqhhsxNitEn
	2zib6Ycn90XYQeivS0vmhJbXexP+P5rjWxrUGv+305uUNGE2Bs+sv/2x9OZs5ZPG3FJw1x1FA8Cwn
	7vYTep+fl2u93LtfcaHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5SQ-00000005VoG-3oer;
	Mon, 30 Nov 2026 17:46:30 +0000
Received: from a7-10.smtp-out.eu-west-1.amazonses.com ([54.240.7.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5SL-00000005VnK-3OSr;
	Mon, 30 Nov 2026 17:46:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=sxd6qu4rkiso4oclbuiwl7g3o642yive; d=merkens.bayern; t=1796060780;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kbMUvsFTS4UY7oONLeTr9OX8Wl0LkxnU+QT8qS6yqrA=;
	b=4cFSAgSmk4iImudNQZTdXdUTvaGQWQprB6mONrdlN34lAF/gkfMlbdejHvqJBA6l
	UwM/IGd2+qNVqXQwGpvcuPAi5bin0T8Ho3iXBOrgPGW0N9yPOmwuFwnV2xueOXO2qEy
	n5qB27omVAwkMvJL9gxSjoYsJEgW+QpzI1YsHpdZcWk3jHAC+F46h9G/9jeEubs29LH
	l0Zq1Z2bFGpEHeO2kCGIqdsBROc1qkRaU+QOjRMZEgVNjDN8qYqxY9apvC3X4GmtabF
	JYRmvQ1LSkeyg8YijXIFAkQDhulrp0z8EFhkQREsxO205aWwFVuaDsOydBXN+cNBImw
	8OCY2awNVw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796060780;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=kbMUvsFTS4UY7oONLeTr9OX8Wl0LkxnU+QT8qS6yqrA=;
	b=yw2gMbswPNT8ZJn+L5943sQhO+UlGGySy1npUu8JLSi3kC/+CtxHoN04denwzN8Q
	xm/FuSTd6T5OZIOd2KzjYk9kna8QuRJfRXVJz+NXfikmkMRdSlm0ZmgM5sV8gUlXIMK
	ljNAFThEamdk4ZfEKb1KMkEiU1yegI29CbE/4to0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796060779; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=0QbUq0tBCq7UcyocA51D7sWhlC709WwF5cLICjiXAG0=;
	b=TGMbPyser/jd4IadpDoYWljgsspV8vkMkBsmayqYCTj8ChqQkjXjD8i5dtc1f1/9NO8meN
	LYG4eN23zI2KJ1NbKbeOZyVpK8tI0yTLGhD5nVNM5UmeTEPRAg348pbb0BLDQ3CoUw1opE
	3hJ7oqFUWivVH/Y8ilFfgzUbGuqxe8SL7S3p9TkM/eUc7Jn2bBXxo943566UarJCaZrbEV
	aKAJEZsZyjqii4Wc7rnmyyONbVbQI/QYCwl3MeDCwrrTo7Qd1ddHuPgzWgJtLlYR38ErUZ
	jkUqY49Qi2AyAkOhkRCgaWjfVa2DqmAevwWxuvQ02W7mf1+dStYUK8JHxrdfuw==
From: Tobias Merkens <tobias@merkens.bayern>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org, 
	Tobias Merkens <tobias@merkens.bayern>
Subject: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Mon, 30 Nov 2026 17:46:20 +0000
Message-ID: <010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130174550.2304-1-tobias@merkens.bayern>
References: <20261130174550.2304-1-tobias@merkens.bayern>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
Feedback-ID: ::1.eu-west-1.raSfLfvWg7+BIo8LfVzs8x0+/uPH57bm7LXSV8KYx0U=:AmazonSES
X-SES-Outgoing: 2026.11.30-54.240.7.10
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_094626_434371_22C14BDA 
X-CRM114-Status: GOOD (  14.50  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a NanoPi R2S with a UHS-I SD card in SDR104 mode, the board hangs
after a reboot until the power is removed. After the reboot only the SYS
LED lights up, and the board does not answer on the network.

The cause is not confirmed, but the likely explanation is that the card
is still in 1.8V signalling when the SoC is reset. The boot ROM and
U-Boot then cannot read the card, because they communicate with it at
3.3V.

Commit 3c6f98b6e64e ("mmc: core: Add power-off-delay-us support") makes
the delay after switching off the card supply configurable, and its
default is 1 ms. Set the delay to 10 ms so that the card has time to
discharge before the SoC is reset. This keeps the UHS modes of the card
enabled.

On one board with one card, every reboot hangs with the default delay,
but every tested reboot succeeds with a delay of 1.5 ms or longer. The
10 ms is about seven times the shortest setting that worked.

The devicetree change and this changelog were written with an AI
assistant (Claude, claude-sonnet-5-5). The submitter reviewed both.

Signed-off-by: Tobias Merkens <tobias@merkens.bayern>
---
 arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
index 308e526..cc53a3f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
@@ -27,3 +27,7 @@
 		};
 	};
 };
+
+&sdmmc {
+	power-off-delay-us = <10000>;
+};
-- 
2.50.1.windows.1


