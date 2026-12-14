Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61636606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nLYrdwNF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXKz9YzS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pn2J9mLAReYQZVkWoWzKeLAZ9m/p3966oyg00ddxjG0=; b=nLYrdwNFdAqt6lTseGV2DpEWk8
	Nt9IbcjQ2Gtj0cd0gXfFjihRicAqy8U2M6mZ3P+tk5paTo3u2vdqZ22cWDuhFWzmk0/FUhzehmhet
	XXnNrTQuFerb+OvgLINBJ0JNh9cUSQyGoT6v8S7i3Fza5ZvGkPkrNj6cFXf3P4oUUX+sFG4zbMhap
	vvW4IjjP7MaPu7YV1IFYrXBoewFx7Uy9zQkIAlnw75BzkOH/dVKh4reyboxiLtiLbWs29C4EPYLER
	sjn+BjUCCc0xfKw2gmGC0gHdSdUwMucMa4rYBZHh3rGsokuV6cFIFPgczD5NbwGL0TJ9tLxYH9EUD
	p4be0ecg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGH-00000006Dq7-2R16;
	Mon, 14 Dec 2026 05:06:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGD-00000006Dmj-3Aqp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:06:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 740EC437BD;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224765;
	b=YqmJjDRad9vbaDVYWhQ3rgVjg+02mndxiPCXcOiDyaQQaaGwz1ybpA3B4uSZGEvXpRex
	 HMkd3EpRPRuUcgNjW9FoAmmWfIsbyeRlrwSo8j6KedGw4iKz5PNm/opZHrQ3cAUKWbXwc
	 oc0d7Wi6U/CjpRiCMHrQz7rgjCh3/Qv03AAIEJFgKNCfKXqFP+le3OI6ueyuMq6fSmXWr
	 SxrPRoRefDoy/dD3f1gk/VbpxeITdZ7Es/RnX8OJkBime+2LXN7bcwtdFDPWi0Kvo2b+f
	 TJq9KXW8sr9pP1EDlch0xT9TD8+Jg0hEtp85YnQgLa2Q/ESt2NRGjvI7+p4m8hk8Dtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pn2J9mLAReYQZVkWoWzKeLAZ9m/p3966oyg00ddxjG0=;
	b=L48YrGJNm1qVF3tVWp6juahsFm4bHznGpjyym667r5uVHWB8Q4eG/3F812A79E6EKfwU
	 LumcBJ2jmNJKp1eQVRFqf1h5QpBSfZI9ZuEJ1YMAyvvvc8Hy3t5HBuDm7OgbLDEwyQiQm
	 QZjcyduo+7xMAkEjE91EMEO//Ai5opn+Ta0vQpcFC67OsBF14ZuLR7SnJrpuOHWBiZqxv
	 dHqv3ptVfV73T+KhbPSmIZ/d3zoWWjY2wueupVBrCfvGESxPexHDBQt2T4eh9ZESu6UVg
	 U88/kFKVH2fXadvNWnwLQo8mozxnP9odvssfMdc0CcYgDrKvmbhsFIFNiMrR0qKaRxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 629C71F01579;
	Mon, 14 Dec 2026 05:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224765;
	bh=pn2J9mLAReYQZVkWoWzKeLAZ9m/p3966oyg00ddxjG0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BXKz9YzScBO1szD8jICcQvEQd2oBOAfNAyf5htff+XIXDoAXmsCH/8lD40oQ5Ufga
	 pzbXM07HEWynxcpK7VjXoAVBVfuFKQ4i5eaqMrtHHWKZ+67jytaB4/4qHfCFGzJdrI
	 8iK5GMPZqV7gIhqrPkyKO4iIsaaZelLXK98asJHhXstwDuKrTzDGTJ74IeK4SD9zJw
	 juCym2W3Bgu9PPXd8f+3/xqTkAI4DNeuzjyDt2ub6DUKrwA6FNCEzLXNcF2DCAJgeV
	 IdG3yRlGm+sobvuKNUcjWHj21viJmhZhZ7YN3MCaCdr4KvaBqaFtV7sbj/n9C6w7nO
	 KYq2AbNpxBN2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E25253967;
	Mon, 14 Dec 2026 05:06:00 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:04 +0300
Subject: [PATCH v11 09/10] ARM: multi_v7_defconfig: Enable Cortina Systems
 CS75xx support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-cs75xx-v11-9-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=1079;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=J9GrnGX6ZppaMRa/VOl8JLgsMHhZoC0M0mgwU5KD9vg=;
 b=fwkgMefMuCY4S3qLFBCT+Rh+O0WDioN5LfnizY4Ab1mJn/OyGfPfieo7unBtsTJQEfBE4vDWj
 dtjzHjOxIOGCtocnGZY8ll9DWrTXzZHEScdft2NDgNQSDfJiTW0cHjy
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Enable the Cortina Systems CS75xx platform and its UART driver with
console support, as used on the Securifi Almond+ router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 arch/arm/configs/multi_v7_defconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..23f14435998c 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -45,6 +45,7 @@ CONFIG_MACH_BERLIN_BG2CD=y
 CONFIG_MACH_BERLIN_BG2Q=y
 CONFIG_ARCH_DIGICOLOR=y
 CONFIG_ARCH_EXYNOS=y
+CONFIG_ARCH_CORTINA_ACCESS=y
 CONFIG_ARCH_HIGHBANK=y
 CONFIG_ARCH_HISI=y
 CONFIG_ARCH_HI3xxx=y
@@ -396,6 +397,8 @@ CONFIG_SERIAL_FSL_LPUART=y
 CONFIG_SERIAL_FSL_LPUART_CONSOLE=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR=y
 CONFIG_SERIAL_CONEXANT_DIGICOLOR_CONSOLE=y
+CONFIG_SERIAL_CORTINA=y
+CONFIG_SERIAL_CORTINA_CONSOLE=y
 CONFIG_SERIAL_ST_ASC=y
 CONFIG_SERIAL_ST_ASC_CONSOLE=y
 CONFIG_SERIAL_STM32=y

-- 
2.53.0



