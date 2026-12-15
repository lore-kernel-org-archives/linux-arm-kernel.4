Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B0C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 19:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Czr6oJcO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkwMNeAW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ffKlbw25E2LOLkgXz6loCLdHnzY9xoGGdGYwSGlb798=; b=Czr6oJcOe4yRIrt5e8rfPLJZ7v
	EfUMjfxhZFvN22dRgSulCLr9JCfsE0it5yg37RvBLmcPWSfws572WIdSS/Mx/OJO7fm4z/Xb1GHo+
	A8I7mOKMzaSvNvBW/AUX9upEmvMaMYPzCMyYMUSfyJYXTPubgQGG7VzH62Ny2PFmY3U+4tPezVla/
	1SoZWQnXobLSPsd0u7lNh/WkvC7jBIN1e6E0Hojzk7hidBN0fzIveRhxvrZcMghxuajArjTwSQQTP
	Qs8OFM0wyJo/qCG94s0Qn1AORMMzRMeT0t/CGxZyzWmyecpOcSmP8/Y+5SdIQZPmdQigkKurw6pTj
	mp6O43PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY6c-0000000BSCy-2iyJ;
	Tue, 15 Dec 2026 19:22:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdY6C-0000000BRrU-1d8x;
	Tue, 15 Dec 2026 19:22:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F345D61135;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797362526;
	b=w9SkzV8vWeiFtWcJHizF2II+5hEkyCeXLzQP8CXzsRmWuhNcfG2nhfhHSq5Fx1CldkdA
	 v/3n43Dw4LvDV6Zk0kouk51revgye2SSd0XaVcXor5U1A3JNtctH+gZiEeN/5CV77ynew
	 UiqCQS9yJ6TYBdvX4LBewxasNWeeBu2vpDgrJ+ocKyuCCiKb3k+hQd7mbKwPUyGaOT6tL
	 MAZnn0FHKR/9LvgL3dx8YwlJhDiLhH7Y4HhGNSh7bVQMXvlATwRTil9lvoVDTXTDmmlVc
	 9nzw3pKS4vc4G4xagZaEb/w7pwcMV2L5rvbQqRUHHPW8rKhhBam+vfpqDVhlQJ2LnVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ffKlbw25E2LOLkgXz6loCLdHnzY9xoGGdGYwSGlb798=;
	b=e9K0Ega+laOHHcI8FVtvnrIWcaKY3V3r5qCS9BpMZhd9jzNGEIscgljtrMKz1LBKtuNs
	 Wcvo216OCIOYM9t/ToLA/YKZp/CnJJDPrCNJkZPoIRRc179bT7H7cHnV/oRrp9gUaSk4l
	 8y1ZsCIYvIrv2YtDWGSh4qlJK7PVPhXDytEva5yQpnVGAIk5uotN7TVhIbtr7lzxrAzK+
	 J2qWro1ousIAufKOvhSC3hn9qThnoFMAvdlIy0gflqRgIXE3DYe4DKsPdQ8KdndjR65pj
	 nxuCjGHzXlVMy9PnFzwZAFRGZ0/IYcXy5xIy3E1T6PGEYGyBcbViK/qCNCNJcB28vCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3351F1F01565;
	Tue, 15 Dec 2026 19:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362526;
	bh=ffKlbw25E2LOLkgXz6loCLdHnzY9xoGGdGYwSGlb798=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YkwMNeAWaHOPqKCzLgVN+/k/Ym33zEN2u49KezD7OjA1LhFg6nP2GqSDzsXkVr7YF
	 0SiOPaJhgpgna07v9h+76hBZu0f9UAIEAAwglkSysr0QXZswSyf7Q3DCFFItE9UmS6
	 /iXuw9rJnoZApnidRUM3PO2272+L44o/FcoLjYRgGpjLmxEqmT8xDc6Uzh/z45n2mo
	 7kNJ8ZdQFyI/mZZNeC75TbSie9Ut78auw8sJooYZtWlDox2qISW4/bgu0HuQCIJOVE
	 3X9NwFlRXp5GYEoS2tTjYIMdDdPqrQ6sDXNnGs5gl+b3XhdJ5g+FzuPEID61rcQU5e
	 zU8H6lzYUncSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B574554304;
	Tue, 15 Dec 2026 19:22:05 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 15 Dec 2026 19:21:59 +0000
Subject: [PATCH v2 1/4] dt-bindings: usb: vialab,vl817: Add VL815
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-h64-usb-fault-leds-v2-1-2ec9f8eb7b14@iav.lv>
References: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
In-Reply-To: <20261215-h64-usb-fault-leds-v2-0-2ec9f8eb7b14@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Anand Moon <linux.amoon@gmail.com>
Cc: Dennis Gilmore <dgilmore@redhat.com>, devicetree@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1171; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=DCwctANWX4XRdd9/5SQgPtIcFRwfL2NaAnbdSxSIN+Q=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmKk6OqFNp6T60KU+MKmy+UZbnFiPG2pKlcuMHB1sp81
 9KpP1U6SlkYxLgYZMUUWSYc0riVseTqX38P8wcwc1iZQIYwcHEKwETMzBkZ5toHVhja7nrw/tLt
 fFbTu3v2v3oR+3pJnrmd28OE/uC8k4wMvQF8NUr9vwwtWD0uqsb3K7lHLb/fdazzyx5D8+M/vps
 wAAA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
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
Reply-To: iav@iav.lv
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

VL815 is a 4-port 5 Gbit/s USB hub, used on the Kobol Helios64. Like
VL817, it shows up as two hubs: a USB 2.0 hub with ID 2109:2815 and a
SuperSpeed hub with ID 2109:0815.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
index 1900444bec31..a0653b1d5566 100644
--- a/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
+++ b/Documentation/devicetree/bindings/usb/vialab,vl817.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/usb/vialab,vl817.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Via labs VL817 USB 3.1 hub controller
+title: Via labs VL815 and VL817 USB hub controllers
 
 maintainers:
   - Anand Moon <linux.amoon@gmail.com>
@@ -15,7 +15,9 @@ allOf:
 properties:
   compatible:
     enum:
+      - usb2109,2815
       - usb2109,2817
+      - usb2109,815
       - usb2109,817
 
   reg: true

-- 
2.53.0



